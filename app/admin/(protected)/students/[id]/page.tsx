import { feeRateLabel, hourlyFeeDifference, feeCurrencies } from "@/lib/fee-arrangement";
import { isTutorEligible } from "@/lib/tutor-matching";
import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import { completeRows } from "@/lib/admin-student-directory";
import { createAdminClient } from "@/lib/supabase/admin";
import type { Tutor } from "@/lib/admin-data";
import {
  engagementStatusLabels,
  engagementStatuses,
  homeworkStatusLabels,
  homeworkStatuses,
  progressStatusLabels,
  progressStatuses,
  sessionStatusLabels,
  sessionStatuses,
  type Homework,
  type LearningPlanItem,
  type LearningResource,
  type Student,
  type TutoringEngagement,
  type TutoringSession,
} from "@/lib/delivery-data";
import {
  addCourseToExistingStudent,
  addHomework,
  addLearningPlanItem,
  addLearningResource,
  addTutoringSession,
  updateEngagement,
  updateHomeworkStatus,
  updateLearningPlanProgress,
  updateTutoringSessionStatus,
} from "@/app/admin/delivery-actions";
import type { StudentCommunication } from "@/lib/student-communications";
import {
  assignLearnerAcademicCourse,
  setLearnerAcademicLesson,
} from "@/app/admin/academic-pathway-actions";
import { acknowledgeStudentCommunicationFailure } from "@/app/admin/student-management-actions";
import AdminStudentActivityTimeline from "@/components/AdminStudentActivityTimeline";

import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { formatDateTimeInTimeZone, friendlyTimeZoneLabel } from "@/lib/time-zone";
export const dynamic = "force-dynamic";
type Params = Promise<{ id: string }>;
type SearchParams = Promise<{ engagement?: string; view?: string }>;
const studentViews = [
  { key: "sessions", label: "Sessions" },
  { key: "settings", label: "Course settings" },
  { key: "learning", label: "Learning" },
  { key: "activity", label: "Student activity" },
] as const;

function formatDate(value: string | null) {
  if (!value) return "Not set";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium" }).format(new Date(value));
}

function formatDateTime(value: string | null) {
  if (!value) return "Not scheduled";
  return new Intl.DateTimeFormat("en-GB", {
    dateStyle: "medium",
    timeStyle: "short",
    timeZone: "Europe/London",
  }).format(new Date(value));
}

export default async function StudentDetailPage({
  params,
  searchParams,
}: {
  params: Params;
  searchParams: SearchParams;
}) {
  if (!await getAdminSession()) redirect("/admin/login");
  const { id } = await params;

  const adminTimeZone =
    await getAdminTimeZone();

  const formatDateTime = (
    value: string | null,
  ) =>
    formatDateTimeInTimeZone(
      value,
      adminTimeZone,
    );

  const query = await searchParams;
  const view = studentViews.find((item) => item.key === query.view)?.key || "sessions";
  const supabase = createAdminClient();

  const { data: studentData, error } = await supabase.from("students").select("*").eq("id", id).single();
  if (error || !studentData) notFound();
  const student = studentData as Student;
  const [engagementResult, tutorResult, communicationResult] = await Promise.all([
    supabase.from("tutoring_engagements").select("*", { count: "exact" }).eq("student_id", id).order("created_at", { ascending: false }).order("id"),
    supabase.from("tutors").select("*", { count: "exact" }).order("name").order("id"),
    supabase.from("student_communications").select("*", { count: "exact" }).eq("student_id", id).order("created_at", { ascending: false }).order("id").limit(12),
  ]);
  const engagements = completeRows(engagementResult) as TutoringEngagement[];
  if (engagements.some(item => item.student_id !== student.id)) throw new Error("Unexpected engagement ownership.");
  const tutors = completeRows(tutorResult) as Tutor[];
  const communications = completeRows(communicationResult, 0, 12) as StudentCommunication[];

  const requestedEngagement =
    query.engagement
      ? engagements.find(
          (item) =>
            item.id ===
            query.engagement,
        )
      : null;

  if (query.engagement !== undefined && !requestedEngagement) notFound();

  const engagement =
    requestedEngagement ||
    engagements.find(
      (item) =>
        item.status ===
        "active",
    ) ||
    engagements[0];

  const tutor = engagement?.tutor_id ? tutors.find((item) => item.id === engagement.tutor_id) : null;

  const [
    academicCourseResult,
    learnerProfileResult,
  ] = await Promise.all([
    supabase
      .from("academic_courses")
      .select("id,code,title,academic_level,lifecycle_status,sort_order", { count: "exact" })
      .order("sort_order")
      .order("code"),
    supabase
      .from("learner_profiles")
      .select("id,student_id,status,origin")
      .eq("student_id", student.id)
      .maybeSingle(),
  ]);

  if (academicCourseResult.error) {
    throw new Error(academicCourseResult.error.message);
  }

  if (learnerProfileResult.error) {
    throw new Error(learnerProfileResult.error.message);
  }

  const academicCourses = completeRows(academicCourseResult);
  const learnerProfile = learnerProfileResult.data || null;

  let learnerCourseEnrollments: Array<{
    id: string;
    learner_id: string;
    course_id: string;
    current_lesson_id: string | null;
    status: string;
    assigned_at: string;
    started_at: string | null;
    completed_at: string | null;
  }> = [];

  let enrollmentModules: Array<{
    id: string;
    course_id: string;
    module_key: string;
    title: string;
    sort_order: number;
  }> = [];

  let enrollmentLessons: Array<{
    id: string;
    module_id: string;
    lesson_number: number;
    title: string;
    lifecycle_status: string;
    sort_order: number;
  }> = [];

  if (learnerProfile) {
    const enrollmentResult = await supabase
      .from("learner_course_enrollments")
      .select(
        "id,learner_id,course_id,current_lesson_id,status,assigned_at,started_at,completed_at", { count: "exact" },
      )
      .eq("learner_id", learnerProfile.id)
      .order("assigned_at");

    if (enrollmentResult.error) {
      throw new Error(enrollmentResult.error.message);
    }

    learnerCourseEnrollments = completeRows(enrollmentResult);

    const courseIds = learnerCourseEnrollments.map(
      (item) => item.course_id,
    );

    if (courseIds.length) {
      const moduleResult = await supabase
        .from("academic_course_modules")
        .select("id,course_id,module_key,title,sort_order", { count: "exact" })
        .in("course_id", courseIds)
        .eq("lifecycle_status", "published")
        .order("sort_order");

      if (moduleResult.error) {
        throw new Error(moduleResult.error.message);
      }

      enrollmentModules = completeRows(moduleResult);

      const moduleIds = enrollmentModules.map(
        (item) => item.id,
      );

      if (moduleIds.length) {
        const lessonResult = await supabase
          .from("academic_lessons")
          .select(
            "id,module_id,lesson_number,title,lifecycle_status,sort_order", { count: "exact" },
          )
          .in("module_id", moduleIds)
          .eq("lifecycle_status", "published")
          .order("lesson_number");

        if (lessonResult.error) {
          throw new Error(lessonResult.error.message);
        }

        enrollmentLessons = completeRows(lessonResult);
      }
    }
  }

  let plan: LearningPlanItem[] = [];
  let sessions: TutoringSession[] = [];
  let homework: Homework[] = [];
  let resources: LearningResource[] = [];

  if (engagement) {
    const [planResult, sessionResult, homeworkResult, resourceResult] = await Promise.all([
      supabase.from("learning_plan_items").select("*", { count: "exact" }).eq("engagement_id", engagement.id).order("sort_order").order("created_at"),
      supabase.from("tutoring_sessions").select("*", { count: "exact" }).eq("engagement_id", engagement.id).order("scheduled_for", { ascending: false, nullsFirst: false }),
      supabase.from("homework").select("*", { count: "exact" }).eq("engagement_id", engagement.id).order("created_at", { ascending: false }),
      supabase.from("learning_resources").select("*", { count: "exact" }).eq("engagement_id", engagement.id).order("created_at", { ascending: false }),
    ]);
    plan = completeRows(planResult) as LearningPlanItem[];
    sessions = completeRows(sessionResult) as TutoringSession[];
    homework = completeRows(homeworkResult) as Homework[];
    resources = completeRows(resourceResult) as LearningResource[];
    if ([...plan, ...sessions, ...homework, ...resources].some(item => item.engagement_id !== engagement.id)) throw new Error("Unexpected course record ownership.");
  }

  const completedSessions = sessions.filter((item) => item.status === "completed");
  const totalMinutes = completedSessions.reduce((sum, item) => sum + item.duration_minutes, 0);
  const now = Date.now();
  const upcoming = sessions.filter((item) => item.status === "planned" && item.scheduled_for && new Date(item.scheduled_for).getTime() >= now)
    .sort((a, b) => new Date(a.scheduled_for!).getTime() - new Date(b.scheduled_for!).getTime());
  const upcomingIds = new Set(upcoming.map((item) => item.id));
  const needsReview = sessions.filter((item) => item.status === "planned" && !upcomingIds.has(item.id));
  const history = sessions.filter((item) => item.status !== "planned");
  const nextSession = upcoming[0];
  const studentHref = (targetView: string, courseId = engagement?.id) => {
    const params = new URLSearchParams({ view: targetView });
    if (courseId) params.set("engagement", courseId);
    return `/admin/students/${student.id}?${params.toString()}`;
  };

  return (
    <div className="admin-page mat-admin-student-workspace">
      <div className="admin-breadcrumb"><Link href="/admin/students">← Students</Link><span>{student.email}</span></div>
      <header className="admin-page-head admin-lead-head">
        <div>
          <span className="admin-eyebrow">Student record</span>
          <h1>{student.name}</h1>
          <p>{student.academic_level || "Academic level not set"}{student.programme ? ` · ${student.programme}` : ""}{student.institution ? ` · ${student.institution}` : ""}</p>
        </div>
        <div className="admin-head-actions">
          <Link className="admin-secondary-button" href={`/admin/students/${student.id}/edit`}>Edit profile</Link>
          <Link className="admin-secondary-button" href={`/admin/safeguarding/student/${student.id}`}>Safeguarding</Link>
          <Link className="admin-secondary-button" href={`/admin/onboarding?student=${student.id}`}>Onboarding</Link>
          <Link className="admin-secondary-button" href={`/admin/student-access?student=${student.id}`}>Student login</Link>
          <span className={`admin-status student-${student.status}`}>{student.status}</span>
        </div>
      </header>

      <section className="admin-panel admin-detail-card admin-course-workspaces">

        <div className="admin-card-head">

          <div>
            <h2>
              {engagements.length === 1
                ? "1 course"
                : `${engagements.length} courses`}
            </h2>

          </div>

          <span>
            Select the tutoring course to manage.
          </span>

        </div>


        {engagements.length > 0 && (
          <div className="admin-course-switcher">

            {engagements.map(
              (item) => {

                const itemTutor =
                  item.tutor_id
                    ? tutors.find(
                        (candidate) =>
                          candidate.id ===
                          item.tutor_id,
                      )
                    : null;

                const active =
                  engagement?.id ===
                  item.id;

                return (
                  <Link
                    key={item.id}
                    href={studentHref(view, item.id)}
                    aria-current={active ? "true" : undefined}
                    className={
                      active
                        ? "is-active"
                        : ""
                    }
                  >

                    <div>

                      <strong>
                        {item.module || item.title}
                      </strong>

                      <span>
                        {item.subject} · {engagementStatusLabels[item.status]}
                      </span>

                    </div>


                    <small>
                      {itemTutor?.name ||
                        "Tutor not assigned"}
                    </small>

                  </Link>
                );
              },
            )}

          </div>
        )}


        <details className="admin-disclosure admin-add-course">

          <summary>
            + Add another course
          </summary>


          <form
            action={
              addCourseToExistingStudent
            }
            className="admin-compact-form"
          >

            <input
              type="hidden"
              name="studentId"
              value={student.id}
            />


            <div className="admin-form-grid-2">

              <label>

                <span>
                  Subject / course
                </span>

                <input
                  name="subject"
                  placeholder="e.g. Econometrics"
                  required
                />

              </label>


              <label>

                <span>
                  Workspace title
                </span>

                <input
                  name="engagementTitle"
                  placeholder="e.g. MSc Econometrics support"
                />

              </label>

            </div>


            <div className="admin-form-grid-2">

              <label>

                <span>
                  Module
                </span>

                <input
                  name="module"
                  placeholder="Optional module / paper"
                />

              </label>


              <label>

                <span>
                  Tutor
                </span>

                <select
                  name="tutorId"
                  defaultValue=""
                >

                  <option value="">
                    Assign later
                  </option>

                  {tutors
                    .filter(
                      isTutorEligible,
                    )
                    .map(
                      (item) => (
                        <option
                          key={item.id}
                          value={item.id}
                        >
                          {item.name}
                        </option>
                      ),
                    )}

                </select>

              </label>

            </div>


            <label>

              <span>
                Learning goal
              </span>

              <textarea
                name="goal"
                placeholder="What does the student want to achieve in this course?"
              />

            </label>


            <label>

              <span>
                Current focus
              </span>

              <input
                name="currentFocus"
                placeholder="Current topic or stage"
              />

            </label>


            <div className="admin-form-grid-3">

              <label>

                <span>
                  Start date
                </span>

                <input
                  name="startDate"
                  type="date"
                />

              </label>


              <label>

                <span>
                  Frequency
                </span>

                <input
                  name="frequency"
                  placeholder="e.g. Weekly"
                />

              </label>


              <label>

                <span>
                  Session minutes
                </span>

                <input
                  name="sessionDuration"
                  type="number"
                  min="15"
                  max="480"
                  defaultValue="60"
                />

              </label>

            </div>


            <div className="admin-form-grid-3">

              <label>

                <span>
                  Currency
                </span>

                <select
                  name="currency"
                  defaultValue="GBP"
                >
                  <option>GBP</option>
                  <option>USD</option>
                  <option>CAD</option>
                  <option>EUR</option>
                  <option>INR</option>
                </select>

              </label>


              <label>

                <span>
                  Student hourly rate
                </span>

                <input
                  name="studentRate"
                  type="number"
                  min="0"
                  max="99999999.99"
                  step="0.01"
                />

              </label>


              <label>

                <span>
                  Tutor hourly rate
                </span>

                <input
                  name="tutorRate"
                  type="number"
                  min="0"
                  max="99999999.99"
                  step="0.01"
                />

              </label>

            </div>


            <p className="admin-help">Enter 0 for free tuition or no tutor remuneration; leave blank if not agreed. Both rates use the selected currency.</p>
            <button
              className="admin-primary-button"
              type="submit"
            >
              Create course workspace
            </button>

          </form>

        </details>

      </section>


      <nav className="mat-admin-student-tabs" aria-label="Student management views">
        {studentViews.map((item) => (
          <Link key={item.key} href={studentHref(item.key)} aria-current={view === item.key ? "page" : undefined} className={view === item.key ? "is-active" : undefined}>{item.label}</Link>
        ))}
      </nav>

      {view === "sessions" && (engagement ? (
        <div className="admin-student-stack">
          <section className="admin-panel admin-detail-card mat-admin-course-summary">
            <div className="admin-card-head"><div><h2>{engagement.module || engagement.title}</h2><span>{engagement.subject} · {tutor?.name || "Tutor not assigned"}</span></div><span className={`admin-status engagement-${engagement.status}`}>{engagementStatusLabels[engagement.status]}</span></div>
            <div className="mat-admin-course-facts">
              <div><span>Next session</span><strong>{nextSession ? formatDateTime(nextSession.scheduled_for) : "Not booked"}</strong></div>
              <div><span>Completed teaching</span><strong>{completedSessions.length} sessions · {Math.round(totalMinutes / 60 * 10) / 10} hours</strong></div>
              <div><span>Session duration</span><strong>{engagement.session_duration_minutes} min{engagement.frequency ? ` · ${engagement.frequency}` : ""}</strong></div>
            </div>
            <Link className="admin-row-link" href={studentHref("settings")}>Edit tutor, course and rates →</Link>
          </section>
          <section className="admin-panel admin-detail-card mat-admin-student-sessions">
  <div className="admin-card-head"><div><h2>Sessions</h2><span>{completedSessions.length} completed · {sessions.length} total</span></div><Link className="admin-row-link" href="/admin/sessions">All sessions →</Link></div>
              <details className="admin-disclosure"><summary>Schedule or record session</summary><form action={addTutoringSession} className="admin-compact-form admin-session-form">
              <input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} />
              <div className="admin-form-grid-3"><label><span>Date & time</span>
                <small>Admin timezone: {friendlyTimeZoneLabel(adminTimeZone)}</small><input name="scheduledFor" type="datetime-local" /></label><label><span>Status</span><select name="status" defaultValue="planned">{sessionStatuses.map((status) => <option key={status} value={status}>{sessionStatusLabels[status]}</option>)}</select></label><label><span>Duration</span><input name="durationMinutes" type="number" min="15" max="480" defaultValue={engagement.session_duration_minutes} /></label></div>
              <label><span>Topic / lesson title</span><input name="topic" required placeholder="Inference for regression coefficients" /></label>
              <label><span>Lesson notes</span><textarea name="lessonNotes" placeholder="Concepts covered, examples worked, misconceptions addressed…" /></label>
              <div className="admin-form-grid-2"><label><span>Understanding (1–5)</span><input name="understandingRating" type="number" min="1" max="5" /></label><label><span>Next topic</span><input name="nextTopic" /></label></div>
              <label><span>Homework summary</span><input name="homeworkSummary" /></label>
              <input type="hidden" name="feeVersion" value={engagement.updated_at} /><p className="admin-help">New session rates are copied from the current course arrangement. Existing session rates are not changed.</p>
              <label className="admin-email-toggle admin-email-toggle-block"><input name="notifyStudent" type="checkbox" /> Email this session update to the student</label>
              <button className="admin-primary-button" type="submit">Save session</button>
            </form></details>
  {([{ title: "Upcoming", records: upcoming }, { title: "Needs review", records: needsReview }, { title: "History", records: history }]).map((group) => (
    <section className="mat-admin-session-group" key={group.title}>
      <h3>{group.title} <span>{group.records.length}</span></h3>
      {group.records.length ? <div className="admin-session-list">{group.records.map((item) => (
        <article key={item.id} className="mat-admin-session-record">
  <div className="mat-admin-session-row">
    <div className="admin-session-date"><strong>{formatDateTime(item.scheduled_for)}</strong><span>{item.duration_minutes} min</span></div>
    <div className="admin-session-copy"><strong>{item.topic}</strong>{item.next_topic && <small>Next: {item.next_topic}</small>}</div>
    <div className="mat-admin-session-actions"><span className={`admin-status session-${item.status}`}>{sessionStatusLabels[item.status]}</span><Link className="admin-row-link" href={`/admin/sessions/${item.id}`}>Open record →</Link></div>
  </div>
  <details className="admin-disclosure mat-admin-session-edit"><summary>Lesson details &amp; status</summary>
    {item.lesson_notes && <p className="mat-admin-session-notes">{item.lesson_notes}</p>}
    {item.understanding_rating && <p className="admin-help">Understanding: {item.understanding_rating}/5</p>}
    <p className="admin-help">Student hourly rate: {feeRateLabel(item.student_rate, item.currency, "student")}</p>
    <form action={updateTutoringSessionStatus} className="admin-inline-form"><input type="hidden" name="sessionId" value={item.id} /><input type="hidden" name="studentId" value={student.id} /><select name="status" defaultValue={item.status}>{sessionStatuses.map((status) => <option key={status} value={status}>{sessionStatusLabels[status]}</option>)}</select><label className="admin-email-toggle"><input name="notifyStudent" type="checkbox" /> Email</label><button type="submit">Save</button></form>
  </details>
</article>
      ))}</div> : <p className="admin-help">{group.title === "Upcoming" ? "No upcoming sessions booked." : group.title === "Needs review" ? "No planned sessions awaiting review." : "No session history yet."}</p>}
    </section>
  ))}
</section>
        </div>
      ) : <section className="admin-panel admin-detail-card"><h2>No tutoring course</h2><p>Add a course above to schedule sessions for this student.</p></section>)}

      {view === "settings" && (engagement ? (
        <div className="admin-student-stack">
          <div className="mat-admin-finance-heading"><h2>Course rates</h2><Link className="admin-row-link" href={`/admin/finance?side=student&engagement=${encodeURIComponent(engagement.id)}`}>Course billing and payment records →</Link></div>
          <section className="admin-panel admin-detail-card admin-finance-strip">
            <div><span>Student hourly rate</span><strong>{feeRateLabel(engagement.student_rate, engagement.currency, "student")}</strong></div><div><span>Tutor hourly rate</span><strong>{feeRateLabel(engagement.tutor_rate, engagement.currency, "tutor")}</strong></div><div><span>Hourly teaching margin before other costs</span><strong>{hourlyFeeDifference(engagement)}</strong></div><div><span>Start date</span><strong>{formatDate(engagement.start_date)}</strong></div>
          </section>
          <section className="admin-panel admin-detail-card">
              <div className="admin-card-head"><h2>Edit course and tutor</h2><span>Internal</span></div>
              <form action={updateEngagement} className="admin-compact-form">
                <input type="hidden" name="feeVersion" value={engagement.updated_at} />
                <p className="admin-help">Enter 0 for free tuition or no tutor remuneration; leave blank if not agreed. Changes apply only to newly created sessions, not existing planned or completed sessions. Changing currency does not convert amounts.</p>
                <input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} />
                <div className="admin-form-grid-2"><label><span>Status</span><select name="status" defaultValue={engagement.status}>{engagementStatuses.map((status) => <option key={status} value={status}>{engagementStatusLabels[status]}</option>)}</select></label><label><span>Tutor</span><select name="tutorId" defaultValue={engagement.tutor_id || ""}><option value="">Not assigned</option>{tutors.map((item) => <option key={item.id} value={item.id} disabled={!isTutorEligible(item) && item.id !== engagement.tutor_id}>{item.name}{!isTutorEligible(item) ? " (review required)" : ""}</option>)}</select></label></div>
                <div className="admin-form-grid-2"><label><span>Module</span><input name="module" defaultValue={engagement.module || ""} /></label><label><span>Current focus</span><input name="currentFocus" defaultValue={engagement.current_focus || ""} /></label></div>
                <div className="admin-form-grid-2"><label><span>Frequency</span><input name="frequency" defaultValue={engagement.frequency || ""} /></label><label><span>Session minutes</span><input name="sessionDuration" type="number" min="15" max="480" defaultValue={engagement.session_duration_minutes} /></label></div>
                <div className="admin-form-grid-3"><label><span>Currency</span><select name="currency" required defaultValue={(feeCurrencies as readonly string[]).includes(engagement.currency) ? engagement.currency : ""}><option value="" disabled>Choose valid currency</option><option>GBP</option><option>USD</option><option>CAD</option><option>EUR</option><option>INR</option></select></label><label><span>Student hourly rate</span><input name="studentRate" type="number" min="0" max="99999999.99" step="0.01" defaultValue={engagement.student_rate ?? ""} /></label><label><span>Tutor hourly rate</span><input name="tutorRate" type="number" min="0" max="99999999.99" step="0.01" defaultValue={engagement.tutor_rate ?? ""} /></label></div>
                <details className="admin-disclosure"><summary>Academic details (optional)</summary><div className="admin-compact-form mat-admin-optional-fields">
                <label><span>Goal</span><textarea name="goal" defaultValue={engagement.goal || ""} /></label>
                <label><span>Target</span><input name="target" defaultValue={engagement.target || ""} /></label>
                <label><span>Weak topics</span><input name="weakTopics" defaultValue={(engagement.weak_topics || []).join(", ")} /></label>
                <div className="admin-form-grid-2"><label><span>Confidence (1–5)</span><input name="confidence" type="number" min="1" max="5" defaultValue={engagement.confidence ?? ""} /></label><label><span>Next exam / deadline</span><input name="upcomingDeadline" type="date" defaultValue={engagement.upcoming_deadline || ""} /></label></div>
                <label><span>Learning preference</span><input name="learningStyle" defaultValue={engagement.preferred_learning_style || ""} /></label>
                <label><span>Academic assessment</span><textarea name="assessmentSummary" defaultValue={engagement.assessment_summary || ""} /></label>
                </div></details>
                <label><span>Internal notes</span><textarea name="notes" defaultValue={engagement.notes || ""} /></label>
                <button className="admin-primary-button" type="submit">Save engagement</button>
              </form>
            </section>
          <details className="admin-panel admin-detail-card mat-admin-learning-plan"><summary>Saved course information</summary>
            <div className="admin-summary-grid">
              <div><span>Subject</span><strong>{engagement.subject}</strong></div>
              <div><span>Module</span><strong>{engagement.module || "Not set"}</strong></div>
              <div><span>Tutor</span><strong>{tutor?.name || "Not assigned"}</strong></div>
              <div><span>Frequency</span><strong>{engagement.frequency || "Not set"}</strong></div>
              <div><span>Session length</span><strong>{engagement.session_duration_minutes} min</strong></div>
              <div><span>Current focus</span><strong>{engagement.current_focus || "Not set"}</strong></div>
              <div><span>Confidence</span><strong>{engagement.confidence ? `${engagement.confidence}/5` : "Not assessed"}</strong></div>
              <div><span>Next deadline</span><strong>{formatDate(engagement.upcoming_deadline)}</strong></div>
              <div><span>Learning preference</span><strong>{engagement.preferred_learning_style || "Not set"}</strong></div>
            </div>
            {engagement.weak_topics?.length > 0 && <div className="admin-learning-goal"><span>Weak / priority topics</span><p>{engagement.weak_topics.join(" · ")}</p></div>}
            {engagement.assessment_summary && <div className="admin-learning-goal"><span>Initial academic assessment</span><p>{engagement.assessment_summary}</p></div>}
            {engagement.goal && <div className="admin-learning-goal"><span>Learning goal</span><p>{engagement.goal}</p></div>}
            {engagement.target && <div className="admin-learning-goal"><span>Target</span><p>{engagement.target}</p></div>}
          </details>
        </div>
      ) : <section className="admin-panel admin-detail-card"><h2>No tutoring course</h2><p>Add a course above to assign a tutor and set rates.</p></section>)}

      {view === "learning" && (
        <div className="admin-student-stack">
          {engagement && <>
            <div className="admin-delivery-columns">
            <section className="admin-panel admin-detail-card">
              <div className="admin-card-head"><h2>Homework & practice</h2><span>{homework.length} items</span></div>
              <div className="admin-homework-list">
                {homework.map((item) => (
                  <article key={item.id}><div><strong>{item.title}</strong><span>{item.due_date ? `Due ${formatDate(item.due_date)}` : "No due date"}</span>{item.description && <p>{item.description}</p>}</div><form action={updateHomeworkStatus} className="admin-inline-form admin-homework-action"><input type="hidden" name="homeworkId" value={item.id} /><input type="hidden" name="studentId" value={student.id} /><select name="status" defaultValue={item.status}>{homeworkStatuses.map((status) => <option key={status} value={status}>{homeworkStatusLabels[status]}</option>)}</select><input name="feedback" defaultValue={item.tutor_feedback || ""} placeholder="Feedback" /><label className="admin-email-toggle"><input name="notifyStudent" type="checkbox" /> Email</label><button type="submit">Save</button></form></article>
                ))}
                {!homework.length && <div className="admin-empty compact">No homework assigned yet.</div>}
              </div>
              <details className="admin-disclosure"><summary>Assign homework</summary><form action={addHomework} className="admin-compact-form"><input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} /><label><span>Title</span><input name="title" required /></label><label><span>Description</span><textarea name="description" /></label><label><span>Due date</span><input name="dueDate" type="date" /></label><label className="admin-email-toggle admin-email-toggle-block"><input name="notifyStudent" type="checkbox" /> Email this homework to the student</label><button className="admin-primary-button" type="submit">Assign homework</button></form></details>
            </section>

            <section className="admin-panel admin-detail-card">
              <div className="admin-card-head"><h2>Materials & resources</h2><span>{resources.length} items</span></div>
              <div className="admin-resource-list">
                {resources.map((item) => <article key={item.id}><div><span>{item.resource_type}</span><strong>{item.title}</strong>{item.note && <p>{item.note}</p>}</div>{item.url && <a href={item.url} target="_blank" rel="noreferrer">Open ↗</a>}</article>)}
                {!resources.length && <div className="admin-empty compact">No resources attached yet.</div>}
              </div>
              <details className="admin-disclosure"><summary>Add resource</summary><form action={addLearningResource} className="admin-compact-form"><input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} /><label><span>Title</span><input name="title" required /></label><div className="admin-form-grid-2"><label><span>Type</span><select name="resourceType" defaultValue="link"><option value="link">Link</option><option value="note">Note</option><option value="worksheet">Worksheet</option><option value="syllabus">Syllabus</option><option value="other">Other</option></select></label><label><span>URL</span><input name="url" type="url" placeholder="https://…" /></label></div><label><span>Note</span><textarea name="note" /></label><button className="admin-primary-button" type="submit">Add resource</button></form></details>
            </section>
          </div>
            <details className="admin-panel admin-detail-card mat-admin-learning-plan"><summary>Learning plan <span>{plan.length} topics</span></summary>
              <div className="admin-plan-list">
                {plan.map((item) => (
                  <article key={item.id} className={`priority-${item.priority}`}>
                    <div className="admin-plan-copy"><div><strong>{item.topic}</strong><span>{item.priority} priority</span></div>{item.objective && <p>{item.objective}</p>}</div>
                    <form action={updateLearningPlanProgress} className="admin-inline-form">
                      <input type="hidden" name="itemId" value={item.id} /><input type="hidden" name="studentId" value={student.id} />
                      <select name="progress" defaultValue={item.progress_status}>{progressStatuses.map((status) => <option key={status} value={status}>{progressStatusLabels[status]}</option>)}</select>
                      <button type="submit">Save</button>
                    </form>
                  </article>
                ))}
                {!plan.length && <div className="admin-empty compact">No learning-plan topics yet.</div>}
              </div>
              <details className="admin-disclosure"><summary>Add learning-plan topic</summary><form action={addLearningPlanItem} className="admin-compact-form">
                <input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} />
                <label><span>Topic</span><input name="topic" required placeholder="Confidence intervals" /></label>
                <label><span>Objective</span><textarea name="objective" placeholder="What should the student be able to do?" /></label>
                <label><span>Priority</span><select name="priority" defaultValue="medium"><option value="high">High</option><option value="medium">Medium</option><option value="low">Low</option></select></label>
                <button className="admin-primary-button" type="submit">Add topic</button>
              </form></details>
            </details>
          </>}
          <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>

            <h2>MAT academic courses</h2>
          </div>
          <span>
            {learnerCourseEnrollments.length
              ? `${learnerCourseEnrollments.length} assigned`
              : "No MAT courses assigned"}
          </span>
        </div>

        <p className="admin-help">
          MAT courses are assigned directly to the student and are separate
          from tutoring workspaces, tutors, sessions and billing.
        </p>

        <div className="admin-plan-list">
          {learnerCourseEnrollments.map((enrollment) => {
            const course =
              academicCourses.find(
                (item) => item.id === enrollment.course_id,
              ) || null;

            const currentLesson =
              enrollment.current_lesson_id
                ? enrollmentLessons.find(
                    (item) =>
                      item.id === enrollment.current_lesson_id,
                  ) || null
                : null;

            const currentModule =
              currentLesson
                ? enrollmentModules.find(
                    (item) =>
                      item.id === currentLesson.module_id,
                  ) || null
                : null;

            const courseModules =
              enrollmentModules.filter(
                (item) =>
                  item.course_id === enrollment.course_id,
              );

            const courseModuleIds =
              new Set(
                courseModules.map((item) => item.id),
              );

            const courseLessons =
              enrollmentLessons.filter(
                (item) =>
                  courseModuleIds.has(item.module_id),
              );

            return (
              <article key={enrollment.id}>
                <div className="admin-plan-copy">
                  <div>
                    <strong>
                      {course
                        ? `${course.code} · ${course.title}`
                        : "MAT academic course"}
                    </strong>
                    <span>
                      {enrollment.status.replaceAll("_", " ")}
                    </span>
                  </div>

                  <p>
                    {currentLesson && currentModule
                      ? `Current: ${currentModule.module_key} · ${currentLesson.lesson_number}. ${currentLesson.title}`
                      : `${courseModules.length} modules · ${courseLessons.length} lessons · Not started`}
                  </p>
                </div>

                {course?.lifecycle_status === "published" && ["assigned", "active", "paused"].includes(enrollment.status) && <form
                  action={setLearnerAcademicLesson}
                  className="admin-inline-form"
                >
                  <input
                    type="hidden"
                    name="studentId"
                    value={student.id}
                  />
                  <input
                    type="hidden"
                    name="enrollmentId"
                    value={enrollment.id}
                  />

                  <select
                    name="lessonId"
                    defaultValue={
                      enrollment.current_lesson_id || ""
                    }
                    required
                  >
                    <option value="">
                      Choose current lesson
                    </option>

                    {courseModules.flatMap((module) =>
                      courseLessons
                        .filter(
                          (lesson) =>
                            lesson.module_id === module.id,
                        )
                        .map((lesson) => (
                          <option
                            key={lesson.id}
                            value={lesson.id}
                          >
                            {module.module_key} ·{" "}
                            {lesson.lesson_number}.{" "}
                            {lesson.title}
                          </option>
                        )),
                    )}
                  </select>

                  <button type="submit">
                    Save lesson
                  </button>
                </form>}
              </article>
            );
          })}

          {!learnerCourseEnrollments.length && (
            <div className="admin-empty compact">
              No MAT courses have been assigned to this student yet.
            </div>
          )}
        </div>

        <details className="admin-disclosure">
          <summary>+ Assign MAT course</summary>

          <form
            action={assignLearnerAcademicCourse}
            className="admin-compact-form"
          >
            <input
              type="hidden"
              name="studentId"
              value={student.id}
            />

            <label>
              <span>Academic course</span>
              <select name="courseId" required>
                <option value="">
                  Choose MAT course
                </option>

                {academicCourses
                  .filter(
                    (course) =>
                      course.lifecycle_status === "published" && !learnerCourseEnrollments.some(
                        (enrollment) =>
                          enrollment.course_id === course.id,
                      ),
                  )
                  .map((course) => (
                    <option
                      key={course.id}
                      value={course.id}
                    >
                      {course.code} · {course.title}
                    </option>
                  ))}
              </select>
            </label>

            <button
              className="admin-primary-button"
              type="submit"
            >
              Assign MAT course
            </button>
          </form>
        </details>
      </section>
        </div>
      )}

      {view === "activity" && (
        <div className="admin-student-stack">
          <AdminStudentActivityTimeline studentId={student.id} />
          <section className="admin-panel admin-detail-card">
            <div className="admin-card-head"><div><h2>Student communications</h2><span>Resend delivery log</span></div></div>
            <div className="admin-communication-list">
              {communications.map((item) => (
                <article key={item.id}>
                  <div>
                    <strong>{item.subject}</strong>
                    <span>
                      {item.communication_type.replaceAll("_", " ")} ·{" "}
                      {formatDateTime(item.created_at)}
                    </span>
                  </div>

                  <div className={`admin-status communication-${item.status}`}>
                    {item.status}
                    {item.failure_acknowledged_at ? " · acknowledged" : ""}
                  </div>

                  {item.error && <small>{item.error}</small>}

                  {item.status === "failed" &&
                    !item.failure_acknowledged_at && (
                      <form
                        action={acknowledgeStudentCommunicationFailure}
                        className="admin-inline-form"
                      >
                        <input
                          type="hidden"
                          name="studentId"
                          value={student.id}
                        />
                        <input
                          type="hidden"
                          name="communicationId"
                          value={item.id}
                        />
                        <input
                          name="acknowledgementNote"
                          placeholder="Resolution note (optional)"
                        />
                        <button type="submit">
                          Acknowledge resolved
                        </button>
                      </form>
                    )}

                  {item.failure_acknowledged_at && (
                    <small>
                      Acknowledged{" "}
                      {formatDateTime(item.failure_acknowledged_at)}
                      {item.failure_acknowledged_by_email
                        ? ` by ${item.failure_acknowledged_by_email}`
                        : ""}
                      {item.failure_acknowledgement_note
                        ? ` · ${item.failure_acknowledgement_note}`
                        : ""}
                    </small>
                  )}
                </article>
              ))}
              {!communications.length && <div className="admin-empty compact">No student emails logged yet.</div>}
            </div>
          </section>
        </div>
      )}
    </div>
  );
}
