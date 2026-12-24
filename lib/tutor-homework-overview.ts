/** Pure helpers for tutor assignment and library views. */
export function completeHomeworkRows<T>(result: { data: T[] | null; count: number | null; error: unknown }): T[] {
  if (result.error || !Array.isArray(result.data) || !Number.isSafeInteger(result.count) || result.count !== result.data.length) {
    throw new Error("Homework or material records could not be loaded completely. Try again or contact support.");
  }
  return result.data;
}
export function homeworkBatches(ids: string[]): string[][] {
  const unique = [...new Set(ids.filter(Boolean))];
  const batches: string[][] = [];
  for (let i = 0; i < unique.length; i += 50) batches.push(unique.slice(i, i + 50));
  return batches;
}
export function safeHomeworkUrl(value: string | null | undefined): string | null {
  if (!value) return null;
  try {
    const url = new URL(value);
    return (url.protocol === "https:" || url.protocol === "http:") && !url.username && !url.password ? url.toString() : null;
  } catch { return null; }
}
export function validHomeworkDate(value: string | null | undefined): boolean {
  if (!value || !/^\d{4}-\d{2}-\d{2}$/.test(value)) return false;
  const date = new Date(value + "T00:00:00.000Z");
  return Number.isFinite(date.getTime()) && date.toISOString().slice(0, 10) === value;
}
export function homeworkDueLabel(value: string | null): string {
  if (!value) return "No due date";
  if (!validHomeworkDate(value)) return "Date needs checking";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", timeZone: "UTC" }).format(new Date(value + "T00:00:00.000Z"));
}
export function latestOwnedSubmissions<T extends { homework_id: string; student_id: string; submitted_at: string; id: string }>(rows: T[], owners: ReadonlyMap<string, string>): Map<string, T> {
  const matches = new Map<string, T>();
  for (const row of rows) {
    if (!row.student_id || owners.get(row.homework_id) !== row.student_id) continue;
    const time = Date.parse(row.submitted_at);
    if (!Number.isFinite(time)) continue;
    const previous = matches.get(row.homework_id);
    if (!previous || time > Date.parse(previous.submitted_at) || (time === Date.parse(previous.submitted_at) && row.id.localeCompare(previous.id) > 0)) matches.set(row.homework_id, row);
  }
  return matches;
}
