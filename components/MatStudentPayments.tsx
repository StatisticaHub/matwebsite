import Link from "next/link";
import { checkoutQuoteLabel, type CheckoutPreview } from "@/lib/checkout-preview";
import MatBillingPreview from "@/components/MatBillingPreview";
import { FINANCE_PAGE_SIZE, money, relation, receiptMinorUnits } from "@/lib/session-finance";
import { feeRate, matchesPayment, paymentEntry, paymentFilters, paymentLabels, summarizePayments, type StudentFee, type StudentPaymentLine, type PaymentFilter } from "@/lib/student-payment-overview";
import "./mat-finance.css";
import "./mat-student-payments.css";

function dateLabel(value: string | null) {
  if (!value) return "Date not recorded";
  const date = new Date(value);
  return Number.isFinite(date.getTime()) ? new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", timeZone: "Europe/London" }).format(date) : "Date not recorded";
}
const href = (page: number, status: PaymentFilter) => `/portal/payments?${new URLSearchParams({ page: String(page), status })}`;
export default function MatStudentPayments({ rows, fees, requestedPage, filter, month, checkout }: { rows: StudentPaymentLine[] | null; fees: StudentFee[] | null; requestedPage: number; filter: PaymentFilter; month?: string; checkout?: CheckoutPreview }) {
  const summary = rows === null ? null : summarizePayments(rows);
  const matching = rows?.filter(row => matchesPayment(row, filter)) ?? [];
  const pages = Math.max(1, Math.ceil(matching.length / FINANCE_PAGE_SIZE));
  const page = Math.min(requestedPage, pages);
  const shown = matching.slice((page - 1) * FINANCE_PAGE_SIZE, page * FINANCE_PAGE_SIZE);
  const active = fees?.filter(f => f.status === "active") ?? [];
  const quotes = new Map(checkout?.quotes.map(q => [q.sessionId, q]) ?? []);
  return <div className="mat-finance mat-student-payments">
    <header className="mat-finance-head"><div><span className="mat-finance-kicker">Student workspace / Payments</span><h1>My payments</h1><p>Your tutoring fees, recorded payments and estimated remaining fees.</p></div><nav className="mat-payment-header-links" aria-label="Student workspace links"><a className="mat-finance-link" href="/portal/open">← Learning workspace</a><a className="mat-finance-link" href="/portal/me">My account</a></nav></header>
    <p className="mat-finance-note">Read-only payment records. MAT records payments after verification. Online payment is not available here.</p>
    <section aria-labelledby="mat-payment-summary"><h2 id="mat-payment-summary">Payment overview</h2><p>All recorded completed tutoring sessions, regardless of the history filter. Currency totals are separate.</p>
      {summary === null ? <p role="alert" className="mat-finance-note">Complete payment history could not be verified. Amounts are hidden rather than showing incomplete balances. Refresh or contact MAT.</p> : <>
        {rows?.length === 0 ? <p className="mat-finance-note">No completed tutoring sessions have been recorded yet.</p> : <div className="mat-finance-summary">
          <div className="mat-finance-card mat-payment-primary"><span>{summary.unknown ? "Known estimated outstanding" : "Estimated outstanding"}</span>{summary.currencies.length ? summary.currencies.map(c => <strong key={c.currency}>{money(c.outstanding,c.currency)}</strong>) : <strong>—</strong>}</div>
          <div className="mat-finance-card"><span>{summary.unknown ? "Verified recorded amounts" : "Payments recorded"}</span>{summary.currencies.length ? summary.currencies.map(c => <strong key={c.currency}>{money(c.recorded,c.currency)}</strong>) : <strong>—</strong>}</div>
          <div className="mat-finance-card"><span>Free / waived sessions</span><strong>{summary.free}</strong></div>
        </div>}
        {summary.review > 0 && <p className="mat-payment-warning">{summary.review} session record{summary.review === 1 ? " needs" : "s need"} review, including partial or excess receipts. {summary.unknown > 0 && `${summary.unknown} cannot be reconciled and are excluded from monetary totals. `}An excess receipt is not applied to other sessions.</p>}
      </>}
    </section>
    <section className="mat-finance-table-card" aria-labelledby="mat-checkout-preview">
      <div className="mat-finance-table-head"><h2 id="mat-checkout-preview">Online payments</h2><span>Not available</span></div>
      <p className="mat-finance-note">No checkout or payment request can be submitted. MAT will continue to verify payments manually. The figures below are preparation estimates only, not a request to pay.</p>
      {!checkout || checkout.state === "unavailable" ? <p>Payment preparation cannot be verified.</p> : checkout.state === "restricted" ? <p>Online payment preparation is unavailable for this account.</p> : checkout.totals.length === 0 ? <p>No completed sessions qualify for a future checkout preview.</p> : <><p>{checkout.quotes.length} completed unpaid session{checkout.quotes.length === 1 ? "" : "s"} meet the preliminary checks. Existing receipts, free sessions and uncertain records are excluded.</p><div className="mat-finance-summary">{checkout.totals.map(total => <div key={total.currency} className="mat-finance-card"><span>{total.count} sessions · {total.currency}</span><strong>{money(total.amountMinor/100,total.currency)}</strong></div>)}</div><p>Totals are informational; no grouped charge or allocation is created.</p></>}
    </section>
    <MatBillingPreview rows={rows} month={month}/>
    <section className="mat-payment-fees" aria-labelledby="mat-payment-fees"><h2 id="mat-payment-fees">Your tutoring fee arrangements</h2><p>Recorded active tutoring rates; historical sessions keep their own rate.</p>
      {fees === null ? <p role="alert">Fee arrangements could not be verified.</p> : active.length === 0 ? <p>No active tutoring fee arrangements are recorded. Independent course learning is separate.</p> : <div className="mat-payment-fee-grid">{active.map(f => { const rate = feeRate(f); return <div className="mat-finance-card" key={f.id}><span>{f.title || f.subject || "Tutoring"}</span><strong>{rate === null ? "Rate needs review" : rate === 0 ? "No hourly fee" : `${money(rate,f.currency)} / hour`}</strong></div>; })}</div>}
    </section>
    <section className="mat-finance-table-card" aria-labelledby="mat-payment-history"><div className="mat-finance-table-head"><h2 id="mat-payment-history">Session payment history</h2>{rows !== null && <span>{matching.length} matching sessions</span>}</div>
      {rows !== null && <><nav className="mat-finance-filters mat-payment-filters" aria-label="Filter session payments">{paymentFilters.map(f => <Link key={f.key} href={href(1,f.key)} aria-current={filter === f.key ? "page" : undefined}>{f.label}</Link>)}</nav>
        {!shown.length ? <p className="mat-finance-empty">No sessions match this view.</p> : <div className="mat-payment-list">{shown.map(row => {
          const quote = quotes.get(row.id);
          const e = paymentEntry(row), engagement = relation(row.tutoring_engagements), rate = receiptMinorUnits(row.student_rate);
          return <article className="mat-payment-row" key={row.id}>
            <div className="mat-payment-topic"><strong>{row.topic || "Tutoring session"}</strong><small>{[engagement?.subject, dateLabel(row.completed_at || row.scheduled_for), `${row.duration_minutes} min`].filter(Boolean).join(" · ")}</small></div>
            <div className="mat-payment-value"><span>Estimated remaining</span><strong>{e.balance === null ? "Needs review" : e.kind === "waived" ? "Waived" : money(e.balance,e.currency)}</strong></div>
            <span className={`mat-finance-state ${e.kind === "settled" || e.kind === "free" || e.kind === "waived" ? "is-paid" : e.kind === "unpaid" || e.kind === "partial" ? "is-unpaid" : ""}`}>{paymentLabels[e.kind]}</span>
            {quote && <small>Future checkout preview: {checkoutQuoteLabel(quote)} · collection disabled</small>}
            <details><summary>Fee and payment details</summary><dl><div><dt>Recorded hourly rate</dt><dd>{rate !== null && e.currency ? money(rate/100,e.currency) : "Not verified"}</dd></div><div><dt>Session fee</dt><dd>{e.kind === "waived" ? "Waived" : money(e.expected,e.currency)}</dd></div><div><dt>Recorded payment</dt><dd>{row.payment_status === "paid" && e.received !== null && e.currency ? money(e.received,e.currency) : "Not recorded"}</dd></div>{e.excess !== null && e.excess > 0 && <div><dt>Excess receipt</dt><dd>{money(e.excess,e.currency)}</dd></div>}</dl></details>
          </article>;
        })}</div>}
        <nav className="mat-finance-pagination" aria-label="Payment history pages">{page > 1 && <Link href={href(page-1,filter)}>← Previous</Link>}<span>Page {page} of {pages}</span>{page < pages && <Link href={href(page+1,filter)}>Next →</Link>}</nav>
      </>}{rows === null && <p className="mat-finance-empty">History unavailable.</p>}
    </section>
    <section className="mat-payment-support"><h2>Questions about a payment?</h2><p>These are session-level estimates, not invoices or a bank balance. Refunds, credits across sessions and currency conversions are not calculated. Dates are session dates in Europe/London, not payment dates.</p><Link className="mat-finance-link" href="/contact">Contact MAT support</Link></section>
  </div>;
}
