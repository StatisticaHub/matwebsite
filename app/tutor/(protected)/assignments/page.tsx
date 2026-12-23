import Link from "next/link";
import { notFound } from "next/navigation";
import { isAssignmentOverdue } from "@/lib/tutor-workflow";

import {
  updateTutorAssignmentFromWorkspace,
} from "@/app/tutor/actions";

import {
  getTutorSession,
} from "@/lib/tutor-auth";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  homeworkStatusLabels,
  homeworkStatuses,
  type HomeworkStatus,
} from "@/lib/delivery-data";

import {
  DEFAULT_TIME_ZONE,
  dateKeyInTimeZone,
  formatDateTimeInTimeZone,
  normalizeTimeZone,
} from "@/lib/time-zone";

export const metadata = {
  title: "Assignments",
};

export const dynamic =
  "force-dynamic";

function dueLabel(
  value:
    | string
    | null,
) {
  if (!value) {
    return "No due date";
  }

  const date =
    new Date(
      `${value}T12:00:00`,
    );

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

export default async function TutorAssignmentsPage({ searchParams }: { searchParams: Promise<{ engagement?: string; view?: string; assignment?: string }> }) {
  const auth =
    await getTutorSession();

  if (!auth) {
    return null;
  }

  const tutorTimeZone =
    normalizeTimeZone(
      auth.tutor.timezone,
      DEFAULT_TIME_ZONE,
    );

  const todayKey = dateKeyInTimeZone(new Date(), tutorTimeZone);
  const isOverdue = (dueDate: string | null, status: string) =>
    isAssignmentOverdue(dueDate, status, todayKey);

  const fmt =
    (
      value:
        | string
        | null,
    ) =>
      formatDateTimeInTimeZone(
        value,
        tutorTimeZone,
      );

  const supabase =
    createAdminClient();

  const {
    data:
      engagementData,
    error:
      engagementError,
  } =
    await supabase
      .from(
        "tutoring_engagements",
      )
      .select(`
        id,
        student_id,
        subject,
        title,
        module,
        status,
        students(id,name,academic_level)
      `)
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

  if (engagementError) {
    throw new Error(
      engagementError.message,
    );
  }

  const allEngagements = (engagementData || []) as any[];
  const { engagement: requestedEngagement, view: requestedView, assignment: requestedAssignment } = await searchParams;
  const selectedEngagement = requestedEngagement ? allEngagements.find(item => item.id === requestedEngagement) : undefined;
  if (requestedEngagement && !selectedEngagement) notFound();
  const engagements = selectedEngagement ? [selectedEngagement] : allEngagements;

  const engagementIds =
    engagements.map(
      (item) =>
        item.id,
    );

  if (
    !engagementIds.length
  ) {
    return (
      <div className="tutor-page">
        <header className="tutor-page-head">
          <div>
            <span className="tutor-eyebrow">
              Student work
            </span>

            <h1>
              Assignments
            </h1>

            <p>
              View homework and review student submissions.
            </p>
          </div>
        </header>

        <section className="tutor-panel tutor-empty">
          No students are currently
          assigned to you.
        </section>
      </div>
    );
  }

  const {
    data:
      homeworkData,
    error:
      homeworkError,
  } =
    await supabase
      .from(
        "homework",
      )
      .select(
        "id,created_at,updated_at,engagement_id,title,description,due_date,status,tutor_feedback",
      )
      .in(
        "engagement_id",
        engagementIds,
      )
      .order(
        "created_at",
        {
          ascending:
            false,
        },
      );

  if (homeworkError) {
    throw new Error(
      homeworkError.message,
    );
  }

  const homework =
    (
      homeworkData ||
      []
    ) as any[];

  const homeworkIds =
    homework.map(
      (item) =>
        item.id,
    );

  let submissions:
    any[] = [];

  if (
    homeworkIds.length
  ) {
    const {
      data,
      error,
    } =
      await supabase
        .from(
          "homework_submissions",
        )
        .select(
          "id,homework_id,student_id,note,submission_url,submitted_at,updated_at",
        )
        .in(
          "homework_id",
          homeworkIds,
        )
        .order(
          "submitted_at",
          {
            ascending:
              false,
          },
        );

    if (error) {
      throw new Error(
        error.message,
      );
    }

    submissions =
      data ||
      [];
  }

  const engagementMap =
    new Map(
      engagements.map(
        (item) => [
          item.id,
          item,
        ],
      ),
    );

  const submissionMap =
    new Map<
      string,
      any
    >();

  for (
    const item
    of submissions
  ) {
    if (
      !submissionMap.has(
        item.homework_id,
      )
    ) {
      submissionMap.set(
        item.homework_id,
        item,
      );
    }
  }

  const views = [
    { key: "all", label: "All assignments" },
    { key: "review", label: "To review" },
    { key: "assigned", label: "Awaiting submission" },
    { key: "history", label: "Reviewed & closed" },
  ] as const;
  type View = (typeof views)[number]["key"];
  const view: View = views.find(item => item.key === requestedView)?.key || "all";
  const review = homework.filter(item => item.status === "submitted");
  const assigned = homework.filter(item => item.status === "assigned");
  const history = homework.filter(item => ["reviewed", "completed", "skipped"].includes(item.status));
  const counts = { all: homework.length, review: review.length, assigned: assigned.length, history: history.length };
  const rank = (item: (typeof homework)[number]) => item.status === "submitted" ? 0 : isOverdue(item.due_date, item.status) ? 1 : item.status === "assigned" ? 2 : 3;
  const ordered = [...homework].sort((a, b) => rank(a) - rank(b) || (
    rank(a) < 3 ? (a.due_date || "9999-12-31").localeCompare(b.due_date || "9999-12-31") : 0
  ));
  const visible = ordered.filter(item => view === "all" || (view === "review" && item.status === "submitted") || (view === "assigned" && item.status === "assigned") || (view === "history" && ["reviewed", "completed", "skipped"].includes(item.status)));
  const emptyMessages = { all: "No assignments yet.", review: "No submissions waiting for review.", assigned: "No assignments awaiting submission.", history: "No reviewed or closed assignments yet." };

  function viewUrl(next: View) {
    const params = new URLSearchParams({ view: next });
    if (selectedEngagement) params.set("engagement", selectedEngagement.id);
    return `/tutor/assignments?${params.toString()}`;
  }

  function studentName(item: (typeof allEngagements)[number]) {
    const student = Array.isArray(item?.students) ? item.students[0] : item?.students;
    return student?.name || "Student";
  }

  const studentUrl = selectedEngagement ? `/tutor/students/${selectedEngagement.id}` : "/tutor/students";

  return (
    <div className="tutor-page mat-assignment-desk">
      <header className="tutor-page-head">
        <div><h1>Assignments</h1><p>Review student work and give feedback.</p></div>
        <Link href={studentUrl} className="tutor-secondary-button">{selectedEngagement ? "Student workspace" : "My students"}</Link>
      </header>

      <section className="mat-assignment-picker" aria-label="Filter by student and course">
        <form action="/tutor/assignments" method="get">
          <label htmlFor="assignment-engagement">Student / course</label>
          <div className="mat-assignment-picker-controls">
            <select id="assignment-engagement" name="engagement" defaultValue={selectedEngagement?.id || ""}>
              <option value="">All students</option>
              {allEngagements.map(item => <option key={item.id} value={item.id}>{studentName(item)} — {item.title || item.module || item.subject || "Tutoring"}</option>)}
            </select>
            <input type="hidden" name="view" value={view}/>
            <button type="submit" className="tutor-secondary-button">View</button>
          </div>
        </form>
        <p>To assign new work, <Link href={studentUrl}>open a student’s lesson record</Link> and use its homework section.</p>
      </section>

      <nav className="mat-assignment-tabs" aria-label="Assignment status">
        {views.map(item => <Link key={item.key} href={viewUrl(item.key)} aria-current={view === item.key ? "page" : undefined}>{item.label} <span>{counts[item.key]}</span></Link>)}
      </nav>

      <section className="mat-assignment-collection" aria-label={views.find(item => item.key === view)?.label}>
        {visible.map(item => {
          const engagement = engagementMap.get(item.engagement_id);
          const submission = submissionMap.get(item.id) || null;
          const late = isOverdue(item.due_date, item.status);
          const statusLabel = homeworkStatusLabels[item.status as HomeworkStatus] || item.status;
          const student = studentName(engagement);
          return (
            <details key={item.id} id={`assignment-${item.id}`} className="mat-assignment-row mat-tutor-anchor" open={requestedAssignment === item.id || undefined}>
              <summary>
                <span className="mat-assignment-title">
                  <strong>{item.title}</strong>
                  <span>{student} · {engagement?.title || engagement?.module || engagement?.subject || "Tutoring"}</span>
                </span>
                <span className="mat-assignment-date">{item.due_date ? `Due ${dueLabel(item.due_date)}` : "No due date"}</span>
                <span className={`mat-assignment-state ${late ? "is-late" : item.status === "submitted" ? "is-review" : ["reviewed", "completed"].includes(item.status) ? "is-done" : ""}`}>{late ? "Overdue" : statusLabel}</span>
                <span className="mat-assignment-expand" aria-hidden="true"/>
              </summary>
              <div className="mat-assignment-detail">
                <div className="mat-assignment-info">
                  {item.description && <section><h3>Instructions</h3><p>{item.description}</p></section>}
                  <section className="mat-assignment-submission">
                    <h3>Student submission</h3>
                    {submission ? <>
                      <p className="mat-assignment-submitted-at">Submitted {fmt(submission.submitted_at)}</p>
                      {submission.note && <p>{submission.note}</p>}
                      {submission.submission_url && <a href={submission.submission_url} target="_blank" rel="noopener noreferrer">Open submitted link ↗</a>}
                    </> : <p>No submission note or link recorded.</p>}
                    <Link href={`/tutor/materials?engagement=${encodeURIComponent(item.engagement_id)}&view=uploads`}>View student uploads →</Link>
                  </section>
                  <Link href={`/tutor/students/${item.engagement_id}`}>Student workspace →</Link>
                </div>
                <form action={updateTutorAssignmentFromWorkspace} className="mat-assignment-feedback">
                  <h3>Feedback and status</h3>
                  <input type="hidden" name="homeworkId" value={item.id}/>
                  <label>Status<select name="status" defaultValue={item.status}>{homeworkStatuses.map(status => <option key={status} value={status}>{homeworkStatusLabels[status]}</option>)}</select></label>
                  <label>Feedback<textarea name="feedback" defaultValue={item.tutor_feedback || ""} placeholder="Feedback, corrections or next steps." rows={5}/></label>
                  <label className="mat-assignment-notify"><input type="checkbox" name="notifyStudent" defaultChecked={item.status === "submitted"}/> Email this review to the student</label>
                  <button className="tutor-primary-button" type="submit">{item.status === "submitted" ? "Save review" : "Save changes"}</button>
                </form>
              </div>
            </details>
          );
        })}
        {!visible.length && <div className="mat-assignment-empty"><h2>{emptyMessages[view]}</h2>{view === "all" && <Link href={studentUrl}>Open student workspace →</Link>}</div>}
      </section>
    </div>
  );
}
