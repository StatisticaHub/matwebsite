import { needsLessonRecord, type ScheduledLesson } from "./tutor-workflow";

/** Pure session presentation; no changes to persisted status. */
export function sessionRows<T>(result: { data: T[] | null; count: number | null; error: unknown }, cap?: number): T[] {
  if (result.error || !Array.isArray(result.data) || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0 || result.data.length !== (cap === undefined ? result.count : Math.min(result.count, cap))) {
    throw new Error("Unable to verify complete scheduling records. Please reload or contact support.");
  }
  return result.data;
}
export function sessionGroups<T extends ScheduledLesson & { completed_at?: string | null }>(rows: T[], nowMs: number, todayKey: string, dayKey: (value: string) => string) {
  const today: T[] = [], upcoming: T[] = [], needsCloseout: T[] = [], unscheduled: T[] = [], history: T[] = [];
  const timestamp = (value: string | null | undefined) => { const n = Date.parse(value || ""); return Number.isFinite(n) ? n : 0; };
  for (const row of rows) {
    if (row.status !== "planned") history.push(row);
    else if (needsLessonRecord(row, nowMs)) needsCloseout.push(row);
    else if (!row.scheduled_for || !Number.isFinite(Date.parse(row.scheduled_for))) unscheduled.push(row);
    else if (dayKey(row.scheduled_for) === todayKey || Date.parse(row.scheduled_for) < nowMs) today.push(row);
    else upcoming.push(row);
  }
  const asc = (a: T,b: T) => timestamp(a.scheduled_for)-timestamp(b.scheduled_for);
  today.sort(asc); upcoming.sort(asc); needsCloseout.sort((a,b)=>asc(b,a));
  history.sort((a,b)=>timestamp(b.completed_at || b.scheduled_for)-timestamp(a.completed_at || a.scheduled_for));
  return { today, upcoming, needsCloseout, unscheduled, history };
}
export function mayEditSession(tutorId: string, assignedTutorId: string | null): boolean {
  return !!tutorId && assignedTutorId === tutorId;
}
