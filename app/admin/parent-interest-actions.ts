'use server';
import { redirect } from 'next/navigation';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { isSafeguardingId, safeguardingChecked, safeguardingField } from '@/lib/safeguarding-readiness';
export async function removeParentInterest(form: FormData) {
  const admin = await getAdminSession();
  if (!admin) redirect('/admin/login');
  const id = safeguardingField(form, 'id', 36);
  if (!isSafeguardingId(id) || !safeguardingChecked(form, 'confirmRemoval')) throw new Error('Confirm removal of the selected interest record.');
  const { data, error } = await createAdminClient().from('mat_parent_interest').delete().eq('id', id).select('id').maybeSingle();
  if (error || data?.id !== id) throw new Error('Unable to remove interest record.');
  redirect('/admin/parent-enquiries');
}
