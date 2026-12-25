/** Admin-only academic response guards. No database writes or schema changes. */
export type AcademicResult<T> = { data: T[] | null; count: number | null; error: unknown };
export function academicCount(result: { count: number | null; error: unknown }): number {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0) throw new Error("Academic count unavailable. Refresh before continuing.");
  return result.count;
}
export function academicRows<T extends { id: string }>(result: AcademicResult<T>, offset = 0, limit?: number): T[] {
  const count = academicCount(result);
  const expected = limit === undefined ? count : Math.min(limit, Math.max(0, count - offset));
  const rows = result.data;
  if (!Array.isArray(rows) || rows.length !== expected || rows.some(row => !row || typeof row.id !== "string" || !row.id) || new Set(rows.map(row => row.id)).size !== rows.length) throw new Error("Academic records incomplete. Refresh before continuing.");
  return rows;
}
export async function academicCollection<T extends { id: string }>(fetchPage: (from: number, to: number) => PromiseLike<AcademicResult<T>>): Promise<T[]> {
  const size = 200, maximum = 20000;
  const first = await fetchPage(0, size - 1);
  const count = academicCount(first);
  if (count > maximum) throw new Error("Academic collection exceeds the supported review size.");
  const rows = academicRows(first, 0, size);
  const ids = new Set(rows.map(row => row.id));
  for (let start = size; start < count; start += 4 * size) {
    const offsets = Array.from({ length: Math.min(4, Math.ceil((count - start) / size)) }, (_, i) => start + i * size);
    const pages = await Promise.all(offsets.map(from => fetchPage(from, from + size - 1)));
    for (const [i, page] of pages.entries()) {
      if (academicCount(page) !== count) throw new Error("Academic collection changed during loading. Refresh before continuing.");
      for (const row of academicRows(page, offsets[i], size)) {
        if (ids.has(row.id)) throw new Error("Duplicate academic record during loading.");
        ids.add(row.id); rows.push(row);
      }
    }
  }
  return rows;
}
export function adminReportMatches(report: { engagement_id: string; student_id: string }, engagement: { id: string; student_id: string }): boolean {
  // Historical reports may legitimately belong to a previous tutor.
  return Boolean(engagement.id && engagement.student_id && report.engagement_id === engagement.id && report.student_id === engagement.student_id);
}
export function adminMastery(value: string): number | null {
  if (!value.trim()) return null;
  const n = Number(value);
  if (!Number.isFinite(n) || n < 0 || n > 100) throw new Error("Mastery must be between 0 and 100.");
  return Math.round(n);
}
