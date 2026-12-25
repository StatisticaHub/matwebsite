import { expectedSessionEndMs } from "./session-timing";

export type StudentScheduleRow = {
  id: string;
  engagement_id: string;
  status: string;
  scheduled_for: string | null;
  duration_minutes: number;
  topic: string;
};

// The scheduled window is not proof that a lesson actually started.
export function scheduledWindow(row: StudentScheduleRow, now: number): "upcoming" | "current" | null {
  if (row.status !== "planned" || !row.scheduled_for || !Number.isFinite(now)) return null;
  const start = Date.parse(row.scheduled_for);
  if (!Number.isFinite(start)) return null;
  if (start > now) return "upcoming";
  return expectedSessionEndMs(row.scheduled_for, row.duration_minutes) > now ? "current" : null;
}

export function selectStudentSchedule<T extends StudentScheduleRow>(rows: readonly T[], allowedIds: readonly string[], now: number): T[] {
  const allowed = new Set(allowedIds);
  return rows.filter(row => allowed.has(row.engagement_id) && scheduledWindow(row, now) !== null)
    .sort((a,b) => Date.parse(a.scheduled_for!) - Date.parse(b.scheduled_for!) || a.id.localeCompare(b.id));
}
