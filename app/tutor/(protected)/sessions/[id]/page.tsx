import Link from "next/link";
import { notFound } from "next/navigation";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { sessionStatuses, sessionStatusLabels, type SessionStatus } from "@/lib/delivery-data";
import { updateTutorSessionRecord } from "@/app/tutor/actions";
import { mayEditSession } from "@/lib/tutor-session-overview";
import { uuidPattern } from "@/lib/learning-materials";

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
  if (!uuidPattern.test(id)) notFound();
  const { data, error } = await createAdminClient().from("tutoring_sessions")
    .select("engagement_id,id,scheduled_for,completed_at,duration_minutes,status,topic,lesson_notes,understanding_rating,next_topic,homework_summary,meeting_url,tutor_id,tutoring_engagements(id,tutor_id,subject,title,current_focus,students(name,academic_level))")
    .eq("id", id).single();
  if (error || !data) notFound();
  const row = data as any;
  if (row.tutor_id !== auth.tutor.id && row.tutoring_engagements?.tutor_id !== auth.tutor.id) notFound();
  const canEdit = mayEditSession(auth.tutor.id, row.tutor_id);
  const meeting = canEdit ? safeUrl(row.meeting_url) : null;

  // A lesson-specific tutor assignment does not grant access to the entire course.
  const ownsEngagement = row.tutoring_engagements?.tutor_id === auth.tutor.id;
  const engagementId = ownsEngagement ? row.tutoring_engagements?.id || null : null;

  let previousSession: any = null;
  let outstandingHomework: any[] = [];

  if (engagementId) {
    const [
      previousSessionResult,
      homeworkResult,
    ] = await Promise.all([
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

    previousSession =
      previousSessionResult.data || null;

    outstandingHomework =
      homeworkResult.data || [];
  }

  return <div className="tutor-page mat-lesson-desk">
    <div className="tutor-breadcrumb"><Link href="/tutor/sessions">← Sessions</Link>{engagementId && <Link href={`/tutor/students/${engagementId}`}>Student workspace</Link>}</div>
    <header className="tutor-page-head mat-sessions-head">
      <div><h1>{row.topic}</h1><p>{row.tutoring_engagements?.students?.name || "Student"} · {row.tutoring_engagements?.subject || "Tutoring"}</p><small>{fmt(row.scheduled_for)} · {row.duration_minutes} minutes</small></div>
      <div className="mat-sessions-actions"><span className={`tutor-status ${row.status}`}>{sessionStatusLabels[row.status as SessionStatus]}</span>{row.status === "planned" && meeting && <a className="tutor-primary-button" href={meeting} target="_blank" rel="noopener noreferrer">Join session ↗</a>}</div>
    </header>
    {query.saved === "1" && <div className="tutor-alert success" role="status" aria-live="polite">Session record saved.</div>}
    <nav aria-label="Lesson sections" className="mat-lesson-jump">
      {row.status === "planned" && ownsEngagement && <a href="#lesson-preparation">Preparation</a>}
      <a href="#session-record">Lesson record</a><a href="#lesson-assignments">Linked assignments</a>
    </nav>
    {row.status === "planned" && ownsEngagement && <details id="lesson-preparation" className="mat-lesson-prep tutor-panel mat-tutor-anchor" open>
      <summary>Preparation notes</summary>
      <div className="mat-lesson-prep-content">
        {row.tutoring_engagements?.current_focus && row.tutoring_engagements.current_focus !== row.topic && <p><strong>Current focus:</strong> {row.tutoring_engagements.current_focus}</p>}
        {previousSession && <div><strong>Latest completed lesson</strong><p><Link href={`/tutor/sessions/${previousSession.id}`}>{previousSession.topic}</Link></p>{previousSession.next_topic && <p>Next topic recorded: {previousSession.next_topic}</p>}{previousSession.lesson_notes && <p>{previousSession.lesson_notes}</p>}</div>}
        {outstandingHomework.length > 0 && <div><strong>Outstanding assignments (up to 3)</strong><ul>{outstandingHomework.map(item => <li key={item.id}>{item.title}</li>)}</ul></div>}
        {!previousSession && !outstandingHomework.length && <p>No previous completed lesson or outstanding assignment found.</p>}
      </div>
    </details>}
    <div className="mat-lesson-columns">
      <section id="session-record" className="tutor-panel tutor-session-workspace-panel mat-tutor-anchor">
        <h2>Lesson record</h2>
        <p className="tutor-help">Record what was covered, learner understanding and next steps. {row.completed_at && `Completed ${fmt(row.completed_at)}.`}</p>
        {!canEdit ? <div className="mat-readonly-session"><p>This lesson was assigned to another tutor. The record is read-only.</p><p><strong>Lesson notes:</strong> {row.lesson_notes || "Not recorded"}</p><p><strong>Next topic:</strong> {row.next_topic || "Not recorded"}</p><p><strong>Homework summary:</strong> {row.homework_summary || "Not recorded"}</p></div> : <form action={updateTutorSessionRecord} className="tutor-form"><input type="hidden" name="sessionId" value={row.id} />
          <label><span>Status</span><select name="status" defaultValue={row.status}>{sessionStatuses.map(s => <option value={s} key={s}>{sessionStatusLabels[s]}</option>)}</select></label>
          <details className="mat-lesson-options" open={row.meeting_url && !meeting ? true : undefined}><summary>Meeting link</summary><label><span>Meeting URL</span><input name="meetingUrl" type="url" defaultValue={row.meeting_url || ""} placeholder="https://meet.google.com/…" /></label></details>
          <label><span>Lesson notes</span><textarea name="lessonNotes" defaultValue={row.lesson_notes || ""} placeholder="Concepts covered, misconceptions, progress, teaching notes…" /></label>
          <div className="tutor-form-grid"><label><span>Understanding (1–5)</span><input name="understandingRating" type="number" min="1" max="5" defaultValue={row.understanding_rating ?? ""} /></label><label><span>Next topic</span><input name="nextTopic" defaultValue={row.next_topic || ""} /></label></div>
          <label><span>Homework / practice summary</span><textarea name="homeworkSummary" defaultValue={row.homework_summary || ""} /></label>

          <details className="mat-lesson-options">
            <summary>Post-lesson assignment (optional)</summary>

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

          </details>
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

          <button className="tutor-primary-button" type="submit">
            Save session record
          </button>
        </form>}
      </section>

      <aside className="mat-lesson-side">
        <TutorLessonContinuityRecord sessionId={row.id} />
        {ownsEngagement && <section className="tutor-panel mat-lesson-links">
          <h2>Student tools</h2>
          <Link href={engagementId ? `/tutor/assignments?engagement=${encodeURIComponent(engagementId)}` : "/tutor/assignments"}>Assignments →</Link>
          <Link href={engagementId ? `/tutor/materials?engagement=${encodeURIComponent(engagementId)}` : "/tutor/materials"}>Teaching library →</Link>
          {engagementId && <Link href={`/tutor/progress/${engagementId}`}>Progress →</Link>}
          {row.completed_at && <p className="tutor-help">Completed {fmt(row.completed_at)}</p>}
        </section>}
      </aside>
    </div>
  </div>;
}
