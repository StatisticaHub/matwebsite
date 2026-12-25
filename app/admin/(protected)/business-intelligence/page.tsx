import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import Link from "next/link";
import {
  loadBusinessIntelligence,
  type AttributionGroup,
  type AttributionRange,
  type CurrencyTotals,
} from "@/lib/business-intelligence";

export const metadata = { title: "Business reports" };
export const dynamic = "force-dynamic";

function percent(numerator: number, denominator: number) {
  if (!denominator) return "0.0%";
  return `${((numerator / denominator) * 100).toFixed(1)}%`;
}

function hours(minutes: number) {
  return `${(minutes / 60).toFixed(minutes >= 600 ? 0 : 1)}h`;
}

function moneyTotals(totals: CurrencyTotals) {
  const entries = Object.entries(totals).filter(([, value]) => Math.abs(value) >= 0.005);
  if (!entries.length) return "—";
  return entries
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([currency, value]) => {
      try {
        return new Intl.NumberFormat("en-GB", { style: "currency", currency, maximumFractionDigits: 2 }).format(value);
      } catch {
        return `${currency} ${value.toFixed(2)}`;
      }
    })
    .join(" · ");
}

function AttributionTable({ title, eyebrow, rows }: { title: string; eyebrow: string; rows: AttributionGroup[] }) {
  return (
    <section className="admin-panel bi-card bi-wide">
      <div className="bi-card-head">
        <div><span>{eyebrow}</span><h2>{title}</h2></div>
        <small>Lead cohort outcomes</small>
      </div>
      {!rows.length ? (
        <div className="admin-empty">No attributed records in this period.</div>
      ) : (
        <div className="bi-table-wrap">
          <table className="bi-table">
            <thead>
              <tr>
                <th>Dimension</th><th>Leads</th><th>Trials</th><th>Students</th><th>Lead → student</th><th>Active</th><th>Sessions</th><th>Teaching</th><th>Chargeable value</th><th>Gross contribution</th>
              </tr>
            </thead>
            <tbody>
              {rows.map((row) => (
                <tr key={row.label}>
                  <td><strong title={row.label}>{row.label}</strong></td>
                  <td>{row.leads}</td>
                  <td>{row.trials}</td>
                  <td>{row.students}</td>
                  <td>{percent(row.students, row.leads)}</td>
                  <td>{row.activeEngagements}</td>
                  <td>{row.completedSessions}</td>
                  <td>{hours(row.teachingMinutes)}</td>
                  <td>{moneyTotals(row.studentValue)}</td>
                  <td>{moneyTotals(row.grossContribution)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </section>
  );
}

function Funnel({ leads, trials, students, active }: { leads: number; trials: number; students: number; active: number }) {
  const points = [
    { label: "Leads", value: leads },
    { label: "Trial scheduled", value: trials },
    { label: "Converted student", value: students },
    { label: "Enquiries with active courses", value: active },
  ];
  const max = Math.max(leads, 1);
  return (
    <div className="bi-funnel">
      {points.map((point) => (
        <div key={point.label}>
          <div><span>{point.label}</span><strong>{point.value}</strong></div>
          <div className="bi-funnel-track"><i style={{ width: `${point.value ? Math.max(4, (point.value / max) * 100) : 0}%` }} /></div>
        </div>
      ))}
    </div>
  );
}

export default async function BusinessIntelligencePage({ searchParams }: { searchParams: Promise<{ range?: string }> }) {
  if (!(await getAdminSession())) redirect("/admin/login");
  const params = await searchParams;
  const requested = params.range;
  const range: AttributionRange = requested === "30" || requested === "all" ? requested : "90";
  const data = await loadBusinessIntelligence(range);
  const total = data.totals;
  const educationalTrials = data.trialCompleted;
  const convertedAfterTrial = data.facts.filter((fact) => fact.trialCompleted && fact.studentConverted).length;
  const bestSource = data.bySource.find((row) => row.leads >= 2 && row.students > 0) || data.bySource.find((row) => row.students > 0) || null;
  const bestLanding = data.byLandingPage.find((row) => row.students > 0) || null;
  const unattributed = total.leads - data.knownAcquisitionSources;

  return (
    <div className="admin-page bi-page">
      <header className="admin-page-head">
        <div>

          <h1>Business reports</h1>
          <p>Review enquiry conversion and the teaching linked to those enquiries.</p>
        </div>
        <div className="bi-head-actions">
          <a className="admin-secondary-button" href={`/api/admin/business-intelligence/export?range=${range}`}>Export enquiry CSV</a>
          <Link className="admin-primary-button" href="/admin/analytics">Lead analytics</Link>
          <Link className="admin-primary-button" href="/admin/finance">Finance ledger</Link>
        </div>
      </header>

      <section className="admin-panel bi-note bi-wide mat-report-scope">
        <h2>Enquiry-linked reporting only</h2>
        <p>These figures cover non-test enquiries created in the selected period and their linked teaching records, regardless of when lessons or payments occurred. They exclude manually enrolled students without a linked enquiry and are not company-wide financial totals.</p>
        <p><strong>{total.completedSessions}</strong> of <strong>{data.loadedCompletedSessions}</strong> loaded completed sessions are linked to the selected enquiry cohort. {Math.max(0, data.loadedCompletedSessions - total.completedSessions)} loaded completed sessions are outside this cohort. Database limits may truncate the loaded data; even All time is not a complete ledger.</p>
        <p>Use the <Link href="/admin/finance">finance ledger</Link> for recorded payments and payouts across student enrolments.</p>
      </section>

      <nav className="bi-range-tabs" aria-label="Attribution period">
        {(["30", "90", "all"] as AttributionRange[]).map((value) => (
          <Link key={value} className={range === value ? "active" : ""} href={`/admin/business-intelligence?range=${value}`}>{value === "all" ? "All time" : `${value} days`}</Link>
        ))}
      </nav>

      <section className="bi-metrics">
        <article><span>Lead cohort</span><strong>{total.leads}</strong><small>{data.rangeLabel}</small></article>
        <article><span>Trials scheduled</span><strong>{total.trials}</strong><small>{percent(total.trials, total.leads)} of leads</small></article>
        <article><span>Lead → student</span><strong>{percent(total.students, total.leads)}</strong><small>{total.students} converted students</small></article>
        <article><span>Trial → student</span><strong>{percent(convertedAfterTrial, educationalTrials)}</strong><small>{convertedAfterTrial} of {educationalTrials} completed trials</small></article>
        <article><span>Enquiries with active courses</span><strong>{total.activeEngagements}</strong><small>{data.activeStudents} active student records</small></article>
        <article><span>Completed sessions</span><strong>{total.completedSessions}</strong><small>{hours(total.teachingMinutes)} teaching delivered</small></article>
        <article><span>Chargeable teaching value</span><strong className="bi-money">{moneyTotals(total.studentValue)}</strong><small>Non-waived rates × completed-session duration</small></article>
        <article><span>Estimated rate difference</span><strong className="bi-money">{moneyTotals(total.grossContribution)}</strong><small>Estimated student value less tutor cost</small></article>
        <article><span>Waived teaching value</span><strong className="bi-money">{moneyTotals(total.waivedValue)}</strong><small>{total.waivedSessions} waived session{total.waivedSessions === 1 ? "" : "s"}</small></article>
      </section>

      <section className="admin-panel bi-note bi-wide">
        <h2>Recorded payments and payouts — enquiry cohort</h2>

        <p>
          Figures below come from recorded student payments
          and tutor payouts for completed sessions in this lead
          cohort.
        </p>

        <div className="bi-metrics">
          <article>
            <span>Student payments recorded</span>
            <strong className="bi-money">
              {moneyTotals(total.actualRevenue)}
            </strong>
            <small>
              {total.paidSessions} paid session
              {total.paidSessions === 1 ? "" : "s"}
            </small>
          </article>

          <article>
            <span>Tutor payouts recorded</span>
            <strong className="bi-money">
              {moneyTotals(total.actualTutorPayouts)}
            </strong>
            <small>
              {total.tutorPaidSessions} paid tutor session
              {total.tutorPaidSessions === 1 ? "" : "s"}
            </small>
          </article>

          <article>
            <span>Recorded payment difference</span>
            <strong className="bi-money">
              {moneyTotals(total.actualCashMargin)}
            </strong>
            <small>
              Recorded receipts less payouts; not profit
            </small>
          </article>

          <article>
            <span>Estimated student payments outstanding</span>
            <strong className="bi-money">
              {moneyTotals(total.outstandingValue)}
            </strong>
            <small>
              {total.unpaidSessions} unpaid session
              {total.unpaidSessions === 1 ? "" : "s"}
            </small>
          </article>

          <article>
            <span>Estimated tutor payouts outstanding</span>
            <strong className="bi-money">
              {moneyTotals(total.outstandingTutorPayouts)}
            </strong>
            <small>
              {total.tutorUnpaidSessions} unpaid tutor session
              {total.tutorUnpaidSessions === 1 ? "" : "s"}
            </small>
          </article>

          <article>
            <span>Finance records to review</span>
            <strong>
              {total.untrackedPaymentSessions +
                total.tutorUntrackedSessions}
            </strong>
            <small>
              {total.untrackedPaymentSessions} student ·{" "}
              {total.tutorUntrackedSessions} tutor
            </small>
          </article>
        </div>
      </section>


      <section className="bi-layout">
        <article className="admin-panel bi-card">
          <div className="bi-card-head"><div><span>Funnel</span><h2>Lead cohort progression</h2></div></div>
          <Funnel leads={total.leads} trials={total.trials} students={total.students} active={total.activeEngagements} />
        </article>

        <article className="admin-panel bi-card">
          <div className="bi-card-head"><div><span>Decision signals</span><h2>What deserves attention</h2></div></div>
          <div className="bi-insights">
            <p><strong>{percent(data.knownAcquisitionSources, total.leads)}</strong> of leads have a recognisable external acquisition source; {unattributed} are direct/website or otherwise unattributed.</p>
            <p><strong>{data.medianDaysToStudent === null ? "—" : `${data.medianDaysToStudent.toFixed(1)} days`}</strong> median time from enquiry to student record.</p>
            <p><strong>{data.lostLeads}</strong> leads in this cohort are currently marked lost.</p>
            {bestSource && <p><strong>{bestSource.label}</strong> is the strongest currently visible source by converted students ({bestSource.students}/{bestSource.leads}).</p>}
            {bestLanding && <p><strong>{bestLanding.label}</strong> is the strongest currently visible landing page by converted students ({bestLanding.students}/{bestLanding.leads}).</p>}
          </div>
        </article>
      </section>

      <AttributionTable eyebrow="Acquisition" title="Source → downstream outcomes" rows={data.bySource} />
      <AttributionTable eyebrow="Landing pages" title="Where converted students first submitted" rows={data.byLandingPage} />
      <AttributionTable eyebrow="Academic demand" title="Subjects → tutoring outcomes" rows={data.bySubject} />
      <AttributionTable eyebrow="Campaigns" title="UTM campaigns → tutoring outcomes" rows={data.byCampaign} />

      <section className="admin-panel bi-note bi-wide">
        <h2>How to read the money figures</h2>
        <p>“Chargeable teaching value” estimates the value of completed sessions that are not marked waived, using the stored student hourly rate and session duration. “Waived teaching value” shows the equivalent value of completed sessions explicitly marked waived, so test, complimentary or otherwise non-chargeable delivery does not inflate the commercial headline. “Gross contribution” is an estimate based on the recorded student and tutor rates for chargeable sessions only. The recorded payments section uses session payment and payout amounts, not bank reconciliation. These figures omit other business expenses and are not profit. Currencies are kept separate and are never converted or summed together.</p>
        <p>The attribution source is the source/referrer/UTM data stored when the tutoring request was submitted. It is therefore submission attribution, not a cross-device or multi-touch advertising model.</p>
      </section>
    </div>
  );
}
