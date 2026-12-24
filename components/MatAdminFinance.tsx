import type { ReactNode } from "react";
import Link from "next/link";
import { adminFinanceHref, type AdminFinanceView } from "@/lib/admin-finance-view";
import { FINANCE_PAGE_SIZE, financeLabel, financeTotals, money, paymentStates, payoutStates, relation, sessionValue, validMoney, type FinanceLine } from "@/lib/session-finance";
import { formatDateTimeInTimeZone, normalizeTimeZone } from "@/lib/time-zone";
import "./mat-finance.css";

type Props = { rows: FinanceLine[]; count: number | null; error: boolean; view: AdminFinanceView; timeZone?: string | null; overview?: ReactNode };
export default function MatAdminFinance({ rows, count, error, view, timeZone, overview }: Props) {
  const { side, page, status, currency, engagement, tutor, invalid } = view;
  const student = side === "student";
  const states = student ? paymentStates : payoutStates;
  const totals = financeTotals(rows, side);
  const totalPages = count === null ? null : Math.max(1, Math.ceil(count / FINANCE_PAGE_SIZE));
  const scoped = Boolean(engagement || tutor);
  const href = (p: number, s = status, k = side) => adminFinanceHref(view,p,s,k);
  const reset = `/admin/finance?side=${side}`;
  return <div className="mat-finance mat-admin-finance">
    <header className="mat-finance-head"><div><h1>Finance</h1><p>Track student payments and tutor payouts for completed lessons.</p></div><Link className="mat-finance-link" href="/admin/sessions?view=payments">Session payment review →</Link></header>
    {overview}
    <nav className="mat-admin-finance-tabs" aria-label="Finance section">{(["student", "tutor"] as const).map(k => <Link key={k} aria-current={side === k ? "page" : undefined} href={href(1,"all",k)}>{k === "student" ? "Student payments" : "Tutor payouts"}</Link>)}</nav>
    <div className="mat-admin-finance-controls">
      <nav className="mat-finance-filters" aria-label="Filter financial status">{["all", ...states].map(s => <Link key={s} href={href(1,s)} aria-current={status === s ? "page" : undefined}>{s === "all" ? "All records" : s === "untracked" ? "Untracked" : financeLabel(s,side)}</Link>)}</nav>
      <form method="get" action="/admin/finance" className="mat-admin-finance-filter">
        <input type="hidden" name="side" value={side}/><input type="hidden" name="status" value={status}/>
        {engagement && <input type="hidden" name="engagement" value={engagement}/>}{tutor && <input type="hidden" name="tutor" value={tutor}/>}
        <label htmlFor="finance-currency">Currency (optional)</label><input id="finance-currency" name="currency" defaultValue={currency ?? ""} placeholder="e.g. GBP, INR" pattern="[A-Za-z]{3}" maxLength={3}/><button type="submit">Filter</button>
        {(currency || scoped || status !== "all") && <Link href={reset}>Clear filters</Link>}
      </form>
      {scoped && <p className="mat-finance-note">Showing records for the selected {student ? "tutoring course" : "session tutor"} only. <Link href={reset}>Show all {student ? "student payments" : "tutor payouts"}</Link></p>}
    </div>
    {invalid ? <p className="mat-finance-note" role="alert">A finance filter is invalid. No records or totals are displayed. <Link href={reset}>Reset filters</Link></p> : error ? <p className="mat-finance-note" role="alert">Financial records could not be loaded. No totals are displayed. Please refresh.</p> : <>
      <div className="mat-admin-finance-scope"><h2>Page summary</h2><span>{rows.length} displayed{count === null ? "" : ` of ${count} matching`} · Not account-wide totals</span></div>
      <section className="mat-finance-summary" aria-label="Displayed records totals by currency">
        <div className="mat-finance-card mat-admin-finance-primary"><span>{student ? "Payments recorded" : "Payouts recorded"}</span>{totals.currencies.length ? totals.currencies.map(([c,t]) => <strong key={c}>{money(t.recorded,c)} <small>{c}</small></strong>) : <strong>—</strong>}</div>
        <div className="mat-finance-card"><span>{student ? "Estimated unpaid" : "Estimated awaiting payout"}</span>{totals.currencies.length ? totals.currencies.map(([c,t]) => <strong key={c}>{money(t.outstanding,c)} <small>{c}</small></strong>) : <strong>—</strong>}</div>
        <div className="mat-finance-card"><span>Records needing review</span><strong>{totals.review}</strong><small>Partial, excess or untracked financial records</small></div>
      </section>
      <section className="mat-finance-table-card" aria-labelledby="admin-finance-records">
        <div className="mat-finance-table-head"><h2 id="admin-finance-records">{student ? "Student payment records" : "Tutor payout records"}</h2><span>{count === null ? `${rows.length} shown` : `${count} matching records`}</span></div>
        {!rows.length ? <p className="mat-finance-empty">No completed sessions match this view.</p> : <div className="mat-admin-finance-list">{rows.map(row => {
          const e = relation(row.tutoring_engagements), learner = relation(e?.students);
          const tutorName = student ? null : relation(row.session_tutor)?.name ?? "Tutor not recorded";
          const state = student ? row.payment_status : row.tutor_payout_status;
          const rate = student ? row.student_rate : row.tutor_rate;
          const actual = student ? row.amount_paid : row.tutor_payout_amount;
          const waived = state === (student ? "waived" : "not_applicable");
          const value = sessionValue(rate,row.duration_minutes);
          const recordUrl = `/admin/sessions/${encodeURIComponent(row.id)}#${student ? "payment" : "tutor-payout"}`;
          return <article className="mat-admin-finance-row" key={row.id}>
            <div className="mat-admin-finance-topic"><strong>{row.topic || "Untitled session"}</strong><small>{[tutorName, learner?.name, e?.subject].filter(Boolean).join(" · ") || "Student not recorded"}</small><small>{formatDateTimeInTimeZone(row.completed_at || row.scheduled_for, timeZone)} · {row.duration_minutes} min</small></div>
            <div className="mat-admin-finance-value"><span>{state === "paid" ? "Recorded amount" : waived ? "Not chargeable" : "Estimated session value"}</span><strong>{state === "paid" ? money(validMoney(actual),row.currency) : waived ? "—" : money(value,row.currency)}</strong>{row.currency && <small>{row.currency}</small>}</div>
            <div className="mat-admin-finance-action"><span className={`mat-finance-state ${state === "paid" ? "is-paid" : state === "unpaid" ? "is-unpaid" : ""}`}>{financeLabel(state,side)}</span><Link href={recordUrl}>{student ? "Review payment" : "Review payout"} →</Link></div>
            <details className="mat-admin-finance-details"><summary>Calculation details</summary><dl><div><dt>Hourly rate</dt><dd>{money(validMoney(rate),row.currency)}</dd></div><div><dt>Expected session value</dt><dd>{waived ? "—" : money(value,row.currency)}</dd></div><div><dt>Recorded amount</dt><dd>{state === "paid" ? money(validMoney(actual),row.currency) : "—"}</dd></div></dl></details>
          </article>;
        })}</div>}
        <nav className="mat-finance-pagination" aria-label="Financial record pages">{page > 1 && <Link href={href(page-1)}>← Previous</Link>}<span>Page {page}{totalPages !== null ? ` of ${totalPages}` : ""}</span>{(totalPages !== null ? page < totalPages : rows.length === FINANCE_PAGE_SIZE) && <Link href={href(page+1)}>Next →</Link>}</nav>
      </section>
    </>}
    <details className="mat-admin-finance-explanation"><summary>How financial records work</summary><p>These are internal records of completed sessions, not invoices, bank balances or profit. Expected amounts use the saved session hourly rate × duration. Recorded amounts are entered after a payment or payout is verified. No money is transferred here. Totals cover only the displayed page and are grouped by currency. Waived or not-applicable records are excluded. Known partial-receipt and payout shortfalls are included in estimates. Refunds, currency conversion and full transaction history are not supported. Dates use {normalizeTimeZone(timeZone)}.</p><Link href="/admin/business-intelligence">Business reports →</Link></details>
  </div>;
}
