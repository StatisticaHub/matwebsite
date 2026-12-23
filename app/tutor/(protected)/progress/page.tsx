import Link from "next/link";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import type { ProgressReport } from "@/lib/progress";
import { reportPeriodLabel, riskLabel } from "@/lib/progress";
export const dynamic = "force-dynamic";
export const metadata = { title: "Student progress" };
export default async function TutorProgressPage() {
  const auth = await getTutorSession(); if (!auth) return null;
  const supabase = createAdminClient();
  const [{ data: engagements, error }, { data: reports }] = await Promise.all([
    supabase.from("tutoring_engagements").select("id,student_id,subject,title,current_focus,status,students(name,academic_level)").eq("tutor_id", auth.tutor.id).eq("status", "active").order("created_at", { ascending: false }),
    supabase.from("progress_reports").select("*").eq("tutor_id", auth.tutor.id).order("period_end", { ascending: false }).limit(300),
  ]);
  if (error) throw new Error(error.message);
  const latest = new Map<string, ProgressReport>();
  for (const report of (reports || []) as ProgressReport[]) if (!latest.has(report.engagement_id)) latest.set(report.engagement_id, report);
  const rows = engagements || [];
  return <div className="tutor-page mat-progress-desk">
    <header className="tutor-page-head"><div><h1>Student progress</h1><p>Review learning and prepare progress reports.</p></div></header>
    <div className="mat-progress-directory">
      {rows.map((row: any) => {
        const report = latest.get(row.id);
        const label = report ? riskLabel(report) : "No report";
        return <article className="mat-progress-person" key={row.id}>
          <div className="mat-progress-person-name"><span>{row.subject}</span><h2>{row.students?.name || "Student"}</h2><p>{row.title || row.current_focus}</p></div>
          <div className="mat-progress-person-summary">
            {report ? <><span className={`progress-risk-badge ${label.toLowerCase().replaceAll(" ", "-")}`}>{label}</span><small>{reportPeriodLabel(report.period_start, report.period_end)} · {report.student_visible ? "Published" : "Draft"}</small>{report.overall_score != null && <strong>{Math.round(report.overall_score)}% recorded progress</strong>}</> : <small>No report yet</small>}
          </div>
          <Link className="tutor-primary-link" href={`/tutor/progress/${row.id}`}>Open progress →</Link>
        </article>;
      })}
      {!rows.length && <p className="mat-progress-empty">No active students are assigned to you.</p>}
    </div>
  </div>;
}
