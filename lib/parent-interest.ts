// This is a pre-admission register, deliberately independent of tutoring leads.
export const parentCountries = ['United Kingdom', 'United States', 'Canada', 'Australia', 'India', 'UAE', 'Singapore', 'Ireland', 'New Zealand', 'Other'] as const;
export const parentSubjects = ['Mathematics', 'Statistics', 'Data Science', 'Biostatistics', 'Bioinformatics', 'Biotechnology', 'Biology / life science foundations'] as const;
export const parentLevels = ['Secondary school', 'GCSE / IGCSE', 'A-level / IB', 'AP / high school', 'Other'] as const;
export const parentAgeBands = ['Under 13', '13–15', '16–17'] as const;
export function parseParentInterest(raw: Record<string, unknown>) {
  const email = typeof raw.email === 'string' && raw.email.length <= 254 && !/[\x00-\x1f\x7f]/.test(raw.email) ? raw.email.trim().toLowerCase() : '';
  const country = parentCountries.find(v => v === raw.country);
  if (raw.adultGuardian !== 'yes' || raw.contactPermission !== 'yes') return null;
  if (email.length > 254 || !/^[^\s@<>]+@[^\s@<>]+\.[^\s@<>]+$/.test(email)) return null;
  if (!country) return null;
  const subject = parentSubjects.find(v => v === raw.subject);
  const level = parentLevels.find(v => v === raw.level);
  const age_band = parentAgeBands.find(v => v === raw.ageBand);
  if (!subject || !level || !age_band) return null;
  // Whitelist persisted fields. No child names, contact information, free text, or attribution.
  return { guardian_email: email, country, subject, level, age_band };
}
