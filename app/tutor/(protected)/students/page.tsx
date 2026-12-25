import { completeRows, directoryFilter, directorySearch, matchesCourse, uniqueIds } from "@/lib/tutor-student-directory";
import Link from "next/link";

import {
  getTutorSession,
} from "@/lib/tutor-auth";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  DEFAULT_TIME_ZONE,
  formatDateTimeInTimeZone,
  normalizeTimeZone,
} from "@/lib/time-zone";


export const metadata = {
  title: "My students",
};

export const dynamic =
  "force-dynamic";


type StudentInfo = {
  id: string;
  name: string;
  email: string;

  academic_level:
    | string
    | null;

  institution:
    | string
    | null;

  programme:
    | string
    | null;
};


type EngagementRow = {
  id: string;
  status: string;

  subject: string;
  title: string;

  module:
    | string
    | null;

  goal:
    | string
    | null;

  target:
    | string
    | null;

  current_focus:
    | string
    | null;

  frequency:
    | string
    | null;

  session_duration_minutes:
    number;

  upcoming_deadline:
    | string
    | null;

  students:
    | StudentInfo
    | StudentInfo[]
    | null;
};


type StudentGroup = {
  student: StudentInfo;
  courses: EngagementRow[];
};


function relationOne<T>(
  value:
    | T
    | T[]
    | null,
) {
  if (
    Array.isArray(
      value,
    )
  ) {
    return (
      value[0] ||
      null
    );
  }

  return value;
}


function formatDeadline(
  value:
    | string
    | null,
) {
  if (!value) {
    return "Not set";
  }

  const date =
    new Date(value);

  if (
    Number.isNaN(
      date.getTime(),
    )
  ) {
    return value;
  }

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      dateStyle:
        "medium",
    },
  ).format(
    date,
  );
}


function deadlineTone(
  value:
    | string
    | null,
) {
  if (!value) {
    return "";
  }

  const deadline =
    new Date(value);

  if (
    Number.isNaN(
      deadline.getTime(),
    )
  ) {
    return "";
  }

  const diff =
    deadline.getTime() -
    Date.now();

  const days =
    Math.ceil(
      diff /
        (
          1000 *
          60 *
          60 *
          24
        ),
    );

  if (days < 0) {
    return "is-overdue";
  }

  if (days <= 14) {
    return "is-soon";
  }

  return "";
}


export default async function TutorStudentsPage({ searchParams }: { searchParams: Promise<{ q?: string; status?: string }> }) {
  const auth =
    await getTutorSession();

  if (!auth) {
    return null;
  }


  const params = await searchParams;
  const query = directorySearch(params.q);
  const filter = directoryFilter(params.status);
  const tutorTimeZone =
    normalizeTimeZone(
      auth.tutor.timezone,
      DEFAULT_TIME_ZONE,
    );


  const supabase =
    createAdminClient();


  const {
    data,
    count,
    error,
  } =
    await supabase
      .from(
        "tutoring_engagements",
      )
      .select(`
        id,
        status,
        subject,
        title,
        module,
        goal,
        target,
        current_focus,
        frequency,
        session_duration_minutes,
        upcoming_deadline,
        students (
          id,
          name,
          email,
          academic_level,
          institution,
          programme
        )
      `, { count: "exact" })
      .eq(
        "tutor_id",
        auth.tutor.id,
      )
      .order(
        "created_at",
        {
          ascending:
            false,
        },
      );


  const rows = completeRows({ data, count, error }) as unknown as EngagementRow[];
  uniqueIds(rows);
  if (rows.some(row => !relationOne(row.students)?.id)) throw new Error("Incomplete student relationships.");

  const engagementIds =
    rows.map(
      (row) =>
        row.id,
    );


  let sessionRows:
    any[] = [];

  let homeworkRows:
    any[] = [];

  let progressRows:
    any[] = [];


  for (let offset = 0; offset < engagementIds.length; offset += 50) {
    const batch = engagementIds.slice(offset, offset + 50);
    const [
      sessionResult,
      homeworkResult,
      progressResult,
    ] =
      await Promise.all([

        supabase
          .from(
            "tutoring_sessions",
          )
          .select(
            "id,engagement_id,scheduled_for,duration_minutes,status,topic", { count: "exact" },
          )
          .eq(
            "tutor_id",
            auth.tutor.id,
          )
          .in(
            "engagement_id",
            batch,
          )
          .eq(
            "status",
            "planned",
          )
          .gte(
            "scheduled_for",
            new Date()
              .toISOString(),
          )
          .order(
            "scheduled_for",
            {
              ascending:
                true,
            },
          ),

        supabase
          .from(
            "homework",
          )
          .select(
            "id,engagement_id,title,due_date,status", { count: "exact" },
          )
          .in(
            "engagement_id",
            batch,
          )
          .eq(
            "status",
            "submitted",
          ),

        supabase
          .from(
            "progress_reports",
          )
          .select(
            "id,engagement_id,overall_score,attendance_rate,homework_completion_rate,period_end,student_visible", { count: "exact" },
          )
          .eq(
            "tutor_id",
            auth.tutor.id,
          )
          .in(
            "engagement_id",
            batch,
          )
          .order(
            "period_end",
            {
              ascending:
                false,
            },
          ),
      ]);


    sessionRows.push(...completeRows(sessionResult));
    homeworkRows.push(...completeRows(homeworkResult));
    progressRows.push(...completeRows(progressResult));
  }


  uniqueIds(sessionRows); uniqueIds(homeworkRows); uniqueIds(progressRows);

  const nextSessionByEngagement =
    new Map<
      string,
      any
    >();


  for (
    const session
    of sessionRows
  ) {
    if (
      !nextSessionByEngagement.has(
        session.engagement_id,
      )
    ) {
      nextSessionByEngagement.set(
        session.engagement_id,
        session,
      );
    }
  }


  const awaitingReviewByEngagement =
    new Map<
      string,
      number
    >();


  for (
    const homework
    of homeworkRows
  ) {
    awaitingReviewByEngagement.set(
      homework.engagement_id,
      (
        awaitingReviewByEngagement.get(
          homework.engagement_id,
        ) ||
        0
      ) +
        1,
    );
  }


  const latestProgressByEngagement =
    new Map<
      string,
      any
    >();


  for (
    const report
    of progressRows
  ) {
    if (
      !latestProgressByEngagement.has(
        report.engagement_id,
      )
    ) {
      latestProgressByEngagement.set(
        report.engagement_id,
        report,
      );
    }
  }


  const grouped =
    new Map<
      string,
      StudentGroup
    >();


  for (
    const row
    of rows
  ) {
    const student =
      relationOne(
        row.students,
      );

    if (!student) {
      continue;
    }

    const existing =
      grouped.get(
        student.id,
      );

    if (existing) {
      existing.courses.push(
        row,
      );

      continue;
    }

    grouped.set(
      student.id,
      {
        student,

        courses: [
          row,
        ],
      },
    );
  }


  const students =
    Array.from(
      grouped.values(),
    );


  const visible = students.map(group => ({ ...group, courses: group.courses.filter(course => matchesCourse(query, filter, group.student.name, course)) })).filter(group => group.courses.length > 0);
  const visibleCourses = visible.reduce((total, group) => total + group.courses.length, 0);
  return (
    <div className="tutor-page mat-student-directory">
      <header className="tutor-page-head">
        <div>
          <h1>My students</h1>
          <p>{students.length} {students.length === 1 ? "student" : "students"} · {rows.length} {rows.length === 1 ? "tutoring engagement" : "tutoring engagements"}</p>
        </div>
      </header>
      <form action="/tutor/students" method="get" className="mat-directory-filters">
        <label><span>Search students or courses</span><input name="q" type="search" defaultValue={query} maxLength={120} placeholder="Name, subject or course" /></label>
        <label><span>Engagement status</span><select name="status" defaultValue={filter}><option value="all">All engagements</option><option value="active">Active</option><option value="other">Other statuses</option></select></label>
        <button type="submit" className="tutor-primary-button">Apply filters</button>
        <Link href="/tutor/students">Clear filters</Link>
      </form>
      <p className="mat-directory-result">Showing {visible.length} of {students.length} students · {visibleCourses} engagements</p>
      <div className="mat-directory-list">
        {visible.map(({ student, courses }) => {
          const initials = student.name.trim().split(/\s+/).slice(0, 2).map(part => part.slice(0, 1).toUpperCase()).join("") || "S";
          const education = [student.academic_level, student.programme, student.institution]
            .filter(value => value && !/^(n\/a|not set|unknown)$/i.test(value.trim()))
            .join(" · ");
          return (
            <article className="mat-directory-person" key={student.id}>
              <header className="mat-directory-person-head">
                <div className="mat-directory-avatar" aria-hidden="true">{initials}</div>
                <div className="mat-directory-identity">
                  <h2>{student.name}</h2>
                  {education && <p>{education}</p>}
                </div>
                {student.email && <a className="mat-directory-link" href={`mailto:${student.email}`}>Email student</a>}
              </header>
              {courses.map(course => {
                const title = course.module || course.title;
                const focus = course.current_focus?.trim();
                const schedule = [course.frequency, course.session_duration_minutes ? `${course.session_duration_minutes} min` : null].filter(Boolean).join(" · ");
                const goal = course.target || course.goal;
                const next = nextSessionByEngagement.get(course.id);
                const awaiting = awaitingReviewByEngagement.get(course.id) || 0;
                const progress = latestProgressByEngagement.get(course.id);
                const hasDetails = Boolean((focus && focus.toLowerCase() !== title.trim().toLowerCase()) || goal || course.upcoming_deadline || progress?.overall_score != null || schedule);
                return (
                  <section className="mat-directory-course" key={course.id}>
                    <div className="mat-directory-course-head">
                      <div>
                        {course.subject && course.subject.trim().toLowerCase() !== title.trim().toLowerCase() && <span className="mat-directory-subject">{course.subject}</span>}
                        <h3>{title}</h3>
                      </div>
                      <span className={`tutor-status ${course.status}`}>{course.status.replace(/_/g, " ")}</span>
                    </div>
                    <div className="mat-directory-course-body">
                      <div className="mat-directory-next">
                        <span>Next session</span>
                        {next ? <strong>{formatDateTimeInTimeZone(next.scheduled_for, tutorTimeZone)}</strong> : <span>Not scheduled</span>}
                        {awaiting > 0 && <Link className="mat-directory-review" href={`/tutor/assignments?engagement=${encodeURIComponent(course.id)}`}>{awaiting} {awaiting === 1 ? "submission" : "submissions"} to review</Link>}
                      </div>
                      <div className="mat-directory-actions">
                        <Link className="mat-directory-primary" href={`/tutor/students/${course.id}`}>Open workspace <span aria-hidden="true">→</span></Link>
                        <Link className="mat-directory-link" href={`/tutor/progress/${course.id}`}>Progress</Link>
                        <Link className="mat-directory-link" href={`/tutor/materials?engagement=${encodeURIComponent(course.id)}`}>Materials</Link>
                      </div>
                    </div>
                    {hasDetails && <details className="mat-directory-details">
                      <summary>Course details</summary>
                      <dl>
                        {schedule && <div><dt>Schedule</dt><dd>{schedule}</dd></div>}
                        {focus && focus.toLowerCase() !== title.trim().toLowerCase() && <div><dt>Current focus</dt><dd>{focus}</dd></div>}
                        {goal && <div><dt>Learning goal</dt><dd>{goal}</dd></div>}
                        {course.upcoming_deadline && <div><dt>Deadline</dt><dd className={deadlineTone(course.upcoming_deadline)}>{formatDeadline(course.upcoming_deadline)}</dd></div>}
                        {progress?.overall_score != null && <div><dt>Latest progress</dt><dd>{Math.round(progress.overall_score)}% overall</dd></div>}
                      </dl>
                    </details>}
                  </section>
                );
              })}
            </article>
          );
        })}
        {students.length > 0 && !visible.length && <section className="tutor-panel tutor-empty"><h2>No matching students</h2><p>Try a different search or clear the filters.</p></section>}
        {!students.length && <section className="tutor-panel tutor-empty"><h2>No students assigned</h2><p>Your tutoring engagements will appear here.</p></section>}
      </div>
    </div>
  );
}
