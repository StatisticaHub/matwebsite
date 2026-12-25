/** Read-only admin enquiry helpers. Unknown counts must not become zero. */
export const ENQUIRY_PAGE_SIZE = 50;
export function enquiryPage(value: unknown): number {
  return typeof value === "string" && /^[1-9]\d{0,4}$/.test(value) ? Math.min(Number(value), 10000) : 1;
}
export function enquirySearch(value: unknown): { text: string; valid: boolean } {
  const text = typeof value === "string" ? value.trim() : "";
  return { text, valid: (value === undefined || typeof value === "string") && text.length <= 120 && !/[%_*"\\\x00-\x1f\x7f]/u.test(text) };
}
export function enquiryFilter(text: string): string {
  if (!enquirySearch(text).valid || !text.trim()) throw new Error("Invalid enquiry search");
  return ["name", "email", "subject", "reference"].map(field => `${field}.ilike."%${text.trim()}%"`).join(",");
}
export function enquiryHref(text: string, status: string | null, page: number): string {
  const params = new URLSearchParams(); if (text) params.set("q", text); if (status) params.set("status", status); if (page > 1) params.set("page", String(page));
  return `/admin/leads${params.size ? `?${params.toString()}` : ""}`;
}
export function enquiryCount(result: { count: number | null; error: unknown }): number {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0) throw new Error("Enquiry counts unavailable. Refresh before continuing.");
  return result.count;
}
export function enquiryRows<T extends { id: string }>(result: { count: number | null; error: unknown; data: T[] | null }, offset = 0, limit?: number): T[] {
  const count = enquiryCount(result);
  const expected = limit === undefined ? count : Math.min(limit, Math.max(0, count - offset));
  const rows = result.data;
  if (!Array.isArray(rows) || rows.length !== expected || rows.some(row => !row || typeof row.id !== "string" || !row.id) || new Set(rows.map(row => row.id)).size !== rows.length) throw new Error("Enquiry records incomplete. Refresh before continuing.");
  return rows;
}
export function enquiryTime(value: string | null | undefined): number | null {
  if (!value) return null;
  const time = Date.parse(value); return Number.isFinite(time) ? time : null;
}
export function enquiryDate(value: string | null | undefined): string {
  const time = enquiryTime(value); return time === null ? (value ? "Invalid date" : "Not scheduled") : new Intl.DateTimeFormat("en-GB", {dateStyle:"medium",timeStyle:"short",timeZone:"Europe/London"}).format(time);
}
export function ukDay(time: number): string {
  const parts = new Intl.DateTimeFormat("en-CA",{timeZone:"Europe/London",year:"numeric",month:"2-digit",day:"2-digit"}).formatToParts(time);
  const map = Object.fromEntries(parts.map(p=>[p.type,p.value])); return `${map.year}-${map.month}-${map.day}`;
}
export function followUpBucket(value: string | null | undefined, now: number): "none" | "invalid" | "today" | "overdue" | "upcoming" {
  if (!value) return "none"; const time = enquiryTime(value); if (time === null) return "invalid";
  return ukDay(time) === ukDay(now) ? "today" : time < now ? "overdue" : "upcoming";
}
export function trialBucket(status: string | null, value: string | null, now: number): "none" | "invalid" | "past" | "upcoming" {
  if (status !== "scheduled") return "none"; const time = enquiryTime(value); if (time === null) return "invalid";
  return time < now ? "past" : "upcoming";
}
export function matchingDuration(value: unknown): number {
  if (typeof value !== "number" || !Number.isFinite(value) || value <= 0) throw new Error("Matching workload has an invalid session duration.");
  return value / 60;
}
