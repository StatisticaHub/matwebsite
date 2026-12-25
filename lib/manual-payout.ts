import { createHash } from "node:crypto";
import { receiptField } from "./manual-receipt";
import { expectedStudentMinorUnits, parseManualPayout, payoutIsLocked, receiptMinorUnits } from "./session-finance";

export const payoutVersionFields = ["id", "engagement_id", "status", "completed_at", "tutor_id", "currency", "tutor_rate", "duration_minutes", "tutor_payout_status", "tutor_payout_amount", "tutor_paid_at", "tutor_payment_method", "tutor_payment_reference", "tutor_payment_note"] as const;
export type PayoutSnapshot = Record<typeof payoutVersionFields[number], unknown>;
const states = ["untracked", "unpaid", "paid", "not_applicable"] as const;
const methods = ["bank_transfer", "paypal", "cash", "other"] as const;
export function payoutVersion(row: PayoutSnapshot): string {
  const values = payoutVersionFields.map(key => {
    const value = row[key];
    if (value === undefined || (value !== null && typeof value !== "string" && typeof value !== "number") || (typeof value === "number" && !Number.isFinite(value))) throw new Error("Incomplete payout snapshot. Reload the session.");
    return value;
  });
  return createHash("sha256").update(JSON.stringify(values)).digest("hex");
}
export function prepareManualPayout(form: FormData, row: PayoutSnapshot, today: string) {
  if (row.status !== "completed" || typeof row.id !== "string" || !row.id || typeof row.engagement_id !== "string" || !row.engagement_id || typeof row.tutor_id !== "string" || !row.tutor_id) throw new Error("Only a completed session with a recorded tutor and course can receive a payout update.");
  if (payoutIsLocked(row as Parameters<typeof payoutIsLocked>[0])) throw new Error("A payout is already recorded. Review adjustments separately.");
  if (receiptField(form,"sessionId",100) !== row.id || receiptField(form,"payoutVersion",64) !== payoutVersion(row) || receiptField(form,"originalTutorPayoutStatus",30) !== row.tutor_payout_status) throw new Error("Payout details changed. Reload the session before saving.");
  if (!states.includes(row.tutor_payout_status as typeof states[number])) throw new Error("Review the existing payout state before editing.");
  const status = receiptField(form,"tutorPayoutStatus",30);
  if (!states.includes(status as typeof states[number])) throw new Error("Invalid payout status.");
  const amount = receiptField(form,"tutorPayoutAmount",40), date = receiptField(form,"tutorPaidAt",10);
  const method = receiptField(form,"tutorPaymentMethod",80), reference = receiptField(form,"tutorPaymentReference",200), note = receiptField(form,"tutorPaymentNote",1000);
  if (receiptField(form,"confirmPayout",10) !== "yes") throw new Error("Confirm the payout evidence or remuneration arrangement before saving.");
  const expected = expectedStudentMinorUnits(row.tutor_rate,row.duration_minutes,row.currency);
  if (status === "not_applicable" && (receiptMinorUnits(row.tutor_rate) !== 0 || expected !== 0 || !note)) throw new Error("No remuneration due requires an explicit zero tutor rate, valid session details and an explanation.");
  if (status === "unpaid" && (expected === null || expected <= 0)) throw new Error("An outstanding payout requires a known positive session cost; review the tutor rate first.");
  if (status !== "paid") {
    if (amount || date || method || reference) throw new Error("Clear transfer fields when no payout is being recorded.");
    return { tutor_payout_status: status, tutor_payout_amount: null, tutor_paid_at: null, tutor_payment_method: null, tutor_payment_reference: null, tutor_payment_note: note || null };
  }
  if (expected === null || expected <= 0) throw new Error("Review unknown or zero tutor remuneration before recording a transfer.");
  if (!methods.includes(method as typeof methods[number])) throw new Error("Choose the actual payout method.");
  if (!/^[A-Za-z0-9][A-Za-z0-9 ._:/+\-]{0,199}$/.test(reference)) throw new Error("Enter a transaction-specific payout reference. For cash, use a unique receipt reference.");
  const payout = parseManualPayout(amount,row.currency,date,today);
  return { tutor_payout_status: status, tutor_payout_amount: payout.amount, tutor_paid_at: payout.paidAt, tutor_payment_method: method, tutor_payment_reference: reference, tutor_payment_note: note || null };
}

// Read-only grouping by teaching completion month, not bank transfer month.
import { billingMonth, UNDATED_BILLING } from "./billing-preview";
import { reconcileTutorPayout, type FinanceLine } from "./session-finance";
export type MonthlyPayoutRow = FinanceLine & { status: string; tutor_id?: string | null };
export function monthlyPayouts(rows: readonly MonthlyPayoutRow[], tutorId: string) {
  if (!tutorId) throw new Error("Tutor scope required.");
  const groups = new Map<string, { month: string; currency: string | null; sessions: number; review: number; partial: number; excess: number; zero: number; knownCost: number | null; recorded: number | null; remaining: number | null }>();
  const ids = new Set<string>();
  const add = (a: number | null, b: number | null) => {
    if (b === null) return a;
    const value = (a ?? 0) + Math.round(b * 100);
    if (!Number.isSafeInteger(value)) throw new Error("Payout exceeds safe precision.");
    return value;
  };
  for (const row of rows) {
    if (!row || !row.id || ids.has(row.id) || row.status !== "completed" || row.tutor_id !== tutorId) throw new Error("Payout history scope mismatch.");
    ids.add(row.id);
    const month = billingMonth(row.completed_at), result = reconcileTutorPayout(row);
    const key = `${month}/${result.currency ?? "unknown"}`;
    const group = groups.get(key) ?? {month,currency:result.currency,sessions:0,review:0,partial:0,excess:0,zero:0,knownCost:null,recorded:null,remaining:null};
    groups.set(key,group); group.sessions++;
    const validZero = result.kind === "waived" && receiptMinorUnits(row.tutor_rate) === 0 && result.expected === 0 && row.tutor_payout_amount == null;
    const review = result.kind === "review" || (result.kind === "waived" && !validZero);
    if (review) group.review++;
    if (result.kind === "partial") group.partial++;
    if (result.kind === "excess") group.excess++;
    if (validZero) group.zero++;
    if (!result.currency) continue;
    group.knownCost = add(group.knownCost,result.expected);
    // Known recorded transfers are independent of expected remuneration.
    group.recorded = add(group.recorded,row.tutor_payout_status === "paid" ? result.received : !review && (validZero || result.kind === "unpaid") ? 0 : null);
    group.remaining = add(group.remaining,review ? null : validZero ? 0 : result.balance);
  }
  return [...groups.values()].sort((a,b) => a.month === b.month ? (a.currency ?? "ZZZ").localeCompare(b.currency ?? "ZZZ") : a.month === UNDATED_BILLING ? 1 : b.month === UNDATED_BILLING ? -1 : b.month.localeCompare(a.month));
}
