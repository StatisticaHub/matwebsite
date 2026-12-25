import Link from "next/link";
import { billingPeriod, billingPreview, UNDATED_BILLING } from "@/lib/billing-preview";
import { money, type FinanceLine } from "@/lib/session-finance";
import "./mat-student-payments.css";

export default function MatBillingPreview({rows, month, engagement}: {rows: FinanceLine[] | null; month?: string; engagement?: string}) {
  const admin = Boolean(engagement);
  let periods: ReturnType<typeof billingPreview> | null = null;
  if (rows !== null) { try { periods = billingPreview(rows); } catch { /* Fail closed. */ } }
  const selected = periods ? billingPeriod(month, periods.map(p => p.period)) : null;
  const current = periods?.find(p => p.period === selected);
  const label = (period: string) => period === UNDATED_BILLING ? "Completion date missing / invalid" : period;
  return <section className="mat-finance-table-card" aria-label="Monthly billing preview">
    <div className="mat-finance-table-head"><h2>Monthly billing preview</h2><span>Not an issued invoice</span></div>
    <p className="mat-finance-note">Completed sessions only, grouped by recorded completion month in UK time. Includes all session payment states, independently of the history filters. Amounts are estimates from saved session rates and recorded receipts, not new charges. No cross-session credits or currency conversion.</p>
    {periods === null ? <p role="alert">Complete billing history could not be verified. No billing totals are shown.</p> : !periods.length ? <p>No completed sessions are recorded in this scope.</p> : <>
      <form method="get" action={admin ? "/admin/finance" : "/portal/payments"} className="mat-admin-finance-filter">
        {admin && <><input type="hidden" name="side" value="student"/><input type="hidden" name="engagement" value={engagement}/></>}
        <label>Billing period <select name="month" defaultValue={selected ?? ""}><option value="" disabled>Select period</option>{periods.map(p => <option key={p.period} value={p.period}>{label(p.period)}</option>)}</select></label><button type="submit">View period</button>
      </form>
      {!current ? <p role="alert">Select an available billing period. No amounts are shown for an invalid period.</p> : <>
        {current.period === UNDATED_BILLING && <p role="alert">These records have no verified completion month. Review before billing.</p>}
        {current.groups.map(g => {
          const hasKnown = g.lines.length > g.review;
          const amount = (n: number | null) => n === null || !g.currency ? "Not verified" : money(n / 100, g.currency);
          return <details className="mat-finance-card" key={g.currency ?? "unknown"} open>
            <summary><strong>{g.currency ?? "Currency needs review"} · {g.lines.length} sessions</strong></summary>
            <p>{g.review ? `${g.review} unreconciled session(s) excluded from known amounts. ` : ""}{g.waived} waived session(s). {g.excess > 0 && "Excess receipts require review; not offset against other lessons."}</p>
            <dl><div><dt>Known tuition fees</dt><dd>{amount(hasKnown ? g.fee : null)}</dd></div><div><dt>Known recorded receipts</dt><dd>{amount(hasKnown ? g.received : null)}</dd></div><div><dt>Known remaining balance</dt><dd><strong>{amount(hasKnown ? g.due : null)}</strong></dd></div><div><dt>Known excess receipts</dt><dd>{amount(hasKnown ? g.excess : null)}</dd></div></dl>
            {g.lines.length > 100 && <p>First 100 session lines shown; totals cover all {g.lines.length} sessions in this group. Use session payment history for other records.</p>}
            <div className="mat-payment-list">{g.lines.slice(0,100).map(line => <article className="mat-payment-row" key={line.id}><div><strong>{line.topic}</strong><p>{line.completedAt ? new Intl.DateTimeFormat("en-GB", {dateStyle:"medium",timeZone:"Europe/London"}).format(new Date(line.completedAt)) : "Date needs review"}</p></div><div><span>Fee: {amount(line.fee)}</span><br/><span>Received: {amount(line.received)}</span><br/><strong>Remaining: {amount(line.due)}</strong><p>{line.kind === "review" ? "Needs review" : line.kind === "waived" ? "Waived" : line.kind === "excess" ? `Excess: ${amount(line.excess)}` : line.kind === "partial" ? "Partial receipt" : line.kind === "settled" ? "Settled" : "Unpaid / no fee"}</p>{admin && <Link href={`/admin/sessions/${encodeURIComponent(line.id)}#payment`}>Review session payment</Link>}</div></article>)}</div>
          </details>;
        })}
      </>}
    </>}
  </section>;
}
