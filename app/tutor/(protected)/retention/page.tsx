import Link from "next/link";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import type { RetentionCase } from "@/lib/retention";
import { formatDateTimeInTimeZone, normalizeTimeZone } from "@/lib/time-zone";
import { logTutorRetentionOutreach, reviewTutorRetentionCase } from "@/app/tutor/retention-actions";

export const metadata = { title: "Student follow-up" };
export const dynamic = "force-dynamic";

export default async function TutorRetentionPage() {
  const auth = await getTutorSession();
  if (!auth) return null;
  const supabase = createAdminClient();
  const { data: casesData, error } = await supabase.from("retention_cases")
    .select("*")
    .eq("tutor_id", auth.tutor.id)
    .in("status", ["open", "monitoring", "snoozed"])
    .order("attention_score", { ascending: false })
    .limit(200);
  if (error) throw new Error(error.message);
  const storedCases = (casesData || []) as RetentionCase[];
  const engagementIds = [...new Set(storedCases.map(item => item.engagement_id))];
  // Do not trust the last scan's tutor assignment after a course is transferred.
  const engagementResult = engagementIds.length
    ? await supabase.from("tutoring_engagements")
        .select("id,student_id,tutor_id,subject,title,current_focus,frequency,session_duration_minutes,status")
        .in("id", engagementIds).eq("tutor_id", auth.tutor.id)
    : { data: [], error: null };
  if (engagementResult.error) throw new Error("Could not verify assigned courses.");
  const engagementMap = new Map(((engagementResult.data || []) as any[]).map(row => [row.id, row]));
  const cases = storedCases.filter(item => {
    const engagement = engagementMap.get(item.engagement_id);
    return engagement?.tutor_id === auth.tutor.id && engagement.student_id === item.student_id;
  });
  const studentIds = [...new Set(cases.map(item => item.student_id))];
  const studentResult = studentIds.length
    ? await supabase.from("students").select("id,name,academic_level").in("id", studentIds)
    : { data: [], error: null };
  if (studentResult.error) throw new Error("Could not load assigned students.");
  const students = studentResult.data;
  const studentMap = new Map(((students || []) as any[]).map((row) => [row.id, row]));
  const open = cases.filter(item => item.status === "open");
  const later = cases.filter(item => item.status !== "open");
  const timezone = normalizeTimeZone(auth.tutor.timezone);
  const formatDate = (value: string | null) => formatDateTimeInTimeZone(value, timezone);
  const outcomeLabels: Record<string, string> = {
    contacted: "Contacted", rebooked: "Rebooked", no_response: "No response",
    paused: "Paused", completed: "Completed plan", declined: "Not continuing", other: "Other",
  };

  function renderCase(item: RetentionCase) {
    const engagement = engagementMap.get(item.engagement_id);
    const student = studentMap.get(item.student_id);
    const scheduleHref = `/tutor/sessions?engagement=${encodeURIComponent(item.engagement_id)}&schedule=1#schedule-session`;
    const course = engagement?.title || engagement?.current_focus || engagement?.subject || "Tutoring";
    return (
      <article className="mat-followup-card" key={item.id}>
        <div className="mat-followup-card-main">
          <div className="mat-followup-person">
            <h3>{student?.name || "Student"}</h3>
            <p>{course}</p>
            {item.status === "snoozed" ? <span className="mat-followup-state">Snoozed{item.snoozed_until ? ` until ${formatDate(item.snoozed_until)}` : ""}</span>
              : item.status === "monitoring" ? <span className="mat-followup-state">Monitoring</span>
              : !item.next_session_at ? <span className="mat-followup-state">No next session recorded</span> : <span className="mat-followup-state">Check in</span>}
          </div>
          <div className="mat-followup-facts">
            <p><span>Last completed lesson</span><strong>{item.last_session_at ? formatDate(item.last_session_at) : "None recorded"}</strong></p>
            {item.next_session_at && <p><span>Next session at last review</span><strong>{formatDate(item.next_session_at)}</strong></p>}
            {item.last_outreach_at && <p><span>Last contact{item.last_outcome ? ` · ${outcomeLabels[item.last_outcome] || "Recorded"}` : ""}</span><strong>{formatDate(item.last_outreach_at)}</strong></p>}
          </div>
          <div className="mat-followup-actions">
            {engagement && engagement.status === "active" && !item.next_session_at && <Link className="tutor-primary-button" href={scheduleHref}>Schedule session</Link>}
            {engagement && <Link className="mat-followup-link" href={`/tutor/students/${item.engagement_id}`}>Student workspace →</Link>}
          </div>
        </div>
        <div className="mat-followup-details">
          <details>
            <summary>Log contact</summary>
            <form action={logTutorRetentionOutreach}>
              <input type="hidden" name="caseId" value={item.id} />
              <input type="hidden" name="engagementId" value={item.engagement_id} />
              <input type="hidden" name="studentId" value={item.student_id} />
              <div className="mat-followup-fields">
                <label><span>Channel</span><select name="channel" defaultValue="email"><option value="email">Email</option><option value="phone">Phone</option><option value="whatsapp">WhatsApp</option><option value="portal">Portal</option><option value="other">Other</option></select></label>
                <label><span>Outcome</span><select name="outcome" defaultValue="contacted"><option value="contacted">Contacted</option><option value="rebooked">Rebooked</option><option value="no_response">No response</option><option value="paused">Paused</option><option value="completed">Completed plan</option><option value="declined">Does not want to continue</option><option value="other">Other</option></select></label>
              </div>
              <label><span>Note (optional)</span><textarea name="note" rows={3} placeholder="What was agreed?" /></label>
              <p className="mat-followup-hint">This logs the contact, but does not send a message or book a lesson. Rebooked moves the follow-up to monitoring.</p>
              <button className="tutor-primary-button" type="submit">Save contact</button>
            </form>
          </details>
          <details>
            <summary>Review details & notes</summary>
            <div className="mat-followup-context">
              {item.signals.length > 0 && <ul>{item.signals.map((signal, index) => <li key={`${index}-${signal}`}>{signal}</li>)}</ul>}
              {item.suggested_action && <p>{item.suggested_action}</p>}
              <small>Last checked: {formatDate(item.last_evaluated_at)}{item.tutor_reviewed_at ? ` · Tutor reviewed: ${formatDate(item.tutor_reviewed_at)}` : ""}</small>
              {engagement && <Link className="mat-followup-link" href={`/tutor/progress/${item.engagement_id}`}>View progress →</Link>}
            </div>
            <form action={reviewTutorRetentionCase}>
              <input type="hidden" name="caseId" value={item.id} />
              <label><span>Follow-up note</span><textarea name="tutorNote" rows={3} defaultValue={item.tutor_note || ""} placeholder="Next steps or scheduling context" /></label>
              <button className="tutor-secondary-button" type="submit">Save note</button>
            </form>
          </details>
        </div>
      </article>
    );
  }

  return (
    <div className="tutor-page mat-followup-page">
      <header className="tutor-page-head"><div><h1>Student follow-up</h1><p>Check in with students and arrange their next lesson.</p></div><Link className="tutor-secondary-button" href="/tutor/students">My students</Link></header>
      <div className="mat-followup-summary">
        <span><strong>{open.length}</strong> open follow-ups</span>
        <span><strong>{open.filter(item => !item.next_session_at).length}</strong> without a next session recorded</span>
        <span><strong>{later.length}</strong> monitoring or snoozed</span>
      </div>
      <p className="mat-followup-hint">Based on the latest recorded checks (up to 200 cases). Confirm current bookings in Sessions. Times: {timezone}.</p>
      <section className="mat-followup-list" aria-labelledby="followup-heading">
        <h2 id="followup-heading">To follow up</h2>
        {open.map(renderCase)}
        {!open.length && <p className="mat-followup-empty">No open follow-ups.</p>}
      </section>
      {later.length > 0 && <details className="mat-followup-later"><summary>Monitoring and snoozed ({later.length})</summary><div className="mat-followup-list">{later.map(renderCase)}</div></details>}
    </div>
  );
}
