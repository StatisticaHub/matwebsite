/** Finance display helpers. Existing session records remain authoritative. */
export const FINANCE_PAGE_SIZE = 30;
export const paymentStates = ["unpaid", "paid", "waived", "untracked"] as const;
export const payoutStates = ["unpaid", "paid", "not_applicable", "untracked"] as const;
export type FinanceSearch = { page?: string; status?: string; side?: string };
export type FinanceLine = {
  id: string; topic: string; scheduled_for: string | null; completed_at: string | null;
  duration_minutes: number; currency: string | null;
  student_rate?: number | null; payment_status?: string | null; amount_paid?: number | null;
  tutor_rate?: number | null; tutor_payout_status?: string | null; tutor_payout_amount?: number | null;
  session_tutor?: { name: string | null } | { name: string | null }[] | null;
  tutoring_engagements?: { subject: string | null; students?: { name: string | null } | { name: string | null }[] | null } | { subject: string | null; students?: { name: string | null } | { name: string | null }[] | null }[] | null;
};
export function financePage(value: unknown) {
  const page = typeof value === "string" && /^\d+$/.test(value) ? Number(value) : 1;
  return Number.isSafeInteger(page) ? Math.min(Math.max(page, 1), 100000) : 1;
}
export function financeStatus(value: unknown, side: "student" | "tutor") {
  const states: readonly string[] = side === "student" ? paymentStates : payoutStates;
  return typeof value === "string" && states.includes(value) ? value : "all";
}
export function validMoney(value: unknown): number | null {
  if (typeof value !== "number" && typeof value !== "string") return null;
  if (typeof value === "string" && !value.trim()) return null;
  const n = Number(value);
  return Number.isFinite(n) && n >= 0 ? n : null;
}
export function currencyCode(value: unknown): string | null {
  return typeof value === "string" && /^[A-Z]{3}$/.test(value) ? value : null;
}
export function sessionValue(rate: unknown, minutes: unknown): number | null {
  const r = validMoney(rate), m = validMoney(minutes);
  if (r === null || m === null) return null;
  return validMoney(r * m / 60);
}
export function money(value: number | null, currency: string | null): string {
  if (value === null) return "Not recorded";
  if (!currencyCode(currency)) return `${value.toFixed(2)} (currency missing)`;
  try { return new Intl.NumberFormat("en-GB", { style: "currency", currency: currency! }).format(value); }
  catch { return `${currency} ${value.toFixed(2)}`; }
}
export function financeLabel(state: string | null | undefined, side: "student" | "tutor") {
  if (state === "paid") return side === "student" ? "Payment recorded" : "Payout recorded";
  if (state === "unpaid") return side === "student" ? "Unpaid" : "Awaiting payout";
  if (state === "waived") return "Waived / free";
  if (state === "not_applicable") return "Not applicable";
  return "Needs review";
}
export function relation<T>(value: T | T[] | null | undefined): T | null {
  return Array.isArray(value) ? value[0] ?? null : value ?? null;
}
export function financeTotals(rows: FinanceLine[], side: "student" | "tutor") {
  const totals = new Map<string, { recorded: number; outstanding: number }>();
  let review = 0;
  for (const row of rows) {
    const state = side === "student" ? row.payment_status : row.tutor_payout_status;
    if (state === (side === "student" ? "waived" : "not_applicable")) continue;
    const currency = currencyCode(row.currency);
    const amount = state === "paid"
      ? validMoney(side === "student" ? row.amount_paid : row.tutor_payout_amount)
      : state === "unpaid" ? sessionValue(side === "student" ? row.student_rate : row.tutor_rate, row.duration_minutes) : null;
    if (!currency || amount === null) { review++; continue; }
    const total = totals.get(currency) ?? { recorded: 0, outstanding: 0 };
    if (state === "paid") total.recorded += amount;
    else total.outstanding += amount;
    totals.set(currency, total);
  }
  return { currencies: [...totals.entries()].sort(([a], [b]) => a.localeCompare(b)), review };
}
