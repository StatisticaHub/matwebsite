import 'server-only';
import type { createAdminClient } from '@/lib/supabase/admin';
import { isSafeguardingId } from '@/lib/safeguarding-readiness';

type AdminClient = ReturnType<typeof createAdminClient>;

// Interim adult-only release gate. Guardian/tutor attestations do not yet permit child teaching.
export async function isVerifiedAdult(db: AdminClient, studentId: string | null | undefined): Promise<boolean> {
  if (!studentId || !isSafeguardingId(studentId)) return false;
  try {
    const { data, error } = await db.from('mat_student_safeguarding')
      .select('student_id,age_category').eq('student_id', studentId).maybeSingle();
    return !error && data?.student_id === studentId && data.age_category === 'adult';
  } catch {
    return false;
  }
}

export async function requireVerifiedAdult(db: AdminClient, studentId: string | null | undefined) {
  if (!await isVerifiedAdult(db, studentId)) {
    throw new Error('Safeguarding review required. Verify the learner is 18 or over in the student safeguarding register before assigning or scheduling teaching. Under-18 bookings are not yet enabled.');
  }
}

export async function requireAdultEngagement(db: AdminClient, engagementId: string) {
  const { data, error } = await db.from('tutoring_engagements')
    .select('id,student_id').eq('id', engagementId).maybeSingle();
  if (error || !data || data.id !== engagementId) throw new Error('Could not verify the tutoring engagement.');
  await requireVerifiedAdult(db, data.student_id);
}
