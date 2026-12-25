export function canSubmitAssignment(status: string): boolean {
  return status === "assigned" || status === "submitted" || status === "reviewed";
}
export function assignmentSummary(items: readonly { status: string }[]) {
  return { assigned: items.filter(x => x.status === "assigned").length,
    submitted: items.filter(x => x.status === "submitted").length,
    reviewed: items.filter(x => x.status === "reviewed").length,
    closed: items.filter(x => x.status === "completed" || x.status === "skipped").length };
}
export function assignmentDeadline(status: string, due: string | null, today: string): string | null {
  if (status !== "assigned" || !due || !/^\d{4}-\d{2}-\d{2}$/.test(due) || !/^\d{4}-\d{2}-\d{2}$/.test(today)) return null;
  const valid = (value: string) => { const date = new Date(value + "T00:00:00Z"); return Number.isFinite(date.getTime()) && date.toISOString().slice(0,10) === value; };
  if (!valid(due) || !valid(today)) return null;
  return due < today ? "Overdue" : due === today ? "Due today" : null;
}
