export const courseAreas = [
  { key: "statistics", label: "Statistics", prefixes: ["STAT-"] },
  { key: "biostatistics", label: "Biostatistics", prefixes: ["MEDSTAT-", "BIOSTAT-"] },
  { key: "mathematics", label: "Mathematics", prefixes: ["MATH-"] },
  { key: "bioinformatics", label: "Bioinformatics", prefixes: ["BIOINF-"] },
  { key: "biotechnology", label: "Biotechnology", prefixes: ["BIOTECH-"] },
  { key: "computing", label: "Data Science", prefixes: ["DS-", "DATA-"] },
  { key: "other", label: "Other academic courses", prefixes: [] },
] as const;

export type PublicCourse = {
  id: string;
  slug: string;
  code: string;
  title: string;
  description: string | null;
  academic_level: "undergraduate" | "postgraduate";
};

export function courseArea(code: string) {
  return courseAreas.find((area) => area.prefixes.some((prefix) => code.toUpperCase().startsWith(prefix))) ?? courseAreas[courseAreas.length - 1];
}

export function courseLevel(level: PublicCourse["academic_level"]) {
  return level === "undergraduate" ? "Undergraduate" : "Postgraduate";
}

// MAT A02.4: public presentation only. Never use these aliases to assign
// courses, resolve enrolled lessons, or change learner records.
export const probabilityPublicSlug = "probability-random-variables";
export const probabilityV2Slug = "probability-random-variables-v2";
const probabilityV1Id = "dd076d8f-ea93-4738-9279-14c1083ba64b";
const probabilityV2Id = "da19dad0-0496-4ab5-8bf5-bb23397940d7";

export function isPublicProbabilityV2(course: PublicCourse): boolean {
  return course.id === probabilityV2Id && course.code === "STAT-UG-101-V2" && course.slug === probabilityV2Slug;
}

function isLegacyProbability(course: PublicCourse): boolean {
  return course.id === probabilityV1Id && course.code === "STAT-UG-101" && course.slug === probabilityPublicSlug;
}

export const probabilityPublicDescription = "Build a rigorous understanding of probability, random variables, distributions, expectation, joint distributions, transformations and limit theorems through mathematical reasoning, worked examples and computational practice.";

// The input must come from a published-only server query.
export function publicCatalogueCourses(courses: readonly PublicCourse[]): PublicCourse[] {
  if (!courses.some(isPublicProbabilityV2)) return [...courses];
  // Keep the canonical path unique even if unexpected catalogue data exists.
  // Fail closed on a conflicting record rather than hide an unrelated course.
  if (courses.some(c => c.slug === probabilityPublicSlug && !isLegacyProbability(c))) return [...courses];
  return courses.filter(c => !isLegacyProbability(c)).map(c => isPublicProbabilityV2(c)
    ? { ...c, slug: probabilityPublicSlug, description: probabilityPublicDescription }
    : c);
}

export function publicCourseLookupSlugs(slug: string): string[] {
  return slug === probabilityPublicSlug || slug === probabilityV2Slug
    ? [probabilityPublicSlug, probabilityV2Slug] : [slug];
}

export function selectPublicCourse<T extends PublicCourse>(slug: string, rows: readonly T[]): T | null {
  if (slug === probabilityPublicSlug) {
    const legacy = rows.find(c => c.slug === probabilityPublicSlug);
    if (legacy && !isLegacyProbability(legacy)) return legacy;
    const current = rows.find(isPublicProbabilityV2);
    if (current) return { ...current, description: probabilityPublicDescription };
  }
  const match = rows.find(c => c.slug === slug);
  return match && isPublicProbabilityV2(match) ? { ...match, description: probabilityPublicDescription } : match ?? null;
}

export function publicCourseCanonicalSlug(course: PublicCourse, rows: readonly PublicCourse[]): string {
  return isPublicProbabilityV2(course) && !rows.some(c => c.slug === probabilityPublicSlug && !isLegacyProbability(c))
    ? probabilityPublicSlug : course.slug;
}

// Display labels only; preserve database codes and enrolment identities.
export function publicCourseCode(course: PublicCourse): string {
  return course.id === probabilityV2Id && course.code === "STAT-UG-101-V2" &&
    (course.slug === probabilityV2Slug || course.slug === probabilityPublicSlug)
    ? "STAT-UG-101" : course.code;
}

export type PublicCourseCard = PublicCourse & {
  moduleCount: number | null;
  lessonCount: number | null;
};
