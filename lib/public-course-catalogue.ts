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
