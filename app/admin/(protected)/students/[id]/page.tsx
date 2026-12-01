import Link from "next/link";
import { notFound } from "next/navigation";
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
  assignAcademicCourse,
  setCurrentAcademicLesson,
} from "@/app/admin/academic-pathway-actions";
import { acknowledgeStudentCommunicationFailure } from "@/app/admin/student-management-actions";
import AdminStudentActivityTimeline from "@/components/AdminStudentActivityTimeline";

import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { formatDateTimeInTimeZone, friendlyTimeZoneLabel } from "@/lib/time-zone";
export const dynamic = "force-dynamic";
type Params = Promise<{ id: string }>;
type SearchParams = Promise<{ engagement?: string }>;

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

function money(value: number | null, currency: string) {
  return value === null ? "—" : `${currency} ${Number(value).toFixed(2)}`;
}

export default async function StudentDetailPage({
  params,
  searchParams,
}: {
  params: Params;
  searchParams: SearchParams;
}) {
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
  const supabase = createAdminClient();

  const [{ data: studentData, error }, { data: engagementData }, { data: tutorData }, { data: communicationData }] = await Promise.all([
    supabase.from("students").select("*").eq("id", id).single(),
    supabase.from("tutoring_engagements").select("*").eq("student_id", id).order("created_at", { ascending: false }),
    supabase.from("tutors").select("*").order("name"),
    supabase.from("student_communications").select("*").eq("student_id", id).order("created_at", { ascending: false }).limit(12),
  ]);
  if (error || !studentData) notFound();

  const student = studentData as Student;
  const engagements = (engagementData || []) as TutoringEngagement[];

  const requestedEngagement =
    query.engagement
      ? engagements.find(
          (item) =>
            item.id ===
            query.engagement,
        )
      : null;

  const engagement =
    requestedEngagement ||
    engagements.find(
      (item) =>
        item.status ===
        "active",
    ) ||
    engagements[0];

  const tutors = (tutorData || []) as Tutor[];
  const communications = (communicationData || []) as StudentCommunication[];
  const tutor = engagement?.tutor_id ? tutors.find((item) => item.id === engagement.tutor_id) : null;

  const { data: academicCourseData, error: academicCourseError } =
    await supabase
      .from("academic_courses")
      .select("id,code,title,academic_level,lifecycle_status")
      .order("sort_order")
      .order("code");

  if (academicCourseError) {
    throw new Error(academicCourseError.message);
  }

  const academicCourses = academicCourseData || [];

  const selectedAcademicCourse =
    engagement?.academic_course_id
      ? academicCourses.find(
          (course) =>
            course.id === engagement.academic_course_id,
        ) || null
      : null;

  let academicModules: Array<{
    id: string;
    course_id: string;
    module_key: string;
    title: string;
    sort_order: number;
  }> = [];

  let academicLessons: Array<{
    id: string;
    module_id: string;
    lesson_number: number;
    title: string;
    lifecycle_status: string;
    sort_order: number;
  }> = [];

  let plan: LearningPlanItem[] = [];
  let sessions: TutoringSession[] = [];
  let homework: Homework[] = [];
  let resources: LearningResource[] = [];

  if (engagement) {
    if (engagement.academic_course_id) {
      const [moduleResult, lessonResult] = await Promise.all([
        supabase
          .from("academic_course_modules")
          .select("id,course_id,module_key,title,sort_order")
          .eq("course_id", engagement.academic_course_id)
          .order("sort_order"),
        supabase
          .from("academic_lessons")
          .select(
            "id,module_id,lesson_number,title,lifecycle_status,sort_order",
          )
          .order("lesson_number"),
      ]);

      if (moduleResult.error) {
        throw new Error(moduleResult.error.message);
      }

      if (lessonResult.error) {
        throw new Error(lessonResult.error.message);
      }

      academicModules = moduleResult.data || [];

      const moduleIds = new Set(
        academicModules.map((module) => module.id),
      );

      academicLessons = (lessonResult.data || []).filter(
        (lesson) => moduleIds.has(lesson.module_id),
      );
    }

    const [planResult, sessionResult, homeworkResult, resourceResult] = await Promise.all([
      supabase.from("learning_plan_items").select("*").eq("engagement_id", engagement.id).order("sort_order").order("created_at"),
      supabase.from("tutoring_sessions").select("*").eq("engagement_id", engagement.id).order("scheduled_for", { ascending: false, nullsFirst: false }),
      supabase.from("homework").select("*").eq("engagement_id", engagement.id).order("created_at", { ascending: false }),
      supabase.from("learning_resources").select("*").eq("engagement_id", engagement.id).order("created_at", { ascending: false }),
    ]);
    plan = (planResult.data || []) as LearningPlanItem[];
    sessions = (sessionResult.data || []) as TutoringSession[];
    homework = (homeworkResult.data || []) as Homework[];
    resources = (resourceResult.data || []) as LearningResource[];
  }

  const academicLessonIds = new Set(
    academicLessons.map((lesson) => lesson.id),
  );

  const academicPlanItems = plan.filter(
    (item) =>
      item.academic_lesson_id &&
      academicLessonIds.has(item.academic_lesson_id),
  );

  const currentAcademicPlanItem =
    academicPlanItems.find(
      (item) => item.progress_status !== "mastered",
    ) ||
    academicPlanItems[academicPlanItems.length - 1] ||
    null;

  const currentAcademicLesson =
    currentAcademicPlanItem?.academic_lesson_id
      ? academicLessons.find(
          (lesson) =>
            lesson.id ===
            currentAcademicPlanItem.academic_lesson_id,
        ) || null
      : null;

  const currentAcademicModule =
    currentAcademicLesson
      ? academicModules.find(
          (module) =>
            module.id === currentAcademicLesson.module_id,
        ) || null
      : null;

  const mastered = plan.filter((item) => item.progress_status === "mastered").length;
  const completedSessions = sessions.filter((item) => item.status === "completed");
  const totalMinutes = completedSessions.reduce((sum, item) => sum + item.duration_minutes, 0);
  const nextSession = sessions
    .filter((item) => item.status === "planned" && item.scheduled_for && new Date(item.scheduled_for) >= new Date())
    .sort((a, b) => new Date(a.scheduled_for || 0).getTime() - new Date(b.scheduled_for || 0).getTime())[0];

  return (
    <div className="admin-page">
      <div className="admin-breadcrumb"><Link href="/admin/students">← Students</Link><span>{student.email}</span></div>
      <header className="admin-page-head admin-lead-head">
        <div>
          <span className="admin-eyebrow">Student delivery record</span>
          <h1>{student.name}</h1>
          <p>{student.academic_level || "Academic level not set"}{student.programme ? ` · ${student.programme}` : ""}{student.institution ? ` · ${student.institution}` : ""}</p>
        </div>
        <div className="admin-head-actions">
          <Link className="admin-secondary-button" href={`/admin/students/${student.id}/edit`}>Edit profile</Link>
          <Link className="admin-secondary-button" href={`/admin/onboarding?student=${student.id}`}>Onboarding</Link>
          <Link className="admin-secondary-button" href={`/admin/student-access?student=${student.id}`}>Student login</Link>
          <span className={`admin-status student-${student.status}`}>{student.status}</span>
        </div>
      </header>

      <section className="admin-panel admin-detail-card admin-course-workspaces">

        <div className="admin-card-head">

          <div>

            <span className="admin-eyebrow">
              Course workspaces
            </span>

            <h2>
              {engagements.length === 1
                ? "1 course"
                : `${engagements.length} courses`}
            </h2>

          </div>

          <span>
            Each course keeps its own tutor,
            sessions, materials and progress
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
                    href={`/admin/students/${student.id}?engagement=${item.id}`}
                    className={
                      active
                        ? "is-active"
                        : ""
                    }
                  >

                    <div>

                      <strong>
                        {item.subject}
                      </strong>

                      <span>
                        {item.module ||
                          item.title}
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
                      (item) =>
                        item.status ===
                        "active",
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
                  Student rate
                </span>

                <input
                  name="studentRate"
                  type="number"
                  min="0"
                  step="0.01"
                />

              </label>


              <label>

                <span>
                  Tutor rate
                </span>

                <input
                  name="tutorRate"
                  type="number"
                  min="0"
                  step="0.01"
                />

              </label>

            </div>


            <button
              className="admin-primary-button"
              type="submit"
            >
              Create course workspace
            </button>

          </form>

        </details>

      </section>


      <section className="admin-metrics admin-metrics-4">
        <div><span>Current course</span><strong className="admin-metric-text">{engagement?.subject || "None"}</strong></div>
        <div><span>Completed sessions</span><strong>{completedSessions.length}</strong><small>{Math.round(totalMinutes / 60 * 10) / 10} hours</small></div>
        <div><span>Plan mastered</span><strong>{plan.length ? `${mastered}/${plan.length}` : "—"}</strong></div>
        <div><span>Next session</span><strong className="admin-metric-text">{nextSession ? formatDateTime(nextSession.scheduled_for) : "Not booked"}</strong></div>
      </section>

      <AdminStudentActivityTimeline
        studentId={student.id}
      />

      {!engagement ? (
        <section className="admin-panel admin-detail-card"><h2>No tutoring engagement</h2><p>This student record does not yet have a tutoring engagement.</p></section>
      ) : (
        <div className="admin-student-stack">
          <section className="admin-panel admin-detail-card">
            <div className="admin-card-head"><div><span className="admin-eyebrow">Academic plan</span><h2>{engagement.title}</h2></div><span className={`admin-status engagement-${engagement.status}`}>{engagementStatusLabels[engagement.status]}</span></div>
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
          </section>

          <section className="admin-panel admin-detail-card">
            <div className="admin-card-head">
              <div>
                <span className="admin-eyebrow">Learning OS</span>
                <h2>Academic pathway</h2>
              </div>
              <span>
                {selectedAcademicCourse
                  ? "Connected to MAT curriculum"
                  : "Not connected"}
              </span>
            </div>

            <div className="admin-summary-grid">
              <div>
                <span>Canonical course</span>
                <strong>
                  {selectedAcademicCourse
                    ? `${selectedAcademicCourse.code} · ${selectedAcademicCourse.title}`
                    : "Not assigned"}
                </strong>
              </div>

              <div>
                <span>Current module</span>
                <strong>
                  {currentAcademicModule
                    ? `${currentAcademicModule.module_key} · ${currentAcademicModule.title}`
                    : "Not started"}
                </strong>
              </div>

              <div>
                <span>Current lesson</span>
                <strong>
                  {currentAcademicLesson
                    ? `${currentAcademicLesson.lesson_number}. ${currentAcademicLesson.title}`
                    : "Not selected"}
                </strong>
              </div>

              <div>
                <span>Structured pathway</span>
                <strong>
                  {academicPlanItems.length
                    ? `${academicPlanItems.length} lesson${academicPlanItems.length === 1 ? "" : "s"} tracked`
                    : "No lessons tracked"}
                </strong>
              </div>
            </div>

            <div className="admin-delivery-columns">
              <form
                action={assignAcademicCourse}
                className="admin-compact-form"
              >
                <input
                  type="hidden"
                  name="engagementId"
                  value={engagement.id}
                />
                <input
                  type="hidden"
                  name="studentId"
                  value={student.id}
                />

                <label>
                  <span>MAT academic course</span>
                  <select
                    name="courseId"
                    defaultValue={
                      engagement.academic_course_id || ""
                    }
                  >
                    <option value="">
                      No canonical course
                    </option>
                    {academicCourses.map((course) => (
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
                  Save academic course
                </button>
              </form>

              <form
                action={setCurrentAcademicLesson}
                className="admin-compact-form"
              >
                <input
                  type="hidden"
                  name="engagementId"
                  value={engagement.id}
                />
                <input
                  type="hidden"
                  name="studentId"
                  value={student.id}
                />

                <label>
                  <span>Current academic lesson</span>
                  <select
                    name="lessonId"
                    defaultValue={
                      currentAcademicLesson?.id || ""
                    }
                    disabled={!selectedAcademicCourse}
                    required
                  >
                    <option value="">
                      {selectedAcademicCourse
                        ? "Choose lesson"
                        : "Assign a course first"}
                    </option>

                    {academicModules.flatMap((module) =>
                      academicLessons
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
                </label>

                <button
                  className="admin-secondary-button"
                  type="submit"
                  disabled={!selectedAcademicCourse}
                >
                  Set current lesson
                </button>
              </form>
            </div>

            {selectedAcademicCourse && (
              <div className="admin-learning-goal">
                <span>Course structure</span>
                <p>
                  {academicModules.length} modules ·{" "}
                  {academicLessons.length} lessons available.
                  Selecting a lesson creates a structured learning-plan
                  record without bulk-enrolling the student into every
                  lesson.
                </p>
              </div>
            )}
          </section>

          <div className="admin-delivery-columns">
            <section className="admin-panel admin-detail-card">
              <div className="admin-card-head"><h2>Learning plan</h2><span>{plan.length} topics</span></div>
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
            </section>

            <section className="admin-panel admin-detail-card">
              <div className="admin-card-head"><h2>Engagement settings</h2><span>Internal</span></div>
              <form action={updateEngagement} className="admin-compact-form">
                <input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} />
                <div className="admin-form-grid-2"><label><span>Status</span><select name="status" defaultValue={engagement.status}>{engagementStatuses.map((status) => <option key={status} value={status}>{engagementStatusLabels[status]}</option>)}</select></label><label><span>Tutor</span><select name="tutorId" defaultValue={engagement.tutor_id || ""}><option value="">Not assigned</option>{tutors.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}</select></label></div>
                <div className="admin-form-grid-2"><label><span>Module</span><input name="module" defaultValue={engagement.module || ""} /></label><label><span>Current focus</span><input name="currentFocus" defaultValue={engagement.current_focus || ""} /></label></div>
                <label><span>Goal</span><textarea name="goal" defaultValue={engagement.goal || ""} /></label>
                <label><span>Target</span><input name="target" defaultValue={engagement.target || ""} /></label>
                <label><span>Weak topics</span><input name="weakTopics" defaultValue={(engagement.weak_topics || []).join(", ")} /></label>
                <div className="admin-form-grid-2"><label><span>Confidence (1–5)</span><input name="confidence" type="number" min="1" max="5" defaultValue={engagement.confidence ?? ""} /></label><label><span>Next exam / deadline</span><input name="upcomingDeadline" type="date" defaultValue={engagement.upcoming_deadline || ""} /></label></div>
                <label><span>Learning preference</span><input name="learningStyle" defaultValue={engagement.preferred_learning_style || ""} /></label>
                <label><span>Academic assessment</span><textarea name="assessmentSummary" defaultValue={engagement.assessment_summary || ""} /></label>
                <div className="admin-form-grid-2"><label><span>Frequency</span><input name="frequency" defaultValue={engagement.frequency || ""} /></label><label><span>Session minutes</span><input name="sessionDuration" type="number" min="15" max="480" defaultValue={engagement.session_duration_minutes} /></label></div>
                <div className="admin-form-grid-3"><label><span>Currency</span><select name="currency" defaultValue={engagement.currency}><option>GBP</option><option>USD</option><option>CAD</option><option>EUR</option><option>INR</option></select></label><label><span>Student rate</span><input name="studentRate" type="number" min="0" step="0.01" defaultValue={engagement.student_rate ?? ""} /></label><label><span>Tutor rate</span><input name="tutorRate" type="number" min="0" step="0.01" defaultValue={engagement.tutor_rate ?? ""} /></label></div>
                <label><span>Internal notes</span><textarea name="notes" defaultValue={engagement.notes || ""} /></label>
                <button className="admin-primary-button" type="submit">Save engagement</button>
              </form>
            </section>
          </div>

          <section className="admin-panel admin-detail-card">
            <div className="admin-card-head"><div><h2>Sessions</h2><span>{completedSessions.length} completed · {sessions.length} total</span></div><Link className="admin-row-link" href="/admin/sessions">All sessions →</Link></div>
            <div className="admin-session-list">
              {sessions.map((item) => (
                <article key={item.id}>
                  <div className="admin-session-date"><strong>{formatDateTime(item.scheduled_for)}</strong><span>{item.duration_minutes} min</span></div>
                  <div className="admin-session-copy"><strong>{item.topic}</strong>{item.lesson_notes && <p>{item.lesson_notes}</p>}{item.next_topic && <small>Next: {item.next_topic}</small>}</div>
                  <div className="admin-session-meta"><span className={`admin-status session-${item.status}`}>{sessionStatusLabels[item.status]}</span>{item.understanding_rating && <small>Understanding {item.understanding_rating}/5</small>}<small>{money(item.student_rate, item.currency)} student</small><Link className="admin-row-link" href={`/admin/sessions/${item.id}`}>Manage session →</Link></div>
                  <form action={updateTutoringSessionStatus} className="admin-inline-form"><input type="hidden" name="sessionId" value={item.id} /><input type="hidden" name="studentId" value={student.id} /><select name="status" defaultValue={item.status}>{sessionStatuses.map((status) => <option key={status} value={status}>{sessionStatusLabels[status]}</option>)}</select><label className="admin-email-toggle"><input name="notifyStudent" type="checkbox" /> Email</label><button type="submit">Save</button></form>
                </article>
              ))}
              {!sessions.length && <div className="admin-empty compact">No sessions recorded yet.</div>}
            </div>
            <details className="admin-disclosure"><summary>Add / record session</summary><form action={addTutoringSession} className="admin-compact-form admin-session-form">
              <input type="hidden" name="engagementId" value={engagement.id} /><input type="hidden" name="studentId" value={student.id} />
              <div className="admin-form-grid-3"><label><span>Date & time</span>
                <small>Admin timezone: {friendlyTimeZoneLabel(adminTimeZone)}</small><input name="scheduledFor" type="datetime-local" /></label><label><span>Status</span><select name="status" defaultValue="planned">{sessionStatuses.map((status) => <option key={status} value={status}>{sessionStatusLabels[status]}</option>)}</select></label><label><span>Duration</span><input name="durationMinutes" type="number" min="15" max="480" defaultValue={engagement.session_duration_minutes} /></label></div>
              <label><span>Topic / lesson title</span><input name="topic" required placeholder="Inference for regression coefficients" /></label>
              <label><span>Lesson notes</span><textarea name="lessonNotes" placeholder="Concepts covered, examples worked, misconceptions addressed…" /></label>
              <div className="admin-form-grid-2"><label><span>Understanding (1–5)</span><input name="understandingRating" type="number" min="1" max="5" /></label><label><span>Next topic</span><input name="nextTopic" /></label></div>
              <label><span>Homework summary</span><input name="homeworkSummary" /></label>
              <input type="hidden" name="tutorId" value={engagement.tutor_id || ""} /><input type="hidden" name="studentRate" value={engagement.student_rate ?? ""} /><input type="hidden" name="tutorRate" value={engagement.tutor_rate ?? ""} /><input type="hidden" name="currency" value={engagement.currency} />
              <label className="admin-email-toggle admin-email-toggle-block"><input name="notifyStudent" type="checkbox" /> Email this session update to the student</label>
              <button className="admin-primary-button" type="submit">Save session</button>
            </form></details>
          </section>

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

          <section className="admin-panel admin-detail-card admin-finance-strip">
            <div><span>Student rate</span><strong>{money(engagement.student_rate, engagement.currency)}</strong></div><div><span>Tutor rate</span><strong>{money(engagement.tutor_rate, engagement.currency)}</strong></div><div><span>Margin / completed session</span><strong>{engagement.student_rate !== null && engagement.tutor_rate !== null ? money(engagement.student_rate - engagement.tutor_rate, engagement.currency) : "—"}</strong></div><div><span>Start date</span><strong>{formatDate(engagement.start_date)}</strong></div>
          </section>
        </div>
      )}
    </div>
  );
}
