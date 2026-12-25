import { expectedStudentMinorUnits, receiptMinorUnits, receiptIsLocked, payoutIsLocked } from "./session-finance";

export type AdjustmentBaseline = {currency: string; obligation: number; recorded: number};
export type AdjustmentKind = "additional" | "return" | "reduce_obligation" | "correct_recorded";
// All values are integer minor units. Never persist a hypothetical calculation.
export function adjustmentBaseline(row: {status: unknown; currency: unknown; rate: unknown; duration: unknown; state: unknown; amount: unknown; hasEvidence: boolean; side: "student" | "tutor"}): AdjustmentBaseline | null {
  if (row.status !== "completed") return null;
  const expected = expectedStudentMinorUnits(row.rate,row.duration,row.currency);
  if (expected === null || typeof row.currency !== "string") return null;
  const amount = receiptMinorUnits(row.amount);
  if (row.state === "paid" && amount !== null && amount > 0 && row.hasEvidence) return {currency:row.currency,obligation:expected,recorded:amount};
  if (row.state === "unpaid" && row.amount === null && !row.hasEvidence) return {currency:row.currency,obligation:expected,recorded:0};
  if (row.side === "student" && row.state === "waived" && row.amount === null && !row.hasEvidence) return {currency:row.currency,obligation:0,recorded:0};
  if (row.side === "tutor" && row.state === "not_applicable" && row.amount === null && !row.hasEvidence && receiptMinorUnits(row.rate) === 0) return {currency:row.currency,obligation:0,recorded:0};
  return null;
}
export function previewAdjustment(base: AdjustmentBaseline, kind: AdjustmentKind, raw: unknown) {
  if (!["GBP","USD","CAD","EUR","INR"].includes(base.currency) || ![base.obligation,base.recorded].every(n=>Number.isSafeInteger(n)&&n>=0)) throw new Error("Invalid baseline.");
  const amount=receiptMinorUnits(raw);
  if (amount===null || (amount===0 && kind!=="correct_recorded")) throw new Error("Enter a valid amount with up to two decimal places.");
  let obligation=base.obligation, recorded=base.recorded;
  switch(kind) {
    case "additional": recorded+=amount; break;
    case "return": if(amount>recorded) throw new Error("Return cannot exceed the recorded amount."); recorded-=amount; break;
    case "reduce_obligation": if(amount>obligation) throw new Error("Reduction cannot exceed the obligation."); obligation-=amount; break;
    case "correct_recorded": recorded=amount; break;
    default: throw new Error("Invalid adjustment type.");
  }
  if(!Number.isSafeInteger(recorded)||!Number.isSafeInteger(obligation)) throw new Error("Amount exceeds safe precision.");
  return {obligation,recorded,remaining:Math.max(0,obligation-recorded),excess:Math.max(0,recorded-obligation)};
}
export function lockedFinancialSession(row: Parameters<typeof receiptIsLocked>[0] & Parameters<typeof payoutIsLocked>[0]) {
  return receiptIsLocked(row) || payoutIsLocked(row);
}
export function sameFinancialTime(a: string | null,b: string | null) {
  return a===b || (a!==null && b!==null && Number.isFinite(Date.parse(a)) && Date.parse(a)===Date.parse(b));
}
