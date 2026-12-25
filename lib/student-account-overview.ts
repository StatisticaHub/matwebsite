export const accountCategories = ["general", "lesson", "homework", "resource", "technical"] as const;
export function supportLabel(value: string): string {
  switch (value) {
    case "general": return "General support";
    case "lesson": return "Lesson / topic";
    case "homework": return "Homework";
    case "resource": return "Learning resource";
    case "technical": return "Technical issue";
    case "session_request": return "Session request";
    default: return "Support request";
  }
}
export function requestStatus(value: string): string {
  switch (value) {
    case "new": return "Received";
    case "in_progress": return "In progress";
    case "resolved": return "Resolved";
    default: return "Status unavailable";
  }
}
export function accountSupportMessage(category: string, message: string): string {
  return category === "session_request" ? "Scheduling request submitted through your Sessions workspace." : message;
}
export function accountView(value: string | null): "help" | null {
  return value === "help" ? "help" : null;
}
export function validSupportBody(value: unknown): value is { engagementId?: string | null; category?: string; message: string; accountWide?: boolean } {
  if (!value || typeof value !== "object" || Array.isArray(value)) return false;
  const body = value as Record<string, unknown>;
  return typeof body.message === "string" && body.message.trim().length > 0 && body.message.length <= 3000 &&
    (body.category === undefined || typeof body.category === "string") &&
    (body.engagementId === undefined || body.engagementId === null || typeof body.engagementId === "string") &&
    (body.accountWide === undefined || typeof body.accountWide === "boolean") &&
    !(body.accountWide === true && Boolean(body.engagementId));
}
export function validTimeZoneBody(value: unknown): value is { timeZone: string } {
  return !!value && typeof value === "object" && !Array.isArray(value) && typeof (value as Record<string,unknown>).timeZone === "string";
}
