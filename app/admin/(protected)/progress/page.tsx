import { academicCollection, academicRows, academicCount, adminReportMatches } from "@/lib/admin-academic-overview";
import { progressBatches } from "@/lib/tutor-progress-overview";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { createAdminClient } from "@/lib/supabase/admin";
import type { ProgressReport } from "@/lib/progress";
import { riskLabel } from "@/lib/progress";

export const dynamic = "force-dynamic";

export default async function AdminProgressPage() {
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();
  const [rows, totalResult] = await Promise.all([
    academicCollection<any>((from,to) => supabase.from("tutoring_engagements")
      .select("id,student_id,tutor_id,subject,title,status,current_focus,students(name,academic_level),tutors(name)", {count:"exact"})
      .eq("status", "active").order("created_at", {ascending:false}).order("id").range(from,to)),
    supabase.from("progress_reports").select("id", {count:"exact",head:true}),
  ]);
  const totalReports = academicCount(totalResult);
  type LatestReport = Pick<ProgressReport, "id" | "engagement_id" | "student_id" | "overall_score" | "attendance_rate" | "homework_completion_rate" | "period_start" | "period_end">;
  const latestByEngagement = new Map<string, LatestReport>();
  for (const batch of progressBatches(rows, 10)) {
    await Promise.all(batch.map(async row => {
      const result = await supabase.from("progress_reports").select("id,engagement_id,student_id,overall_score,attendance_rate,homework_completion_rate,period_start,period_end", {count:"exact"})
        .eq("engagement_id", row.id).eq("student_id", row.student_id)
        .order("period_end", {ascending:false}).order("period_start", {ascending:false}).order("id").limit(1);
      const latest = academicRows<LatestReport>(result, 0, 1)[0];
      if (latest && !adminReportMatches(latest,row)) throw new Error("Progress report recipient mismatch.");
      if (latest) latestByEngagement.set(row.id, latest);
    }));
  }
  const needsAttention = [...latestByEngagement.values()].filter(item => riskLabel(item) === "Needs attention").length;
  const withoutReport = rows.filter(row => !latestByEngagement.has(row.id)).length;

  return <div className="admin-page">
    <div className="admin-page-header"><div><span className="admin-eyebrow">Learning outcomes</span><h1>Student progress</h1><p>Track topic mastery, attendance, homework completion and monthly tutoring reports.</p></div></div>
    <section className="admin-stat-grid progress-stat-grid">
      <article><span>Active engagements</span><strong>{rows.length}</strong><small>Current engagements</small></article>
      <article><span>Needs attention</span><strong>{needsAttention}</strong><small>Latest saved report per active engagement</small></article>
      <article><span>No report yet</span><strong>{withoutReport}</strong><small>Active engagements</small></article>
      <article><span>Reports created</span><strong>{totalReports}</strong><small>All saved reports</small></article>
    </section>
    <section className="admin-card"><div className="admin-card-header"><div><h2>Progress queue</h2><p>Open a student to assess topics or generate the next report.</p></div></div>
      <div className="admin-table-wrap"><table className="admin-table"><thead><tr><th>Student</th><th>Subject</th><th>Tutor</th><th>Latest score</th><th>Status</th><th>Report period</th><th></th></tr></thead><tbody>{rows.map((row) => {
        const report = latestByEngagement.get(row.id) || null;
        const label = report ? riskLabel(report) : "No report";
        return <tr key={row.id}><td><strong>{row.students?.name || "Student"}</strong><small>{row.students?.academic_level || ""}</small></td><td>{row.subject}<small>{row.current_focus || row.title}</small></td><td>{row.tutors?.name || "Unassigned"}</td><td>{report?.overall_score == null ? "—" : `${report.overall_score}%`}</td><td><span className={`progress-risk-badge ${label.toLowerCase().replaceAll(" ", "-")}`}>{label}</span></td><td>{report ? `${report.period_start} → ${report.period_end}` : "—"}</td><td><Link className="admin-link-button" href={`/admin/progress/${row.id}`}>Manage →</Link></td></tr>;
      })}</tbody></table>{!rows.length && <div className="admin-empty">No active student engagements yet.</div>}</div>
    </section>
  </div>;
}
