import { reconcileStudentReceipt, reconcileTutorPayout, type FinanceLine } from "./session-finance";

export const FINANCE_OVERVIEW_LIMIT = 1000;

type Amounts = { expected: number; recorded: number; outstanding: number; excess: number; unknownBalance: number };
const amounts = (): Amounts => ({expected: 0, recorded: 0, outstanding: 0, excess: 0, unknownBalance: 0});
type CurrencyTotals = { currency: string; student: Amounts; tutor: Amounts };
export type FinanceOverview = { status: "unavailable" | "incomplete" } | {
  status: "ready"; count: number; currencies: CurrencyTotals[];
  studentWaived: number; tutorWaived: number; studentExceptions: number; tutorExceptions: number;
  studentUnknown: number; tutorUnknown: number;
};

/** Values in this summary are integer minor units. Never combine currencies. */
export function financeOverview(rows: FinanceLine[] | null, count: number | null, failed: boolean): FinanceOverview {
  if (failed || !Array.isArray(rows) || count === null || !Number.isSafeInteger(count) || count < 0) return {status: "unavailable"};
  if (count > FINANCE_OVERVIEW_LIMIT || count !== rows.length || new Set(rows.map(row => row.id)).size !== rows.length || rows.some(row => !row.id)) return {status: "incomplete"};
  const groups = new Map<string, CurrencyTotals>();
  let studentWaived = 0, tutorWaived = 0, studentExceptions = 0, tutorExceptions = 0, studentUnknown = 0, tutorUnknown = 0;
  for (const row of rows) {
    for (const side of ["student", "tutor"] as const) {
      const entry = side === "student" ? reconcileStudentReceipt(row) : reconcileTutorPayout(row);
      if (entry.kind === "waived") {
        if (side === "student") studentWaived++; else tutorWaived++;
        continue;
      }
      if (["review", "partial", "excess"].includes(entry.kind)) {
        if (side === "student") studentExceptions++; else tutorExceptions++;
      }
      if (entry.balance === null) {
        if (side === "student") studentUnknown++; else tutorUnknown++;
      }
      if (!entry.currency) continue;
      const group = groups.get(entry.currency) ?? {currency: entry.currency, student: amounts(), tutor: amounts()};
      const total = group[side];
      if (entry.expected !== null) total.expected += Math.round(entry.expected * 100);
      const state = side === "student" ? row.payment_status : row.tutor_payout_status;
      if (state === "paid" && entry.received !== null) total.recorded += Math.round(entry.received * 100);
      if (entry.balance !== null) total.outstanding += Math.round(entry.balance * 100); else total.unknownBalance++;
      if (entry.excess !== null) total.excess += Math.round(entry.excess * 100);
      groups.set(entry.currency, group);
    }
  }
  return {status: "ready", count, currencies: [...groups.values()].sort((a,b) => a.currency.localeCompare(b.currency)), studentWaived, tutorWaived, studentExceptions, tutorExceptions, studentUnknown, tutorUnknown};
}
