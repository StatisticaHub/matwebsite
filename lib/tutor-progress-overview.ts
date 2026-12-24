/** Shared, pure guards for progress-report inputs and complete query responses. */
export function validProgressDate(value: string): boolean {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(value) || value.startsWith("0000")) return false;
  const date = new Date(value + "T00:00:00Z");
  return Number.isFinite(date.getTime()) && date.toISOString().slice(0, 10) === value;
}
export function validProgressPeriod(start: string, end: string): boolean {
  return validProgressDate(start) && validProgressDate(end) && start <= end;
}
export function completeProgressRows<T>(result: { data: T[] | null; count: number | null; error: unknown }): T[] {
  if (result.error || !Array.isArray(result.data) || !Number.isSafeInteger(result.count) || result.count !== result.data.length) {
    throw new Error("Progress records could not be loaded completely. Try again or contact support.");
  }
  return result.data;
}
export function progressMonth(today: string): { start: string; end: string } {
  if (!validProgressDate(today)) throw new Error("Invalid local date.");
  const [year, month] = today.split("-").map(Number);
  const last = new Date(today + "T00:00:00Z");
  last.setUTCDate(1); last.setUTCMonth(month); last.setUTCDate(0);
  return { start: `${String(year).padStart(4,"0")}-${String(month).padStart(2,"0")}-01`, end: last.toISOString().slice(0,10) };
}
export function reportMatchesEngagement(report: { student_id: string; engagement_id: string; tutor_id: string | null }, engagement: { id: string; student_id: string; tutor_id: string }, tutorId: string): boolean {
  return Boolean(tutorId && engagement.id && engagement.student_id && engagement.tutor_id === tutorId && report.tutor_id === tutorId && report.engagement_id === engagement.id && report.student_id === engagement.student_id);
}
export function progressBatches<T>(items: readonly T[], size = 10): T[][] {
  if (!Number.isInteger(size) || size < 1) throw new Error("Invalid batch size.");
  const batches: T[][] = [];
  for (let i=0; i<items.length; i+=size) batches.push(items.slice(i,i+size));
  return batches;
}
