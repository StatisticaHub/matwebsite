import Link from "next/link";
import { FINANCE_PAGE_SIZE, financeLabel, money, payoutStates, relation, validMoney, type FinanceLine } from "@/lib/session-finance";
import { earningsEntry, tutorEarningsOverview } from "@/lib/tutor-earnings-overview";
import { formatDateTimeInTimeZone, normalizeTimeZone } from "@/lib/time-zone";

export default function MatTutorEarnings({ rows, count, error, page, status, path, timeZone }: {
  rows: FinanceLine[]; count: number | null; error: boolean; page: number; status: string; path: string; timeZone?: string | null;
}) {
  const totals = tutorEarningsOverview(rows);
  const href = (p: number, s = status) => `${path}?${new URLSearchParams({ page: String(p), status: s })}`;
  const totalPages = count === null ? null : Math.max(1, Math.ceil(count / FINANCE_PAGE_SIZE));
  const hours = new Intl.NumberFormat("en-GB", { maximumFractionDigits: 2 }).format(totals.minutes / 60);
  const amounts = (key: "recorded" | "remaining") => {
    const known = totals.currencies.filter(([,v]) => v[key] !== null);
    return known.length ? known.map(([currency,v]) => <strong key={currency}>{money(v[key],currency)} <small>{currency}</small></strong>) : <strong>—</strong>;
  };
  return <div className="mat-finance mat-earnings">
    <header className="mat-finance-head">
      <div><span className="mat-finance-kicker">Teaching workspace</span><h1>My earnings</h1><p>Review completed teaching, recorded transfers and estimated remaining payouts.</p></div>
      <Link className="mat-finance-link" href="/tutor/sessions">Teaching sessions →</Link>
    </header>
    <nav className="mat-earnings-tabs" aria-label="Recorded payout status">
      {["all", ...payoutStates].map(s => <Link key={s} href={href(1, s)} aria-current={status === s ? "page" : undefined}>{s === "all" ? "All sessions" : s === "untracked" ? "Untracked" : financeLabel(s, "tutor")}</Link>)}
    </nav>
    {error ? <p role="alert" className="mat-finance-note">Earnings could not be loaded or verified. No financial totals are shown. Refresh the page or contact MAT. {page > 1 && <Link href={href(1)}>Return to first page →</Link>}</p> : <>
      <div className="mat-earnings-scope"><h2>Page summary</h2><span>{rows.length} displayed sessions{count === null ? "" : ` of ${count} matching`}</span></div>
      <section className="mat-finance-summary" aria-label="Summary for displayed records">
        <div className="mat-finance-card mat-earnings-primary"><span>Recorded payouts</span>{amounts("recorded")}<small>Recorded transfers only</small></div>
        <div className="mat-finance-card"><span>Estimated remaining payout</span>{amounts("remaining")}<small>Includes known partial balances</small></div>
        <div className="mat-finance-card"><span>Completed teaching</span><strong>{totals.missingDuration && totals.minutes === 0 ? "—" : hours} <small>hrs</small></strong><small>{totals.missingDuration ? `${totals.missingDuration} invalid or missing durations` : `${rows.length} session${rows.length === 1 ? "" : "s"}`}</small></div>
      </section>
      {(totals.review + totals.partial + totals.excess > 0) && <p className="mat-earnings-review" role="status">On this page: {totals.partial} partial, {totals.excess} excess, {totals.review} incomplete or inconsistent. Unknown amounts are not estimated. Known recorded transfers and known remaining amounts are shown separately.</p>}
      <section className="mat-finance-table-card" aria-labelledby="mat-earnings-records">
        <div className="mat-finance-table-head"><h2 id="mat-earnings-records">Teaching records</h2><span>{count === null ? `${rows.length} shown` : `${count} matching records`}</span></div>
        {!rows.length ? <div className="mat-earnings-empty"><h3>{totalPages !== null && page > totalPages ? "This page is outside the current results" : "No matching sessions"}</h3><p>Completed sessions will appear when they match the selected filter.</p>{page > 1 && <Link href={href(1)}>Return to first page →</Link>}{status !== "all" && <p><Link href={href(1, "all")}>View all sessions →</Link></p>}</div> : <div className="mat-earnings-list">
          {rows.map(row => {
            const engagement = relation(row.tutoring_engagements), student = relation(engagement?.students), entry = earningsEntry(row);
            const duration = validMoney(row.duration_minutes);
            return <article className="mat-earnings-row" key={row.id}>
              <div className="mat-earnings-topic"><strong>{row.topic}</strong><small>{[student?.name, engagement?.subject].filter(Boolean).join(" · ")}</small><small>{row.completed_at ? "Completed: " : "Scheduled: "}{formatDateTimeInTimeZone(row.completed_at || row.scheduled_for, timeZone)}{duration === null ? " · Duration not recorded" : ` · ${duration} min`}</small><Link href={`/tutor/sessions/${encodeURIComponent(row.id)}`}>Open session →</Link></div>
              <div className="mat-earnings-value"><span>Recorded payout</span><strong>{entry.recorded === null ? "—" : money(entry.recorded,entry.currency)}</strong><span>Estimated remaining</span><strong>{entry.kind === "waived" || entry.balance === null ? "—" : money(entry.balance,entry.currency)}</strong></div>
              <span className={`mat-finance-state ${entry.kind === "settled" ? "is-paid" : ["unpaid","partial","excess","review"].includes(entry.kind) ? "is-unpaid" : ""}`}>{entry.label}</span>
              <details className="mat-earnings-details"><summary>Rate and reconciliation</summary><dl><div><dt>Hourly rate</dt><dd>{money(validMoney(row.tutor_rate), row.currency)}</dd></div><div><dt>Expected session value</dt><dd>{entry.kind === "waived" ? "Not applicable" : money(entry.expected,entry.currency)}</dd></div>{entry.kind === "excess" && <div><dt>Excess recorded</dt><dd>{money(entry.excess,entry.currency)}</dd></div>}</dl>{entry.kind === "review" && <p>Contact MAT to check this record. No remaining amount has been assumed.</p>}</details>
            </article>;
          })}
        </div>}
        <nav className="mat-finance-pagination" aria-label="Earnings record pages">{page > 1 && <Link href={href(page - 1)}>← Previous</Link>}<span>Page {page}{totalPages !== null ? ` of ${totalPages}` : ""}</span>{(totalPages !== null ? page < totalPages : rows.length === FINANCE_PAGE_SIZE) && <Link href={href(page + 1)}>Next →</Link>}</nav>
      </section>
      <details className="mat-earnings-explanation"><summary>How earnings are calculated</summary><p>Recorded payouts use valid saved transfer amounts. Estimated remaining payouts use recorded hourly rate × duration minus recorded transfers, when the underlying information supports reconciliation. Excess amounts do not offset other sessions. Summary figures cover this page only, separately by currency; they are not a bank balance, invoice or payslip. Not-applicable sessions are excluded from monetary totals. Unknown balances are not counted as zero. Filters use stored payout status, so partially paid sessions may appear under Payout recorded. Dates are teaching dates in {normalizeTimeZone(timeZone)}, not transfer dates. Refunds, currency conversions and new transfers are not processed here. Contact MAT about missing or incorrect records.</p></details>
    </>}
  </div>;
}
