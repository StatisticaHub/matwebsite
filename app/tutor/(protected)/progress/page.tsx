import Link from "next/link";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import type { ProgressReport } from "@/lib/progress";
import { reportPeriodLabel, riskLabel, progressDeliveryLabel } from "@/lib/progress";
import { completeProgressRows, progressBatches, reportMatchesEngagement } from "@/lib/tutor-progress-overview";
export const dynamic = "force-dynamic";
export const metadata = { title: "Student progress" };
export default async function TutorProgressPage() {
  const auth = await getTutorSession(); if (!auth) return null;
  const supabase = createAdminClient();
  const engagementResult = await supabase.from("tutoring_engagements")
    .select("id,student_id,tutor_id,subject,title,current_focus,status,students(name,academic_level)", { count: "exact" })
    .eq("tutor_id", auth.tutor.id).eq("status", "active").order("created_at", { ascending: false }).order("id");
  const rows = completeProgressRows(engagementResult);
  type LatestReport = Pick<ProgressReport, "id" | "student_id" | "engagement_id" | "tutor_id" | "overall_score" | "attendance_rate" | "homework_completion_rate" | "period_start" | "period_end" | "student_visible" | "student_notified_at" | "first_viewed_at">;
  const latest = new Map<string, LatestReport>();
  // One bounded latest-report lookup per assigned engagement, avoiding a global history cap.
  for (const batch of progressBatches(rows)) {
    const results = await Promise.all(batch.map(async row => {
      const result = await supabase.from("progress_reports").select("id,student_id,engagement_id,tutor_id,overall_score,attendance_rate,homework_completion_rate,period_start,period_end,student_visible,student_notified_at,first_viewed_at")
        .eq("tutor_id", auth.tutor.id).eq("engagement_id", row.id).eq("student_id", row.student_id)
        .order("period_end", { ascending: false }).order("updated_at", { ascending: false }).order("id")
        .limit(1).maybeSingle();
      if (result.error) throw new Error("Could not load latest progress report.");
      const report = result.data as LatestReport | null;
      if (report && !reportMatchesEngagement(report, row, auth.tutor.id)) throw new Error("Report ownership mismatch.");
      return { row, report };
    }));
    for (const {row, report} of results) if (report) latest.set(row.id, report);
  }
  const summary = [
    { label: "Active engagements", value: rows.length },
    { label: "No report yet", value: rows.length - latest.size },
    { label: "Latest report is a draft", value: [...latest.values()].filter(r => !r.student_visible).length },
    { label: "Latest report needs attention", value: [...latest.values()].filter(r => riskLabel(r) === "Needs attention").length },
  ];
  return <div className="tutor-page mat-progress-desk">
    <header className="tutor-page-head"><div><h1>Student progress</h1><p>Review learning and prepare progress reports.</p></div></header>
    <div className="mat-progress-summary" aria-label="Progress overview">{summary.map(item => <div key={item.label}><strong>{item.value}</strong><span>{item.label}</span></div>)}</div>
    <p className="mat-progress-note">Indicators summarise tutoring records, not academic grades. Counts describe engagements, not distinct learners.</p>
    <div className="mat-progress-directory">
      {rows.map((row: any) => {
        const report = latest.get(row.id);
        const label = report ? riskLabel(report) : "No report";
        return <article className="mat-progress-person" key={row.id}>
          <div className="mat-progress-person-name"><span>{row.subject}</span><h2>{row.students?.name || "Student"}</h2><p>{row.title || row.current_focus}</p></div>
          <div className="mat-progress-person-summary">
            {report ? <><span className={`progress-risk-badge ${label.toLowerCase().replaceAll(" ", "-")}`}>{label}</span><small>{reportPeriodLabel(report.period_start, report.period_end)} · {progressDeliveryLabel(report)}</small>{report.overall_score != null && <strong>{Math.round(report.overall_score)}% recorded progress</strong>}</> : <small>No report yet</small>}
          </div>
          <Link className="tutor-primary-link" href={`/tutor/progress/${row.id}`}>Open progress →</Link>
        </article>;
      })}
      {!rows.length && <p className="mat-progress-empty">No active students are assigned to you.</p>}
    </div>
  </div>;
}
