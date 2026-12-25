import { adminReportMatches } from "@/lib/admin-academic-overview";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { notFound } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import ProgressReportView from "@/components/ProgressReportView";
import PrintButton from "@/components/PrintButton";
import type { ProgressReport } from "@/lib/progress";
export const dynamic = "force-dynamic";
type Params = Promise<{ reportId: string }>;
export default async function AdminProgressReportPage({ params }: { params: Params }) {
  const { reportId } = await params; if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();
  const { data: report, error } = await supabase.from("progress_reports").select("*").eq("id", reportId).single();
  if (error || !report) notFound();
  const { data: engagement, error: engagementError } = await supabase.from("tutoring_engagements").select("id,student_id,subject,students(name)").eq("id", report.engagement_id).single();
  if (engagementError || !engagement || !adminReportMatches(report,engagement)) notFound();
  const tutorResult = report.tutor_id ? await supabase.from("tutors").select("name").eq("id", report.tutor_id).maybeSingle() : null;
  if (tutorResult?.error) throw new Error("Report tutor unavailable.");
  return <div className="progress-print-page"><div className="progress-print-toolbar"><Link href={`/admin/progress/${report.engagement_id}`}>← Back</Link><PrintButton/></div><ProgressReportView report={report as ProgressReport} studentName={(engagement as any)?.students?.name || "Student"} subject={(engagement as any)?.subject || "Tutoring"} tutorName={tutorResult?.data?.name || null}/></div>;
}
