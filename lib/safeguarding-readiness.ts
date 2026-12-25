// Readiness records are administrative attestations, not permission to teach or record.
export const safeguardingKinds = {
  student: { source: 'students', table: 'mat_student_safeguarding', key: 'student_id', path: '/admin/students' },
  tutor: { source: 'tutors', table: 'mat_tutor_safeguarding', key: 'tutor_id', path: '/admin/tutors' },
} as const;
export type SafeguardingKind = keyof typeof safeguardingKinds;
export function isSafeguardingKind(value: string): value is SafeguardingKind {
  return value === 'student' || value === 'tutor';
}
export function isSafeguardingId(value: string) {
  return /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(value);
}
export function safeguardingField(form: FormData, name: string, max: number) {
  const values = form.getAll(name);
  if (values.length === 0) return '';
  const value = values[0];
  if (values.length !== 1 || typeof value !== 'string' || value.length > max || /[\x00-\x1f\x7f]/.test(value)) throw new Error('Invalid safeguarding field.');
  return value.trim();
}
const field = safeguardingField;
export function safeguardingChecked(form: FormData, name: string) {
  const values = form.getAll(name);
  if (values.length === 0) return false;
  if (values.length !== 1 || values[0] !== 'on') throw new Error('Invalid safeguarding confirmation.');
  return true;
}
const checked = safeguardingChecked;
// A version is a concurrency marker, not an authorization credential.
export function safeguardingVersion(record: Record<string, unknown> | null, key: string, id: string): string | null {
  if (record === null) return 'new';
  const value = record.reviewed_at;
  if (record[key] !== id || typeof value !== 'string' || !/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d{1,6})?(?:Z|[+-]\d{2}:\d{2})$/.test(value) || !Number.isFinite(Date.parse(value))) return null;
  return value;
}
export function requireSafeguardingVersion(form: FormData, record: Record<string, unknown> | null, key: string, id: string) {
  const expected = safeguardingVersion(record, key, id);
  if (!checked(form, 'confirmReview') || expected === null || field(form, 'reviewVersion', 64) !== expected) throw new Error('Safeguarding review changed or was not confirmed. Reload and verify the record.');
  return expected;
}
export function studentReadiness(form: FormData) {
  const age_category = field(form, 'ageCategory', 20);
  if (!['unknown', 'adult', 'under_18'].includes(age_category)) throw new Error('Select a valid learner age category.');
  const minor = age_category === 'under_18';
  // Validate all submitted fields, even when a category change will clear them.
  field(form, 'guardianName', 200); field(form, 'guardianEmail', 254);
  checked(form, 'guardianVerified'); checked(form, 'agreementDocumented'); checked(form, 'recordingPermissionDocumented');
  const guardian_name = minor ? field(form, 'guardianName', 200) || null : null;
  const guardian_email = minor ? field(form, 'guardianEmail', 254).toLowerCase() || null : null;
  const guardian_verified = minor && checked(form, 'guardianVerified');
  const agreement_documented = minor && checked(form, 'agreementDocumented');
  const recording_permission_documented = minor && checked(form, 'recordingPermissionDocumented');
  if (guardian_email && !/^[^\s@<>]+@[^\s@<>]+\.[^\s@<>]+$/.test(guardian_email)) throw new Error('Enter a valid guardian email.');
  if (guardian_verified && (!guardian_name || !guardian_email)) throw new Error('Verified guardian requires a name and email.');
  if (agreement_documented && !guardian_verified) throw new Error('Verify the guardian before documenting agreement.');
  if (recording_permission_documented && !agreement_documented) throw new Error('Document the guardian agreement before recording permission.');
  return { age_category, guardian_name, guardian_email, guardian_verified, agreement_documented, recording_permission_documented };
}
export function tutorReadiness(form: FormData, today = new Date().toISOString().slice(0, 10)) {
  const identity_checked = checked(form, 'identityChecked');
  const references_checked = checked(form, 'referencesChecked');
  const suitability_checked = checked(form, 'suitabilityChecked');
  const training_checked = checked(form, 'trainingChecked');
  const agreement_documented = checked(form, 'agreementDocumented');
  const review_due = field(form, 'reviewDue', 10) || null;
  if (review_due) {
    const date = new Date(`${review_due}T00:00:00Z`);
    if (!/^\d{4}-\d{2}-\d{2}$/.test(review_due) || !Number.isFinite(date.getTime()) || date.toISOString().slice(0, 10) !== review_due) throw new Error('Invalid review date.');
  }
  const checks_documented = checked(form, 'checksDocumented');
  if (checks_documented && (!identity_checked || !references_checked || !suitability_checked || !training_checked || !agreement_documented || !review_due || review_due <= today)) throw new Error('Complete all checks and set a future review date first.');
  return { identity_checked, references_checked, suitability_checked, training_checked, agreement_documented, review_due, checks_documented };
}
