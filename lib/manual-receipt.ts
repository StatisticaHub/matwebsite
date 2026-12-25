import { createHash } from "node:crypto";
import { parseManualReceipt, receiptIsLocked } from "./session-finance";

export const receiptVersionFields = ["id", "engagement_id", "status", "completed_at", "currency", "student_rate", "duration_minutes", "payment_status", "amount_paid", "paid_at", "payment_method", "payment_reference", "payment_note"] as const;
export type ReceiptSnapshot = Record<typeof receiptVersionFields[number], unknown>;
const methods = ["bank_transfer", "card", "cash", "paypal", "other"] as const;
const states = ["untracked", "unpaid", "paid", "waived"] as const;

// A stale-form detector, not an authentication credential. The server still
// authenticates the admin, reloads the row and guards the actual UPDATE.
export function receiptVersion(row: ReceiptSnapshot): string {
  const values = receiptVersionFields.map(key => {
    const value = row[key];
    if (value === undefined || (value !== null && typeof value !== "string" && typeof value !== "number") || (typeof value === "number" && !Number.isFinite(value))) throw new Error("Incomplete payment snapshot. Reload the session.");
    return value;
  });
  return createHash("sha256").update(JSON.stringify(values)).digest("hex");
}
export function receiptField(form: FormData, key: string, max: number): string {
  const values = form.getAll(key);
  if (values.length !== 1 || typeof values[0] !== "string" || values[0].length > max) throw new Error(`Invalid ${key}. Reload the payment form.`);
  return values[0].trim();
}
export function ukReceiptDate(now: Date): string {
  if (!Number.isFinite(now.getTime())) throw new Error("Invalid current date.");
  const parts = new Intl.DateTimeFormat("en-CA", {timeZone:"Europe/London",year:"numeric",month:"2-digit",day:"2-digit"}).formatToParts(now);
  const part = (type: string) => parts.find(p => p.type === type)?.value ?? "";
  return `${part("year")}-${part("month")}-${part("day")}`;
}
export function prepareManualReceipt(form: FormData, row: ReceiptSnapshot, today: string) {
  if (row.status !== "completed" || typeof row.id !== "string" || !row.id || typeof row.engagement_id !== "string" || !row.engagement_id) throw new Error("Only a completed session with a course can receive a payment record.");
  if (receiptIsLocked(row as Parameters<typeof receiptIsLocked>[0])) throw new Error("A receipt is already recorded. Review adjustments separately.");
  if (receiptField(form,"sessionId",100) !== row.id || receiptField(form,"receiptVersion",64) !== receiptVersion(row) || receiptField(form,"originalPaymentStatus",30) !== row.payment_status) throw new Error("Payment details changed. Reload the session before saving.");
  if (!states.includes(row.payment_status as typeof states[number])) throw new Error("Review the existing payment state before editing.");
  const status = receiptField(form,"paymentStatus",30);
  if (!states.includes(status as typeof states[number])) throw new Error("Invalid payment status.");
  const amount = receiptField(form,"amountPaid",40), date = receiptField(form,"paidAt",10);
  const method = receiptField(form,"paymentMethod",80), reference = receiptField(form,"paymentReference",200);
  const note = receiptField(form,"paymentNote",1000);
  if (receiptField(form,"confirmReceipt",10) !== "yes") throw new Error("Confirm the payment record against your evidence before saving.");
  if (status !== "paid") {
    if (amount || date || method || reference) throw new Error("Clear receipt fields when no payment is being recorded.");
    if (status === "waived" && !note) throw new Error("Record the reason for waiving this fee.");
    return { payment_status: status, amount_paid: null, paid_at: null, payment_method: null, payment_reference: null, payment_note: note || null };
  }
  if (!methods.includes(method as typeof methods[number])) throw new Error("Choose the actual payment method.");
  if (!/^[A-Za-z0-9][A-Za-z0-9 ._:/+\-]{0,199}$/.test(reference)) throw new Error("Enter a transaction-specific reference (letters, digits, spaces or ._:/+-). For cash, use a unique receipt reference.");
  const receipt = parseManualReceipt(amount,row.currency,date,today);
  return { payment_status: status, amount_paid: receipt.amount, paid_at: receipt.paidAt, payment_method: method, payment_reference: reference, payment_note: note || null };
}
