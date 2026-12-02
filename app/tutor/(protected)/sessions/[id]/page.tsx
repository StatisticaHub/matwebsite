import Link from "next/link";
import { notFound } from "next/navigation";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { sessionStatuses, sessionStatusLabels, type SessionStatus } from "@/lib/delivery-data";
import { updateTutorSessionRecord } from "@/app/tutor/actions";

import TutorLessonContinuityRecord from "@/components/TutorLessonContinuityRecord";
import {
  DEFAULT_TIME_ZONE,
  formatDateTimeInTimeZone,
  normalizeTimeZone,
} from "@/lib/time-zone";
export const dynamic = "force-dynamic";
type Params = Promise<{ id: string }>;
type SearchParams = Promise<{ saved?: string }>;
function safeUrl(value: string | null) { if (!value) return null; try { const u = new URL(value); return ["https:", "http:"].includes(u.protocol) ? u.toString() : null; } catch { return null; } }

export default async function TutorSessionDetailPage({ params, searchParams }: { params: Params; searchParams: SearchParams }) {
  const auth = await getTutorSession(); if (!auth) return null;

  const tutorTimeZone =
    normalizeTimeZone(
      auth.tutor.timezone,
      DEFAULT_TIME_ZONE,
    );

  const fmt = (
    value: string | null,
  ) =>
    formatDateTimeInTimeZone(
      value,
      tutorTimeZone,
    );

  const { id } = await params; const query = await searchParams;
  const { data, error } = await createAdminClient().from("tutoring_sessions")
    .select("engagement_id,id,scheduled_for,completed_at,duration_minutes,status,topic,lesson_notes,understanding_rating,next_topic,homework_summary,meeting_url,tutor_id,tutoring_engagements(id,tutor_id,subject,title,current_focus,students(name,academic_level))")
    .eq("id", id).single();
  if (error || !data) notFound();
  const row = data as any;
  if (row.tutor_id !== auth.tutor.id && row.tutoring_engagements?.tutor_id !== auth.tutor.id) notFound();
  const meeting = safeUrl(row.meeting_url);

  const engagementId =
    row.tutoring_engagements?.id || null;

  let currentWeek: any = null;
  let previousSession: any = null;
  let outstandingHomework: any[] = [];

  if (engagementId) {
    const [
      weekResult,
      previousSessionResult,
      homeworkResult,
    ] = await Promise.all([
      createAdminClient()
        .from("tutoring_weeks")
        .select(
          "id,week_number,title,focus,objectives,status",
        )
        .eq(
          "engagement_id",
          engagementId,
        )
        .in(
          "status",
          ["published", "draft"],
        )
        .order(
          "week_number",
          {
            ascending: false,
          },
        )
        .limit(1)
        .maybeSingle(),

      createAdminClient()
        .from("tutoring_sessions")
        .select(
          "id,topic,completed_at,lesson_notes,next_topic,homework_summary",
        )
        .eq(
          "engagement_id",
          engagementId,
        )
        .eq(
          "status",
          "completed",
        )
        .neq(
          "id",
          row.id,
        )
        .order(
          "completed_at",
          {
            ascending: false,
            nullsFirst: false,
          },
        )
        .limit(1)
        .maybeSingle(),

      createAdminClient()
        .from("homework")
        .select(
          "id,title,status,due_date",
        )
        .eq(
          "engagement_id",
          engagementId,
        )
        .in(
          "status",
          [
            "assigned",
            "submitted",
          ],
        )
        .order(
          "due_date",
          {
            ascending: true,
            nullsFirst: false,
          },
        )
        .limit(3),
    ]);

    if (weekResult.error) {
      throw new Error(
        weekResult.error.message,
      );
    }

    if (previousSessionResult.error) {
      throw new Error(
        previousSessionResult.error.message,
      );
    }

    if (homeworkResult.error) {
      throw new Error(
        homeworkResult.error.message,
      );
    }

    currentWeek =
      weekResult.data || null;

    previousSession =
      previousSessionResult.data || null;

    outstandingHomework =
      homeworkResult.data || [];
  }

  return <div className="tutor-page">
    <div className="tutor-breadcrumb"><Link href="/tutor/sessions">← Sessions</Link><span>{row.topic}</span></div>
    <header className="tutor-page-head"><div><span className="tutor-eyebrow">{row.tutoring_engagements?.subject || "Tutoring"}</span><h1>{row.topic}</h1><p>{row.tutoring_engagements?.students?.name || "Student"} · {fmt(row.scheduled_for)}</p></div><span className={`tutor-status ${row.status}`}>{sessionStatusLabels[row.status as SessionStatus]}</span></header>
    {query.saved === "1" && <div className="tutor-alert success" role="status" aria-live="polite">Session record saved.</div>}

    {row.status !== "completed" && (
      <section className="tutor-panel tutor-session-prep">
        <div className="tutor-session-prep-head">
          <div>
            <span className="tutor-eyebrow">
              Prepare session
            </span>

            <h2>
              What you need before teaching
            </h2>
          </div>

          {engagementId && (
            <Link
              href={`/tutor/students/${engagementId}`}
            >
              Student workspace →
            </Link>
          )}
        </div>


        <div className="tutor-session-prep-grid">
          <article>
            <span>
              Current focus
            </span>

            <strong>
              {currentWeek?.focus ||
                row.tutoring_engagements
                  ?.current_focus ||
                row.topic}
            </strong>

            {currentWeek && (
              <small>
                Week {currentWeek.week_number}
                {currentWeek.title
                  ? ` · ${currentWeek.title}`
                  : ""}
              </small>
            )}
          </article>


          <article>
            <span>
              Last session
            </span>

            <strong>
              {previousSession?.topic ||
                "No previous lesson"}
            </strong>

            <small>
              {previousSession?.next_topic ||
                previousSession?.lesson_notes ||
                "No previous notes"}
            </small>
          </article>


          <article>
            <span>
              Homework
            </span>

            <strong>
              {outstandingHomework.length
                ? `${outstandingHomework.length} outstanding`
                : "Nothing outstanding"}
            </strong>

            <small>
              {outstandingHomework[0]?.title ||
                "Student is clear to continue"}
            </small>
          </article>
        </div>


        {meeting && (
          <a
            className="tutor-primary-button tutor-session-prep-join"
            href={meeting}
            target="_blank"
            rel="noreferrer"
          >
            Join session ↗
          </a>
        )}
      </section>
    )}

    <TutorLessonContinuityRecord
      sessionId={row.id}
      engagementId={row.tutoring_engagements?.id || null}
      studentName={row.tutoring_engagements?.students?.name || "Student"}
      subject={row.tutoring_engagements?.subject || "Tutoring"}
      lessonNotes={row.lesson_notes}
      understandingRating={row.understanding_rating}
      homeworkSummary={row.homework_summary}
      nextTopic={row.next_topic}
    />
    <div className="tutor-grid-2 align-start">
      <section className="tutor-panel tutor-session-workspace-panel">
        <div className="tutor-panel-head">
          <div>
            <span className="tutor-eyebrow">Lesson workspace</span>
            <h2>
              {row.status === "completed"
                ? "Review lesson record"
                : "Complete lesson record"}
            </h2>
          </div>
          <span>{row.duration_minutes} min</span>
        </div>

        <p className="tutor-help tutor-session-workspace-intro">
          Keep the lesson outcome, student understanding, next topic and
          follow-up together in one record.
        </p>
        <form action={updateTutorSessionRecord} className="tutor-form"><input type="hidden" name="sessionId" value={row.id} />
          <label><span>Status</span><select name="status" defaultValue={row.status}>{sessionStatuses.map(s => <option value={s} key={s}>{sessionStatusLabels[s]}</option>)}</select></label>
          <label><span>Meeting link</span><input name="meetingUrl" type="url" defaultValue={row.meeting_url || ""} placeholder="https://meet.google.com/…" /></label>
          <label><span>Lesson notes</span><textarea name="lessonNotes" defaultValue={row.lesson_notes || ""} placeholder="Concepts covered, misconceptions, progress, teaching notes…" /></label>
          <div className="tutor-form-grid"><label><span>Understanding (1–5)</span><input name="understandingRating" type="number" min="1" max="5" defaultValue={row.understanding_rating ?? ""} /></label><label><span>Next topic</span><input name="nextTopic" defaultValue={row.next_topic || ""} /></label></div>
          <label><span>Homework / practice summary</span><textarea name="homeworkSummary" defaultValue={row.homework_summary || ""} /></label>

          <fieldset>
            <legend>Student follow-up</legend>

            <label className="tutor-check-single">
              <input
                name="createHomework"
                type="checkbox"
              />
              Create or update the linked homework assignment
            </label>

            <label>
              <span>Homework title</span>
              <input
                name="homeworkTitle"
                defaultValue={`${row.topic} — practice`}
                placeholder="For example: Regression practice — Questions 1–10"
              />
            </label>

            <label>
              <span>Homework instructions</span>
              <textarea
                name="homeworkDescription"
                defaultValue={row.homework_summary || ""}
                placeholder="Questions, reading, coding, revision or work the student should submit."
              />
            </label>

            <label>
              <span>Homework due date</span>
              <input
                name="homeworkDueDate"
                type="date"
              />
            </label>

            <label className="tutor-check-single">
              <input
                name="notifyStudent"
                type="checkbox"
                defaultChecked={row.status !== "completed"}
              />
              Email the student the completed-session follow-up
            </label>

            <small>
              Homework creation and the follow-up email run when this lesson is saved as Completed.
            </small>
          </fieldset>

          <button className="tutor-primary-button" type="submit">
            Save session record
          </button>
        </form>
      </section>

      <section className="tutor-panel tutor-session-assignment-link">
        <span className="tutor-eyebrow">
          Assignments
        </span>

        <h2>
          Manage student homework
        </h2>

        <p className="tutor-help">
          Homework linked to this completed lesson can be created above.
          Use the Assignments workspace for reviewing submissions or managing
          other student assignments.
        </p>

        <Link
          className="tutor-secondary-button"
          href="/tutor/assignments"
        >
          Open assignments
        </Link>
      </section>

      <aside className="tutor-stack">
        <section className="tutor-panel"><h2>Session details</h2><dl className="tutor-details"><div><dt>Student</dt><dd>{row.tutoring_engagements?.students?.name || "—"}</dd></div><div><dt>Level</dt><dd>{row.tutoring_engagements?.students?.academic_level || "—"}</dd></div><div><dt>Scheduled</dt><dd>{fmt(row.scheduled_for)}</dd></div><div><dt>Duration</dt><dd>{row.duration_minutes} minutes</dd></div><div><dt>Completed</dt><dd>{row.completed_at ? fmt(row.completed_at) : "—"}</dd></div></dl>{meeting && <a className="tutor-primary-link" href={meeting} target="_blank" rel="noreferrer">Join session ↗</a>}</section>
      </aside>
    </div>
  </div>;
}
