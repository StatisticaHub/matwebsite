/** Admin tutor review helpers; never infer readiness from missing data. */
export function exactTutorCount(result: { count: number | null; error: unknown }): number {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0) throw new Error("Tutor record counts could not be verified.");
  return result.count;
}
export function completeTutorRows<T extends { id: string }>(result: { count: number | null; error: unknown; data: T[] | null }, limit?: number): T[] {
  const count = exactTutorCount(result);
  const rows = result.data;
  if (!Array.isArray(rows) || rows.length !== (limit === undefined ? count : Math.min(limit, count)) || rows.some(row => !row || typeof row.id !== "string" || !row.id) || new Set(rows.map(row => row.id)).size !== rows.length) throw new Error("Tutor records are incomplete. Refresh before continuing.");
  return rows;
}
export function activationBlock(currentStatus: string, nextStatus: string, onboarding: unknown, verified: boolean, quick: boolean): "onboarding" | "verification" | null {
  if (nextStatus !== "active" || currentStatus === "active") return null;
  if (onboarding !== "approved" && (quick || onboarding !== "submitted")) return "onboarding";
  if (!verified) return "verification";
  return null;
}
export function tutorDate(value: string | null | undefined, includeTime = true): string {
  if (!value) return "—";
  const date = new Date(value);
  if (!Number.isFinite(date.getTime())) return "Invalid date";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", ...(includeTime ? { timeStyle: "short" as const } : {}), timeZone: "Europe/London" }).format(date);
}
export function tutorPageNumber(value: unknown): number {
  return typeof value === "string" && /^[1-9]\d{0,4}$/.test(value) ? Math.min(Number(value), 10000) : 1;
}
export function tutorPageHref(search: string, status: string, page: number): string {
  const p = new URLSearchParams(); if (search) p.set("q", search); if (status !== "all") p.set("status", status); if (page > 1) p.set("page", String(page));
  return `/admin/tutors${p.size ? `?${p.toString()}` : ""}`;
}
