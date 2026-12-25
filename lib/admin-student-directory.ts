/** Admin-only directory helpers; never interpret unknown counts as zero. */
export const PAGE_SIZE = 50;
export const MAX_PAGE = 10000;
export type StudentStatusFilter = "all" | "active" | "prospect" | "inactive";
export function parseDirectory(q: unknown, status: unknown, page: unknown) {
  const search = typeof q === "string" ? q.trim() : "";
  const valid = (q === undefined || typeof q === "string") && search.length <= 120 && !/[%_*"\\\x00-\x1f\x7f]/u.test(search);
  const state: StudentStatusFilter = status === "active" || status === "prospect" || status === "inactive" ? status : "all";
  const number = typeof page === "string" && /^[1-9]\d{0,4}$/.test(page) ? Number(page) : 1;
  return { search, valid, status: state, page: Math.min(number, MAX_PAGE) };
}
export function studentSearchFilter(search: string) {
  if (!parseDirectory(search, undefined, undefined).valid || !search.trim()) throw new Error("Invalid student search");
  return ["name", "email", "institution", "programme"].map(field => `${field}.ilike."%${search.trim()}%"`).join(",");
}
export function exactHistoryCount(result: { count: number | null; error: unknown }): number {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0) throw new Error("Student record counts could not be verified. No changes made.");
  return result.count;
}
export function completeRows<T extends { id: string }>(result: { count: number | null; error: unknown; data: T[] | null }, offset = 0, limit?: number): T[] {
  const count = exactHistoryCount(result);
  const expected = limit === undefined ? count : Math.min(limit, Math.max(0, count - offset));
  const rows = result.data;
  if (!Array.isArray(rows) || rows.length !== expected || rows.some(row => !row || typeof row.id !== "string" || !row.id) || new Set(rows.map(row => row.id)).size !== rows.length) throw new Error("Student records are incomplete. Refresh before continuing.");
  return rows;
}
export function chunks<T>(items: T[], size = 50): T[][] {
  if (!Number.isSafeInteger(size) || size < 1) throw new Error("Invalid batch size");
  const result: T[][] = [];
  for (let i = 0; i < items.length; i += size) result.push(items.slice(i, i + size));
  return result;
}
export function directoryHref(search: string, status: StudentStatusFilter, page: number) {
  const params = new URLSearchParams();
  if (search) params.set("q", search);
  if (status !== "all") params.set("status", status);
  if (page > 1) params.set("page", String(page));
  const query = params.toString();
  return `/admin/students${query ? `?${query}` : ""}`;
}
