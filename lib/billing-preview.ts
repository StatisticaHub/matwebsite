import { reconcileStudentReceipt, type FinanceLine } from "./session-finance";

const currencies = new Set(["GBP", "USD", "CAD", "EUR", "INR"]);
const monthFormat = new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/London", year: "numeric", month: "2-digit" });
export const UNDATED_BILLING = "undated";
export function billingMonth(value: unknown): string {
  if (typeof value !== "string" || !/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d{1,6})?(?:Z|[+-]\d{2}:\d{2})$/.test(value)) return UNDATED_BILLING;
  if (Number(value.slice(11,13)) > 23 || Number(value.slice(14,16)) > 59 || Number(value.slice(17,19)) > 59) return UNDATED_BILLING;
  const day = new Date(value.slice(0, 10) + "T00:00:00Z");
  if (!Number.isFinite(day.getTime()) || day.toISOString().slice(0, 10) !== value.slice(0, 10) || !Number.isFinite(Date.parse(value))) return UNDATED_BILLING;
  const parts = monthFormat.formatToParts(new Date(value));
  return `${parts.find(p => p.type === "year")!.value.padStart(4,"0")}-${parts.find(p => p.type === "month")!.value}`;
}
export function billingPeriod(value: unknown, months: string[]): string | null {
  if (value === undefined) return months[0] ?? null;
  return typeof value === "string" && months.includes(value) ? value : null;
}
type Entry = { id: string; topic: string; completedAt: string | null; currency: string | null; kind: ReturnType<typeof reconcileStudentReceipt>["kind"]; fee: number | null; received: number | null; due: number | null; excess: number | null };
type Group = { currency: string | null; lines: Entry[]; fee: number; received: number; due: number; excess: number; review: number; waived: number };
export function billingPreview(rows: readonly FinanceLine[]) {
  const periods = new Map<string, Map<string, Group>>(), ids = new Set<string>();
  for (const row of rows) {
    if (!row || typeof row.id !== "string" || !row.id || ids.has(row.id)) throw new Error("Duplicate or invalid billing session.");
    ids.add(row.id);
    const period = billingMonth(row.completed_at), currency = typeof row.currency === "string" && currencies.has(row.currency) ? row.currency : null;
    const groups = periods.get(period) ?? new Map<string, Group>(); periods.set(period, groups);
    const key = currency ?? "unknown", group = groups.get(key) ?? {currency, lines: [], fee: 0, received: 0, due: 0, excess: 0, review: 0, waived: 0}; groups.set(key, group);
    const result = reconcileStudentReceipt(row);
    const kind = result.kind;
    // Waivers are zero charge; contradictory records are excluded in full rather than counted as zero.
    const minor = (v: number | null) => v === null ? null : Math.round(v * 100);
    const line: Entry = {id: row.id, topic: row.topic || "Tutoring session", completedAt: period === UNDATED_BILLING ? null : row.completed_at, currency, kind,
      fee: kind === "waived" ? 0 : kind === "review" ? null : minor(result.expected),
      received: kind === "waived" || kind === "unpaid" ? 0 : kind === "review" ? null : minor(result.received),
      due: kind === "review" ? null : minor(result.balance), excess: kind === "review" ? null : minor(result.excess ?? 0)};
    group.lines.push(line);
    if (kind === "review") group.review++;
    if (kind === "waived") group.waived++;
    group.fee += line.fee ?? 0; group.received += line.received ?? 0; group.due += line.due ?? 0; group.excess += line.excess ?? 0;
    if (![group.fee, group.received, group.due, group.excess].every(Number.isSafeInteger)) throw new Error("Billing amount exceeds safe precision.");
  }
  return [...periods].sort(([a], [b]) => a === UNDATED_BILLING ? 1 : b === UNDATED_BILLING ? -1 : b.localeCompare(a)).map(([period, groups]) => ({period, groups: [...groups.values()].sort((a,b) => (a.currency ?? "ZZZ").localeCompare(b.currency ?? "ZZZ")).map(g => ({...g, lines: g.lines.sort((a,b) => (a.completedAt ?? "").localeCompare(b.completedAt ?? "") || a.id.localeCompare(b.id))}))}));
}
