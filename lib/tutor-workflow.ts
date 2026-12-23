/** Pure presentation rules. A scheduled start is not proof of completion. */
export type ScheduledLesson = {
  status: string;
  scheduled_for: string | null;
  duration_minutes: number | null;
  zoom_ended_at?: string | null;
};

export function needsLessonRecord(lesson: ScheduledLesson, nowMs: number): boolean {
  if (lesson.status !== "planned") return false;
  if (lesson.zoom_ended_at && Number.isFinite(Date.parse(lesson.zoom_ended_at)) && Date.parse(lesson.zoom_ended_at) <= nowMs) return true;
  if (!lesson.scheduled_for || !lesson.duration_minutes || lesson.duration_minutes <= 0 || !Number.isFinite(lesson.duration_minutes)) return false;
  const start = Date.parse(lesson.scheduled_for);
  return Number.isFinite(start) && start + lesson.duration_minutes * 60_000 <= nowMs;
}

/** A submitted or reviewed assignment is no longer late for student submission. */
export function isAssignmentOverdue(dueDate: string | null, status: string, todayKey: string): boolean {
  return status === "assigned" && !!dueDate && /^\d{4}-\d{2}-\d{2}$/.test(dueDate) && dueDate < todayKey;
}
