import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import Link from "next/link";
import IntakeAccessManager from "@/components/IntakeAccessManager";
import { applyIntakeToEngagement, saveOnboardingReview } from "@/app/admin/onboarding-actions";
import { createAdminClient } from "@/lib/supabase/admin";
import { onboardingStatusLabels, onboardingStatuses, type StudentIntakeLink, type StudentOnboarding } from "@/lib/student-onboarding";
import type { TutoringEngagement, TutoringSession } from "@/lib/delivery-data";

export const metadata = { title: "Student onboarding" };
export const dynamic = "force-dynamic";

type SearchParams = Promise<{
  student?: string;
  blocked?: string;
  status?: string;
}>;
type StudentRow = {
  id: string;
  name: string;
  email: string;
  status: string;
  academic_level: string | null;
  programme: string | null;
  institution: string | null;
  auth_user_id: string | null;
  portal_enabled: boolean;
};
type TutorRow = { id: string; name: string };

function formatDateTime(value: string | null) {
  if (!value) return "Not yet";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", timeStyle: "short", timeZone: "Europe/London" }).format(new Date(value));
}

function formatDate(value: string | null) {
  if (!value) return "Not set";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium" }).format(new Date(value));
}

export default async function OnboardingPage({ searchParams }: { searchParams: SearchParams }) {
  if (!await getAdminSession()) redirect("/admin/login");
  const params = await searchParams;
  const supabase = createAdminClient();
  const [studentsResult, onboardingResult, intakeLinkResult, engagementResult, sessionResult, tutorResult] = await Promise.all([
    supabase.from("students").select("id,name,email,status,academic_level,programme,institution,auth_user_id,portal_enabled").order("updated_at", { ascending: false }),
    supabase.from("student_onboarding").select("*").order("updated_at", { ascending: false }),
    supabase.from("student_intake_links").select("id,student_id,token_preview,expires_at,created_at,last_accessed_at").is("revoked_at", null).order("created_at", { ascending: false }),
    supabase.from("tutoring_engagements").select("*").order("created_at", { ascending: false }),
    supabase.from("tutoring_sessions").select("id,engagement_id,status,scheduled_for").in("status", ["planned", "completed"]),
    supabase.from("tutors").select("id,name"),
  ]);

  const students = (studentsResult.data || []) as StudentRow[];
  const onboardingRows = (onboardingResult.data || []) as StudentOnboarding[];
  const intakeLinks = (intakeLinkResult.data || []) as StudentIntakeLink[];
  const engagements = (engagementResult.data || []) as TutoringEngagement[];
  const sessions = (sessionResult.data || []) as Pick<TutoringSession, "id" | "engagement_id" | "status" | "scheduled_for">[];
  const tutors = (tutorResult.data || []) as TutorRow[];

  const onboardingByStudent = new Map(onboardingRows.map((row) => [row.student_id, row]));
  const engagementByStudent = new Map<string, TutoringEngagement>();
  for (const engagement of engagements) if (!engagementByStudent.has(engagement.student_id) || engagement.status === "active") engagementByStudent.set(engagement.student_id, engagement);
  const sessionReadyEngagements = new Set(
    sessions.map((row) => row.engagement_id)
  );
  const tutorById = new Map(tutors.map((row) => [row.id, row.name]));

  const statusFor = (id: string) => onboardingByStudent.get(id)?.status || "awaiting_intake";
  const counts = Object.fromEntries(onboardingStatuses.map(status => [status, students.filter(student => statusFor(student.id) === status).length]));
  const selectedStatus = params.student ? "all" : params.status === "all" || onboardingStatuses.some(status => status === params.status) ? params.status : "pending";
  const visibleStudents = students.filter(student => params.student ? student.id === params.student : selectedStatus === "all" || (selectedStatus === "pending" ? statusFor(student.id) !== "complete" : statusFor(student.id) === selectedStatus));
  const incomplete = [studentsResult, onboardingResult, intakeLinkResult, engagementResult, sessionResult, tutorResult].some(result => Boolean(result.error));

  return (
    <div className="admin-page mat-admin-onboarding">
      <header className="admin-page-head">
        <div>

          <h1>Student onboarding</h1>
          <p>Prepare students for their first lesson. Review intake, tutor assignment and portal access.</p>
        </div>
      </header>

      {params.blocked === "ready" && (
        <div className="admin-inline-message warning">
          Ready to start requires a submitted intake, tutor assignment and
          an enabled Student Portal login.
        </div>
      )}

      {params.blocked === "complete" && (
        <div className="admin-inline-message warning">
          Onboarding cannot be marked complete until a planned or completed
          first session is also in place.
        </div>
      )}

      {incomplete && <div className="admin-inline-message warning">Some onboarding records could not be loaded. Check the student record before making changes.</div>}
      <nav className="mat-admin-student-tabs" aria-label="Onboarding filters">
        {[["pending", "To onboard", students.length - (counts.complete || 0)], ...onboardingStatuses.map(status => [status, onboardingStatusLabels[status], counts[status]]), ["all", "All students", students.length]].map(([key, label, count]) => (
          <Link key={key} href={`/admin/onboarding?status=${key}`} className={!params.student && selectedStatus === key ? "active" : ""} aria-current={!params.student && selectedStatus === key ? "page" : undefined}>{label} <small>({count})</small></Link>
        ))}
      </nav>
      {params.student && <Link href="/admin/onboarding" className="admin-row-link">← All pending onboarding</Link>}
      <details className="admin-panel admin-detail-card mat-admin-enquiry-disclosure">
        <summary>Create or manage intake links</summary>
        <p className="admin-portal-intro">Generate a secure learning intake link or email it to the student. The raw token is shown only when generated.</p>
        <IntakeAccessManager students={students.map(({ id, name, email, status }) => ({ id, name, email, status }))} links={intakeLinks} focusStudentId={params.student} />
      </details>

      <section className="admin-onboarding-list">
        {visibleStudents.map((student) => {
          const onboarding = onboardingByStudent.get(student.id);
          const engagement = engagementByStudent.get(student.id);
          const hasPortal = Boolean(
            student.portal_enabled &&
            student.auth_user_id
          );
          const hasTutor = Boolean(engagement?.tutor_id);
          const hasFirstSession = Boolean(
            engagement &&
            sessionReadyEngagements.has(
              engagement.id
            )
          );
          const hasIntake = Boolean(onboarding?.intake_completed_at);
          const status = onboarding?.status || "awaiting_intake";
          const canReady =
            hasIntake &&
            hasTutor &&
            hasPortal;

          const canComplete =
            canReady &&
            hasFirstSession;
          return (
            <article key={student.id} className={student.id === params.student ? "is-focus" : ""}>
              <div className="admin-onboarding-head">
                <div>{engagement?.subject && <span className="admin-eyebrow">{engagement.subject}</span>}<h2>{student.name}</h2><p>{student.email} · {student.programme || student.academic_level || student.institution || ""}</p></div>
                <div className={`admin-onboarding-status status-${status}`}>{onboardingStatusLabels[status]}</div>
              </div>

              <div className="admin-readiness-grid">
                <div className={hasIntake ? "is-done" : ""}><span>1</span><strong>Intake</strong><small>{hasIntake ? `Submitted ${formatDateTime(onboarding?.intake_completed_at || null)}` : "Waiting for student"}</small></div>
                <div className={hasTutor ? "is-done" : ""}><span>2</span><strong>Tutor</strong><small>{hasTutor ? tutorById.get(engagement?.tutor_id || "") || "Assigned" : "Not assigned"}</small></div>
                <div className={hasPortal ? "is-done" : ""}><span>3</span><strong>Student login</strong><small>{hasPortal ? "Portal account enabled" : "Not activated"}</small></div>
                <div className={hasFirstSession ? "is-done" : ""}><span>4</span><strong>First session</strong><small>{hasFirstSession ? "Recorded" : "Not booked"}</small></div>
              </div>

              {onboarding?.intake_completed_at ? (
                <details className="admin-intake-review" open={student.id === params.student}>
                  <summary>Review submitted learning intake</summary>
                  <div className="admin-intake-review-grid">
                    <div><span>Target outcome</span><p>{onboarding.target_outcome || "Not provided"}</p></div>
                    <div><span>Target date</span><p>{formatDate(onboarding.target_date)}</p></div>
                    <div><span>Confidence</span><p>{onboarding.current_confidence ? `${onboarding.current_confidence}/5` : "Not provided"}</p></div>
                    <div><span>Timezone & availability</span><p>{[onboarding.timezone, onboarding.availability].filter(Boolean).join(" · ") || "Not provided"}</p></div>
                    <div className="wide"><span>Course context</span><p>{onboarding.course_context || "Not provided"}</p></div>
                    <div className="wide"><span>Strong topics</span><p>{onboarding.strong_topics || "Not provided"}</p></div>
                    <div className="wide"><span>Priority / weak topics</span><p>{onboarding.weak_topics || "Not provided"}</p></div>
                    <div className="wide"><span>Learning preferences</span><p>{onboarding.learning_preferences || "Not provided"}</p></div>
                    <div className="wide"><span>Assessment context</span><p>{onboarding.assessment_context || "Not provided"}</p></div>
                    {onboarding.accessibility_requirements && <div className="wide"><span>Teaching adjustments</span><p>{onboarding.accessibility_requirements}</p></div>}
                    {onboarding.anything_else && <div className="wide"><span>Additional context</span><p>{onboarding.anything_else}</p></div>}
                  </div>
                  {engagement && <form action={applyIntakeToEngagement} className="admin-intake-apply"><input type="hidden" name="studentId" value={student.id} /><input type="hidden" name="engagementId" value={engagement.id} /><button type="submit" className="admin-primary-button">Apply intake to tutoring plan</button><small>Copies goal, deadline, confidence, weak topics, learning preferences and assessment context into the active engagement.</small></form>}
                </details>
              ) : <div className="admin-empty compact">No learning intake submitted yet.</div>}

              <details className="admin-onboarding-footer mat-admin-onboarding-review" open={student.id === params.student}><summary>Update onboarding status or notes</summary>
                <form action={saveOnboardingReview} className="admin-onboarding-review-form">
                  <input type="hidden" name="studentId" value={student.id} />
                  <select name="status" defaultValue={status}>
                    {onboardingStatuses.map((item) => (
                      <option
                        key={item}
                        value={item}
                        disabled={
                          (
                            item === "ready" &&
                            !canReady &&
                            status !== "ready"
                          ) ||
                          (
                            item === "complete" &&
                            !canComplete &&
                            status !== "complete"
                          )
                        }
                      >
                        {onboardingStatusLabels[item]}
                      </option>
                    ))}
                  </select>
                  <input name="adminNotes" defaultValue={onboarding?.admin_notes || ""} placeholder="Internal onboarding note" />
                  <button type="submit">Save review</button>
                </form>
              </details>
              <div className="admin-onboarding-links"><Link href={`/admin/students/${student.id}`}>Student record →</Link><Link href={`/admin/student-access?student=${student.id}`}>Student login →</Link></div>
            </article>
          );
        })}
        {!visibleStudents.length && <div className="admin-panel admin-empty">No students match this view.</div>}
      </section>
    </div>
  );
}
