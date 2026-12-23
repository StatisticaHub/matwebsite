import Link from "next/link";
import MatTutorEarnings from "./MatTutorEarnings";
import { FINANCE_PAGE_SIZE, financeLabel, financeTotals, money, paymentStates, payoutStates, relation, sessionValue, validMoney, type FinanceLine } from "@/lib/session-finance";
import { formatDateTimeInTimeZone, normalizeTimeZone } from "@/lib/time-zone";
import "./mat-finance.css";

type Props = {
  rows: FinanceLine[]; count: number | null; error: boolean; page: number; status: string;
  side: "student" | "tutor"; role: "admin" | "student" | "tutor"; path: string; timeZone?: string | null;
};
export default function MatFinanceLedger({ rows, count, error, page, status, side, role, path, timeZone }: Props) {
  if (role === "tutor") return <MatTutorEarnings rows={rows} count={count} error={error} page={page} status={status} path={path} timeZone={timeZone}/>;
  const admin = role === "admin";
  const states = side === "student" ? paymentStates : payoutStates;
  const totals = financeTotals(rows, side);
  const href = (p: number, s = status, k = side) => `${path}?${new URLSearchParams({ page: String(p), status: s, ...(admin ? { side: k } : {}) })}`;
  const title = admin ? "Finance" : side === "student" ? "My payments" : "My earnings";
  const totalPages = count === null ? null : Math.max(1, Math.ceil(count / FINANCE_PAGE_SIZE));
  return <div className="mat-finance">
    <header className="mat-finance-head">
      <div><span className="mat-finance-kicker">{admin ? "Management workspace" : side === "student" ? "Learning workspace" : "Teaching workspace"}</span><h1>{title}</h1><p>Completed tutoring sessions and their recorded financial status.</p></div>
      {admin ? <Link className="mat-finance-link" href="/admin/business-intelligence">Business reports →</Link> : role === "student" ? <a className="mat-finance-link" href="/portal/open">← Learning workspace</a> : <Link className="mat-finance-link" href="/tutor/sessions">Teaching sessions →</Link>}
    </header>
    <p className="mat-finance-note">These are existing session records, not bank balances or invoices. {admin ? "Use a session record to register a verified payment or payout. No money is transferred here." : "Recorded amounts are confirmed by MAT. Contact MAT if a record is missing or incorrect."}</p>
    {admin && <nav className="mat-finance-tabs" aria-label="Finance section">{(["student", "tutor"] as const).map(k => <Link key={k} aria-current={side === k ? "page" : undefined} href={href(1, "all", k)}>{k === "student" ? "Student payments" : "Tutor payouts"}</Link>)}</nav>}
    <nav className="mat-finance-filters" aria-label="Filter payment status">{["all", ...states].map(s => <Link key={s} href={href(1, s)} aria-current={status === s ? "page" : undefined}>{s === "all" ? "All records" : financeLabel(s, side)}</Link>)}</nav>
    {error ? <div role="alert" className="mat-finance-note">Financial records could not be loaded. No totals are displayed. Please refresh or contact MAT.</div> : <>
      <section aria-label="Current page totals" className="mat-finance-summary">
        <div className="mat-finance-card"><span>{side === "student" ? "Received / paid" : "Payouts recorded"} · shown records</span>{totals.currencies.length ? totals.currencies.map(([c,t]) => <strong key={c}>{money(t.recorded,c)}</strong>) : <strong>—</strong>}</div>
        <div className="mat-finance-card"><span>{side === "student" ? "Estimated unpaid" : "Estimated awaiting payout"} · shown records</span>{totals.currencies.length ? totals.currencies.map(([c,t]) => <strong key={c}>{money(t.outstanding,c)}</strong>) : <strong>—</strong>}</div>
        <div className="mat-finance-card"><span>Records needing review · shown records</span><strong>{totals.review}</strong></div>
      </section>
      <section className="mat-finance-table-card" aria-labelledby="finance-records-title">
        <div className="mat-finance-table-head"><h2 id="finance-records-title">{side === "student" ? "Payment records" : "Payout records"}</h2><span>{count === null ? `${rows.length} shown` : `${count} matching records`}</span></div>
        {!rows.length ? <p className="mat-finance-empty">No completed sessions match this view.</p> : <div className="mat-finance-scroll" role="region" aria-label="Financial records table" tabIndex={0}><table><thead><tr><th scope="col">Session</th><th scope="col">Duration</th><th scope="col">Session value*</th><th scope="col">Recorded amount</th><th scope="col">Status</th>{admin && <th scope="col">Manage</th>}</tr></thead><tbody>{rows.map(row => {
          const e = relation(row.tutoring_engagements), student = relation(e?.students);
          const state = side === "student" ? row.payment_status : row.tutor_payout_status;
          const tutorName = admin && side === "tutor" ? relation(row.session_tutor)?.name ?? "Tutor not recorded" : null;
          const rate = side === "student" ? row.student_rate : row.tutor_rate;
          const actual = side === "student" ? row.amount_paid : row.tutor_payout_amount;
          const waived = state === (side === "student" ? "waived" : "not_applicable");
          return <tr key={row.id}><td><strong>{row.topic}</strong><small>{[tutorName, student?.name, e?.subject, formatDateTimeInTimeZone(row.completed_at || row.scheduled_for, timeZone)].filter(Boolean).join(" · ")}</small></td><td>{row.duration_minutes} min</td><td>{waived ? "—" : money(sessionValue(rate,row.duration_minutes),row.currency)}</td><td>{state === "paid" ? money(validMoney(actual),row.currency) : "—"}</td><td><span className={`mat-finance-state ${state === "paid" ? "is-paid" : state === "unpaid" ? "is-unpaid" : ""}`}>{financeLabel(state,side)}</span></td>{admin && <td><Link href={`/admin/sessions/${encodeURIComponent(row.id)}`}>Manage record →</Link></td>}</tr>;
        })}</tbody></table></div>}
        <p className="mat-finance-footnote">* Session value = recorded hourly rate × duration. Totals cover only the records on this page, grouped by currency; they are not reconciled balances. Waived and not-applicable sessions are excluded. Partial payments, refunds and currency conversions are not calculated here. Dates use {normalizeTimeZone(timeZone)}.</p>
        <nav className="mat-finance-pagination" aria-label="Financial record pages">{page > 1 && <Link href={href(page-1)}>← Previous</Link>}<span>Page {page}{totalPages !== null ? ` of ${totalPages}` : ""}</span>{(totalPages !== null ? page < totalPages : rows.length === FINANCE_PAGE_SIZE) && <Link href={href(page+1)}>Next →</Link>}</nav>
      </section>
    </>}
  </div>;
}
