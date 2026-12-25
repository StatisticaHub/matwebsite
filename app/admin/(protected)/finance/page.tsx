import { reconciliationExceptions, issueLabels } from "@/lib/payment-security";
import MatFinancialReporting from "@/components/MatFinancialReporting";
import { buildFinancialReport, REPORTING_FIELDS as FINANCIAL_REPORTING_FIELDS, type FinancialReport } from "@/lib/financial-reporting";
import { redirect } from "next/navigation";
import MatMonthlyPayouts from "@/components/MatMonthlyPayouts";
import type { MonthlyPayoutRow } from "@/lib/manual-payout";
import MatBillingPreview from "@/components/MatBillingPreview";
import MatFinanceOverview from "@/components/MatFinanceOverview";
import { financeOverview, type FinanceOverview } from "@/lib/finance-overview";
import MatAdminFinance from "@/components/MatAdminFinance";
import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { FINANCE_PAGE_SIZE, type FinanceLine } from "@/lib/session-finance";
import { adminFinanceView, type AdminFinanceSearch } from "@/lib/admin-finance-view";
import { checkedLedger, loadFinanceHistory, financeHistoryScope, type AdminFinanceRow } from "@/lib/admin-finance-reconciliation";
const REPORTING_FIELDS = FINANCIAL_REPORTING_FIELDS + ",engagement_id,tutor_id,topic,scheduled_for";
export const metadata = { title: "Finance", robots: { index: false, follow: false } };
export const dynamic = "force-dynamic";
export default async function FinancePage({searchParams}: {searchParams: Promise<AdminFinanceSearch & { month?: string }>}) {
  if (!await getAdminSession()) redirect("/admin/login");
  const params = await searchParams;
  const view = adminFinanceView(params);
  const { side, page, status, currency, engagement, tutor, invalid } = view;
  const timeZone = await getAdminTimeZone();
  if (invalid) return <MatAdminFinance rows={[]} count={null} error={false} view={view} timeZone={timeZone}/>;
  let completeHistory: AdminFinanceRow[] | null = null;
  let reporting: FinancialReport | null = null;
  let reconciliation: ReturnType<typeof reconciliationExceptions> | null = null;
  let overview: FinanceOverview = {status: "unavailable"};
  try {
    const db = createAdminClient();
    const rows = await loadFinanceHistory((from,to) => db.from("tutoring_sessions")
      .select(REPORTING_FIELDS, {count: "exact"})
      .eq("status", "completed").order("id", {ascending: true}).range(from,to));
    overview = financeOverview(rows, rows.length, false);
    reporting = buildFinancialReport(rows);
    reconciliation = reconciliationExceptions(rows, new Date());
    // Reuse only after the entire unfiltered history and report have been verified.
    completeHistory = rows;
  } catch {
    // Do not substitute zero or partially loaded totals when the overview fails.
  }
  let billingRows: FinanceLine[] | null = null;
  if (side === "student" && engagement) {
    try {
      const scoped = financeHistoryScope(completeHistory, "engagement_id", engagement) ?? await loadFinanceHistory((from,to) => createAdminClient().from("tutoring_sessions")
        .select("id,status,engagement_id,topic,scheduled_for,completed_at,duration_minutes,currency,student_rate,payment_status,amount_paid", {count:"exact"})
        .eq("status","completed").eq("engagement_id",engagement).order("id", {ascending:true}).range(from,to));
      if (scoped.some(row => row.engagement_id !== engagement)) throw new Error("Billing course scope mismatch.");
      billingRows = scoped;
    } catch { /* Never substitute an incomplete course total. */ }
  }
  let payoutRows: MonthlyPayoutRow[] | null = null;
  if (side === "tutor" && tutor) {
    try {
      const scoped = financeHistoryScope(completeHistory, "tutor_id", tutor) ?? await loadFinanceHistory((from,to) => createAdminClient().from("tutoring_sessions")
        .select("id,status,tutor_id,topic,scheduled_for,completed_at,duration_minutes,currency,tutor_rate,tutor_payout_status,tutor_payout_amount", {count:"exact"})
        .eq("status","completed").eq("tutor_id",tutor).order("id", {ascending:true}).range(from,to));
      if (scoped.some(row => row.tutor_id !== tutor)) throw new Error("Payout tutor scope mismatch.");
      payoutRows = scoped;
    } catch { /* Never show partial totals. */ }
  }
  const fields = side === "student" ? "student_rate,payment_status,amount_paid" : "tutor_rate,tutor_payout_status,tutor_payout_amount,session_tutor:tutors(name)";
  let query = createAdminClient().from("tutoring_sessions").select(`id,status,engagement_id,tutor_id,topic,scheduled_for,completed_at,duration_minutes,currency,${fields},tutoring_engagements(subject,students(name))`, { count: "exact" }).eq("status","completed");
  if (status !== "all") query = query.eq(side === "student" ? "payment_status" : "tutor_payout_status",status);
  if (currency) query = query.eq("currency", currency);
  if (engagement) query = query.eq("engagement_id", engagement);
  if (tutor) query = query.eq("tutor_id", tutor);
  let rows: FinanceLine[] = [], count: number | null = null, error = false;
  try {
    const result = await query.order("completed_at",{ascending:false,nullsFirst:false}).order("id",{ascending:false}).range((page-1)*FINANCE_PAGE_SIZE,page*FINANCE_PAGE_SIZE-1);
    rows = checkedLedger(result,view); count = result.count;
  } catch { error = true; }
  return <MatAdminFinance rows={rows} count={count} error={error} view={view} timeZone={timeZone} overview={<><MatFinanceOverview overview={overview}/><MatFinancialReporting report={reporting}/><section className="mat-finance-table-card" aria-labelledby="mat-reconciliation-issues"><div className="mat-finance-table-head"><h2 id="mat-reconciliation-issues">Financial reconciliation exceptions</h2></div>{reconciliation ? <><p>{reconciliation.affectedSessions} of {reconciliation.sessions} completed sessions need review ({reconciliation.entries} student or tutor entries). These are possible inconsistencies, not proof of duplicate transfers.</p><ul>{Object.entries(issueLabels).map(([key,label])=><li key={key}>{label}: {reconciliation.counts[key as keyof typeof issueLabels]}</li>)}</ul><p>Showing up to 100 affected entries. Multiple reasons may apply to one entry.</p><ul>{reconciliation.preview.map(entry=><li key={`${entry.side}/${entry.id}`}><a href={`/admin/sessions/${encodeURIComponent(entry.id)}`}>Review {entry.side === "student" ? "student receipt" : "tutor payout"}</a> — {entry.reasons.map(reason=>issueLabels[reason]).join("; ")}</li>)}</ul></> : <p>Reconciliation unavailable; do not treat this as zero exceptions.</p>}<p>Completed session records only. No bank verification, automatic correction or refund is performed.</p></section><section className="mat-finance-table-card" aria-labelledby="mat-checkout-readiness"><div className="mat-finance-table-head"><h2 id="mat-checkout-readiness">Online payment readiness</h2><span>Disabled</span></div><p>No provider is connected and no checkout can be initiated. The student portal calculates preliminary session eligibility only.</p><p>Before activation: establish a transactional payment ledger and unique provider references, prevent manual/online collisions, verify signed provider events, test duplicate delivery and reconcile cancellations, failures and refunds in a separate test environment.</p></section>{side === "student" && engagement && <MatBillingPreview rows={billingRows} month={params.month} engagement={engagement}/>} {side === "tutor" && tutor && <MatMonthlyPayouts rows={payoutRows} tutor={tutor} month={params.month}/>}</>}/>;
}
