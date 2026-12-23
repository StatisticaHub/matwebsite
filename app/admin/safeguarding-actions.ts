"use server";

import { redirect } from 'next/navigation';
import { revalidatePath } from 'next/cache';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { isSafeguardingKind, isSafeguardingId, safeguardingKinds, studentReadiness, tutorReadiness } from '@/lib/safeguarding-readiness';

export async function saveSafeguardingReadiness(form: FormData) {
  const session = await getAdminSession();
  if (!session) redirect('/admin/login');
  const kind = String(form.get('kind') || '');
  const id = String(form.get('id') || '');
  if (!isSafeguardingKind(kind) || !isSafeguardingId(id)) throw new Error('Invalid safeguarding record.');
  const config = safeguardingKinds[kind];
  const fields = kind === 'student' ? studentReadiness(form) : tutorReadiness(form);
  const supabase = createAdminClient();
  const { data: entity, error: lookupError } = await supabase.from(config.source).select('id').eq('id', id).maybeSingle();
  if (lookupError || !entity || entity.id !== id) throw new Error('Unable to verify the record.');
  const { error } = await supabase.from(config.table).upsert({
    [config.key]: id, ...fields, reviewed_by: session.user.id, reviewed_at: new Date().toISOString(),
  }, { onConflict: config.key });
  if (error) throw new Error('Unable to save safeguarding readiness. Verify database setup.');
  const path = `/admin/safeguarding/${kind}/${id}`;
  revalidatePath(path);
  redirect(`${path}?saved=1`);
}
