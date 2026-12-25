import { receiptMinorUnits } from "./session-finance";

export const feeCurrencies = ["GBP", "USD", "CAD", "EUR", "INR"] as const;
export type FeeCurrency = typeof feeCurrencies[number];
export type FeeArrangement = { student_rate: number | null; tutor_rate: number | null; currency: FeeCurrency };
export function feeCurrency(value: unknown): FeeCurrency {
  if (typeof value !== "string" || !(feeCurrencies as readonly string[]).includes(value)) {
    throw new Error("Choose a supported tuition currency (GBP, USD, CAD, EUR or INR).");
  }
  return value as FeeCurrency;
}
export function feeRate(value: unknown, label: string): number | null {
  if (value === null || (typeof value === "string" && value.trim() === "")) return null;
  const minor = receiptMinorUnits(value);
  if (minor === null) throw new Error(`${label}: enter a non-negative amount with at most two decimal places, or leave blank if not agreed.`);
  return minor / 100;
}
function singleField(form: FormData, key: string): string {
  const values = form.getAll(key);
  if (values.length !== 1 || typeof values[0] !== "string") throw new Error(`Missing or ambiguous ${key}. Reload the form.`);
  return values[0];
}
export function parseFeeArrangement(form: FormData): FeeArrangement {
  return { student_rate: feeRate(singleField(form, "studentRate"), "Student hourly fee"),
    tutor_rate: feeRate(singleField(form, "tutorRate"), "Tutor hourly remuneration"),
    currency: feeCurrency(singleField(form, "currency")) };
}
export function snapshotFeeArrangement(row: { student_rate: unknown; tutor_rate: unknown; currency: unknown }): FeeArrangement {
  // Stored null is unknown. Missing properties and invalid stored data are not defaults.
  if (row.student_rate === undefined || row.tutor_rate === undefined ||
      row.student_rate === "" || row.tutor_rate === "" ||
      (typeof row.student_rate === "string" && !row.student_rate.trim()) ||
      (typeof row.tutor_rate === "string" && !row.tutor_rate.trim())) throw new Error("Review the stored engagement fees before scheduling.");
  return { student_rate: feeRate(row.student_rate, "Recorded student hourly fee"),
    tutor_rate: feeRate(row.tutor_rate, "Recorded tutor hourly remuneration"), currency: feeCurrency(row.currency) };
}
export function feeVersion(form: FormData): string {
  const value = singleField(form, "feeVersion");
  if (value.length > 80 || !/^\d{4}-\d{2}-\d{2}T/.test(value) || !Number.isFinite(Date.parse(value))) throw new Error("Reload the course before saving.");
  return value;
}
export function sameFeeVersion(value: unknown, version: string): boolean {
  // Exact string comparison preserves sub-millisecond precision from Postgres.
  return typeof value === "string" && value === version;
}
export function initialTutorPayout(rate: unknown): "unpaid" | "not_applicable" | "untracked" {
  const minor = receiptMinorUnits(rate);
  return minor === null ? "untracked" : minor === 0 ? "not_applicable" : "unpaid";
}
export function feeRateLabel(rate: unknown, currency: unknown, side: "student" | "tutor"): string {
  if (rate === null) return "Not agreed";
  try {
    const amount = feeRate(rate, "Rate"), code = feeCurrency(currency);
    if (amount === null) return "Needs review";
    if (amount === 0) return `${code} 0.00 · ${side === "student" ? "Free tuition" : "No remuneration recorded"}`;
    return `${code} ${amount.toFixed(2)}`;
  } catch { return "Needs review"; }
}
export function hourlyFeeDifference(row: { student_rate: unknown; tutor_rate: unknown; currency: unknown }): string {
  try {
    const fee = snapshotFeeArrangement(row);
    if (fee.student_rate === null || fee.tutor_rate === null) return "Not calculable";
    const difference = (receiptMinorUnits(fee.student_rate)! - receiptMinorUnits(fee.tutor_rate)!) / 100;
    return `${fee.currency} ${difference.toFixed(2)}`;
  } catch { return "Needs review"; }
}
