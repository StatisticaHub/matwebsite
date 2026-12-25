'use server';
import { redirect } from 'next/navigation';
import { revalidatePath } from 'next/cache';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { isVerifiedAdult } from '@/lib/safeguarding-access';
import { isSafeguardingId } from '@/lib/safeguarding-readiness';
import { safeZoomRecordingUrl } from '@/lib/private-recording-url';

export async function saveRecordingRelease(form: FormData) {
  const admin = await getAdminSession();
  if (!admin) redirect('/admin/login');
  const recordingId = String(form.get('recordingId') || '');
  const sessionId = String(form.get('sessionId') || '');
  const decision = form.get('decision');
  if (!isSafeguardingId(recordingId) || !isSafeguardingId(sessionId) || !['release','hold'].includes(String(decision))) throw new Error('Invalid recording decision.');
  const db = createAdminClient();
  const { data: recording, error } = await db.from('session_recordings').select('id,session_id,status,file_type,play_url,download_url,release_reviewed_at').eq('id', recordingId).eq('session_id', sessionId).maybeSingle();
  if (error || !recording || recording.id !== recordingId || recording.session_id !== sessionId) throw new Error('Recording could not be verified.');
  let studentId: string | null = null;
  let tutorId: string | null = null;
  if (decision === 'release') {
    if (form.get('permissionConfirmed') !== 'on' || form.get('sharingReviewed') !== 'on') throw new Error('Document recording permission and review Zoom sharing before release.');
    if (recording.status !== 'completed' || !['MP4','M4A','VTT','TRANSCRIPT'].includes(String(recording.file_type || '').toUpperCase())) throw new Error('Recording is not ready for release.');
    const { data: lesson, error: lessonError } = await db.from('tutoring_sessions').select('id,engagement_id,tutor_id,status').eq('id',sessionId).maybeSingle();
    if (lessonError || !lesson || lesson.id !== sessionId || lesson.status !== 'completed') throw new Error('Lesson could not be verified.');
    const { data: engagement, error: engagementError } = await db.from('tutoring_engagements').select('id,student_id').eq('id',lesson.engagement_id).maybeSingle();
    if (engagementError || !engagement || engagement.id !== lesson.engagement_id || !await isVerifiedAdult(db, engagement.student_id)) throw new Error('Only verified adult recordings may be released at present.');
    if (form.get('releaseStudent') === 'on') {
      if (!safeZoomRecordingUrl(recording.play_url)) throw new Error('No valid student playback URL.');
      studentId = engagement.student_id;
    }
    if (form.get('releaseTutor') === 'on') {
      if (!lesson.tutor_id || (!safeZoomRecordingUrl(recording.play_url) && !safeZoomRecordingUrl(recording.download_url))) throw new Error('No verified lesson tutor or valid recording URL.');
      const { data: tutor, error: tutorError } = await db.from('tutors').select('id,status').eq('id',lesson.tutor_id).maybeSingle();
      if (tutorError || tutor?.id !== lesson.tutor_id || tutor?.status !== 'active') throw new Error('Lesson tutor must be active.');
      tutorId = tutor.id;
    }
    if (!studentId && !tutorId) throw new Error('Select at least one permitted recipient.');
  }
  // One atomic update of the recording row: hold clears both recipients and flags.
  let update = db.from('session_recordings').update({
    student_visible: !!studentId, tutor_visible: !!tutorId,
    release_student_id: studentId, release_tutor_id: tutorId,
    release_reviewed_by: admin.user.id, release_reviewed_at: new Date().toISOString(),
  }).eq('id', recordingId).eq('session_id', sessionId);
  update = recording.release_reviewed_at === null
    ? update.is('release_reviewed_at', null)
    : update.eq('release_reviewed_at', recording.release_reviewed_at);
  if (decision === 'release') update = update.eq('status', 'completed');
  const { data: saved, error: saveError } = await update.select('id').maybeSingle();
  if (saveError || saved?.id !== recordingId) throw new Error('Recording decision could not be saved. Verify schema setup.');
  revalidatePath(`/admin/sessions/${sessionId}`);
  redirect(`/admin/sessions/${sessionId}#recordings`);
}
