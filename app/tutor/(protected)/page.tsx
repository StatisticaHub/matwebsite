import Link from "next/link";

import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const metadata = {
  title: "Tutor portal",
};

export const dynamic = "force-dynamic";

type Engagement = {
  id: string;
  student_id: string;
  subject: string;
  title: string;
  current_focus: string | null;
  students: {
    name: string;
    academic_level: string | null;
  } | null;
};

type TutorSession = {
  id: string;
  engagement_id: string;
  scheduled_for: string | null;
  topic: string;
  status: string;
  tutoring_engagements: {
    subject: string;
    students: {
      name: string;
    } | null;
  } | null;
};

type RawEngagement = {
  id: string;
  student_id: string;
  subject: string;
  title: string;
  current_focus: string | null;
  students:
    | Array<{
        name: string;
        academic_level: string | null;
      }>
    | {
        name: string;
        academic_level: string | null;
      }
    | null;
};

type RawTutorSession = {
  id: string;
  engagement_id: string;
  scheduled_for: string | null;
  topic: string;
  status: string;
  tutoring_engagements:
    | Array<{
        subject: string;
        students:
          | Array<{
              name: string;
            }>
          | {
              name: string;
            }
          | null;
      }>
    | {
        subject: string;
        students:
          | Array<{
              name: string;
            }>
          | {
              name: string;
            }
          | null;
      }
    | null;
};

type Homework = {
  id: string;
  engagement_id: string;
  title: string;
  due_date: string | null;
  status: string;
};

type TrainingEnrollment = {
  id: string;
  course_id: string;
  status: string;
};

type Course = {
  id: string;
  code: string;
  title: string;
};

function firstRelation<T>(
  value: T | T[] | null | undefined,
): T | null {
  if (!value) {
    return null;
  }

  return Array.isArray(value)
    ? value[0] || null
    : value;
}

function formatDateTime(
  value: string | null,
  timezone: string,
) {
  if (!value) {
    return "Not scheduled";
  }

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      weekday: "short",
      day: "numeric",
      month: "short",
      hour: "2-digit",
      minute: "2-digit",
      timeZone: timezone,
    },
  ).format(new Date(value));
}

function formatDate(
  value: string | null,
  timezone: string,
) {
  if (!value) {
    return "No due date";
  }

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      day: "numeric",
      month: "short",
      year: "numeric",
      timeZone: timezone,
    },
  ).format(
    new Date(`${value}T12:00:00Z`),
  );
}

export default async function TutorHomePage() {
  const auth = await getTutorSession();

  if (!auth) {
    return null;
  }

  const tutor = auth.tutor;
  const supabase = createAdminClient();

  const timezone =
    tutor.timezone || "Europe/London";

  const now = new Date().toISOString();

  const [
    engagementResult,
    sessionResult,
    trainingResult,
  ] = await Promise.all([
    supabase
      .from("tutoring_engagements")
      .select(
        "id,student_id,subject,title,current_focus,students(name,academic_level)",
      )
      .eq("tutor_id", tutor.id)
      .eq("status", "active")
      .order("created_at", {
        ascending: false,
      }),

    supabase
      .from("tutoring_sessions")
      .select(
        "id,engagement_id,scheduled_for,topic,status,tutoring_engagements(subject,students(name))",
      )
      .eq("tutor_id", tutor.id)
      .eq("status", "planned")
      .gte("scheduled_for", now)
      .order("scheduled_for", {
        ascending: true,
      })
      .limit(6),

    supabase
      .from("tutor_course_enrollments")
      .select(
        "id,course_id,status",
      )
      .eq("tutor_id", tutor.id)
      .in("status", [
        "assigned",
        "active",
        "paused",
      ])
      .order("assigned_at", {
        ascending: false,
      }),
  ]);

  if (engagementResult.error) {
    throw new Error(
      engagementResult.error.message,
    );
  }

  if (sessionResult.error) {
    throw new Error(
      sessionResult.error.message,
    );
  }

  if (trainingResult.error) {
    throw new Error(
      trainingResult.error.message,
    );
  }

  const engagements: Engagement[] = (
    (engagementResult.data || []) as RawEngagement[]
  ).map((row) => ({
    ...row,
    students: firstRelation(row.students),
  }));

  const sessions: TutorSession[] = (
    (sessionResult.data || []) as RawTutorSession[]
  ).map((row) => {
    const engagement = firstRelation(
      row.tutoring_engagements,
    );

    return {
      ...row,
      tutoring_engagements: engagement
        ? {
            ...engagement,
            students: firstRelation(
              engagement.students,
            ),
          }
        : null,
    };
  });

  const training =
    (trainingResult.data ||
      []) as TrainingEnrollment[];

  // ----------------------------------------------------------
  // Assignments awaiting tutor attention
  // ----------------------------------------------------------

  const engagementIds = engagements.map(
    (item) => item.id,
  );

  let assignments: Homework[] = [];

  if (engagementIds.length) {
    const { data, error } = await supabase
      .from("homework")
      .select(
        "id,engagement_id,title,due_date,status",
      )
      .in(
        "engagement_id",
        engagementIds,
      )
      .eq("status", "submitted")
      .order("due_date", {
        ascending: true,
      })
      .limit(6);

    if (error) {
      throw new Error(error.message);
    }

    assignments =
      (data || []) as Homework[];
  }

  // ----------------------------------------------------------
  // Training course names
  // ----------------------------------------------------------

  const trainingCourseIds =
    training.map(
      (item) => item.course_id,
    );

  let trainingCourses: Course[] = [];

  if (trainingCourseIds.length) {
    const { data, error } = await supabase
      .from("academic_courses")
      .select("id,code,title")
      .in("id", trainingCourseIds)
      .order("code");

    if (error) {
      throw new Error(error.message);
    }

    trainingCourses =
      (data || []) as Course[];
  }

  const courseById = new Map(
    trainingCourses.map(
      (course) => [
        course.id,
        course,
      ],
    ),
  );

  const engagementById = new Map(
    engagements.map(
      (engagement) => [
        engagement.id,
        engagement,
      ],
    ),
  );

  const firstName =
    tutor.name?.trim().split(/\s+/)[0] ||
    "Tutor";

  return (
    <div className="tutor-page tutor-simple-home">
      <header className="tutor-page-head tutor-simple-home-head">
        <div>
          <span className="tutor-eyebrow">
            My Academic Tutor
          </span>

          <h1>
            Welcome, {firstName}
          </h1>

          <p>
            Your students, upcoming
            teaching and Tutor Training
            in one place.
          </p>
        </div>
      </header>

      {/* =====================================================
          QUICK LINKS
      ====================================================== */}

      <section className="tutor-home-shortcuts">
        <Link
          href="/tutor/students"
          className="tutor-home-shortcut"
        >
          <span>Students</span>
          <strong>
            {engagements.length}
          </strong>
          <small>
            Active students
          </small>
        </Link>

        <Link
          href="/tutor/sessions"
          className="tutor-home-shortcut"
        >
          <span>Sessions</span>
          <strong>
            {sessions.length}
          </strong>
          <small>
            Upcoming
          </small>
        </Link>

        <Link
          href="/tutor/assignments"
          className="tutor-home-shortcut"
        >
          <span>Assignments</span>
          <strong>
            {assignments.length}
          </strong>
          <small>
            Awaiting review
          </small>
        </Link>

        <Link
          href="/tutor/training"
          className="tutor-home-shortcut"
        >
          <span>Tutor Training</span>
          <strong>
            {training.length}
          </strong>
          <small>
            Assigned courses
          </small>
        </Link>
      </section>

      {/* =====================================================
          NEXT SESSION
      ====================================================== */}

      <section className="tutor-panel tutor-home-section">
        <div className="tutor-home-section-head">
          <div>
            <span className="tutor-eyebrow">
              Teaching
            </span>

            <h2>Upcoming sessions</h2>
          </div>

          <Link href="/tutor/sessions">
            View all
          </Link>
        </div>

        {sessions.length ? (
          <div className="tutor-home-list">
            {sessions
              .slice(0, 4)
              .map((session) => (
                <Link
                  key={session.id}
                  href={`/tutor/sessions/${session.id}`}
                  className="tutor-home-list-row"
                >
                  <div>
                    <strong>
                      {session
                        .tutoring_engagements
                        ?.students?.name ||
                        "Student"}
                    </strong>

                    <span>
                      {session.topic}
                    </span>
                  </div>

                  <div className="tutor-home-list-side">
                    <span>
                      {formatDateTime(
                        session.scheduled_for,
                        timezone,
                      )}
                    </span>

                    <small>
                      {session
                        .tutoring_engagements
                        ?.subject ||
                        "Tutoring"}
                    </small>
                  </div>
                </Link>
              ))}
          </div>
        ) : (
          <div className="tutor-home-empty">
            <strong>
              No upcoming sessions
            </strong>

            <p>
              Your scheduled sessions will
              appear here.
            </p>
          </div>
        )}
      </section>

      <div className="tutor-home-two-column">
        {/* ===================================================
            STUDENTS
        ==================================================== */}

        <section className="tutor-panel tutor-home-section">
          <div className="tutor-home-section-head">
            <div>
              <span className="tutor-eyebrow">
                Teaching
              </span>

              <h2>My students</h2>
            </div>

            <Link href="/tutor/students">
              View all
            </Link>
          </div>

          {engagements.length ? (
            <div className="tutor-home-list">
              {engagements
                .slice(0, 5)
                .map((engagement) => (
                  <Link
                    key={engagement.id}
                    href={`/tutor/students/${engagement.id}`}
                    className="tutor-home-list-row"
                  >
                    <div>
                      <strong>
                        {engagement.students
                          ?.name ||
                          "Student"}
                      </strong>

                      <span>
                        {engagement.subject}
                      </span>
                    </div>

                    <small>
                      {engagement.current_focus ||
                        engagement.title}
                    </small>
                  </Link>
                ))}
            </div>
          ) : (
            <div className="tutor-home-empty">
              <p>
                No active students are
                currently assigned.
              </p>
            </div>
          )}
        </section>

        {/* ===================================================
            ASSIGNMENTS
        ==================================================== */}

        <section className="tutor-panel tutor-home-section">
          <div className="tutor-home-section-head">
            <div>
              <span className="tutor-eyebrow">
                Student work
              </span>

              <h2>
                Assignments to review
              </h2>
            </div>

            <Link href="/tutor/assignments">
              View all
            </Link>
          </div>

          {assignments.length ? (
            <div className="tutor-home-list">
              {assignments
                .slice(0, 5)
                .map((assignment) => {
                  const engagement =
                    engagementById.get(
                      assignment.engagement_id,
                    );

                  return (
                    <Link
                      key={assignment.id}
                      href="/tutor/assignments"
                      className="tutor-home-list-row"
                    >
                      <div>
                        <strong>
                          {
                            assignment.title
                          }
                        </strong>

                        <span>
                          {engagement
                            ?.students
                            ?.name ||
                            "Student"}
                        </span>
                      </div>

                      <small>
                        {formatDate(
                          assignment.due_date,
                          timezone,
                        )}
                      </small>
                    </Link>
                  );
                })}
            </div>
          ) : (
            <div className="tutor-home-empty">
              <strong>
                Nothing waiting
              </strong>

              <p>
                Submitted student work that
                needs feedback will appear
                here.
              </p>
            </div>
          )}
        </section>
      </div>

      <div className="tutor-home-two-column">
        {/* ===================================================
            AVAILABILITY
        ==================================================== */}

        <section className="tutor-panel tutor-home-action-card">
          <div>
            <span className="tutor-eyebrow">
              Your schedule
            </span>

            <h2>Availability</h2>

            <p>
              Manage your exact availability
              week by week.
            </p>

            <small>
              Times shown in {timezone}
            </small>
          </div>

          <Link
            href="/tutor/availability"
            className="tutor-primary-button"
          >
            Update availability
          </Link>
        </section>

        {/* ===================================================
            TRAINING
        ==================================================== */}

        <section className="tutor-panel tutor-home-action-card">
          <div>
            <span className="tutor-eyebrow">
              Development
            </span>

            <h2>Tutor Training</h2>

            {training.length ? (
              <div className="tutor-home-training-list">
                {training
                  .slice(0, 3)
                  .map((item) => {
                    const course =
                      courseById.get(
                        item.course_id,
                      );

                    return (
                      <span key={item.id}>
                        <strong>
                          {course?.code ||
                            "MAT"}
                        </strong>{" "}
                        {course?.title ||
                          "Training course"}
                      </span>
                    );
                  })}
              </div>
            ) : (
              <p>
                Your assigned MAT training
                courses will appear here.
              </p>
            )}
          </div>

          <Link
            href="/tutor/training"
            className="tutor-primary-button"
          >
            Open Tutor Training
          </Link>
        </section>
      </div>
    </div>
  );
}
