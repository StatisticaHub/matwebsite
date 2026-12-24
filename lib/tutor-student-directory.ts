/** Pure directory helpers; no database access. */
export function completeRows<T>(result: { data: T[] | null; count: number | null; error: unknown }): T[] {
  if (result.error || !Array.isArray(result.data) || !Number.isSafeInteger(result.count) || result.count !== result.data.length) {
    throw new Error("Unable to verify complete student records. Please reload or contact support.");
  }
  return result.data;
}
export function directoryFilter(value: unknown): "all" | "active" | "other" {
  return value === "active" || value === "other" ? value : "all";
}
export function directorySearch(value: unknown): string {
  return typeof value === "string" ? value.trim().slice(0, 120) : "";
}
export function matchesCourse(query: string, filter: ReturnType<typeof directoryFilter>, name: string, course: { status: string; subject: string; title: string; module: string | null }): boolean {
  if (filter === "active" && course.status !== "active") return false;
  if (filter === "other" && course.status === "active") return false;
  const haystack = [name, course.subject, course.title, course.module].filter(Boolean).join(" ").toLowerCase();
  return query.toLowerCase().split(/\s+/).every(term => haystack.includes(term));
}
export function uniqueIds(rows: readonly { id: string }[]): void {
  if (rows.some(row => typeof row.id !== "string" || !row.id.trim()) || new Set(rows.map(row => row.id)).size !== rows.length) throw new Error("Inconsistent student records.");
}
