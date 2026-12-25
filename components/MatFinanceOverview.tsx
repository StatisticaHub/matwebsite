import { FINANCE_OVERVIEW_LIMIT, type FinanceOverview } from "@/lib/finance-overview";
import { money } from "@/lib/session-finance";

export default function MatFinanceOverview({ overview }: {overview: FinanceOverview}) {
  if (overview.status !== "ready") return <section className="mat-finance-note" role="alert"><h2>Completed-session overview unavailable</h2><p>{overview.status === "incomplete" ? `The response is incomplete or exceeds ${FINANCE_OVERVIEW_LIMIT} sessions. Totals are withheld; larger histories require a database aggregate.` : "Financial data could not be loaded reliably, or exceeds the supported review size. Refresh to retry."} The detailed ledger below remains separate.</p></section>;
  const amount = (value: number|null, currency: string) => value === null ? "—" : money(value / 100, currency);
  return <section className="mat-finance-table-card" aria-labelledby="mat-finance-overview-title">
    <div className="mat-finance-table-head"><div><span>All time · all completed sessions</span><h2 id="mat-finance-overview-title">Financial overview</h2></div><span>{overview.count} completed sessions · independent of ledger filters</span></div>
    <div className="mat-finance-summary" style={{padding:"0 18px",margin:"0 0 16px"}}>
      <div className="mat-finance-card"><span>Known student receipts</span>{overview.currencies.length ? overview.currencies.map(c=><strong key={c.currency}>{amount(c.student.recorded,c.currency)} <small>{c.currency}</small></strong>) : <strong>—</strong>}</div>
      <div className="mat-finance-card"><span>Known tutor payouts</span>{overview.currencies.length ? overview.currencies.map(c=><strong key={c.currency}>{amount(c.tutor.recorded,c.currency)} <small>{c.currency}</small></strong>) : <strong>—</strong>}</div>
      <div className="mat-finance-card"><span>Known receipts less known payouts</span>{overview.currencies.length ? overview.currencies.map(c=><strong key={c.currency}>{amount(c.student.recorded === null || c.tutor.recorded === null ? null : c.student.recorded-c.tutor.recorded,c.currency)} <small>{c.currency}</small></strong>) : <strong>—</strong>}<small>Before other costs; not profit or bank balance</small></div>
    </div>
    {(overview.studentUnknown > 0 || overview.tutorUnknown > 0 || overview.studentUnknownRecorded > 0 || overview.tutorUnknownRecorded > 0) && <p className="mat-finance-note" role="status">Known amounts only. {overview.studentUnknown} student fee record(s) and {overview.tutorUnknown} tutor payout record(s) have an unknown balance. Recorded amounts are unknown for {overview.studentUnknownRecorded} student and {overview.tutorUnknownRecorded} tutor records. Review before relying on subtotals.</p>}
    {overview.currencies.length > 0 ? <div className="mat-finance-scroll" role="region" aria-label="Completed session totals by currency" tabIndex={0}>
      <table><thead><tr><th scope="col">Currency / side</th><th scope="col">Known expected</th><th scope="col">Recorded</th><th scope="col">Known outstanding</th><th scope="col">Known excess</th><th scope="col">Unknown balances / receipts or payouts</th></tr></thead><tbody>
        {overview.currencies.flatMap(c => (["student","tutor"] as const).map(side => <tr key={`${c.currency}-${side}`}><th scope="row">{c.currency} · {side === "student" ? "Student fees" : "Tutor costs"}</th><td>{amount(c[side].expected,c.currency)}</td><td>{amount(c[side].recorded,c.currency)}</td><td>{amount(c[side].outstanding,c.currency)}</td><td>{amount(c[side].excess,c.currency)}</td><td>{c[side].unknownBalance} / {c[side].unknownRecorded}</td></tr>))}
      </tbody></table>
    </div> : <p className="mat-finance-empty">No non-waived financial amounts in supported currencies are available for this overview.</p>}
    <p className="mat-finance-footnote">Waived student sessions: {overview.studentWaived}. Not-applicable tutor payouts: {overview.tutorWaived}. Student reconciliation exceptions: {overview.studentExceptions}. Tutor reconciliation exceptions: {overview.tutorExceptions}.</p>
    <p className="mat-finance-footnote">A dash means no known amount in this currency and side, not zero. Based on the existing single-receipt and single-payout session fields. Totals are not payment-date cash flow, invoices or accounts; no refunds, overheads, tax or currency conversion are included. The ledger below is a separately loaded view.</p>
  </section>;
}
