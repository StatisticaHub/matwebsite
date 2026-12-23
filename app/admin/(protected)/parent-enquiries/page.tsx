import Link from 'next/link';
import { redirect } from 'next/navigation';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { parentInterestEnabled } from '@/lib/parent-interest-config';
import { removeParentInterest } from '@/app/admin/parent-interest-actions';
export const dynamic = 'force-dynamic';
export const metadata = { title: 'Parent interest · MAT Admin' };
export default async function ParentInterestPage() {
  const admin = await getAdminSession();
  if (!admin) redirect('/admin/login');
  const { data, error } = await createAdminClient().from('mat_parent_interest').select('id,guardian_email,country,subject,level,age_band,created_at,review_due').order('review_due', { ascending: true }).limit(100);
  return <div className="admin-page"><header className="admin-page-head"><div><h1>Parent interest</h1><p>Pre-admission requests only. Child bookings remain closed.</p></div><Link className="admin-secondary-button" href="/admin/leads">Back to enquiries</Link></header>
    <div className="admin-inline-message warning">Public interest form: {parentInterestEnabled() ? 'enabled' : 'disabled'}. No tutor assignment, conversion, accounts or payment actions are available. Review records by their due date and remove when no longer needed. Review dates do not automatically delete records.</div>
    {error ? <section className="admin-panel"><h2>Register unavailable</h2><p>Database setup or access could not be verified.</p></section> : <section className="admin-panel"><h2>Interest register</h2><p>{data?.length || 0} displayed · up to 100, earliest review dates first.</p>{!data?.length && <p>No interest records.</p>}{data?.map(record=><article className="admin-detail-card" key={record.id}><h3>{record.subject} · {record.level}</h3><p>{record.guardian_email} · {record.country} · age band {record.age_band}</p><p>Received {String(record.created_at).slice(0,10)} · Review by {record.review_due}{String(record.review_due) <= new Date().toISOString().slice(0,10) ? ' · Review due' : ''}</p><form action={removeParentInterest}><input type="hidden" name="id" value={record.id}/><label><input name="confirmRemoval" type="checkbox" required/> Confirm permanent removal of this interest record</label><button className="admin-secondary-button" type="submit">Remove record</button></form></article>)}</section>}
  </div>;
}
