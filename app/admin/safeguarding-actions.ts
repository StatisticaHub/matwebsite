"use server";

import { redirect } from 'next/navigation';
import { revalidatePath } from 'next/cache';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { isSafeguardingKind, isSafeguardingId, safeguardingKinds, studentReadiness, tutorReadiness, safeguardingField, requireSafeguardingVersion } from '@/lib/safeguarding-readiness';

export async function saveSafeguardingReadiness(form: FormData) {
  const session = await getAdminSession();
  if (!session) redirect('/admin/login');
  const kind = safeguardingField(form, 'kind', 20);
  const id = safeguardingField(form, 'id', 36);
  if (!isSafeguardingKind(kind) || !isSafeguardingId(id)) throw new Error('Invalid safeguarding record.');
  const config = safeguardingKinds[kind];
  const studentFields = kind === 'student' ? studentReadiness(form) : null;
  const tutorFields = kind === 'tutor' ? tutorReadiness(form) : null;
  const supabase = createAdminClient();
  const { data: entity, error: lookupError } = await supabase.from(config.source).select('id').eq('id', id).maybeSingle();
  if (lookupError || !entity || entity.id !== id) throw new Error('Unable to verify the record.');
  const { data: current, error: reviewError } = kind === 'student'
    ? await supabase.from('mat_student_safeguarding').select('student_id,reviewed_at').eq('student_id', id).maybeSingle()
    : await supabase.from('mat_tutor_safeguarding').select('tutor_id,reviewed_at').eq('tutor_id', id).maybeSingle();
  if (reviewError) throw new Error('Unable to verify the current safeguarding review.');
  const version = requireSafeguardingVersion(form, current, config.key, id);
  const reviewedAt = new Date().toISOString();
  if (version !== 'new' && Date.parse(version) >= Date.parse(reviewedAt)) throw new Error('Review timestamp requires verification. Reload before saving.');
  const audit = { reviewed_by: session.user.id, reviewed_at: reviewedAt };
  const failure = 'Unable to save safeguarding readiness. Reload to check for a concurrent review.';
  if (kind === 'student' && studentFields) {
    const values = { student_id: id, ...studentFields, ...audit };
    const { data: saved, error } = version === 'new'
      ? await supabase.from('mat_student_safeguarding').insert(values).select('student_id').maybeSingle()
      : await supabase.from('mat_student_safeguarding').update(values).eq('student_id', id).eq('reviewed_at', version).select('student_id').maybeSingle();
    if (error || saved?.student_id !== id) throw new Error(failure);
  } else if (kind === 'tutor' && tutorFields) {
    const values = { tutor_id: id, ...tutorFields, ...audit };
    const { data: saved, error } = version === 'new'
      ? await supabase.from('mat_tutor_safeguarding').insert(values).select('tutor_id').maybeSingle()
      : await supabase.from('mat_tutor_safeguarding').update(values).eq('tutor_id', id).eq('reviewed_at', version).select('tutor_id').maybeSingle();
    if (error || saved?.tutor_id !== id) throw new Error(failure);
  } else {
    throw new Error('Invalid safeguarding record.');
  }
  const path = `/admin/safeguarding/${kind}/${id}`;
  revalidatePath(path);
  redirect(`${path}?saved=1`);
}
