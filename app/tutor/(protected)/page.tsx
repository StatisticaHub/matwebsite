import Link from "next/link";

import { normalizeTimeZone, dateKeyInTimeZone } from "@/lib/time-zone";
import { verifiedCount, uniqueStudentCount, sessionDayLabel } from "@/lib/tutor-dashboard-overview";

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

  const date = new Date(value);
  if (Number.isNaN(date.getTime())) return "Not scheduled";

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
  ).format(date);
}

function formatDate(
  value: string | null,
) {
  if (!value) {
    return "No due date";
  }

  const date = new Date(`${value}T12:00:00Z`);
  if (Number.isNaN(date.getTime())) return value;

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      day: "numeric",
      month: "short",
      year: "numeric",
      timeZone: "UTC",
    },
  ).format(date);
}

export default async function TutorHomePage() {
  const auth = await getTutorSession();

  if (!auth) {
    return null;
  }

  const tutor = auth.tutor;
  const supabase = createAdminClient();

  const timezone =
    normalizeTimeZone(tutor.timezone);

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
        { count: "exact" },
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
        { count: "exact" },
      )
      .eq("tutor_id", tutor.id)
      .eq("status", "planned")
      .gte("scheduled_for", now)
      .order("scheduled_for", {
        ascending: true,
      })
      .order("id", { ascending: true })
      .limit(6),

    supabase
      .from("tutor_course_enrollments")
      .select(
        "id,course_id,status",
        { count: "exact" },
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
    throw new Error("Unable to load assigned students.");
  }

  if (sessionResult.error) {
    throw new Error("Unable to load your teaching schedule.");
  }

  if (trainingResult.error) {
    throw new Error("Unable to load assigned training.");
  }

  verifiedCount(engagementResult.count, engagementResult.data?.length);
  const upcomingCount = verifiedCount(sessionResult.count, sessionResult.data?.length, 6);
  verifiedCount(trainingResult.count, trainingResult.data?.length);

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
  let submissionCount = 0;

  for (let i = 0; i < engagementIds.length; i += 50) {
    const { data, error, count } = await supabase
      .from("homework")
      .select("id,engagement_id,title,due_date,status", { count: "exact" })
      .in("engagement_id", engagementIds.slice(i, i + 50))
      .eq("status", "submitted")
      .order("due_date", { ascending: true, nullsFirst: false })
      .order("id", { ascending: true })
      .limit(6);
    if (error) throw new Error("Unable to load the assignment review queue.");
    submissionCount += verifiedCount(count, data?.length, 6);
    assignments.push(...((data || []) as Homework[]));
  }
  assignments.sort((a,b) => (a.due_date || "9999-12-31").localeCompare(b.due_date || "9999-12-31") || a.id.localeCompare(b.id));
  assignments = assignments.slice(0,6);

  // ----------------------------------------------------------
  // Training course names
  // ----------------------------------------------------------

  const trainingCourseIds =
    [...new Set(training.slice(0,3).map(item => item.course_id))];

  let trainingCourses: Course[] = [];

  if (trainingCourseIds.length) {
    const { data, error } = await supabase
      .from("academic_courses")
      .select("id,code,title")
      .in("id", trainingCourseIds)
      .order("code");

    if (error) {
      throw new Error("Unable to load training course titles.");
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


  const studentCount = uniqueStudentCount(engagements);
  const today = dateKeyInTimeZone(now, timezone);
  const dateLabel = new Intl.DateTimeFormat("en-GB", { dateStyle: "full", timeZone: timezone }).format(new Date(now));
  const dayLabel = (value: string | null) => sessionDayLabel(value, today, timezone, dateKeyInTimeZone);
  const stats = [
    { label: "Active students", value: String(studentCount), hint: "Open student workspaces", href: "/tutor/students" },
    { label: "Upcoming sessions", value: String(upcomingCount), hint: "View your schedule", href: "/tutor/sessions" },
    { label: "Submissions to review", value: String(submissionCount), hint: "Active students · review queue", href: "/tutor/assignments" },
  ];

  return (
    <div className="tutor-page tutor-simple-home mat-tutor-home">
      <header className="tutor-page-head tutor-simple-home-head">
        <div><span className="tutor-eyebrow">Teaching workspace</span><h1>Welcome back, {firstName}.</h1><p>Prepare lessons and keep student learning on track.</p><p className="mat-a062-date">{dateLabel} · {timezone}</p></div>
        <Link className="tutor-secondary-button" href="/tutor/availability">Manage availability</Link>
      </header>
      <section className="mat-tutor-next" aria-labelledby="mat-tutor-next-title">
        <div><span className="mat-tutor-next-label">{nextSession && dayLabel(nextSession.scheduled_for) === "Today" ? "Next session · Today" : "Next teaching session"}</span><h2 id="mat-tutor-next-title">{nextSession ? nextSession.topic || "Tutoring session" : "No upcoming sessions"}</h2>
          {nextSession ? <><p>{nextSession.tutoring_engagements?.students?.name || "Student"} · {nextSession.tutoring_engagements?.subject || "Tutoring"}</p><p className="mat-tutor-next-time">{formatDateTime(nextSession.scheduled_for, timezone)} · {timezone}</p></> : <p>Schedule a lesson for an assigned student when you are ready.</p>}
        </div>
        <Link className="mat-tutor-next-action" href={nextSession ? `/tutor/sessions/${nextSession.id}` : "/tutor/sessions"}>{nextSession ? "Prepare session" : "View schedule"} →</Link>
      </section>
      <div className="mat-tutor-metrics">
        {stats.map(stat => <Link href={stat.href} key={stat.href} className="mat-tutor-metric"><span>{stat.label}</span><strong>{stat.value}</strong><small>{stat.hint} <span aria-hidden="true">↗</span></small></Link>)}
      </div>
      <div className="mat-tutor-dashboard-grid">
        <section className="tutor-panel mat-tutor-panel">
          <div className="tutor-home-section-head"><div><h2>Submissions to review</h2><p className="mat-a062-caption">{submissionCount} submitted · up to 4 shown</p></div><Link href="/tutor/assignments">All assignments →</Link></div>
          {assignments.length ? <div className="tutor-home-list">{assignments.slice(0,4).map(assignment => {
            const engagement = engagementById.get(assignment.engagement_id);
            return <Link className="tutor-home-list-row" key={assignment.id} href={`/tutor/assignments?view=review&assignment=${encodeURIComponent(assignment.id)}#assignment-${encodeURIComponent(assignment.id)}`}><div><strong>{assignment.title}</strong><span>{engagement?.students?.name || "Student"}</span></div><div className="tutor-home-list-side"><span>Review →</span><small>{formatDate(assignment.due_date)}</small></div></Link>;
          })}</div> : <p className="mat-tutor-empty">No submissions from active students need review.</p>}
        </section>
        <section className="tutor-panel mat-tutor-panel">
          <div className="tutor-home-section-head"><div><h2>Coming up</h2><p className="mat-a062-caption">Next scheduled lessons after your featured session.</p></div><Link href="/tutor/sessions">All sessions →</Link></div>
          {sessions.length > 1 ? <div className="tutor-home-list">{sessions.slice(1,5).map(session => <Link className="tutor-home-list-row" key={session.id} href={`/tutor/sessions/${session.id}`}><div><strong>{session.topic || "Tutoring session"}</strong><span>{session.tutoring_engagements?.students?.name || "Student"}</span></div><div className="tutor-home-list-side"><small>{dayLabel(session.scheduled_for) === "Today" ? "Today · " : ""}{formatDateTime(session.scheduled_for,timezone)}</small><span>Open →</span></div></Link>)}</div> : <p className="mat-tutor-empty">No further upcoming sessions.</p>}
        </section>
        <section className="tutor-panel mat-tutor-panel">
          <div className="tutor-home-section-head"><div><h2>My students</h2><p className="mat-a062-caption">Active teaching arrangements · up to 6 shown</p></div><Link href="/tutor/students">View all →</Link></div>
          {engagements.length ? <div className="tutor-home-list">{engagements.slice(0,6).map(engagement => <Link className="tutor-home-list-row" key={engagement.id} href={`/tutor/students/${engagement.id}`}><div><strong>{engagement.students?.name || "Student"}</strong><span>{engagement.subject}{engagement.current_focus ? ` · ${engagement.current_focus}` : ""}</span></div><div className="tutor-home-list-side"><span>Open →</span></div></Link>)}</div> : <p className="mat-tutor-empty">Your assigned students will appear here.</p>}
        </section>
        <section className="tutor-panel mat-tutor-panel">
          <div className="tutor-home-section-head"><div><h2>Teaching tools</h2></div></div>
          <div className="mat-tutor-shortcuts">
            <Link href="/tutor/sessions#session-records"><strong>Session records</strong><span>Review lessons that need closing →</span></Link>
            <Link href="/tutor/materials"><strong>Teaching library</strong><span>Manage notes and learning materials →</span></Link>
            <Link href="/tutor/progress"><strong>Student progress</strong><span>Review learning records and reports →</span></Link>
            <Link href="/tutor/earnings"><strong>My earnings</strong><span>View recorded earnings and payouts →</span></Link>
            <Link href="/tutor/training"><strong>My training</strong><span>{training.length ? `${training.length} assigned course${training.length === 1 ? "" : "s"}` : "View academic training"} →</span></Link>
          </div>
          {training.length > 0 && <div className="mat-tutor-training-list">{training.slice(0,3).map(item => <Link key={item.id} href={`/tutor/training?course=${encodeURIComponent(item.course_id)}`}>{courseById.get(item.course_id)?.title || "Training course"} <span>→</span></Link>)}</div>}
        </section>
      </div>
    </div>
  );
}
