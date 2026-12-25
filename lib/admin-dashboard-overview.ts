/** Read-only dashboard response validation. Unknown counts must never look like zero. */
export type CountResult = { count: number | null; error: unknown };
export function exactCount(result: CountResult): number | null {
  return result.error == null && typeof result.count === "number" && Number.isSafeInteger(result.count) && result.count >= 0 ? result.count : null;
}
export function preview<T extends { id: string }>(result: CountResult & { data: T[] | null }, limit: number): { count: number | null; rows: T[]; complete: boolean } {
  const count = exactCount(result);
  const rows = result.data;
  const complete = count !== null && Number.isSafeInteger(limit) && limit > 0 && Array.isArray(rows) && rows.length === Math.min(count, limit) && rows.every(row => row && typeof row.id === "string" && row.id.length > 0) && new Set(rows.map(row => row.id)).size === rows.length;
  return { count, rows: complete && rows ? rows : [], complete };
}
export function generalSupportCount(total: number | null, sessions: number | null): number | null {
  if (total === null || sessions === null || !Number.isSafeInteger(total) || !Number.isSafeInteger(sessions) || sessions < 0 || total < sessions) return null;
  return total - sessions;
}
export function displayCount(value: number | null): string {
  return value === null ? "Unavailable" : String(value);
}
export function rollingWeek(now: Date): { start: string; end: string } {
  return { start: now.toISOString(), end: new Date(now.getTime() + 7 * 24 * 60 * 60 * 1000).toISOString() };
}
