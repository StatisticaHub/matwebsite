import Link from "next/link";

import {
  respondTutorSessionChangeRequest,
  scheduleTutorSessionFromPortal,
} from "@/app/tutor/actions";

import { needsLessonRecord } from "@/lib/tutor-workflow";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import {
  DEFAULT_TIME_ZONE,
  dateKeyInTimeZone,
  formatDateTimeInTimeZone,
  normalizeTimeZone,
} from "@/lib/time-zone";

export const metadata = {
  title: "Sessions",
};

export const dynamic = "force-dynamic";

function requestLine(
  message: string,
  label: string,
) {
  const prefix = `${label}:`;

  const line = message
    .split(/\r?\n/)
    .find((item) =>
      item.trim().startsWith(prefix),
    );

  if (!line) return null;

  return (
    line
      .trim()
      .slice(prefix.length)
      .trim() || null
  );
}


function requestSection(
  message: string,
  startLabel: string,
  endLabel?: string,
) {
  const startToken = `${startLabel}:`;
  const start = message.indexOf(startToken);

  if (start < 0) return null;

  const contentStart =
    start + startToken.length;

  let contentEnd =
    message.length;

  if (endLabel) {
    const endToken = `${endLabel}:`;
    const found =
      message.indexOf(
        endToken,
        contentStart,
      );

    if (found >= 0) {
      contentEnd = found;
    }
  }

  return (
    message
      .slice(
        contentStart,
        contentEnd,
      )
      .trim() || null
  );
}



function parseStudentSessionChangeRequest(
  message: string,
) {
  const changeType =
    requestLine(
      message,
      "Change type",
    );

  return {
    changeType:
      changeType ===
        "Cancellation" ||
      changeType ===
        "Reschedule"
        ? changeType
        : null,

    sessionId:
      requestLine(
        message,
        "Session ID",
      ),

    currentScheduledUtc:
      requestLine(
        message,
        "Current scheduled UTC",
      ),

    sessionTopic:
      requestLine(
        message,
        "Session topic",
      ),

    requestedDate:
      requestLine(
        message,
        "Requested local date",
      ),

    requestedTime:
      requestLine(
        message,
        "Requested local time",
      ),

    studentTimeZone:
      requestLine(
        message,
        "Student timezone",
      ),

    requestedUtc:
      requestLine(
        message,
        "Requested UTC",
      ),

    reason:
      requestSection(
        message,
        "Reason",
      ),
  };
}


function parseStudentSessionRequest(
  message: string,
) {
  const durationText =
    requestLine(
      message,
      "Session length",
    );

  const durationMatch =
    durationText?.match(
      /(\d{1,3})/,
    );

  const durationMinutes =
    durationMatch
      ? Number(durationMatch[1])
      : null;

  return {
    preferredDate:
      requestLine(
        message,
        "Preferred local date",
      ) ||
      requestLine(
        message,
        "Preferred date",
      ),

    preferredTime:
      requestLine(
        message,
        "Preferred local time",
      ) ||
      requestLine(
        message,
        "Preferred time",
      ),

    studentTimeZone:
      requestLine(
        message,
        "Student timezone",
      ) ||
      requestLine(
        message,
        "Timezone",
      ),

    preferredUtc:
      requestLine(
        message,
        "Preferred UTC",
      ),

    durationMinutes:
      durationMinutes &&
      durationMinutes >= 15 &&
      durationMinutes <= 480
        ? durationMinutes
        : null,

    urgency:
      requestLine(
        message,
        "Urgency",
      ),

    topic:
      requestSection(
        message,
        "Topic / goal",
        "Additional notes",
      ),

    notes:
      requestSection(
        message,
        "Additional notes",
      ),
  };
}


export default async function TutorSessionsPage({ searchParams }: { searchParams: Promise<{ engagement?: string; view?: string; scheduled?: string; change?: string; schedule?: string }> }) {
  const auth = await getTutorSession();

  if (!auth) return null;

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

  const dayKey = (
    value: string | Date,
  ) =>
    dateKeyInTimeZone(
      value instanceof Date
        ? value
        : new Date(value),
      tutorTimeZone,
    );


  const supabase =
    createAdminClient();

  const [
    sessionResult,
    engagementResult,
  ] =
    await Promise.all([
      supabase
        .from(
          "tutoring_sessions",
        )
        .select(
          "id,scheduled_for,completed_at,duration_minutes,status,topic,meeting_url,zoom_ended_at,lesson_notes,understanding_rating,next_topic,tutoring_engagements(subject,students(name))",
        )
        .eq(
          "tutor_id",
          auth.tutor.id,
        )
        .order(
          "scheduled_for",
          {
            ascending: false,
            nullsFirst: false,
          },
        )
        .limit(500),

      supabase
        .from(
          "tutoring_engagements",
        )
        .select(
          "id,student_id,subject,title,session_duration_minutes,students(name,academic_level)",
        )
        .eq(
          "tutor_id",
          auth.tutor.id,
        )
        .eq(
          "status",
          "active",
        )
        .order(
          "created_at",
          {
            ascending: false,
          },
        ),
    ]);

  if (sessionResult.error) {
    throw new Error(
      sessionResult.error.message,
    );
  }

  if (engagementResult.error) {
    throw new Error(
      engagementResult.error.message,
    );
  }

  const rows =
    (sessionResult.data || []) as any[];

  const engagements =
    (engagementResult.data || []) as any[];

  const query = await searchParams;
  const requestedEngagement = query.engagement;
  const view = query.view === "requests" || query.view === "history" ? query.view : "schedule";
  const selectedEngagement = engagements.find(item => item.id === requestedEngagement);
  const engagementIds =
    engagements.map(
      (engagement) =>
        engagement.id,
    );

  let requests: any[] = [];
  let changeRequests: any[] = [];

  if (engagementIds.length) {
    const {
      data: requestData,
      error: requestError,
    } =
      await supabase
        .from(
          "student_support_requests",
        )
        .select(
          "id,created_at,student_id,engagement_id,message,status",
        )
        .eq(
          "category",
          "session_request",
        )
        .in(
          "status",
          [
            "new",
            "in_progress",
          ],
        )
        .in(
          "engagement_id",
          engagementIds,
        )
        .order(
          "created_at",
          {
            ascending: true,
          },
        );

    if (requestError) {
      throw new Error(
        requestError.message,
      );
    }

    const openRequests =
      (requestData || []) as any[];

    requests =
      openRequests.filter(
        (request) =>
          request.message.startsWith(
            "SESSION REQUEST",
          ),
      );

    changeRequests =
      openRequests.filter(
        (request) =>
          request.message.startsWith(
            "SESSION CHANGE REQUEST",
          ),
      );
  }

  const engagementById =
    Object.fromEntries(
      engagements.map(
        (engagement) => [
          engagement.id,
          engagement,
        ],
      ),
    );

  const now = new Date();
  const nowMs = now.getTime();
  const todayKey = dayKey(now);

  const needsCloseout = rows.filter(row => needsLessonRecord(row, nowMs))
    .sort((a, b) => Date.parse(b.scheduled_for || "") - Date.parse(a.scheduled_for || ""));
  const scheduled = rows.filter(row => row.status === "planned" && row.scheduled_for && !needsLessonRecord(row, nowMs))
    .sort((a, b) => Date.parse(a.scheduled_for) - Date.parse(b.scheduled_for));
  const today = scheduled.filter(row => dayKey(row.scheduled_for) === todayKey || Date.parse(row.scheduled_for) < nowMs);
  const upcoming = scheduled.filter(row => dayKey(row.scheduled_for) !== todayKey && Date.parse(row.scheduled_for) >= nowMs);
  const unscheduled = rows.filter(row => row.status === "planned" && !row.scheduled_for && !needsLessonRecord(row, nowMs));
  const history = rows.filter(row => row.status !== "planned")
    .sort((a, b) => Date.parse(b.completed_at || b.scheduled_for || "1970-01-01") - Date.parse(a.completed_at || a.scheduled_for || "1970-01-01"));
  const requestCount = requests.length + changeRequests.length;
  const safeMeeting = (value: string | null) => {
    try { const url = new URL(value || ""); return ["https:", "http:"].includes(url.protocol) ? url.toString() : null; }
    catch { return null; }
  };
  function renderSessions(items: any[], empty: string, mode: "today" | "upcoming" | "review" | "history") {
    if (!items.length) return <p className="mat-sessions-empty">{empty}</p>;
    return <div className="mat-sessions-list">{items.map(row => {
      const meeting = mode === "today" ? safeMeeting(row.meeting_url) : null;
      const status = mode === "review" ? "Needs review" : ({planned:"Planned",completed:"Completed",cancelled:"Cancelled",no_show:"No show"} as Record<string,string>)[row.status] || row.status;
      return <article key={row.id} className="mat-sessions-row">
        <div className="mat-sessions-time"><strong>{fmt(mode === "history" ? row.completed_at || row.scheduled_for : row.scheduled_for)}</strong><small>{row.duration_minutes ? `${row.duration_minutes} min` : "Duration not recorded"}</small></div>
        <div className="mat-sessions-topic"><strong>{row.topic || "Untitled session"}</strong><small>{row.tutoring_engagements?.students?.name || "Student"}{row.tutoring_engagements?.subject ? ` · ${row.tutoring_engagements.subject}` : ""}</small></div>
        <span className={`mat-sessions-state ${mode === "review" ? "is-review" : row.status === "completed" ? "is-completed" : ""}`}>{status}</span>
        <div className="mat-sessions-actions">
          {meeting && <a className="tutor-primary-button" href={meeting} target="_blank" rel="noopener noreferrer">Join session ↗</a>}
          <Link className="mat-sessions-link" href={`/tutor/sessions/${row.id}${mode === "review" ? "#session-record" : ""}`}>{mode === "review" ? "Review record" : mode === "upcoming" ? "Prepare" : "Open record"} →</Link>
        </div>
      </article>;
    })}</div>;
  }

  return (
    <div className="tutor-page tutor-sessions-workspace mat-sessions-desk">
      <header className="tutor-page-head mat-sessions-head">
        <div><h1>Sessions</h1><p>Schedule lessons, respond to requests and complete teaching records.</p><small>Times shown in {tutorTimeZone}</small></div>
        <div className="mat-sessions-actions">{view !== "schedule" && <Link className="tutor-primary-button" href="/tutor/sessions?schedule=1#schedule-session">+ Schedule session</Link>}<Link className="mat-sessions-link" href="/tutor/availability">Availability</Link></div>
      </header>
      <nav className="mat-student-desk-nav mat-sessions-nav" aria-label="Session views">
        <Link href="/tutor/sessions" aria-current={view === "schedule" ? "page" : undefined}>Schedule</Link>
        <Link href="/tutor/sessions?view=requests" aria-current={view === "requests" ? "page" : undefined}>Requests{requestCount > 0 ? ` (${requestCount})` : ""}</Link>
        <Link href="/tutor/sessions?view=history" aria-current={view === "history" ? "page" : undefined}>History</Link>
      </nav>
      {query.scheduled === "1" && <p className="tutor-alert success" role="status">Session scheduled.</p>}
      {(query.change === "cancelled" || query.change === "rescheduled") && <p className="tutor-alert success" role="status">Session change saved.</p>}
      {view === "requests" && <div className="mat-sessions-content">
        {requestCount === 0 && <p className="mat-sessions-empty">No student booking or change requests are waiting.</p>}
      {/* =====================================================
          SESSION CHANGE / CANCELLATION REQUESTS
          ===================================================== */}

      {changeRequests.length > 0 && (
        <section className="tutor-panel tutor-session-section tutor-closeout-section">
          <div className="tutor-panel-head">
            <div>
              <span className="tutor-eyebrow">
                Student changes
              </span>

              <h2>
                Cancellation & reschedule requests
              </h2>

              <p className="tutor-help">
                Review requests from your students before changing an existing booking.
              </p>
            </div>

            <span>
              {changeRequests.length} waiting
            </span>
          </div>


          <div className="tutor-session-cards">
            {changeRequests.map(
              (request) => {
                const engagement =
                  request.engagement_id
                    ? engagementById[
                        request.engagement_id
                      ]
                    : null;

                const details =
                  parseStudentSessionChangeRequest(
                    request.message,
                  );

                const requestedTutorTime =
                  details.requestedUtc
                    ? fmt(
                        details.requestedUtc,
                      )
                    : null;

                return (
                  <article
                    className="tutor-session-card"
                    key={request.id}
                  >
                    <div className="tutor-session-card-copy">

                      <span className="tutor-eyebrow">
                        {details.changeType ||
                          "Session change"}
                      </span>


                      <h3>
                        {details.sessionTopic ||
                          engagement?.subject ||
                          "Tutoring session"}
                      </h3>


                      <p>
                        <strong>
                          {engagement?.students?.name ||
                            "Student"}
                        </strong>

                        {engagement?.subject
                          ? ` · ${engagement.subject}`
                          : ""}
                      </p>


                      <dl className="tutor-details">
                        <div>
                          <dt>
                            Current booking
                          </dt>

                          <dd>
                            {details.currentScheduledUtc
                              ? fmt(
                                  details.currentScheduledUtc,
                                )
                              : "Not available"}
                          </dd>
                        </div>


                        {details.changeType ===
                          "Reschedule" && (
                          <>
                            <div>
                              <dt>
                                Student requested
                              </dt>

                              <dd>
                                {details.requestedDate &&
                                details.requestedTime
                                  ? `${details.requestedDate} at ${details.requestedTime}`
                                  : "Not available"}
                              </dd>
                            </div>

                            <div>
                              <dt>
                                Student timezone
                              </dt>

                              <dd>
                                {details.studentTimeZone ||
                                  "Not provided"}
                              </dd>
                            </div>

                            <div>
                              <dt>
                                Your local time
                              </dt>

                              <dd>
                                {requestedTutorTime ||
                                  "Not available"}
                              </dd>
                            </div>
                          </>
                        )}
                      </dl>


                      {details.reason && (
                        <div className="tutor-requirement">
                          <strong>
                            Student reason
                          </strong>

                          <p>
                            {details.reason}
                          </p>
                        </div>
                      )}


                      {details.sessionId && (
                        <Link
                          href={`/tutor/sessions/${details.sessionId}`}
                        >
                          Open current session →
                        </Link>
                      )}
                    </div>


                    <div className="tutor-session-request-actions">

                      {details.changeType ===
                        "Cancellation" && (
                        <form
                          action={
                            respondTutorSessionChangeRequest
                          }
                        >
                          <input
                            type="hidden"
                            name="requestId"
                            value={request.id}
                          />

                          <input
                            type="hidden"
                            name="responseKind"
                            value="cancel"
                          />

                          <button
                            className="tutor-primary-button"
                            type="submit"
                          >
                            Approve cancellation
                          </button>
                        </form>
                      )}


                      {details.changeType ===
                        "Reschedule" && (
                        <>
                          {details.requestedUtc && (
                            <form
                              action={
                                respondTutorSessionChangeRequest
                              }
                            >
                              <input
                                type="hidden"
                                name="requestId"
                                value={request.id}
                              />

                              <input
                                type="hidden"
                                name="responseKind"
                                value="approve_reschedule"
                              />

                              <button
                                className="tutor-primary-button"
                                type="submit"
                              >
                                Approve requested time
                              </button>
                            </form>
                          )}


                          <details className="tutor-scheduling-details">
                            <summary className="tutor-secondary-button">
                              Choose another time
                            </summary>

                            <form
                              action={
                                respondTutorSessionChangeRequest
                              }
                              className="tutor-form compact"
                            >
                              <input
                                type="hidden"
                                name="requestId"
                                value={request.id}
                              />

                              <input
                                type="hidden"
                                name="responseKind"
                                value="propose_reschedule"
                              />

                              <input
                                type="hidden"
                                name="timeZone"
                                value={tutorTimeZone}
                              />


                              <label>
                                <span>
                                  New date
                                </span>

                                <input
                                  type="date"
                                  name="scheduledDate"
                                  required
                                />
                              </label>


                              <label>
                                <span>
                                  New time
                                </span>

                                <input
                                  type="time"
                                  name="scheduledTime"
                                  required
                                />
                              </label>


                              <p className="tutor-help">
                                Time zone:{" "}
                                <strong>
                                  {tutorTimeZone}
                                </strong>
                              </p>


                              <button
                                className="tutor-primary-button"
                                type="submit"
                              >
                                Schedule alternative time
                              </button>
                            </form>
                          </details>
                        </>
                      )}

                    </div>
                  </article>
                );
              },
            )}
          </div>
        </section>
      )}


      {/* =====================================================
          STUDENT SESSION REQUESTS
          ===================================================== */}

      {requests.length > 0 && (
        <section className="tutor-panel tutor-session-section">
          <div className="tutor-panel-head">
            <div>
              <span className="tutor-eyebrow">
                Student requests
              </span>

              <h2>
                Sessions waiting for your response
              </h2>

              <p className="tutor-help">
                Approve the student's preferred time or choose another suitable time.
              </p>
            </div>

            <span>
              {requests.length} waiting
            </span>
          </div>


          <div className="tutor-session-cards">
            {requests.map(
              (request) => {
                const engagement =
                  request.engagement_id
                    ? engagementById[
                        request.engagement_id
                      ]
                    : null;

                const details =
                  parseStudentSessionRequest(
                    request.message,
                  );

                const requestedTutorTime =
                  details.preferredUtc
                    ? fmt(
                        details.preferredUtc,
                      )
                    : null;

                return (
                  <article
                    className="tutor-session-card"
                    key={request.id}
                  >
                    <div className="tutor-session-card-copy">
                      <span className="tutor-eyebrow">
                        {details.urgency ||
                          "Session request"}
                      </span>

                      <h3>
                        {details.topic ||
                          engagement?.subject ||
                          "Tutoring session"}
                      </h3>

                      <p>
                        <strong>
                          {engagement?.students?.name ||
                            "Student"}
                        </strong>
                        {engagement?.subject
                          ? ` · ${engagement.subject}`
                          : ""}
                      </p>

                      <dl className="tutor-details">
                        <div>
                          <dt>
                            Student requested
                          </dt>

                          <dd>
                            {details.preferredDate &&
                            details.preferredTime
                              ? `${details.preferredDate} at ${details.preferredTime}`
                              : "Time not available"}
                          </dd>
                        </div>

                        <div>
                          <dt>
                            Student timezone
                          </dt>

                          <dd>
                            {details.studentTimeZone ||
                              "Not provided"}
                          </dd>
                        </div>

                        <div>
                          <dt>
                            Your local time
                          </dt>

                          <dd>
                            {requestedTutorTime ||
                              "Not available"}
                          </dd>
                        </div>

                        <div>
                          <dt>
                            Duration
                          </dt>

                          <dd>
                            {details.durationMinutes ||
                              engagement?.session_duration_minutes ||
                              60}{" "}
                            minutes
                          </dd>
                        </div>
                      </dl>

                      {details.notes &&
                        details.notes !==
                          "None" && (
                          <div className="tutor-requirement">
                            <strong>
                              Student note
                            </strong>

                            <p>
                              {details.notes}
                            </p>
                          </div>
                        )}
                    </div>


                    <div className="tutor-session-request-actions">

                      {details.preferredUtc && (
                        <form
                          action={
                            scheduleTutorSessionFromPortal
                          }
                        >
                          <input
                            type="hidden"
                            name="requestId"
                            value={request.id}
                          />

                          <input
                            type="hidden"
                            name="engagementId"
                            value={
                              request.engagement_id ||
                              ""
                            }
                          />

                          <input
                            type="hidden"
                            name="useRequestedTime"
                            value="yes"
                          />

                          <input
                            type="hidden"
                            name="topic"
                            value={
                              details.topic ||
                              engagement?.subject ||
                              "Tutoring session"
                            }
                          />

                          <input
                            type="hidden"
                            name="durationMinutes"
                            value={
                              details.durationMinutes ||
                              engagement?.session_duration_minutes ||
                              60
                            }
                          />

                          <button
                            className="tutor-primary-button"
                            type="submit"
                          >
                            Approve requested time
                          </button>
                        </form>
                      )}


                      <details className="tutor-scheduling-details">
                        <summary className="tutor-secondary-button">
                          Choose another time
                        </summary>

                        <form
                          action={
                            scheduleTutorSessionFromPortal
                          }
                          className="tutor-form compact"
                        >
                          <input
                            type="hidden"
                            name="requestId"
                            value={request.id}
                          />

                          <input
                            type="hidden"
                            name="engagementId"
                            value={
                              request.engagement_id ||
                              ""
                            }
                          />

                          <input
                            type="hidden"
                            name="timeZone"
                            value={tutorTimeZone}
                          />

                          <label>
                            <span>
                              Date
                            </span>

                            <input
                              type="date"
                              name="scheduledDate"
                              required
                            />
                          </label>

                          <label>
                            <span>
                              Time
                            </span>

                            <input
                              type="time"
                              name="scheduledTime"
                              required
                            />
                          </label>

                          <label>
                            <span>
                              Lesson topic
                            </span>

                            <input
                              type="text"
                              name="topic"
                              defaultValue={
                                details.topic ||
                                engagement?.subject ||
                                ""
                              }
                              maxLength={500}
                              required
                            />
                          </label>

                          <label>
                            <span>
                              Duration
                            </span>

                            <select
                              name="durationMinutes"
                              defaultValue={String(
                                details.durationMinutes ||
                                  engagement?.session_duration_minutes ||
                                  60,
                              )}
                            >
                              <option value="30">
                                30 minutes
                              </option>

                              <option value="45">
                                45 minutes
                              </option>

                              <option value="60">
                                60 minutes
                              </option>

                              <option value="75">
                                75 minutes
                              </option>

                              <option value="90">
                                90 minutes
                              </option>

                              <option value="120">
                                120 minutes
                              </option>
                            </select>
                          </label>

                          <label>
                            <span>
                              Meeting link (optional)
                            </span>

                            <input
                              type="url"
                              name="meetingUrl"
                              placeholder="Leave blank to create MAT Zoom automatically"
                            />
                          </label>

                          <p className="tutor-help">
                            Time shown here uses your tutor timezone:{" "}
                            <strong>
                              {tutorTimeZone}
                            </strong>
                          </p>

                          <button
                            className="tutor-primary-button"
                            type="submit"
                          >
                            Schedule new time & notify student
                          </button>
                        </form>
                      </details>
                    </div>
                  </article>
                );
              },
            )}
          </div>
        </section>
      )}


      </div>}
      {view === "schedule" && <div className="mat-sessions-content">
        {requestCount > 0 && <Link className="mat-sessions-request-notice" href="/tutor/sessions?view=requests">{requestCount} student {requestCount === 1 ? "request needs" : "requests need"} a response →</Link>}
      <section id="schedule-session" className="tutor-panel tutor-session-section mat-tutor-anchor">
        {engagements.length ? (
          <details className="tutor-scheduling-details" open={selectedEngagement || query.schedule === "1" ? true : undefined}>
            <summary className="tutor-primary-button">
              + Schedule session
            </summary>

            <form
              action={
                scheduleTutorSessionFromPortal
              }
              className="tutor-form"
            >
              <input
                type="hidden"
                name="timeZone"
                value={tutorTimeZone}
              />

              <label>
                <span>
                  Student
                </span>

                <select
                  name="engagementId"
                  required
                  defaultValue={selectedEngagement?.id || ""}
                >
                  <option
                    value=""
                    disabled
                  >
                    Choose student
                  </option>

                  {engagements.map(
                    (engagement) => (
                      <option
                        value={engagement.id}
                        key={engagement.id}
                      >
                        {engagement.students?.name ||
                          "Student"}
                        {" — "}
                        {engagement.title ||
                          engagement.subject ||
                          "Tutoring"}
                      </option>
                    ),
                  )}
                </select>
              </label>


              <div className="tutor-grid-2">
                <label>
                  <span>
                    Date
                  </span>

                  <input
                    type="date"
                    name="scheduledDate"
                    required
                  />
                </label>

                <label>
                  <span>
                    Time
                  </span>

                  <input
                    type="time"
                    name="scheduledTime"
                    required
                  />
                </label>
              </div>


              <div className="tutor-grid-2">
                <label>
                  <span>
                    Lesson topic
                  </span>

                  <input
                    type="text"
                    name="topic"
                    maxLength={500}
                    placeholder="What will you cover?"
                    required
                  />
                </label>

                <label>
                  <span>
                    Duration
                  </span>

                  <select
                    name="durationMinutes"
                    defaultValue={String([30, 45, 60, 75, 90, 120].includes(selectedEngagement?.session_duration_minutes) ? selectedEngagement.session_duration_minutes : 60)}
                  >
                    <option value="30">
                      30 minutes
                    </option>

                    <option value="45">
                      45 minutes
                    </option>

                    <option value="60">
                      60 minutes
                    </option>

                    <option value="75">
                      75 minutes
                    </option>

                    <option value="90">
                      90 minutes
                    </option>

                    <option value="120">
                      120 minutes
                    </option>
                  </select>
                </label>
              </div>


              <label>
                <span>
                  Meeting link (optional)
                </span>

                <input
                  type="url"
                  name="meetingUrl"
                  placeholder="Leave blank to create MAT Zoom automatically"
                />
              </label>


              <p className="tutor-help">
                Scheduling timezone:{" "}
                <strong>
                  {tutorTimeZone}
                </strong>
              </p>


              <button
                className="tutor-primary-button"
                type="submit"
              >
                Schedule & notify student
              </button>
            </form>
          </details>
        ) : (
          <div className="tutor-empty">
            You do not currently have an active student engagement to schedule.
          </div>
        )}
      </section>


      


        <section className="mat-sessions-group" aria-labelledby="sessions-today-title"><h2 id="sessions-today-title">Today &amp; earlier planned sessions <small>{today.length}</small></h2>{renderSessions(today, "No sessions on today's schedule.", "today")}</section>
        <section id="session-records" className="mat-sessions-group mat-tutor-anchor" aria-labelledby="sessions-review-title"><h2 id="sessions-review-title">Needs review <small>{needsCloseout.length}</small></h2>{renderSessions(needsCloseout, "No session records need review.", "review")}{needsCloseout.length > 0 && <p className="mat-sessions-note">Confirm the outcome before marking a lesson complete.</p>}</section>
        <section className="mat-sessions-group" aria-labelledby="sessions-upcoming-title"><h2 id="sessions-upcoming-title">Upcoming <small>{upcoming.length}</small></h2>{renderSessions(upcoming, "No upcoming sessions booked.", "upcoming")}</section>
        {unscheduled.length > 0 && <section className="mat-sessions-group"><h2>Without a scheduled time</h2>{renderSessions(unscheduled, "", "upcoming")}</section>}
      </div>}
      {view === "history" && <section className="mat-sessions-group"><h2>Session history <small>{history.length}</small></h2>{renderSessions(history, "Completed and cancelled session records will appear here.", "history")}</section>}
      {rows.length === 500 && <p className="mat-sessions-note">Showing sessions from the latest 500 records returned by the current query.</p>}
    </div>
  );
}
