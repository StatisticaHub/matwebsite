import { monthlyPayouts, type MonthlyPayoutRow } from "@/lib/manual-payout";
import { billingPeriod, UNDATED_BILLING } from "@/lib/billing-preview";
import { money } from "@/lib/session-finance";
import "./mat-student-payments.css";

export default function MatMonthlyPayouts({rows,tutor,month}: {rows: MonthlyPayoutRow[] | null; tutor: string; month?: string}) {
  let groups: ReturnType<typeof monthlyPayouts> | null = null;
  if (rows !== null) { try { groups = monthlyPayouts(rows,tutor); } catch { /* Fail closed. */ } }
  const months = [...new Set(groups?.map(g=>g.month) ?? [])];
  const selected = billingPeriod(month,months);
  const label = (v: string) => v === UNDATED_BILLING ? "Completion date needs review" : v;
  return <section className="mat-finance-table-card" aria-label="Monthly tutor remuneration">
    <div className="mat-finance-table-head"><h2>Monthly tutor remuneration</h2><span>Read-only reconciliation</span></div>
    <p>Completed sessions for the selected recorded tutor, grouped by UK teaching completion month, not transfer date. All payout states are included independently of ledger filters. No transfers are initiated and no cross-session credits or currency conversion are applied.</p>
    {groups === null ? <p role="alert">Complete payout history could not be verified. No monthly totals shown.</p> : !groups.length ? <p>No completed sessions recorded for this tutor.</p> : <>
      <form method="get" action="/admin/finance" className="mat-admin-finance-filter"><input type="hidden" name="side" value="tutor"/><input type="hidden" name="tutor" value={tutor}/><label>Teaching month <select name="month" defaultValue={selected ?? ""}><option value="" disabled>Select month</option>{months.map(m=><option key={m} value={m}>{label(m)}</option>)}</select></label><button type="submit">View month</button></form>
      {selected === null ? <p role="alert">Select an available month.</p> : groups.filter(g=>g.month===selected).map(g=>{
        const amount=(n:number|null)=>n===null || !g.currency ? "Not verified" : money(n/100,g.currency);
        return <details key={g.currency ?? "unknown"} className="mat-finance-card" open><summary><strong>{g.currency ?? "Currency needs review"} · {g.sessions} sessions</strong></summary><p>{g.zero} zero-rate · {g.partial} partial · {g.excess} excess · {g.review} unreconciled. Totals contain known amounts only; review incomplete records separately.</p><dl><div><dt>Known expected remuneration</dt><dd>{amount(g.knownCost)}</dd></div><div><dt>Known recorded transfers</dt><dd>{amount(g.recorded)}</dd></div><div><dt>Known remaining obligation</dt><dd><strong>{amount(g.remaining)}</strong></dd></div></dl></details>;
      })}
    </>}
  </section>;
}
