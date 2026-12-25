import { billingMonth, UNDATED_BILLING } from "./billing-preview";
import { expectedStudentMinorUnits, receiptMinorUnits, type FinanceLine } from "./session-finance";
import { ADMIN_FINANCE_LIMIT } from "./admin-finance-reconciliation";

export type ReportingRow = FinanceLine & { status: string; paid_at?: string | null; tutor_paid_at?: string | null; payment_reference?: string | null; tutor_payment_reference?: string | null; payment_method?: string | null; tutor_payment_method?: string | null };
export const REPORTING_FIELDS = "id,status,duration_minutes,currency,completed_at,student_rate,payment_status,amount_paid,paid_at,payment_reference,payment_method,tutor_rate,tutor_payout_status,tutor_payout_amount,tutor_paid_at,tutor_payment_reference,tutor_payment_method";
const supported = new Set(["GBP", "USD", "CAD", "EUR", "INR"]);
type Totals = { expected: number | null; recorded: number | null; outstanding: number | null; excess: number | null; unknownExpected: number; unknownRecorded: number; unknownBalance: number; review: number };
const totals = (): Totals => ({expected:null,recorded:null,outstanding:null,excess:null,unknownExpected:0,unknownRecorded:0,unknownBalance:0,review:0});
type TeachingGroup = {month:string;currency:string;sessions:number;student:Totals;tutor:Totals};
type CashGroup = {month:string;currency:string;side:"student"|"tutor";entries:number;recorded:number|null;unknown:number;review:number};
export type FinancialReport = { teaching:TeachingGroup[];cash:CashGroup[];sessions:number };
function add(a:number|null,b:number|null):number|null {
  if(b===null)return a;
  const n=(a??0)+b;
  if(!Number.isSafeInteger(n))throw new Error("Financial report exceeds safe precision.");
  return n;
}
function entry(row:ReportingRow,side:"student"|"tutor",currency:string) {
  const student=side==="student";
  const rate=student?row.student_rate:row.tutor_rate;
  const state=student?row.payment_status:row.tutor_payout_status;
  const raw=student?row.amount_paid:row.tutor_payout_amount;
  const date=student?row.paid_at:row.tutor_paid_at;
  const reference=student?row.payment_reference:row.tutor_payment_reference;
  const method=student?row.payment_method:row.tutor_payment_method;
  const nominal=expectedStudentMinorUnits(rate,row.duration_minutes,row.currency);
  const amount=receiptMinorUnits(raw);
  const metadata=date!=null||Boolean(reference)||Boolean(method);
  const noTransfer=raw==null&&!metadata;
  const waived=state===(student?"waived":"not_applicable");
  const validWaiver=waived&&noTransfer&&currency!=="unknown"&&(student||nominal===0&&receiptMinorUnits(rate)===0);
  const expected=validWaiver?0:waived?null:nominal;
  const recorded=currency==="unknown"?null:state==="paid"&&amount!==null&&amount>0?amount:((state==="unpaid"||validWaiver)&&noTransfer)?0:null;
  const month=billingMonth(date);
  const balance=expected===null||recorded===null?null:Math.max(0,expected-recorded);
  const excess=expected===null||recorded===null?null:Math.max(0,recorded-expected);
  const review=expected===null||recorded===null||state==="paid"&&(month===UNDATED_BILLING||!reference||!method)||state==="paid"&&balance!==null&&balance>0||excess!==null&&excess>0;
  return {expected,recorded,balance,excess,review,month,cashCandidate:state==="paid"||!noTransfer||recorded===null};
}
export function buildFinancialReport(rows:readonly ReportingRow[]):FinancialReport {
  if(!Array.isArray(rows)||rows.length>ADMIN_FINANCE_LIMIT)throw new Error("Financial history unavailable.");
  const ids=new Set<string>(), teaching=new Map<string,TeachingGroup>(),cash=new Map<string,CashGroup>();
  for(const row of rows){
    if(!row||typeof row.id!=="string"||!row.id||ids.has(row.id)||row.status!=="completed")throw new Error("Financial reporting scope mismatch.");
    if(REPORTING_FIELDS.split(",").some(field=>!Object.prototype.hasOwnProperty.call(row,field)||(row as unknown as Record<string,unknown>)[field]===undefined))throw new Error("Incomplete financial reporting record.");
    ids.add(row.id);
    const currency=typeof row.currency==="string"&&supported.has(row.currency)?row.currency:"unknown";
    const month=billingMonth(row.completed_at),key=`${month}/${currency}`;
    const group=teaching.get(key)??{month,currency,sessions:0,student:totals(),tutor:totals()};teaching.set(key,group);group.sessions++;
    for(const side of ["student","tutor"] as const){
      const e=entry(row,side,currency),t=group[side];
      t.expected=add(t.expected,e.expected);t.recorded=add(t.recorded,e.recorded);t.outstanding=add(t.outstanding,e.balance);t.excess=add(t.excess,e.excess);
      if(e.expected===null)t.unknownExpected++;if(e.recorded===null)t.unknownRecorded++;if(e.balance===null)t.unknownBalance++;if(e.review)t.review++;
      if(e.cashCandidate){
        const key=`${e.month}/${currency}/${side}`, c=cash.get(key)??{month:e.month,currency,side,entries:0,recorded:null,unknown:0,review:0};cash.set(key,c);c.entries++;
        c.recorded=add(c.recorded,e.recorded);if(e.recorded===null)c.unknown++;if(e.review)c.review++;
      }
    }
  }
  const order=(a:{month:string;currency:string},b:{month:string;currency:string})=>a.month===b.month?a.currency.localeCompare(b.currency):a.month===UNDATED_BILLING?1:b.month===UNDATED_BILLING?-1:b.month.localeCompare(a.month);
  return {sessions:ids.size,teaching:[...teaching.values()].sort(order),cash:[...cash.values()].sort((a,b)=>order(a,b)||a.side.localeCompare(b.side))};
}
export function reportMoney(value:number|null):string {return value===null?"":(value/100).toFixed(2);}
// Only fixed labels, validated currency/month and computed numeric values enter the CSV.
export function financialReportCsv(report:FinancialReport):string {
  const rows:(string|number)[][]=[["basis","month_uk","currency","side","session_or_candidate_count","known_expected","known_recorded","known_outstanding","known_excess","unknown_expected_count","unknown_recorded_count","unknown_balance_count","review_count"]];
  for(const g of report.teaching)for(const side of ["student","tutor"] as const){const t=g[side];rows.push(["teaching_completion",g.month,g.currency,side,g.sessions,reportMoney(t.expected),reportMoney(t.recorded),reportMoney(t.outstanding),reportMoney(t.excess),t.unknownExpected,t.unknownRecorded,t.unknownBalance,t.review]);}
  for(const g of report.cash)rows.push(["recorded_payment_date",g.month,g.currency,g.side,g.entries,"",reportMoney(g.recorded),"","","",g.unknown,"",g.review]);
  return rows.map(row=>row.map(v=>`"${String(v).replaceAll('"','""')}"`).join(",")).join("\r\n")+"\r\n";
}
