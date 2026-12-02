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

  const nextSession =
    sessions[0] || null;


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
            Your teaching workspace.
          </p>
        </div>
      </header>


      {/* =====================================================
          NEXT SESSION
      ====================================================== */}

      <section className="tutor-panel tutor-home-next-session">
        <div className="tutor-home-section-head">
          <div>
            <span className="tutor-eyebrow">
              Next session
            </span>

            <h2>
              {nextSession
                ? nextSession
                    .tutoring_engagements
                    ?.students?.name ||
                  "Student"
                : "Nothing scheduled"}
            </h2>
          </div>

          <Link href="/tutor/sessions">
            All sessions
          </Link>
        </div>


        {nextSession ? (
          <div className="tutor-home-next-session-main">
            <div>
              <strong>
                {nextSession.topic}
              </strong>

              <span>
                {nextSession
                  .tutoring_engagements
                  ?.subject ||
                  "Tutoring"}
              </span>

              <small>
                {formatDateTime(
                  nextSession.scheduled_for,
                  timezone,
                )}
              </small>
            </div>

            <Link
              className="tutor-primary-button"
              href={`/tutor/sessions/${nextSession.id}`}
            >
              Prepare session →
            </Link>
          </div>
        ) : (
          <div className="tutor-home-empty">
            <p>
              Your next scheduled lesson will appear here.
            </p>
          </div>
        )}
      </section>


      {/* =====================================================
          NEEDS ATTENTION
      ====================================================== */}

      <section className="tutor-panel tutor-home-section">
        <div className="tutor-home-section-head">
          <div>
            <span className="tutor-eyebrow">
              Needs attention
            </span>

            <h2>
              {assignments.length
                ? `${assignments.length} assignment${
                    assignments.length === 1
                      ? ""
                      : "s"
                  } to review`
                : "You're up to date"}
            </h2>
          </div>
        </div>


        {assignments.length ? (
          <div className="tutor-home-list">
            {assignments
              .slice(0, 4)
              .map((assignment) => {
                const engagement =
                  engagementById.get(
                    assignment.engagement_id,
                  );

                return (
                  <Link
                    key={assignment.id}
                    href={
                      engagement
                        ? `/tutor/students/${engagement.id}`
                        : "/tutor/students"
                    }
                    className="tutor-home-list-row"
                  >
                    <div>
                      <strong>
                        {engagement
                          ?.students?.name ||
                          "Student"}
                      </strong>

                      <span>
                        {assignment.title}
                      </span>
                    </div>

                    <div className="tutor-home-list-side">
                      <span>
                        Review
                      </span>

                      <small>
                        {formatDate(
                          assignment.due_date,
                          timezone,
                        )}
                      </small>
                    </div>
                  </Link>
                );
              })}
          </div>
        ) : (
          <div className="tutor-home-empty">
            <p>
              No submitted assignments need your review.
            </p>
          </div>
        )}
      </section>


      {/* =====================================================
          MY STUDENTS
      ====================================================== */}

      <section className="tutor-panel tutor-home-section">
        <div className="tutor-home-section-head">
          <div>
            <span className="tutor-eyebrow">
              My students
            </span>

            <h2>
              {engagements.length} active
            </h2>
          </div>

          <Link href="/tutor/students">
            View all
          </Link>
        </div>


        {engagements.length ? (
          <div className="tutor-home-list">
            {engagements
              .slice(0, 6)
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

                  <div className="tutor-home-list-side">
                    <span>
                      Open →
                    </span>

                    {engagement.current_focus && (
                      <small>
                        {engagement.current_focus}
                      </small>
                    )}
                  </div>
                </Link>
              ))}
          </div>
        ) : (
          <div className="tutor-home-empty">
            <p>
              Your active students will appear here.
            </p>
          </div>
        )}
      </section>


      <div className="tutor-home-simple-links">
        <Link href="/tutor/availability">
          Availability
        </Link>

        <Link href="/tutor/training">
          Tutor Training
        </Link>
      </div>
    </div>
  );
}
