import { FINANCE_PAGE_SIZE, reconcileStudentReceipt, reconcileTutorPayout, type FinanceLine } from "./session-finance";
import type { AdminFinanceView } from "./admin-finance-view";
export const ADMIN_FINANCE_LIMIT = 20000;
export const ADMIN_FINANCE_BATCH = 200;
export type AdminFinanceRow = FinanceLine & {status: string; engagement_id?: string | null; tutor_id?: string | null};
type Result = {data: unknown; count: number | null; error: unknown};
export function checkedFinanceSlice(result: Result, offset: number, size: number, view?: AdminFinanceView): AdminFinanceRow[] {
  if (result.error != null || typeof result.count !== "number" || !Number.isSafeInteger(result.count) || result.count < 0 || !Number.isSafeInteger(offset) || offset < 0 || !Number.isSafeInteger(size) || size < 1 || !Array.isArray(result.data) || result.data.length !== Math.min(size, Math.max(0,result.count-offset))) throw new Error("Financial records incomplete.");
  const ids = new Set<string>();
  for (const row of result.data) {
    if (!row || typeof row.id !== "string" || !row.id || ids.has(row.id) || row.status !== "completed" || (view && (view.invalid || (view.currency && row.currency !== view.currency) || (view.engagement && row.engagement_id !== view.engagement) || (view.tutor && row.tutor_id !== view.tutor) || (view.status !== "all" && (view.side === "student" ? row.payment_status : row.tutor_payout_status) !== view.status)))) throw new Error("Financial record scope mismatch.");
    ids.add(row.id);
  }
  return result.data as AdminFinanceRow[];
}
export function checkedLedger(result: Result, view: AdminFinanceView) {
  if (view.invalid || (typeof result.count === "number" && view.page > Math.max(1,Math.ceil(result.count/FINANCE_PAGE_SIZE)))) throw new Error("Invalid ledger page.");
  return checkedFinanceSlice(result,(view.page-1)*FINANCE_PAGE_SIZE,FINANCE_PAGE_SIZE,view);
}
export async function loadFinanceHistory(fetchPage: (from: number,to: number)=>PromiseLike<Result>) {
  const first = await fetchPage(0,ADMIN_FINANCE_BATCH-1);
  if (typeof first.count !== "number" || first.count > ADMIN_FINANCE_LIMIT) throw new Error("Financial history exceeds supported size or count unavailable.");
  const rows = [...checkedFinanceSlice(first,0,ADMIN_FINANCE_BATCH)];
  const ids = new Set(rows.map(r=>r.id));
  // Limit in-flight page reads to four. Validate and append in offset order.
  const count = first.count;
  for (let start=ADMIN_FINANCE_BATCH;start<count;start+=4*ADMIN_FINANCE_BATCH) {
    const offsets = Array.from({length: Math.min(4, Math.ceil((count-start)/ADMIN_FINANCE_BATCH))}, (_,i)=>start+i*ADMIN_FINANCE_BATCH);
    const pages = await Promise.all(offsets.map(from=>fetchPage(from,from+ADMIN_FINANCE_BATCH-1)));
    for (const [i,next] of pages.entries()) {
      if (next.count!==count) throw new Error("Financial history changed while loading.");
      for (const row of checkedFinanceSlice(next,offsets[i],ADMIN_FINANCE_BATCH)) {
        if(ids.has(row.id)) throw new Error("Duplicate financial record.");
        ids.add(row.id); rows.push(row);
      }
    }
  }
  return rows;
}
export function financeHistoryScope(rows: readonly AdminFinanceRow[] | null, key: "engagement_id" | "tutor_id", id: string): AdminFinanceRow[] | null {
  if (!rows || !id || rows.some(row => row[key] !== null && (typeof row[key] !== "string" || !row[key]))) return null;
  return rows.filter(row => row[key] === id);
}
export function adminFinanceEntry(row: FinanceLine,side: "student"|"tutor") {
  const e=side==="student"?reconcileStudentReceipt(row):reconcileTutorPayout(row);
  const state=side==="student"?row.payment_status:row.tutor_payout_status;
  const labels={waived:side==="student"?"Waived / free":"Not applicable",unpaid:side==="student"?"Unpaid":"Awaiting payout",settled:"Recorded in full",partial:"Partially paid",excess:"Excess recorded",review:"Needs review"};
  return {...e,label:labels[e.kind], recorded:e.currency && state==="paid" ? e.received : e.kind==="unpaid" ? 0 : null};
}
export function financeTeachingDate(value: string|null|undefined) {
  return typeof value==="string" && Number.isFinite(Date.parse(value)) ? value : null;
}
