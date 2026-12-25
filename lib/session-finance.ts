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
// The existing manual receipt fields support two decimal places.
const receiptCurrencies = new Set(["GBP", "USD", "CAD", "EUR", "INR"]);
export function receiptMinorUnits(value: unknown): number | null {
  if (typeof value !== "string" && typeof value !== "number") return null;
  const raw = String(value).trim();
  if (!/^\d{1,8}(?:\.\d{1,2})?$/.test(raw)) return null;
  const [whole, fraction = ""] = raw.split(".");
  return Number(whole) * 100 + Number(fraction.padEnd(2, "0"));
}
export function expectedStudentMinorUnits(rate: unknown, minutes: unknown, currency: unknown): number | null {
  const cents = receiptMinorUnits(rate);
  const duration = validMoney(minutes);
  if (cents === null || duration === null || !Number.isInteger(duration) ||
      duration <= 0 || duration > 480 || typeof currency !== "string" || !receiptCurrencies.has(currency)) return null;
  return Math.round(cents * duration / 60);
}
export type StudentReceipt = Pick<FinanceLine, "student_rate" | "duration_minutes" | "currency" | "payment_status" | "amount_paid">;
export function reconcileStudentReceipt(row: StudentReceipt) {
  const expected = expectedStudentMinorUnits(row.student_rate, row.duration_minutes, row.currency);
  const received = receiptMinorUnits(row.amount_paid);
  const state = row.payment_status;
  const supported = typeof row.currency === "string" && receiptCurrencies.has(row.currency);
  const result = (kind: "waived" | "unpaid" | "settled" | "partial" | "excess" | "review", balance: number | null, excess: number | null = null) => ({
    kind, expected: expected === null ? null : expected / 100,
    received: received === null ? null : received / 100,
    balance: balance === null ? null : balance / 100,
    excess: excess === null ? null : excess / 100,
    currency: supported ? row.currency : null,
  });
  if (state === "waived" && (row.amount_paid == null || received === 0)) return result("waived", 0);
  if (!supported || expected === null) return result("review", null);
  if (state === "unpaid" && row.amount_paid == null) return result("unpaid", expected);
  if (state !== "paid" || received === null) return result("review", null);
  if (received < expected) return result("partial", expected - received);
  if (received > expected) return result("excess", 0, received - expected);
  return result("settled", 0);
}
export function parseManualReceipt(amount: unknown, currency: unknown, date: string, today: string) {
  const cents = receiptMinorUnits(amount);
  if (cents === null || cents <= 0) throw new Error("Enter the actual positive receipt amount, with at most two decimal places. Use waived for a free session.");
  if (typeof currency !== "string" || !receiptCurrencies.has(currency)) throw new Error("Review the recorded session currency before recording a receipt.");
  if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) throw new Error("Enter the actual payment date.");
  const parsed = new Date(`${date}T12:00:00.000Z`);
  if (!Number.isFinite(parsed.getTime()) || parsed.toISOString().slice(0,10) !== date || date > today) {
    throw new Error("Enter a valid payment date that is not in the future.");
  }
  return { amount: cents / 100, paidAt: parsed.toISOString() };
}
export function receiptIsLocked(row: { payment_status?: string | null; amount_paid?: unknown; paid_at?: unknown; payment_reference?: unknown; payment_method?: unknown }) {
  return row.payment_status === "paid" || row.amount_paid != null || row.paid_at != null ||
    Boolean(row.payment_reference) || Boolean(row.payment_method);
}
export type TutorPayout = Pick<FinanceLine, "tutor_rate" | "duration_minutes" | "currency" | "tutor_payout_status" | "tutor_payout_amount">;
export function reconcileTutorPayout(row: TutorPayout) {
  const result = reconcileStudentReceipt({student_rate: row.tutor_rate, duration_minutes: row.duration_minutes,
    currency: row.currency, payment_status: row.tutor_payout_status === "not_applicable" ? "waived" : row.tutor_payout_status,
    amount_paid: row.tutor_payout_amount});
  return result;
}
export function payoutIsLocked(row: { tutor_payout_status?: string | null; tutor_payout_amount?: unknown; tutor_paid_at?: unknown; tutor_payment_method?: unknown; tutor_payment_reference?: unknown }) {
  return row.tutor_payout_status === "paid" || row.tutor_payout_amount != null || row.tutor_paid_at != null ||
    Boolean(row.tutor_payment_method) || Boolean(row.tutor_payment_reference);
}
export function parseManualPayout(amount: unknown, currency: unknown, date: string, today: string) {
  const cents = receiptMinorUnits(amount);
  if (cents === null || cents <= 0) throw new Error("Enter the actual positive payout, with at most two decimal places. Use Not applicable for an unpaid founder session where no remuneration is due.");
  if (typeof currency !== "string" || !receiptCurrencies.has(currency)) throw new Error("Review the session currency before recording a payout.");
  if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) throw new Error("Enter the actual payout date.");
  const parsed = new Date(`${date}T12:00:00.000Z`);
  if (!Number.isFinite(parsed.getTime()) || parsed.toISOString().slice(0,10) !== date || date > today) throw new Error("Enter a valid payout date that is not in the future.");
  return {amount: cents / 100, paidAt: parsed.toISOString()};
}
export function financeTotals(rows: FinanceLine[], side: "student" | "tutor") {
  const totals = new Map<string, { recorded: number; outstanding: number }>();
  let review = 0;
  for (const row of rows) {
    if (side === "student") {
      const entry = reconcileStudentReceipt(row);
      if (entry.kind === "waived") continue;
      if (entry.kind === "review" || entry.kind === "partial" || entry.kind === "excess") review++;
      if (entry.currency) {
        const total = totals.get(entry.currency) ?? { recorded: 0, outstanding: 0 };
        if (row.payment_status === "paid" && entry.received !== null) total.recorded = Math.round(total.recorded * 100 + entry.received * 100) / 100;
        if (entry.balance !== null) total.outstanding = Math.round(total.outstanding * 100 + entry.balance * 100) / 100;
        totals.set(entry.currency, total);
      }
      continue;
    }
    const entry = reconcileTutorPayout(row);
    if (entry.kind === "waived") continue;
    if (["review", "partial", "excess"].includes(entry.kind)) review++;
    if (entry.currency) {
      const total = totals.get(entry.currency) ?? { recorded: 0, outstanding: 0 };
      if (row.tutor_payout_status === "paid" && entry.received !== null) total.recorded = Math.round(total.recorded * 100 + entry.received * 100) / 100;
      if (entry.balance !== null) total.outstanding = Math.round(total.outstanding * 100 + entry.balance * 100) / 100;
      totals.set(entry.currency, total);
    }
  }
  return { currencies: [...totals.entries()].sort(([a], [b]) => a.localeCompare(b)), review };
}
