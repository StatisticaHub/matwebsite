/** Server-side admin operations presentation guards. No mutations. */
export function operationCount(result: {count: number | null; error: unknown}): number {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0) throw new Error("Operational count unavailable. Refresh before continuing.");
  return result.count;
}
export function operationRows<T extends {id: string}>(result: {count: number | null; error: unknown; data: T[] | null}, offset = 0, limit?: number): T[] {
  const count = operationCount(result);
  const expected = limit === undefined ? count : Math.min(limit, Math.max(0, count - offset));
  const rows = result.data;
  if (!Array.isArray(rows) || rows.length !== expected || rows.some(r => !r || typeof r.id !== "string" || !r.id) || new Set(rows.map(r => r.id)).size !== rows.length) throw new Error("Operational records incomplete. Refresh before continuing.");
  return rows;
}
export async function operationCollection<T extends {id: string}>(fetchPage: (from: number, to: number) => PromiseLike<{count: number | null; error: unknown; data: T[] | null}>): Promise<T[]> {
  const size = 200, maximum = 20000;
  const first = await fetchPage(0, size - 1), count = operationCount(first);
  if (count > maximum) throw new Error("Operational collection exceeds the supported review size.");
  const rows = [...operationRows(first, 0, size)], seen = new Set(rows.map(r => r.id));
  for (let from = size; from < count; from += size) {
    const page = await fetchPage(from, from + size - 1);
    if (operationCount(page) !== count) throw new Error("Operational collection changed. Refresh before continuing.");
    for (const row of operationRows(page, from, size)) {
      if (seen.has(row.id)) throw new Error("Duplicate operational record.");
      seen.add(row.id); rows.push(row);
    }
  }
  return rows;
}
export async function operationRelated<T extends {id: string}>(ids: string[], fetchBatch: (ids: string[]) => PromiseLike<{count: number | null; error: unknown; data: T[] | null}>): Promise<T[]> {
  const unique = [...new Set(ids.filter(id => typeof id === "string" && id.length > 0))], result: T[] = [];
  for (let i = 0; i < unique.length; i += 50) {
    const batch = unique.slice(i, i + 50), allowed = new Set(batch);
    const rows = operationRows(await fetchBatch(batch));
    if (rows.some(r => !allowed.has(r.id))) throw new Error("Unexpected related operational record.");
    result.push(...rows);
  }
  return result;
}
export function operationPage(value: unknown, total: number, size = 50) {
  const pages = Math.max(1, Math.ceil(total / size));
  const requested = typeof value === "string" && /^\d{1,6}$/.test(value) ? Number(value) : 1;
  const page = Math.min(pages, Math.max(1, requested));
  return {page, pages, start: (page - 1) * size, end: page * size};
}
export function operationEngagement<T extends {id: string; student_id: string}>(request: {engagement_id?: string | null; student_id: string}, engagement: T | undefined): T | undefined {
  return request.engagement_id && engagement?.id === request.engagement_id && engagement.student_id === request.student_id ? engagement : undefined;
}
export function operationDateTime(value: unknown, empty = "Not recorded"): string {
  if (typeof value !== "string" || !value.trim()) return empty;
  const date = new Date(value);
  return Number.isFinite(date.getTime()) ? new Intl.DateTimeFormat("en-GB", {dateStyle:"medium", timeStyle:"short", timeZone:"Europe/London"}).format(date) : "Invalid date";
}
export function operationReviewDue(value: unknown, today: string): "unknown" | "due" | "current" {
  if (typeof value !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(value)) return "unknown";
  const date = new Date(value + "T00:00:00Z");
  if (!Number.isFinite(date.getTime()) || date.toISOString().slice(0,10) !== value) return "unknown";
  return value <= today ? "due" : "current";
}
export function confirmedReminderRun(form: {get(name: string): unknown}): boolean { return form.get("confirmRun") === "on"; }
