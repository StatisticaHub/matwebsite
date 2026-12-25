import { billingMonth, UNDATED_BILLING } from "./billing-preview";
import { expectedStudentMinorUnits, money } from "./session-finance";
import { ownsPayment, type StudentPaymentLine } from "./student-payment-overview";

// A preview is not a charge, invoice, reservation or authorization token.
// Deliberately no provider SDK, network call, feature flag or payment mutation.
export type CheckoutRow = StudentPaymentLine & {
  status: string; engagement_id: string; paid_at: string | null;
  payment_method: string | null; payment_reference: string | null;
};
export type CheckoutQuote = { sessionId: string; currency: string; amountMinor: number };
export type CheckoutPreview = { state: "unavailable" | "restricted" | "preview"; quotes: CheckoutQuote[]; totals: { currency: string; amountMinor: number; count: number }[] };
const uuid = (v: unknown): v is string => typeof v === "string" && /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(v);
export function checkoutQuote(row: CheckoutRow, studentId: string, adult: boolean, now: number): CheckoutQuote | null {
  if (adult !== true || !uuid(studentId) || !row || !uuid(row.id) || !uuid(row.engagement_id) || !ownsPayment(row, studentId)) return null;
  if (row.status !== "completed" || row.payment_status !== "unpaid" || row.amount_paid !== null || row.paid_at !== null || row.payment_reference !== null || row.payment_method !== null) return null;
  if (!Number.isFinite(now) || billingMonth(row.completed_at) === UNDATED_BILLING || Date.parse(row.completed_at!) > now) return null;
  // Use the same currency and rounding rules as the existing receipt calculator.
  const amountMinor = expectedStudentMinorUnits(row.student_rate, row.duration_minutes, row.currency);
  // Conservative internal bound matching the existing manual receipt input precision.
  if (amountMinor === null || !Number.isSafeInteger(amountMinor) || amountMinor <= 0 || amountMinor > 9_999_999_999 || !row.currency) return null;
  return { sessionId: row.id, currency: row.currency, amountMinor };
}
export function checkoutPreview(rows: CheckoutRow[] | null, studentId: string, adult: boolean, now: number): CheckoutPreview {
  const empty = (state: CheckoutPreview["state"]): CheckoutPreview => ({ state, quotes: [], totals: [] });
  if (rows === null || !uuid(studentId) || !Number.isFinite(now)) return empty("unavailable");
  const ids = new Set<string>();
  for (const row of rows) {
    if (!row || !uuid(row.id) || ids.has(row.id) || !ownsPayment(row, studentId)) return empty("unavailable");
    ids.add(row.id);
  }
  if (adult !== true) return empty("restricted");
  const quotes: CheckoutQuote[] = [], totals = new Map<string, {currency:string; amountMinor:number; count:number}>();
  for (const row of rows) {
    const quote = checkoutQuote(row, studentId, adult, now);
    if (!quote) continue;
    quotes.push(quote);
    const total = totals.get(quote.currency) ?? {currency:quote.currency, amountMinor:0,count:0};
    total.amountMinor += quote.amountMinor; total.count++;
    if (!Number.isSafeInteger(total.amountMinor)) return empty("unavailable");
    totals.set(quote.currency,total);
  }
  return {state:"preview",quotes,totals:[...totals.values()].sort((a,b)=>a.currency.localeCompare(b.currency))};
}
export function checkoutQuoteLabel(quote: CheckoutQuote) { return money(quote.amountMinor / 100, quote.currency); }
