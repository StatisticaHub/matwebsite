'use server';
import { redirect } from 'next/navigation';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { isSafeguardingId } from '@/lib/safeguarding-readiness';
export async function removeParentInterest(form: FormData) {
  const admin = await getAdminSession();
  if (!admin) redirect('/admin/login');
  const id = form.get('id');
  if (typeof id !== 'string' || !isSafeguardingId(id) || form.get('confirmRemoval') !== 'on') throw new Error('Confirm removal of the selected interest record.');
  const { error } = await createAdminClient().from('mat_parent_interest').delete().eq('id', id);
  if (error) throw new Error('Unable to remove interest record.');
  redirect('/admin/parent-enquiries');
}
