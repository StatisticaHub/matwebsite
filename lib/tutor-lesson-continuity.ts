import { hasRecordingRelease } from "./recording-release";
import { safeZoomRecordingUrl } from "./private-recording-url";

export function mayReadLesson(tutorId: string, sessionTutorId: string | null | undefined, engagementTutorId: string | null | undefined): boolean {
  return !!tutorId && (sessionTutorId === tutorId || engagementTutorId === tutorId);
}
export function ownsRecordingSession(tutorId: string, sessionTutorId: string | null | undefined): boolean {
  return !!tutorId && sessionTutorId === tutorId;
}
export const tutorRecordingTypes = ["MP4", "M4A", "VTT", "TRANSCRIPT"] as const;
export type TutorRecordingAccess = {
  file_type: string | null;
  status: string | null;
  tutor_visible: boolean;
  release_tutor_id?: string | null;
  release_reviewed_by?: string | null;
  release_reviewed_at?: string | null;
  play_url?: string | null;
  download_url?: string | null;
};
export function recordingMayBeListed(row: TutorRecordingAccess, tutorId: string): boolean {
  return row.tutor_visible === true && row.status === "completed" &&
    tutorRecordingTypes.some(type => type === String(row.file_type || "").toUpperCase()) &&
    hasRecordingRelease(row, "tutor", tutorId) &&
    Boolean(safeZoomRecordingUrl(row.play_url) || safeZoomRecordingUrl(row.download_url));
}
export function completeLessonRows<T>(result: { data: T[] | null; count: number | null; error: unknown }): T[] | null {
  return !result.error && Array.isArray(result.data) && typeof result.count === "number" && Number.isSafeInteger(result.count) && result.count >= 0 && result.count === result.data.length ? result.data : null;
}
/** Due dates are calendar dates, not timezone-dependent instants. */
export function formatLessonDueDate(value: string | null): string | null {
  if (!value || !/^\d{4}-\d{2}-\d{2}$/.test(value)) return null;
  const date = new Date(value + "T00:00:00.000Z");
  if (!Number.isFinite(date.getTime()) || date.toISOString().slice(0,10) !== value) return null;
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", timeZone: "UTC" }).format(date);
}
export function recordingSizeText(value: number | null): string | null {
  if (typeof value !== "number" || !Number.isFinite(value) || value < 0) return null;
  if (value < 1024) return `${Math.round(value)} B`;
  if (value < 1024 * 1024) return `${Math.round(value / 1024)} KB`;
  return `${(value / (1024 * 1024)).toFixed(1)} MB`;
}
