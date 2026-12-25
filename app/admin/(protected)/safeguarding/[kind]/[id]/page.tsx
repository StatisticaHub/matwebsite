import { operationReviewDue } from "@/lib/admin-operations-overview";
import Link from 'next/link';
import { notFound, redirect } from 'next/navigation';
import { getAdminSession } from '@/lib/admin-auth';
import { createAdminClient } from '@/lib/supabase/admin';
import { isSafeguardingKind, isSafeguardingId, safeguardingKinds, safeguardingVersion } from '@/lib/safeguarding-readiness';
import { safeguardingReview } from '@/lib/safeguarding-review';
import { saveSafeguardingReadiness } from '@/app/admin/safeguarding-actions';

export const metadata = { title: 'Safeguarding readiness' };
export const dynamic = 'force-dynamic';

export default async function SafeguardingReadinessPage({ params, searchParams }: {
  params: Promise<{ kind: string; id: string }>;
  searchParams: Promise<{ saved?: string }>;
}) {
  const admin = await getAdminSession();
  if (!admin) redirect('/admin/login');
  const { kind, id } = await params;
  const query = await searchParams;
  if (!isSafeguardingKind(kind) || !isSafeguardingId(id)) notFound();
  const config = safeguardingKinds[kind];
  const supabase = createAdminClient();
  const { data: entity, error: entityError } = await supabase.from(config.source).select('id,name').eq('id', id).maybeSingle();
  if (entityError) throw new Error('Unable to load the profile.');
  if (!entity || entity.id !== id) notFound();
  const { data: record, error } = kind === 'student'
    ? await supabase.from('mat_student_safeguarding').select('student_id,age_category,guardian_name,guardian_email,guardian_verified,agreement_documented,recording_permission_documented,reviewed_at').eq('student_id', id).maybeSingle()
    : await supabase.from('mat_tutor_safeguarding').select('tutor_id,identity_checked,references_checked,suitability_checked,training_checked,agreement_documented,review_due,checks_documented,reviewed_at').eq('tutor_id', id).maybeSingle();
  const version = error ? null : safeguardingVersion(record, config.key, id);
  const fields: Record<string, unknown> = version !== null ? record || {} : {};
  const missing = safeguardingReview(kind, fields);
  const bool = (name: string) => fields[name] === true;
  const value = (name: string) => typeof fields[name] === 'string' ? fields[name] : '';
  const checkbox = (name: string, field: string, label: string) => <label><input type="checkbox" name={name} defaultChecked={bool(field)} /> {label}</label>;
  return <div className="admin-page">
    <div className="admin-breadcrumb"><Link href={`${config.path}/${id}`}>← Profile</Link><span>Safeguarding</span></div>
    <header className="admin-page-head"><div><h1>Safeguarding readiness</h1><p>{entity.name} · {kind === 'student' ? 'Learner and guardian' : 'Tutor suitability'}</p></div></header>
    <div className="admin-inline-message warning">Preparation only. Under-18 admissions, scheduling and recording are not enabled by these records. Do not enter real child or guardian information until the privacy assessment and procedures are approved.</div>
    {error || version === null ? <section className="admin-panel"><h2>Register unavailable</h2><p>Database setup or access could not be verified. Nothing can be saved until the register is available.</p></section> : <section className="admin-panel">
      {query.saved === '1' && record && <div className="admin-inline-message success">Readiness record saved.</div>}
      <p className="admin-help">{record ? `Last recorded review: ${value('reviewed_at').slice(0, 10)}` : 'No review recorded. Status is unverified.'}</p>
      <section className="admin-inline-message warning" aria-label="Documentation review">
        <strong>{missing.length ? 'Documentation still required' : 'Recorded checklist complete'}</strong>
        {missing.length > 0 && <ul>{missing.map(item => <li key={item}>{item}</li>)}</ul>}
        <p>This review reflects saved administrative attestations only. It does not approve child teaching or recording. Separate operational and legal sign-off is required.</p>
      </section>
      <form action={saveSafeguardingReadiness} className="admin-student-edit-form">
        <input type="hidden" name="kind" value={kind} /><input type="hidden" name="id" value={id} /><input type="hidden" name="reviewVersion" value={version} />
        {kind === 'student' ? <>
          <label><span>Learner age category (not inferred from academic level)</span><select name="ageCategory" defaultValue={value('age_category') || 'unknown'}><option value="unknown">Not verified</option><option value="adult">18 or over — verified</option><option value="under_18">Under 18</option></select></label>
          <p className="admin-help">Guardian details are saved only for under-18 learners. Changing the category clears them. Record permissions only after checking the signed agreement outside MAT.</p>
          <div className="admin-form-grid-2"><label><span>Guardian name</span><input name="guardianName" maxLength={200} defaultValue={value('guardian_name')} /></label><label><span>Guardian email</span><input type="email" name="guardianEmail" maxLength={254} defaultValue={value('guardian_email')} /></label></div>
          {checkbox('guardianVerified', 'guardian_verified', 'Guardian identity and responsibility verified')}
          {checkbox('agreementDocumented', 'agreement_documented', 'Guardian agreement documented')}
          {checkbox('recordingPermissionDocumented', 'recording_permission_documented', 'Separate recording permission documented (does not enable recording)')}
        </> : <>
          <p className="admin-help">Record whether external checks have been completed. Do not upload criminal record certificates, identity documents or incident details here.</p>
          {checkbox('identityChecked', 'identity_checked', 'Identity and qualifications reviewed')}
          {checkbox('referencesChecked', 'references_checked', 'References reviewed')}
          {checkbox('suitabilityChecked', 'suitability_checked', 'Role-appropriate suitability and background checks reviewed')}
          {checkbox('trainingChecked', 'training_checked', 'Safeguarding training completed')}
          {checkbox('agreementDocumented', 'agreement_documented', 'Tutor agreement and code of conduct documented')}
          <label><span>Next review due</span><input type="date" name="reviewDue" defaultValue={value('review_due')} /></label>
          {checkbox('checksDocumented', 'checks_documented', 'All required checks documented (not authorisation to teach children)')}
          {bool('checks_documented') && operationReviewDue(value('review_due'), new Date().toISOString().slice(0,10)) !== 'current' && <p className="admin-inline-message warning">Review date missing, invalid, due or overdue. Reassess suitability.</p>}
        </>}
        <label><input type="checkbox" name="confirmReview" required /> I have verified the current category and every selected attestation, including any changed guardian details. I understand this does not approve child tuition or recording.</label>
        <div className="admin-edit-actions"><button type="submit" className="admin-primary-button">Save readiness record</button><Link className="admin-secondary-button" href={`${config.path}/${id}`}>Back to profile</Link></div>
      </form>
    </section>}
  </div>;
}
