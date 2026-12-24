"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { calculateProgressMetrics, reportPeriodLabel } from "@/lib/progress";
import { validProgressPeriod, reportMatchesEngagement } from "@/lib/tutor-progress-overview";
import { sendProgressReportEmail } from "@/lib/email/student";
import { recordStudentCommunication } from "@/lib/student-communications";

async function tutorContext() {
  const session = await getTutorSession();
  if (!session) redirect("/tutor/login?unauthorized=1");
  return { session, supabase: createAdminClient() };
}
function text(formData: FormData, key: string, max = 8000) { return String(formData.get(key) || "").trim().slice(0, max); }
function nullable(formData: FormData, key: string, max = 8000) { return text(formData, key, max) || null; }
function clamp(value: string) { if (!value.trim()) return null; const n = Number(value); return Number.isFinite(n) ? Math.max(0, Math.min(100, Math.round(n))) : null; }

async function ownedEngagement(supabase: any, tutorId: string, engagementId: string) {
  const { data, error } = await supabase.from("tutoring_engagements")
    .select("id,student_id,tutor_id,subject,title,students(name,email)")
    .eq("id", engagementId).eq("tutor_id", tutorId).maybeSingle();
  if (error || !data) throw new Error("You do not have access to this student engagement.");
  return data as any;
}

export async function updateTutorTopicProgress(formData: FormData) {
  const { session, supabase } = await tutorContext();
  const engagementId = text(formData, "engagementId", 100);
  const itemId = text(formData, "itemId", 100);
  if (!engagementId || !itemId) return;
  await ownedEngagement(supabase, session.tutor.id, engagementId);
  const statusRaw = text(formData, "progressStatus", 30);
  const progressStatus = ["needs_work", "developing", "comfortable", "mastered"].includes(statusRaw) ? statusRaw : "developing";
  const { error } = await supabase.from("learning_plan_items").update({
    progress_status: progressStatus,
    mastery_percent: clamp(text(formData, "masteryPercent", 10)),
    strength_note: nullable(formData, "strengthNote", 2000),
    next_step: nullable(formData, "nextStep", 2000),
    last_assessed_at: new Date().toISOString(),
    updated_at: new Date().toISOString(),
  }).eq("id", itemId).eq("engagement_id", engagementId);
  if (error) throw new Error(error.message);
  revalidatePath(`/tutor/progress/${engagementId}`);
}

export async function generateTutorProgressReport(formData: FormData) {
  const { session, supabase } = await tutorContext();
  const engagementId = text(formData, "engagementId", 100);
  const periodStart = text(formData, "periodStart", 20);
  const periodEnd = text(formData, "periodEnd", 20);
  if (!engagementId || !validProgressPeriod(periodStart, periodEnd)) throw new Error("Select a valid reporting period.");
  const engagement = await ownedEngagement(supabase, session.tutor.id, engagementId);
  const { data: existing, error: existingError } = await supabase.from("progress_reports")
    .select("id,engagement_id,student_id,tutor_id,updated_at")
    .eq("engagement_id", engagementId).eq("period_start", periodStart).eq("period_end", periodEnd).maybeSingle();
  if (existingError) throw new Error("Could not check existing report.");
  if (existing && (!reportMatchesEngagement(existing, engagement, session.tutor.id) || formData.get("replaceExisting") !== "on")) {
    throw new Error("This period already has a report. Only its assigned tutor may explicitly replace it; contact MAT if necessary.");
  }
  const metrics =
    await calculateProgressMetrics(
      supabase,
      engagementId,
      periodStart,
      periodEnd,
      session.tutor.timezone,
    );
  const title = nullable(formData, "title", 300) || `${engagement.subject} progress report`;
  const studentVisible =
    formData.get("studentVisible") === "on";

  const emailStudent =
    studentVisible &&
    formData.get("emailStudent") === "on";

  const publishedAt =
    studentVisible
      ? new Date().toISOString()
      : null;

  const nextFocus =
    nullable(
      formData,
      "nextFocus",
    );

  const payload = {
    student_id: engagement.student_id,
    engagement_id: engagement.id,
    tutor_id: session.tutor.id,
    period_start: periodStart,
    period_end: periodEnd,
    title,
    overall_score: metrics.overallScore,
    attendance_rate: metrics.attendanceRate,
    homework_completion_rate: metrics.homeworkCompletionRate,
    average_understanding: metrics.averageUnderstanding,
    topic_mastery_average: metrics.topicMasteryAverage,
    sessions_completed: metrics.sessionsCompleted,
    sessions_missed: metrics.sessionsMissed,
    homework_completed: metrics.homeworkCompleted,
    homework_total: metrics.homeworkTotal,
    summary: nullable(formData, "summary"),
    strengths: nullable(formData, "strengths"),
    areas_for_improvement: nullable(formData, "areasForImprovement"),
    next_focus: nextFocus,
    tutor_comment: nullable(formData, "tutorComment"),
    student_visible: studentVisible,
    published_at: publishedAt,
    created_by: "tutor",
    updated_at: new Date().toISOString(),
  };
  // Recheck assignment before writing; avoid a blind upsert over another tutor's report.
  const current = await ownedEngagement(supabase, session.tutor.id, engagementId);
  if (current.student_id !== engagement.student_id) throw new Error("Student assignment changed. Reload before saving.");
  const { data: report, error } = existing
    ? await supabase.from("progress_reports").update(payload).eq("id", existing.id).eq("engagement_id", engagement.id)
      .eq("student_id", engagement.student_id).eq("tutor_id", session.tutor.id).eq("updated_at", existing.updated_at).select("*").single()
    : await supabase.from("progress_reports").insert(payload).select("*").single();
  if (error || !report) throw new Error(error?.message || "Could not save progress report.");

  /*
   * A progress report should move the live learning
   * journey forward, not leave its next focus trapped
   * inside a historical report.
   */
  if (nextFocus) {
    const {
      error: focusError,
    } =
      await supabase
        .from(
          "tutoring_engagements",
        )
        .update({
          current_focus:
            nextFocus,
        })
        .eq(
          "id",
          engagement.id,
        )
        .eq(
          "tutor_id",
          session.tutor.id,
        );

    if (focusError) {
      throw new Error(
        focusError.message,
      );
    }
  }

  const student = engagement.students;
  if (emailStudent && student?.email) {
    const result = await sendProgressReportEmail({
      reportId: report.id,
      name: student.name,
      email: student.email,
      title: report.title,
      periodLabel: reportPeriodLabel(report.period_start, report.period_end),
      overallScore: report.overall_score,
      attendanceRate: report.attendance_rate,
      homeworkCompletionRate: report.homework_completion_rate,
      averageUnderstanding: report.average_understanding,
      summary: report.summary,
      strengths: report.strengths,
      areasForImprovement: report.areas_for_improvement,
      nextFocus: report.next_focus,
    });
    await recordStudentCommunication({
      studentId: engagement.student_id,
      engagementId: engagement.id,
      type: "progress_report",
      recipient: student.email,
      subject: `${report.title} — My Academic Tutor`,
      result,
      createdByEmail: session.user.email || null,
    });

    if (result.ok) {
      const {
        error: notificationTimestampError,
      } =
        await supabase
          .from("progress_reports")
          .update({
            student_notified_at:
              new Date().toISOString(),
          })
          .eq(
            "id",
            report.id,
          );

      if (notificationTimestampError) {
        console.error(
          "Could not record progress report notification:",
          notificationTimestampError.message,
        );
      }
    }
  }

  revalidatePath("/tutor");
  revalidatePath("/tutor/students");
  revalidatePath("/tutor/progress");
  revalidatePath(`/tutor/progress/${engagementId}`);
  redirect(`/tutor/progress/report/${report.id}`);
}
