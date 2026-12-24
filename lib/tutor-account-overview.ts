import { isValidTimeZone, normalizeTimeZone } from "./time-zone";

export function accountText(value: unknown): string {
  return typeof value === "string" && value.trim() ? value.trim() : "Not recorded";
}
export function accountList(value: unknown): string[] {
  if (!Array.isArray(value)) return [];
  return [...new Set(value.filter((item): item is string => typeof item === "string")
    .map(item => item.trim()).filter(Boolean))];
}
export function accountCapacity(value: unknown, unit: string): string {
  return typeof value === "number" && Number.isFinite(value) && value >= 0
    ? `${value} ${unit}` : "Not recorded";
}
export function accountTimezone(value: unknown) {
  return { zone: normalizeTimeZone(value), fallback: !isValidTimeZone(value) };
}
export function accountReviewStatus(value: unknown): string {
  switch (value) {
    case "approved": return "Approved";
    case "submitted": return "Submitted for review";
    case "changes_requested": return "Changes requested";
    case "draft": return "Draft";
    case "not_started": return "Not started";
    default: return "Not recorded";
  }
}
