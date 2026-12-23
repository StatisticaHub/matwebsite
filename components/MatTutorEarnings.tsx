import Link from "next/link";
import { FINANCE_PAGE_SIZE, financeLabel, financeTotals, money, payoutStates, relation, sessionValue, validMoney, type FinanceLine } from "@/lib/session-finance";
import { formatDateTimeInTimeZone, normalizeTimeZone } from "@/lib/time-zone";

export default function MatTutorEarnings({ rows, count, error, page, status, path, timeZone }: {
  rows: FinanceLine[]; count: number | null; error: boolean; page: number; status: string; path: string; timeZone?: string | null;
}) {
  const totals = financeTotals(rows, "tutor");
  const href = (p: number, s = status) => `${path}?${new URLSearchParams({ page: String(p), status: s })}`;
  const totalPages = count === null ? null : Math.max(1, Math.ceil(count / FINANCE_PAGE_SIZE));
  const durations = rows.map(row => validMoney(row.duration_minutes));
  const minutes = durations.reduce<number>((sum, value) => sum + (value ?? 0), 0);
  const unknownDuration = durations.some(value => value === null);
  const hours = new Intl.NumberFormat("en-GB", { maximumFractionDigits: 2 }).format(minutes / 60);
  return <div className="mat-finance mat-earnings">
    <header className="mat-finance-head">
      <div><h1>My earnings</h1><p>Review completed teaching and recorded payouts.</p></div>
      <Link className="mat-finance-link" href="/tutor/sessions">Teaching sessions →</Link>
    </header>
    <nav className="mat-earnings-tabs" aria-label="Payout status">
      {["all", ...payoutStates].map(s => <Link key={s} href={href(1, s)} aria-current={status === s ? "page" : undefined}>{s === "all" ? "All sessions" : s === "untracked" ? "Untracked" : financeLabel(s, "tutor")}</Link>)}
    </nav>
    {error ? <p role="alert" className="mat-finance-note">Earnings could not be loaded. Refresh the page or contact MAT.</p> : <>
      <div className="mat-earnings-scope"><h2>Summary</h2><span>Displayed records only · {rows.length} sessions</span></div>
      <section className="mat-finance-summary" aria-label="Summary for displayed records">
        <div className="mat-finance-card mat-earnings-primary"><span>Payouts recorded</span>{totals.currencies.length ? totals.currencies.map(([currency, value]) => <strong key={currency}>{money(value.recorded, currency)} <small>{currency}</small></strong>) : <strong>—</strong>}</div>
        <div className="mat-finance-card"><span>Estimated awaiting payout</span>{totals.currencies.length ? totals.currencies.map(([currency, value]) => <strong key={currency}>{money(value.outstanding, currency)} <small>{currency}</small></strong>) : <strong>—</strong>}</div>
        <div className="mat-finance-card"><span>Completed teaching</span><strong>{hours} <small>hrs</small></strong><small>{unknownDuration ? "Some durations are missing" : `${rows.length} session${rows.length === 1 ? "" : "s"}`}</small></div>
      </section>
      {totals.review > 0 && <p className="mat-earnings-review" role="status">{totals.review} displayed record{totals.review === 1 ? " needs" : "s need"} financial review. These amounts are excluded from the summary.</p>}
      <section className="mat-finance-table-card" aria-labelledby="mat-earnings-records">
        <div className="mat-finance-table-head"><h2 id="mat-earnings-records">Teaching records</h2><span>{count === null ? `${rows.length} shown` : `${count} matching records`}</span></div>
        {!rows.length ? <div className="mat-earnings-empty"><h3>No matching sessions</h3><p>Completed sessions will appear here when they match the selected filter.</p>{status !== "all" && <Link href={href(1, "all")}>View all sessions →</Link>}</div> : <div className="mat-earnings-list">
          {rows.map(row => {
            const engagement = relation(row.tutoring_engagements), student = relation(engagement?.students);
            const state = row.tutor_payout_status;
            const paid = state === "paid", unpaid = state === "unpaid";
            const amount = paid ? validMoney(row.tutor_payout_amount) : unpaid ? sessionValue(row.tutor_rate, row.duration_minutes) : null;
            const duration = validMoney(row.duration_minutes);
            return <article className="mat-earnings-row" key={row.id}>
              <div className="mat-earnings-topic"><strong>{row.topic}</strong><small>{[student?.name, engagement?.subject].filter(Boolean).join(" · ")}</small><small>{formatDateTimeInTimeZone(row.completed_at || row.scheduled_for, timeZone)}{duration === null ? " · Duration not recorded" : ` · ${duration} min`}</small><Link href={`/tutor/sessions/${encodeURIComponent(row.id)}`}>Open session →</Link></div>
              <div className="mat-earnings-value"><span>{paid ? "Recorded payout" : unpaid ? "Estimated earnings" : "Payout"}</span><strong>{paid || unpaid ? money(amount, row.currency) : "—"}</strong></div>
              <span className={`mat-finance-state ${paid ? "is-paid" : unpaid ? "is-unpaid" : ""}`}>{financeLabel(state, "tutor")}</span>
              <details className="mat-earnings-details"><summary>Rate and calculation</summary><dl><div><dt>Hourly rate</dt><dd>{money(validMoney(row.tutor_rate), row.currency)}</dd></div><div><dt>Rate × duration</dt><dd>{state === "not_applicable" ? "—" : money(sessionValue(row.tutor_rate, row.duration_minutes), row.currency)}</dd></div></dl></details>
            </article>;
          })}
        </div>}
        <nav className="mat-finance-pagination" aria-label="Earnings record pages">{page > 1 && <Link href={href(page - 1)}>← Previous</Link>}<span>Page {page}{totalPages !== null ? ` of ${totalPages}` : ""}</span>{(totalPages !== null ? page < totalPages : rows.length === FINANCE_PAGE_SIZE) && <Link href={href(page + 1)}>Next →</Link>}</nav>
      </section>
      <details className="mat-earnings-explanation"><summary>How earnings are displayed</summary><p>Recorded payouts use the saved payout amount. Estimated earnings use the recorded hourly rate multiplied by session duration. Summary figures cover this page only and are kept separate by currency. Not-applicable sessions and incomplete financial records are excluded from monetary totals. Partial payments, refunds and currency conversions are not calculated here. The Untracked filter selects records explicitly marked untracked, not every incomplete record. Dates use {normalizeTimeZone(timeZone)}. No money is transferred here. Contact MAT about missing or incorrect records.</p></details>
    </>}
  </div>;
}
