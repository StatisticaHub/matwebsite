import { currencyCode, receiptMinorUnits, reconcileStudentReceipt, relation, type FinanceLine } from "./session-finance";

export type StudentPaymentLine = FinanceLine & { tutoring_engagements?: ({ subject: string | null; student_id: string } | { subject: string | null; student_id: string }[]) | null };
export type StudentFee = { id: string; student_id: string; subject: string | null; title: string | null; status: string | null; currency: string | null; student_rate: number | null };
export type PaymentKind = "waived" | "free" | "unpaid" | "settled" | "partial" | "excess" | "review";
export type PaymentFilter = "all" | "outstanding" | "recorded" | "free" | "review";
export const paymentFilters: { key: PaymentFilter; label: string }[] = [
  { key: "all", label: "All sessions" }, { key: "outstanding", label: "Outstanding" },
  { key: "recorded", label: "Payments recorded" }, { key: "free", label: "Free / waived" }, { key: "review", label: "Needs review" },
];
export function paymentFilter(value: unknown): PaymentFilter {
  // Preserve legacy bookmarked filters where the new meaning is equivalent enough.
  if (value === "unpaid") return "outstanding";
  if (value === "paid") return "recorded";
  if (value === "waived") return "free";
  if (value === "untracked") return "review";
  return paymentFilters.find(f => f.key === value)?.key ?? "all";
}
export function paymentEntry(row: FinanceLine) {
  const result = reconcileStudentReceipt(row);
  const kind: PaymentKind = result.kind === "unpaid" && result.expected === 0 ? "free" :
    result.kind === "settled" && result.expected === 0 && result.received === 0 ? "free" : result.kind;
  return { ...result, kind };
}
export const paymentLabels: Record<PaymentKind, string> = {
  waived: "Waived", free: "No fee due", unpaid: "Outstanding", settled: "Settled", partial: "Part payment", excess: "Excess receipt", review: "Needs review",
};
export function matchesPayment(row: FinanceLine, filter: PaymentFilter) {
  const e = paymentEntry(row);
  switch (filter) {
    case "outstanding": return e.balance !== null && e.balance > 0;
    case "recorded": return row.payment_status === "paid" && e.received !== null && e.received > 0;
    case "free": return e.kind === "free" || e.kind === "waived";
    case "review": return ["review", "partial", "excess"].includes(e.kind);
    default: return true;
  }
}
export function summarizePayments(rows: FinanceLine[]) {
  const byCurrency = new Map<string, { recorded: number; outstanding: number }>();
  let free = 0, review = 0, unknown = 0;
  for (const row of rows) {
    const e = paymentEntry(row);
    if (e.kind === "waived" || e.kind === "free") free++;
    if (["review", "partial", "excess"].includes(e.kind)) review++;
    if (e.kind === "review") { unknown++; continue; }
    if (e.kind === "waived" || !e.currency) continue;
    const total = byCurrency.get(e.currency) ?? { recorded: 0, outstanding: 0 };
    // Aggregate integer minor units, never net an overpayment against another session.
    total.recorded += row.payment_status === "paid" && e.received !== null ? Math.round(e.received * 100) : 0;
    total.outstanding += e.balance === null ? 0 : Math.round(e.balance * 100);
    byCurrency.set(e.currency, total);
  }
  return { currencies: [...byCurrency].sort(([a], [b]) => a.localeCompare(b)).map(([currency, v]) => ({ currency, recorded: v.recorded / 100, outstanding: v.outstanding / 100 })), free, review, unknown };
}
export function feeRate(fee: StudentFee) {
  const cents = receiptMinorUnits(fee.student_rate);
  // Use the same supported manual receipt currencies as existing finance helpers.
  const currency = currencyCode(fee.currency);
  return cents !== null && currency && ["GBP", "USD", "CAD", "EUR", "INR"].includes(currency) ? cents / 100 : null;
}
export function ownsPayment(row: StudentPaymentLine, studentId: string) {
  const r = row.tutoring_engagements;
  return Boolean(studentId && (!Array.isArray(r) || r.length === 1) && relation(r)?.student_id === studentId);
}
export const PAYMENT_SCAN_SIZE = 200;
export const PAYMENT_SCAN_LIMIT = 3000;
type ReadPage<T> = { data: T[] | null; count: number | null; error: unknown };
export async function completePaymentRead<T extends { id: string }>(fetchPage: (from: number, to: number) => PromiseLike<ReadPage<T>>, owns: (row: T) => boolean): Promise<T[] | null> {
  const rows: T[] = [], ids = new Set<string>();
  let expected: number | null = null;
  try {
    do {
      const result = await fetchPage(rows.length, rows.length + PAYMENT_SCAN_SIZE - 1);
      if (result.error || !Array.isArray(result.data) || result.count === null || !Number.isSafeInteger(result.count) || result.count < 0 || result.count > PAYMENT_SCAN_LIMIT) return null;
      if (expected === null) expected = result.count;
      if (expected !== result.count || result.data.length !== Math.min(PAYMENT_SCAN_SIZE, expected - rows.length)) return null;
      for (const row of result.data) {
        if (!row || typeof row.id !== "string" || !row.id || ids.has(row.id) || !owns(row)) return null;
        ids.add(row.id); rows.push(row);
      }
    } while (rows.length < expected);
    return rows;
  } catch { return null; }
}
