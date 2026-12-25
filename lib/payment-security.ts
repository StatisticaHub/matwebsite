import { expectedStudentMinorUnits, receiptMinorUnits, receiptIsLocked, payoutIsLocked } from "./session-finance";
import { billingMonth, UNDATED_BILLING } from "./billing-preview";
import { ADMIN_FINANCE_LIMIT } from "./admin-finance-reconciliation";
import { REPORTING_FIELDS, type ReportingRow } from "./financial-reporting";

// Compare the financial state in the same UPDATE as a session status change.
export const financialGuardFields = ["status","completed_at","engagement_id","tutor_id","scheduled_for","duration_minutes","currency","student_rate","tutor_rate","payment_status","amount_paid","paid_at","payment_method","payment_reference","tutor_payout_status","tutor_payout_amount","tutor_paid_at","tutor_payment_method","tutor_payment_reference"] as const;
export type FinancialGuard = Record<typeof financialGuardFields[number], unknown>;
export function guardSessionTransition(row: FinancialGuard, nextStatus: string, plannedOnly = false): boolean {
  for (const key of financialGuardFields) {
    const value = row[key];
    if (value !== null && typeof value !== "string" && !(typeof value === "number" && Number.isFinite(value))) throw new Error("Incomplete financial snapshot. Reload the session.");
  }
  if (!["planned","completed","cancelled","no_show"].includes(String(row.status)) || !["planned","completed","cancelled","no_show"].includes(nextStatus)) throw new Error("Invalid session status.");
  if (plannedOnly && row.status !== "planned") throw new Error("Only planned sessions can use this workflow.");
  const locked = receiptIsLocked(row as Parameters<typeof receiptIsLocked>[0]) || payoutIsLocked(row as Parameters<typeof payoutIsLocked>[0]);
  if (locked && (plannedOnly || row.status !== "completed" || nextStatus !== row.status)) throw new Error("Recorded financial evidence requires administrator review before changing session status.");
  return locked;
}

export const issueLabels = {
  missing_completion: "Missing or invalid completion date", invalid_obligation: "Missing or invalid rate, duration or currency", unknown_state: "Untracked or invalid financial state", invalid_transfer: "Paid state without positive valid amount", missing_evidence: "Missing or invalid transfer date, method or reference", unexpected_evidence: "Transfer evidence on a non-paid record", invalid_zero_payout: "No remuneration status without an explicit zero rate", partial: "Partial recorded transfer", excess: "Excess recorded transfer", possible_duplicate: "Potential duplicate reference (case-insensitive)", missing_tutor: "Missing session tutor", missing_course: "Missing session course",
} as const;
type Issue = keyof typeof issueLabels;
type Side = "student" | "tutor";
export type SecurityRow = ReportingRow & {engagement_id?: string | null; tutor_id?: string | null};
export function reconciliationExceptions(rows: readonly SecurityRow[], now: Date) {
  if (!Number.isFinite(now.getTime()) || !Array.isArray(rows) || rows.length > ADMIN_FINANCE_LIMIT) throw new Error("Reconciliation history unavailable.");
  const ids = new Set<string>();
  const issues = new Map<string,{id:string;side:Side;reasons:Set<Issue>}>();
  const refs = new Map<string,string[]>();
  const mark = (id:string, side:Side, reason:Issue) => {const key = `${side}/${id}`;const item=issues.get(key)??{id,side,reasons:new Set<Issue>()};item.reasons.add(reason);issues.set(key,item);};
  const dayFormat = new Intl.DateTimeFormat("en-GB",{timeZone:"Europe/London",year:"numeric",month:"2-digit",day:"2-digit"});
  const ukDay=(date:Date)=>{const parts=dayFormat.formatToParts(date);return ["year","month","day"].map(type=>parts.find(p=>p.type===type)!.value.padStart(type==="year"?4:2,"0")).join("-");};
  const today=ukDay(now);
  const validDate = (v:unknown) => typeof v === "string" && billingMonth(v) !== UNDATED_BILLING && ukDay(new Date(v)) <= today;
  for (const row of rows) {
    if (!row || typeof row.id !== "string" || !row.id || ids.has(row.id) || row.status !== "completed") throw new Error("Invalid reconciliation scope.");
    if ((REPORTING_FIELDS+",engagement_id,tutor_id").split(",").some(key=>!Object.prototype.hasOwnProperty.call(row,key)||(row as unknown as Record<string,unknown>)[key]===undefined)) throw new Error("Incomplete reconciliation record.");
    ids.add(row.id);
    for (const side of ["student","tutor"] as const) {
      const student=side==="student", state=student?row.payment_status:row.tutor_payout_status, raw=student?row.amount_paid:row.tutor_payout_amount, date=student?row.paid_at:row.tutor_paid_at, ref=student?row.payment_reference:row.tutor_payment_reference, method=student?row.payment_method:row.tutor_payment_method, rate=student?row.student_rate:row.tutor_rate;
      const expected=expectedStudentMinorUnits(rate,row.duration_minutes,row.currency), amount=receiptMinorUnits(raw), waived=state===(student?"waived":"not_applicable");
      const evidence=raw!=null||date!=null||Boolean(ref)||Boolean(method);
      if (!validDate(row.completed_at)) mark(row.id,side,"missing_completion");
      if (!row.engagement_id) mark(row.id,side,"missing_course");
      if (!student&&!row.tutor_id) mark(row.id,side,"missing_tutor");
      if (expected===null) mark(row.id,side,"invalid_obligation");
      if (state!=="paid"&&state!=="unpaid"&&!waived) mark(row.id,side,"unknown_state");
      if (!student&&waived&&(expected!==0||receiptMinorUnits(rate)!==0)) mark(row.id,side,"invalid_zero_payout");
      if (state!=="paid"&&evidence) mark(row.id,side,"unexpected_evidence");
      if (state==="paid") {
        if (amount===null||amount<=0) mark(row.id,side,"invalid_transfer");
        const allowed=student?["bank_transfer","card","cash","paypal","other"]:["bank_transfer","cash","paypal","other"];
        if (!validDate(date)||typeof ref!=="string"||!ref.trim()||typeof method!=="string"||!allowed.includes(method)) mark(row.id,side,"missing_evidence");
        if (amount!==null&&amount>0&&expected!==null) {if(amount<expected)mark(row.id,side,"partial");if(amount>expected)mark(row.id,side,"excess");}
      }
      // Flag possible matches across all currencies and methods on the same side;
      // these may be legitimate legacy references and must be manually reviewed.
      if(typeof ref==="string"&&ref.trim()) {const key=`${side}/${ref.trim().toLowerCase()}`;const list=refs.get(key)??[];list.push(row.id);refs.set(key,list);}
    }
  }
  for(const [key,list] of refs) if(list.length>1) for(const id of list)mark(id,key.startsWith("student/")?"student":"tutor","possible_duplicate");
  const all=[...issues.values()].map(v=>({...v,reasons:[...v.reasons]}));
  return {sessions:ids.size,affectedSessions:new Set(all.map(v=>v.id)).size,entries:all.length,counts:Object.fromEntries(Object.keys(issueLabels).map(k=>[k,all.filter(v=>v.reasons.includes(k as Issue)).length])) as Record<Issue,number>,preview:all.slice(0,100)};
}
