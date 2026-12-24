import { FINANCE_PAGE_SIZE, reconcileTutorPayout, validMoney, type FinanceLine } from "./session-finance";

/** Validate the completed, tutor-owned slice before rendering financial data. */
export function validEarningsPage(rows: unknown, count: unknown, page: number, tutorId: string, status: string): boolean {
  if (!Array.isArray(rows) || typeof count !== "number" || !Number.isSafeInteger(count) || count < 0 || !Number.isSafeInteger(page) || page < 1 || !tutorId) return false;
  const expected = Math.min(FINANCE_PAGE_SIZE, Math.max(0, count - (page - 1) * FINANCE_PAGE_SIZE));
  const ids = new Set<string>();
  if (rows.length !== expected) return false;
  for (const row of rows) {
    if (!row || typeof row.id !== "string" || !row.id || ids.has(row.id) || row.tutor_id !== tutorId || row.status !== "completed" || (status !== "all" && row.tutor_payout_status !== status)) return false;
    ids.add(row.id);
  }
  return true;
}
export function earningsEntry(row: FinanceLine) {
  const result = reconcileTutorPayout(row);
  const labels = {waived:"Not applicable",unpaid:"Awaiting payout",settled:"Recorded in full",partial:"Partially paid",excess:"Excess recorded",review:"Needs review"} as const;
  return {...result, label: labels[result.kind], recorded: row.tutor_payout_status === "paid" && result.currency !== null ? result.received : null};
}
export function tutorEarningsOverview(rows: FinanceLine[]) {
  const totals = new Map<string, {recorded: number | null; remaining: number | null; excess: number | null}>();
  let review=0, partial=0, excess=0, notApplicable=0, missingDuration=0, minutes=0;
  const add = (a: number | null, b: number | null) => b === null ? a : (Math.round((a ?? 0) * 100) + Math.round(b * 100)) / 100;
  for (const row of rows) {
    const duration=validMoney(row.duration_minutes);
    if (duration === null || !Number.isInteger(duration) || duration <= 0 || duration > 480) missingDuration++;
    else minutes += duration;
    const e=earningsEntry(row);
    if (e.kind === "waived") {notApplicable++; continue;}
    if (e.kind === "review") review++;
    if (e.kind === "partial") partial++;
    if (e.kind === "excess") excess++;
    if (!e.currency) continue;
    const t=totals.get(e.currency) ?? {recorded:null,remaining:null,excess:null};
    // A valid recorded amount can still be known while its expected value is unknown.
    t.recorded=add(t.recorded,e.recorded);
    t.remaining=add(t.remaining,e.balance);
    t.excess=add(t.excess,e.excess);
    if (t.recorded !== null || t.remaining !== null || t.excess !== null) totals.set(e.currency,t);
  }
  return {currencies:[...totals.entries()].sort(([a],[b])=>a.localeCompare(b)),review,partial,excess,notApplicable,missingDuration,minutes};
}
