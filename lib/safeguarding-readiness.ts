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
function field(form: FormData, name: string, max: number) {
  const value = form.get(name);
  if (value === null) return '';
  if (typeof value !== 'string' || value.trim().length > max) throw new Error('Invalid safeguarding field.');
  return value.trim();
}
function checked(form: FormData, name: string) {
  return form.get(name) === 'on';
}
export function studentReadiness(form: FormData) {
  const age_category = field(form, 'ageCategory', 20);
  if (!['unknown', 'adult', 'under_18'].includes(age_category)) throw new Error('Select a valid learner age category.');
  const minor = age_category === 'under_18';
  const guardian_name = minor ? field(form, 'guardianName', 200) || null : null;
  const guardian_email = minor ? field(form, 'guardianEmail', 254).toLowerCase() || null : null;
  const guardian_verified = minor && checked(form, 'guardianVerified');
  const agreement_documented = minor && checked(form, 'agreementDocumented');
  const recording_permission_documented = minor && checked(form, 'recordingPermissionDocumented');
  if (guardian_email && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(guardian_email)) throw new Error('Enter a valid guardian email.');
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
