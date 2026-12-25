import { adminFinanceEntry, ADMIN_FINANCE_LIMIT } from "./admin-finance-reconciliation";
import type { FinanceLine } from "./session-finance";
export const FINANCE_OVERVIEW_LIMIT = ADMIN_FINANCE_LIMIT;
type Amounts = { expected: number|null; recorded: number|null; outstanding: number|null; excess: number|null; unknownBalance: number; unknownRecorded: number };
const amounts = (): Amounts => ({expected:null, recorded:null, outstanding:null, excess:null, unknownBalance:0, unknownRecorded:0});
type CurrencyTotals = { currency: string; student: Amounts; tutor: Amounts };
export type FinanceOverview = { status: "unavailable" | "incomplete" } | {
  status: "ready"; count: number; currencies: CurrencyTotals[];
  studentWaived: number; tutorWaived: number; studentExceptions: number; tutorExceptions: number;
  studentUnknown: number; tutorUnknown: number; studentUnknownRecorded:number; tutorUnknownRecorded:number;
};
/** Known subtotals in integer minor units. Unknown amounts remain null. */
export function financeOverview(rows: FinanceLine[] | null, count: number | null, failed: boolean, onlySide?: "student" | "tutor"): FinanceOverview {
  if (failed || !Array.isArray(rows) || count === null || !Number.isSafeInteger(count) || count < 0) return {status: "unavailable"};
  if (count > FINANCE_OVERVIEW_LIMIT || count !== rows.length || rows.some(row => !row || typeof row.id !== "string" || !row.id) || new Set(rows.map(row => row.id)).size !== rows.length) return {status: "incomplete"};
  const groups=new Map<string,CurrencyTotals>();
  let studentWaived=0,tutorWaived=0,studentExceptions=0,tutorExceptions=0,studentUnknown=0,tutorUnknown=0,studentUnknownRecorded=0,tutorUnknownRecorded=0;
  const add=(a:number|null,b:number|null)=>b===null?a:(a??0)+Math.round(b*100);
  for (const row of rows) for (const side of (onlySide ? [onlySide] : ["student","tutor"] as const)) {
    const e=adminFinanceEntry(row,side);
    if(e.kind==="waived"){if(side==="student")studentWaived++;else tutorWaived++;continue;}
    if(["review","partial","excess"].includes(e.kind)){if(side==="student")studentExceptions++;else tutorExceptions++;}
    if(e.balance===null){if(side==="student")studentUnknown++;else tutorUnknown++;}
    if(e.recorded===null){if(side==="student")studentUnknownRecorded++;else tutorUnknownRecorded++;}
    if(!e.currency)continue;
    const group=groups.get(e.currency)??{currency:e.currency,student:amounts(),tutor:amounts()};
    const t=group[side];
    t.expected=add(t.expected,e.expected);t.recorded=add(t.recorded,e.recorded);t.outstanding=add(t.outstanding,e.balance);t.excess=add(t.excess,e.excess??(e.balance!==null?0:null));
    if(e.balance===null)t.unknownBalance++;
    if(e.recorded===null)t.unknownRecorded++;
    if([t.expected,t.recorded,t.outstanding,t.excess].some(v=>v!==null&&!Number.isSafeInteger(v)))return {status:"incomplete"};
    groups.set(e.currency,group);
  }
  return {status:"ready",count,currencies:[...groups.values()].sort((a,b)=>a.currency.localeCompare(b.currency)),studentWaived,tutorWaived,studentExceptions,tutorExceptions,studentUnknown,tutorUnknown,studentUnknownRecorded,tutorUnknownRecorded};
}
