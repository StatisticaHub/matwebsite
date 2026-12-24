/** Pure dashboard helpers. No database access. */
export function verifiedCount(count: number | null | undefined, length: number | undefined, limit?: number): number {
  if (typeof count !== "number" || !Number.isSafeInteger(count) || count < 0 ||
      typeof length !== "number" || length !== (limit === undefined ? count : Math.min(count, limit))) {
    throw new Error("Incomplete dashboard results. Please reload or contact support.");
  }
  return count;
}
export function uniqueStudentCount(rows: readonly { student_id: string }[]): number {
  if (rows.some(row => typeof row.student_id !== "string" || !row.student_id.trim())) {
    throw new Error("Incomplete student records.");
  }
  return new Set(rows.map(row => row.student_id)).size;
}
export function sessionDayLabel(value: string | null, today: string, zone: string,
  dateKey: (value: string, zone: string) => string): "Today" | "Later" | "Unscheduled" {
  if (!value || !Number.isFinite(Date.parse(value))) return "Unscheduled";
  return dateKey(value, zone) === today ? "Today" : "Later";
}
