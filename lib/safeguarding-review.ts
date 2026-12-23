// Informational assessment only. Never use this result as authorisation to teach or record.
export function safeguardingReview(kind: 'student' | 'tutor', fields: Record<string, unknown>, today = new Date().toISOString().slice(0, 10)): string[] {
  const missing: string[] = [];
  const present = (value: unknown) => typeof value === 'string' && value.trim().length > 0;
  if (kind === 'student') {
    if (fields.age_category === 'adult') return missing;
    if (fields.age_category !== 'under_18') return ['Learner age not verified'];
    if (!present(fields.guardian_name) || !present(fields.guardian_email)) missing.push('Guardian contact details');
    if (fields.guardian_verified !== true) missing.push('Guardian identity and responsibility verification');
    if (fields.agreement_documented !== true) missing.push('Documented guardian agreement');
    return missing;
  }
  const checks = [ ['identity_checked', 'Identity and qualifications'], ['references_checked', 'References'], ['suitability_checked', 'Role-appropriate background checks'], ['training_checked', 'Safeguarding training'], ['agreement_documented', 'Tutor agreement and code of conduct'], ['checks_documented', 'All checks attested'] ];
  for (const [key, label] of checks) if (fields[key] !== true) missing.push(label);
  const due = fields.review_due;
  const parsed = typeof due === 'string' ? new Date(`${due}T00:00:00Z`) : null;
  if (typeof due !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(due) || !parsed || !Number.isFinite(parsed.getTime()) || parsed.toISOString().slice(0, 10) !== due || due <= today) missing.push('Current safeguarding review date');
  return missing;
}
