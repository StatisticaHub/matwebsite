import { dateKeyInTimeZone } from "./time-zone";

export function sessionCount(result: { count: number | null; error: unknown }): number {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0) throw new Error("Session counts unavailable. Refresh before continuing.");
  return result.count;
}
export function sessionRows<T extends { id: string }>(result: { count: number | null; error: unknown; data: T[] | null }, limit?: number): T[] {
  const count = sessionCount(result), rows = result.data;
  if (!Array.isArray(rows) || rows.length !== (limit === undefined ? count : Math.min(count, limit)) || rows.some(r => !r || typeof r.id !== "string" || !r.id) || new Set(rows.map(r => r.id)).size !== rows.length) throw new Error("Session records incomplete. Refresh before continuing.");
  return rows;
}
export function sessionTime(value: string | null | undefined): number | null {
  if (!value) return null;
  const time = Date.parse(value); return Number.isFinite(time) ? time : null;
}
export function plannedSessionBucket(row: { status: string; scheduled_for: string | null; zoom_ended_at: string | null; duration_minutes: number }, now: number, zone: string): "review" | "today" | "upcoming" | "history" {
  if (row.status !== "planned") return "history";
  const time = sessionTime(row.scheduled_for);
  if (row.zoom_ended_at || time === null || !Number.isFinite(row.duration_minutes) || row.duration_minutes <= 0 || row.duration_minutes > 480) return "review";
  if (time + row.duration_minutes * 60000 <= now) return "review";
  return time <= now || dateKeyInTimeZone(new Date(time), zone) === dateKeyInTimeZone(new Date(now), zone) ? "today" : "upcoming";
}
export function requestMatchesSession(request: {student_id: string; engagement_id: string | null}, session: {status: string; engagement_id: string; tutoring_engagements: {student_id: string} | null} | undefined): boolean {
  return Boolean(session && session.status === "planned" && request.engagement_id && session.engagement_id === request.engagement_id && session.tutoring_engagements?.student_id === request.student_id);
}
export function requestMatchesEngagement(request: {student_id: string; engagement_id: string | null}, engagement: {id: string; student_id: string} | undefined): boolean {
  return Boolean(engagement && request.engagement_id === engagement.id && request.student_id === engagement.student_id);
}
export function safeMeetingHref(value: unknown): string | null {
  if (typeof value !== "string" || !value.trim()) return null;
  try { const url = new URL(value); return url.protocol === "https:" && !url.username && !url.password ? url.href : null; } catch { return null; }
}
export function recordedRelease(recording: {status: string | null; file_type: string | null; release_reviewed_at: string | null; student_visible: boolean | null; tutor_visible: boolean | null; release_student_id: string | null; release_tutor_id: string | null}, studentId: string | null | undefined, tutorId: string | null | undefined) {
  const ready = recording.status === "completed" && ["MP4", "M4A", "VTT", "TRANSCRIPT"].includes(String(recording.file_type || "").toUpperCase()) && sessionTime(recording.release_reviewed_at) !== null;
  const student = Boolean(ready && studentId && recording.student_visible === true && recording.release_student_id === studentId);
  const tutor = Boolean(ready && tutorId && recording.tutor_visible === true && recording.release_tutor_id === tutorId);
  const discrepancy = Boolean((recording.student_visible || recording.release_student_id) && !student || (recording.tutor_visible || recording.release_tutor_id) && !tutor);
  return {student, tutor, discrepancy};
}
