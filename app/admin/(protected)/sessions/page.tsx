import Link from "next/link";
import ViewerLocalDateTime from "@/components/ViewerLocalDateTime";
import { createAdminClient } from "@/lib/supabase/admin";
import { isZoomConfigured } from "@/lib/zoom";
import {
  sessionStatusLabels,
  sessionStatuses,
  type SessionStatus,
} from "@/lib/delivery-data";
import {
  acceptSessionCancellationRequest,
  acceptSessionRescheduleRequest,
  createTutoringSessionFromAdmin,
} from "@/app/admin/session-management-actions";
import {
  updateSupportRequest,
} from "@/app/admin/portal-actions";

import { getAdminTimeZone } from "@/lib/admin-time-zone";
import {
  dateKeyInTimeZone,
  formatDateTimeInTimeZone,
  friendlyTimeZoneLabel,
} from "@/lib/time-zone";
export const metadata = {
  title: "Sessions",
};

export const dynamic = "force-dynamic";

type SessionRow = {
  id: string;
  scheduled_for: string | null;
  duration_minutes: number;
  status: SessionStatus;
  topic: string;
  understanding_rating: number | null;
  zoom_meeting_id: string | null;
  zoom_started_at: string | null;
  zoom_ended_at: string | null;
  engagement_id: string;
  tutor_id: string | null;
  session_tutor: {
    name: string;
  } | null;
  tutoring_engagements: {
    student_id: string;
    subject: string;
    title: string;
    students: {
      name: string;
    } | null;
    tutors: {
      name: string;
    } | null;
  } | null;
};

type EngagementOption = {
  id: string;
  student_id: string;
  tutor_id: string | null;
  subject: string;
  title: string;
  session_duration_minutes: number;
  students: {
    name: string;
  } | null;
  tutors: {
    name: string;
  } | null;
};

type SessionRequestRow = {
  id: string;
  created_at: string;
  student_id: string;
  engagement_id: string | null;
  message: string;
  status: "new" | "in_progress" | "resolved";
  admin_note: string | null;
};

type ParsedSessionRequest = {
  preferredDate: string | null;
  preferredTime: string | null;
  timezone: string | null;
  preferredUtc: string | null;
  durationMinutes: number | null;
  urgency: string | null;
  topic: string | null;
  notes: string | null;
};

type ParsedSessionChangeRequest = {
  changeType: "Reschedule" | "Cancellation" | null;
  sessionId: string | null;
  currentScheduledUtc: string | null;
  sessionTopic: string | null;
  requestedDate: string | null;
  requestedTime: string | null;
  timezone: string | null;
  requestedUtc: string | null;
  reason: string | null;
};

function formatDateTime(value: string | null) {
  if (!value) return "Not scheduled";

  return new Intl.DateTimeFormat("en-GB", {
    dateStyle: "medium",
    timeStyle: "short",
    timeZone: "Europe/London",
  }).format(new Date(value));
}

function formatDateTimeInZone(
  value: string | null,
  timeZone: string
) {
  if (!value) {
    return "Not specified";
  }

  try {
    return new Intl.DateTimeFormat(
      "en-GB",
      {
        dateStyle: "medium",
        timeStyle: "short",
        timeZone,
      }
    ).format(
      new Date(value)
    );
  } catch {
    return "Not specified";
  }
}

function toDateTimeLocalInZone(
  value: string | null,
  timeZone: string
) {
  if (!value) {
    return "";
  }

  try {
    const parts =
      new Intl.DateTimeFormat(
        "en-GB",
        {
          timeZone,
          year: "numeric",
          month: "2-digit",
          day: "2-digit",
          hour: "2-digit",
          minute: "2-digit",
          hourCycle: "h23",
        }
      ).formatToParts(
        new Date(value)
      );

    const map =
      Object.fromEntries(
        parts
          .filter(
            (part) =>
              part.type !==
              "literal"
          )
          .map(
            (part) => [
              part.type,
              part.value,
            ]
          )
      );

    return `${map.year}-${map.month}-${map.day}T${map.hour}:${map.minute}`;
  } catch {
    return "";
  }
}

function ukDateKey(value: Date) {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "Europe/London",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).formatToParts(value);

  const map = Object.fromEntries(
    parts
      .filter((part) => part.type !== "literal")
      .map((part) => [part.type, part.value])
  );

  return `${map.year}-${map.month}-${map.day}`;
}

function hours(minutes: number) {
  return (
    Math.round((minutes / 60) * 10) / 10
  ).toFixed(1);
}

function messageLine(message: string, label: string) {
  const prefix = `${label}:`;

  const line = message
    .split(/\r?\n/)
    .find((item) =>
      item.trim().startsWith(prefix)
    );

  if (!line) return null;

  const value = line
    .trim()
    .slice(prefix.length)
    .trim();

  return value || null;
}

function messageSection(
  message: string,
  startLabel: string,
  endLabel?: string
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
    const found = message.indexOf(
      endToken,
      contentStart
    );

    if (found >= 0) {
      contentEnd = found;
    }
  }

  const value = message
    .slice(
      contentStart,
      contentEnd
    )
    .trim();

  return value || null;
}

function parseSessionRequest(
  message: string
): ParsedSessionRequest {
  const durationText =
    messageLine(
      message,
      "Session length"
    );

  const durationMatch =
    durationText?.match(
      /(\d{1,3})/
    );

  const durationMinutes =
    durationMatch
      ? Number(
          durationMatch[1]
        )
      : null;

  return {
    preferredDate:
      messageLine(
        message,
        "Preferred local date"
      ) ||
      messageLine(
        message,
        "Preferred date"
      ),

    preferredTime:
      messageLine(
        message,
        "Preferred local time"
      ) ||
      messageLine(
        message,
        "Preferred time"
      ),

    timezone:
      messageLine(
        message,
        "Student timezone"
      ) ||
      messageLine(
        message,
        "Timezone"
      ),

    preferredUtc:
      messageLine(
        message,
        "Preferred UTC"
      ),

    durationMinutes:
      durationMinutes &&
      durationMinutes >= 15 &&
      durationMinutes <= 480
        ? durationMinutes
        : null,

    urgency:
      messageLine(
        message,
        "Urgency"
      ),

    topic:
      messageSection(
        message,
        "Topic / goal",
        "Additional notes"
      ),

    notes:
      messageSection(
        message,
        "Additional notes"
      ),
  };
}

function parseSessionChangeRequest(
  message: string
): ParsedSessionChangeRequest {
  const rawType =
    messageLine(
      message,
      "Change type"
    );

  const changeType =
    rawType ===
      "Reschedule" ||
    rawType ===
      "Cancellation"
      ? rawType
      : null;

  return {
    changeType,

    sessionId:
      messageLine(
        message,
        "Session ID"
      ),

    currentScheduledUtc:
      messageLine(
        message,
        "Current scheduled UTC"
      ),

    sessionTopic:
      messageLine(
        message,
        "Session topic"
      ),

    requestedDate:
      messageLine(
        message,
        "Requested local date"
      ),

    requestedTime:
      messageLine(
        message,
        "Requested local time"
      ),

    timezone:
      messageLine(
        message,
        "Student timezone"
      ),

    requestedUtc:
      messageLine(
        message,
        "Requested UTC"
      ),

    reason:
      messageSection(
        message,
        "Reason"
      ),
  };
}

function requestStatusLabel(
  status: SessionRequestRow["status"]
) {
  if (status === "in_progress") {
    return "In progress";
  }

  if (status === "resolved") {
    return "Resolved";
  }

  return "New";
}

type SessionPaymentStatus =
  | "untracked"
  | "unpaid"
  | "paid"
  | "waived";

type PaymentSessionRow = SessionRow & {
  completed_at: string | null;
  student_rate: number | null;
  currency: string;
  payment_status: SessionPaymentStatus;
  paid_at: string | null;
  tutor_rate: number | null;
  tutor_payout_status:
    | "untracked"
    | "unpaid"
    | "paid"
    | "not_applicable";
  tutor_payout_amount: number | null;
  tutor_paid_at: string | null;
};

function sessionPaymentValue(
  session: PaymentSessionRow
) {
  if (
    session.student_rate === null ||
    !Number.isFinite(
      Number(session.student_rate)
    )
  ) {
    return null;
  }

  return (
    Number(session.student_rate) *
    (session.duration_minutes / 60)
  );
}

function tutorPayoutValue(
  session: PaymentSessionRow
) {
  if (
    session.tutor_payout_amount !== null &&
    Number.isFinite(
      Number(session.tutor_payout_amount)
    )
  ) {
    return Number(
      session.tutor_payout_amount
    );
  }

  if (
    session.tutor_rate === null ||
    !Number.isFinite(
      Number(session.tutor_rate)
    )
  ) {
    return null;
  }

  return (
    Number(session.tutor_rate) *
    (session.duration_minutes / 60)
  );
}


function formatPaymentAmount(
  value: number | null,
  currency: string
) {
  if (value === null) {
    return "Rate not recorded";
  }

  try {
    return new Intl.NumberFormat(
      "en-GB",
      {
        style: "currency",
        currency:
          (currency || "GBP").toUpperCase(),
        minimumFractionDigits: 2,
        maximumFractionDigits: 2,
      }
    ).format(value);
  } catch {
    return `${currency || "GBP"} ${value.toFixed(2)}`;
  }
}

function formatPaymentTotals(
  totals: Map<string, number>
) {
  if (!totals.size) {
    return "—";
  }

  return [...totals.entries()]
    .sort(([a], [b]) =>
      a.localeCompare(b)
    )
    .map(([currency, value]) =>
      formatPaymentAmount(
        value,
        currency
      )
    )
    .join(" · ");
}

export default async function SessionsPage({ searchParams }: { searchParams: Promise<{ view?: string; q?: string; status?: string }> }) {
  const query = await searchParams;
  const view = query.view === "requests" || query.view === "history" || query.view === "payments" ? query.view : "schedule";
  const search = typeof query.q === "string" ? query.q.trim() : "";
  const status = sessionStatuses.find((value) => value === query.status) || "all";
  const adminTimeZone =
    await getAdminTimeZone();

  const formatDateTime = (
    value: string | null,
  ) =>
    formatDateTimeInTimeZone(
      value,
      adminTimeZone,
    );

  const ukDateKey = (
    value: Date,
  ) =>
    dateKeyInTimeZone(
      value,
      adminTimeZone,
    );

  const supabase =
    createAdminClient();

  const zoomReady =
    isZoomConfigured();

  const [
    {
      data,
      error,
    },
    {
      data: engagementData,
    },
    {
      data: tutorData,
    },
    {
      data: requestData,
      error: requestError,
    },
  ] = await Promise.all([
    supabase
      .from(
        "tutoring_sessions"
      )
      .select(
        "id,scheduled_for,completed_at,duration_minutes,status,topic,understanding_rating,zoom_meeting_id,zoom_started_at,zoom_ended_at,engagement_id,tutor_id,student_rate,currency,payment_status,paid_at,tutor_rate,tutor_payout_status,tutor_payout_amount,tutor_paid_at,session_tutor:tutors(name),tutoring_engagements(student_id,subject,title,students(name),tutors(name))"
      )
      .order(
        "scheduled_for",
        {
          ascending: false,
          nullsFirst: false,
        }
      )
      .limit(500),

    supabase
      .from(
        "tutoring_engagements"
      )
      .select(
        "id,student_id,tutor_id,subject,title,session_duration_minutes,students(name),tutors(name)"
      )
      .eq(
        "status",
        "active"
      )
      .order(
        "created_at",
        {
          ascending: false,
        }
      ),

    supabase
      .from("tutors")
      .select("id,name")
      .eq(
        "status",
        "active"
      )
      .order("name"),

    supabase
      .from(
        "student_support_requests"
      )
      .select(
        "id,created_at,student_id,engagement_id,message,status,admin_note"
      )
      .eq(
        "category",
        "session_request"
      )
      .neq(
        "status",
        "resolved"
      )
      .order(
        "created_at",
        {
          ascending: false,
        }
      )
      .limit(100),
  ]);

  if (error) {
    throw new Error(
      error.message
    );
  }

  if (requestError) {
    throw new Error(
      requestError.message
    );
  }

  const sessions =
    (data || []) as unknown as PaymentSessionRow[];

  const engagements =
    (engagementData ||
      []) as unknown as EngagementOption[];

  const tutors =
    (tutorData || []) as Array<{
      id: string;
      name: string;
    }>;

  const allSessionRequests =
    (requestData ||
      []) as SessionRequestRow[];

  const sessionChangeRequests =
    allSessionRequests.filter(
      (item) =>
        item.message.startsWith(
          "SESSION CHANGE REQUEST"
        )
    );

  const sessionRequests =
    allSessionRequests.filter(
      (item) =>
        !item.message.startsWith(
          "SESSION CHANGE REQUEST"
        )
    );

  const openSessionOperations =
    sessionRequests.length +
    sessionChangeRequests.length;

  const engagementById =
    new Map(
      engagements.map(
        (item) => [
          item.id,
          item,
        ]
      )
    );

  const sessionById =
    new Map(
      sessions.map(
        (item) => [
          item.id,
          item,
        ]
      )
    );

  const now = new Date();

  const todayKey =
    ukDateKey(now);

  const needsCloseOut = sessions
    .filter(
      (item) =>
        item.status === "planned" &&
        (Boolean(item.zoom_ended_at) || Boolean(item.scheduled_for && ukDateKey(new Date(item.scheduled_for)) < todayKey))
    )
    .sort(
      (a, b) =>
        new Date(
          b.zoom_ended_at || b.scheduled_for || 0
        ).getTime() -
        new Date(
          a.zoom_ended_at || a.scheduled_for || 0
        ).getTime()
    );

  const today = sessions
    .filter(
      (item) =>
        item.scheduled_for &&
        ukDateKey(
          new Date(
            item.scheduled_for
          )
        ) === todayKey &&
        item.status === "planned" &&
        !item.zoom_ended_at
    )
    .sort(
      (a, b) =>
        new Date(
          a.scheduled_for || 0
        ).getTime() -
        new Date(
          b.scheduled_for || 0
        ).getTime()
    );

  const upcoming = sessions
    .filter(
      (item) =>
        item.status === "planned" &&
        !item.zoom_ended_at &&
        item.scheduled_for &&
        new Date(
          item.scheduled_for
        ) > now &&
        ukDateKey(
          new Date(
            item.scheduled_for
          )
        ) !== todayKey
    )
    .sort(
      (a, b) =>
        new Date(
          a.scheduled_for || 0
        ).getTime() -
        new Date(
          b.scheduled_for || 0
        ).getTime()
    );

  const completed =
    sessions.filter(
      (item) =>
        item.status ===
        "completed"
    );

  const completedMinutes =
    completed.reduce(
      (sum, item) =>
        sum +
        item.duration_minutes,
      0
    );

  const unpaidPayments =
    completed
      .filter(
        (item) =>
          item.payment_status ===
          "unpaid"
      )
      .sort(
        (a, b) =>
          new Date(
            b.completed_at ||
              b.scheduled_for ||
              0
          ).getTime() -
          new Date(
            a.completed_at ||
              a.scheduled_for ||
              0
          ).getTime()
      );

  const untrackedPayments =
    completed
      .filter(
        (item) =>
          item.payment_status ===
          "untracked"
      )
      .sort(
        (a, b) =>
          new Date(
            b.completed_at ||
              b.scheduled_for ||
              0
          ).getTime() -
          new Date(
            a.completed_at ||
              a.scheduled_for ||
              0
          ).getTime()
      );

  const paidPayments =
    completed.filter(
      (item) =>
        item.payment_status ===
        "paid"
    );

  const waivedPayments =
    completed.filter(
      (item) =>
        item.payment_status ===
        "waived"
    );

  const paymentReview = [
    ...unpaidPayments,
    ...untrackedPayments,
  ].sort(
    (a, b) => {
      if (
        a.payment_status !==
        b.payment_status
      ) {
        return a.payment_status ===
          "unpaid"
          ? -1
          : 1;
      }

      return (
        new Date(
          b.completed_at ||
            b.scheduled_for ||
            0
        ).getTime() -
        new Date(
          a.completed_at ||
            a.scheduled_for ||
            0
        ).getTime()
      );
    }
  );

  const tutorPayoutReview =
    completed
      .filter(
        (item) =>
          item.tutor_payout_status ===
            "unpaid" ||
          item.tutor_payout_status ===
            "untracked"
      )
      .sort(
        (a, b) => {
          if (
            a.tutor_payout_status !==
            b.tutor_payout_status
          ) {
            return a.tutor_payout_status ===
              "unpaid"
              ? -1
              : 1;
          }

          return (
            new Date(
              b.completed_at ||
                b.scheduled_for ||
                0
            ).getTime() -
            new Date(
              a.completed_at ||
                a.scheduled_for ||
                0
            ).getTime()
          );
        }
      );


  const outstandingByCurrency =
    new Map<string, number>();

  for (
    const item of unpaidPayments
  ) {
    const value =
      sessionPaymentValue(item);

    if (value === null) {
      continue;
    }

    const currency =
      (
        item.currency ||
        "GBP"
      ).toUpperCase();

    outstandingByCurrency.set(
      currency,
      (
        outstandingByCurrency.get(
          currency
        ) || 0
      ) + value
    );
  }

  const outstandingValue =
    formatPaymentTotals(
      outstandingByCurrency
    );

  const tutorHours =
    new Map<
      string,
      number
    >();

  const studentHours =
    new Map<
      string,
      number
    >();

  for (const item of completed) {
    const tutorName =
      item.session_tutor
        ?.name ||
      item
        .tutoring_engagements
        ?.tutors?.name ||
      "Unassigned tutor";

    const studentName =
      item
        .tutoring_engagements
        ?.students?.name ||
      "Student";

    tutorHours.set(
      tutorName,
      (tutorHours.get(
        tutorName
      ) || 0) +
        item.duration_minutes
    );

    studentHours.set(
      studentName,
      (studentHours.get(
        studentName
      ) || 0) +
        item.duration_minutes
    );
  }

  const topTutors = [
    ...tutorHours.entries(),
  ]
    .sort(
      (a, b) =>
        b[1] - a[1]
    )
    .slice(0, 8);

  const topStudents = [
    ...studentHours.entries(),
  ]
    .sort(
      (a, b) =>
        b[1] - a[1]
    )
    .slice(0, 8);

  const historyRows = sessions.filter((item) => {
    if (status !== "all" && item.status !== status) return false;
    const haystack = [item.topic, item.tutoring_engagements?.students?.name, item.tutoring_engagements?.subject, item.tutoring_engagements?.title, item.session_tutor?.name, item.tutoring_engagements?.tutors?.name].filter(Boolean).join(" ").toLowerCase();
    return !search || haystack.includes(search.toLowerCase());
  });

  return (
    <div className="admin-page mat-admin-sessions">
      <header className="admin-page-head">
        <div><h1>Sessions</h1><p>Schedule teaching, review requests and manage lesson records.</p></div>
        <Link className="admin-secondary-button" href="/admin/finance">Finance ledger →</Link>
      </header>
      <nav className="mat-admin-student-tabs" aria-label="Session views">
        {([ ["schedule", "Schedule", today.length + upcoming.length + needsCloseOut.length], ["requests", "Requests", openSessionOperations], ["history", "History", sessions.length], ["payments", "Payment review", paymentReview.length + tutorPayoutReview.length] ] as const).map(([key, label, count]) => (
          <Link key={key} className={view === key ? "is-active" : undefined} aria-current={view === key ? "page" : undefined} href={`/admin/sessions?view=${key}`}>{label} <small>({count})</small></Link>
        ))}
      </nav>
      <p className="admin-help">{sessions.length} session records loaded (up to 500). {view === "schedule" ? `Schedule times: ${friendlyTimeZoneLabel(adminTimeZone)}.` : `Schedule grouping uses ${friendlyTimeZoneLabel(adminTimeZone)}. Local timestamps use your browser timezone.`}</p>
      {view === "schedule" && <>
      {/* ================================================================
          MANUAL SESSION SCHEDULER
         ================================================================ */}

      <details className="admin-panel admin-detail-card admin-session-create-panel mat-admin-session-create mat-admin-schedule-form">

        <summary><strong>Schedule or record a session</strong><span>{engagements.length} active courses</span></summary>
        <p className="admin-help">Times are entered in {friendlyTimeZoneLabel(adminTimeZone)}.</p>
        <form
          action={
            createTutoringSessionFromAdmin
          }
          className="admin-compact-form admin-session-scheduler"
        >
          <label>
            <span>
              Student / engagement
            </span>

            <select
              name="engagementId"
              required
              defaultValue=""
            >
              <option
                value=""
                disabled
              >
                Select an active
                student
              </option>

              {engagements.map(
                (item) => (
                  <option
                    key={
                      item.id
                    }
                    value={
                      item.id
                    }
                  >
                    {item.students
                      ?.name ||
                      "Student"}{" "}
                    —{" "}
                    {
                      item.title || item.subject
                    }
                    {item.tutors
                      ?.name
                      ? ` — ${item.tutors.name}`
                      : ""}
                  </option>
                )
              )}
            </select>
          </label>


          <div className="admin-form-grid-3">

            <label>
              <span>
                Date & time
              </span>

              <input
                name="scheduledFor"
                type="datetime-local"
                required
              />
            </label>


            <label>
              <span>
                Status
              </span>

              <select
                name="status"
                defaultValue="planned"
              >
                {sessionStatuses.map(
                  (status) => (
                    <option
                      key={
                        status
                      }
                      value={
                        status
                      }
                    >
                      {
                        sessionStatusLabels[
                          status
                        ]
                      }
                    </option>
                  )
                )}
              </select>
            </label>


            <label>
              <span>
                Duration
              </span>

              <input
                name="durationMinutes"
                type="number"
                min="15"
                max="480"
                defaultValue="60"
              />
            </label>

          </div>


          <label>
            <span>
              Topic / lesson title
            </span>

            <input
              name="topic"
              required
              placeholder="Regression inference and confidence intervals"
            />
          </label>


          <label>
            <span>
              Tutor override
              (optional)
            </span>

            <select
              name="tutorId"
              defaultValue=""
            >
              <option value="">
                Use engagement tutor
              </option>

              {tutors.map(
                (tutor) => (
                  <option
                    key={
                      tutor.id
                    }
                    value={
                      tutor.id
                    }
                  >
                    {
                      tutor.name
                    }
                  </option>
                )
              )}
            </select>
          </label>



          <label className="admin-email-toggle admin-email-toggle-block">
            <input
              name="createZoomMeeting"
              type="checkbox"
              defaultChecked={
                zoomReady
              }
              disabled={
                !zoomReady
              }
            />

            {zoomReady
              ? "Create Zoom meeting automatically using the shared MAT Pro account"
              : "Zoom automation is not configured yet"}
          </label>

          <label className="admin-email-toggle admin-email-toggle-block">
            <input
              name="recordZoomMeeting"
              type="checkbox"
              disabled
            />
            <span>
              Record this lesson to Zoom cloud
            </span>
            <small>
              Automatic recording is paused while the permission and release workflow is being prepared.
            </small>
          </label>


          <label>
            <span>
              Meeting link
              (optional)
            </span>

            <input
              name="meetingUrl"
              type="url"
              placeholder="Manual fallback link if Zoom automation is off"
            />
          </label>


          <label>
            <span>
              Preparation / internal
              note
            </span>

            <textarea
              name="lessonNotes"
              placeholder="What should the tutor prepare or cover?"
            />
          </label>


          <label className="admin-email-toggle admin-email-toggle-block">
            <input
              name="notifyStudent"
              type="checkbox"
              defaultChecked
            />

            Email the student when
            this session is scheduled
          </label>


          <button
            className="admin-primary-button"
            type="submit"
          >
            Schedule session
          </button>

        </form>
      </details>

      <div className="admin-session-dashboard-grid">

        <section className="admin-panel admin-detail-card">

          <div className="admin-card-head">
            <h2>
              Today&apos;s sessions
            </h2>

            <span>
              {today.length}
            </span>
          </div>


          <div className="admin-session-queue">

            {today.map(
              (item) => (
                <Link
                  key={
                    item.id
                  }
                  href={`/admin/sessions/${item.id}`}
                >
                  <div>
                    <strong>
                      {formatDateTime(item.scheduled_for)}
                    </strong>

                    <span>
                      {item
                        .tutoring_engagements
                        ?.students?.name ||
                        "Student"}{" "}
                      ·{" "}
                      {item
                        .tutoring_engagements
                        ?.subject ||
                        "Tutoring"}
                    </span>
                  </div>

                  <div>
                    <strong>
                      {
                        item.topic
                      }
                    </strong>

                    <span>
                      {item.session_tutor
                        ?.name ||
                        item
                          .tutoring_engagements
                          ?.tutors?.name ||
                        "Tutor not assigned"}{" "}
                      ·{" "}
                      {
                        item.duration_minutes
                      }{" "}
                      min
                    </span>
                  </div>

                  <b>
                    Open →
                  </b>
                </Link>
              )
            )}


            {!today.length && (
              <div className="admin-empty compact">
                No planned sessions
                today.
              </div>
            )}

          </div>
        </section>


        <section className="admin-panel admin-detail-card">

          <div className="admin-card-head">
            <h2>
              Upcoming sessions
            </h2>

            <span>
              {
                upcoming.length
              }
            </span>
          </div>


          <div className="admin-session-queue">

            {upcoming.map(
                (item) => (
                  <Link
                    key={
                      item.id
                    }
                    href={`/admin/sessions/${item.id}`}
                  >
                    <div>
                      <strong>
                        {formatDateTime(item.scheduled_for)}
                      </strong>

                      <span>
                        {item
                          .tutoring_engagements
                          ?.students
                          ?.name ||
                          "Student"}
                      </span>
                    </div>

                    <div>
                      <strong>
                        {
                          item.topic
                        }
                      </strong>

                      <span>
                        {item.session_tutor
                          ?.name ||
                          item
                            .tutoring_engagements
                            ?.tutors
                            ?.name ||
                          "Tutor not assigned"}
                      </span>
                    </div>

                    <b>
                      Open →
                    </b>
                  </Link>
                )
              )}


            {!upcoming.length && (
              <div className="admin-empty compact">
                No upcoming sessions
                scheduled.
              </div>
            )}

          </div>
        </section>

      </div>


      {needsCloseOut.length > 0 && (
        <details
          className="admin-panel admin-detail-card mat-admin-session-create mat-admin-session-review"
          id="session-closeout"
        >
          <summary>
            <strong>Sessions needing review</strong>
            <span>{needsCloseOut.length} awaiting close-out</span>
          </summary>

          <p className="admin-help">
            Review past planned sessions and ended Zoom meetings. Confirm what happened before marking a lesson completed.
          </p>

          <div className="admin-session-queue">
            {needsCloseOut.map(
              (item) => (
                <Link
                  key={item.id}
                  href={`/admin/sessions/${item.id}`}
                >
                  <div>
                    <strong>
                      {item.tutoring_engagements
                        ?.students?.name ||
                        "Student"}
                    </strong>

                    <span>
                      {item.tutoring_engagements
                        ?.subject ||
                        "Tutoring"}
                    </span>
                  </div>

                  <div>
                    <strong>
                      {item.topic}
                    </strong>

                    <span>
                      {item.zoom_ended_at ? "Zoom ended" : "Scheduled"}{" "}
                      {formatDateTime(item.zoom_ended_at || item.scheduled_for)}
                    </span>
                  </div>

                  <b>
                    Review →
                  </b>
                </Link>
              )
            )}
          </div>
        </details>
      )}

      </>}
      {view === "requests" && <>
      {/* ================================================================
          STUDENT SESSION CHANGE QUEUE
         ================================================================ */}

      <section
        className="admin-panel admin-detail-card"
        id="session-changes"
      >
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Existing bookings
            </span>

            <h2>
              Session changes
            </h2>
          </div>

          <span>
            {
              sessionChangeRequests.length
            }{" "}
            open
          </span>
        </div>


        <div className="admin-support-list">

          {sessionChangeRequests.map(
            (request) => {

              const details =
                parseSessionChangeRequest(
                  request.message
                );

              const sessionRecord =
                details.sessionId
                  ? sessionById.get(
                      details.sessionId
                    )
                  : undefined;

              const engagement =
                request.engagement_id
                  ? engagementById.get(
                      request.engagement_id
                    )
                  : undefined;

              const studentName =
                sessionRecord
                  ?.tutoring_engagements
                  ?.students?.name ||
                engagement
                  ?.students?.name ||
                "Student";

              const subject =
                sessionRecord
                  ?.tutoring_engagements
                  ?.subject ||
                engagement?.subject ||
                "Tutoring";

              const currentScheduled =
                sessionRecord
                  ?.scheduled_for ||
                details.currentScheduledUtc;

              const requestedWhen = [
                details.requestedDate,
                details.requestedTime,
              ]
                .filter(Boolean)
                .join(" · ");

              const ukEquivalent =
                details.requestedUtc
                  ? formatDateTimeInZone(
                      details.requestedUtc,
                      "Europe/London"
                    )
                  : null;

              const defaultUkDateTime =
                details.requestedUtc
                  ? toDateTimeLocalInZone(
                      details.requestedUtc,
                      "Europe/London"
                    )
                  : "";

              const canApply =
                Boolean(
                  details.sessionId
                ) &&
                Boolean(
                  details.changeType
                );

              return (
                <article
                  key={request.id}
                >
                  <div className="admin-support-copy">

                    <div>
                      <span>
                        {requestStatusLabel(
                          request.status
                        )}
                      </span>

                      <strong>
                        {studentName}
                      </strong>

                      <small>
                        <ViewerLocalDateTime value={
                          request.created_at
                        } />
                      </small>
                    </div>


                    <p>
                      <strong>
                        {subject}
                      </strong>
                    </p>


                    <dl className="admin-details-list">

                      <div>
                        <dt>
                          Change
                        </dt>

                        <dd>
                          {details.changeType ||
                            "Unknown"}
                        </dd>
                      </div>


                      <div>
                        <dt>
                          Current booking
                        </dt>

                        <dd>
                          {currentScheduled
                            ? formatDateTimeInZone(
                                currentScheduled,
                                "Europe/London"
                              )
                            : "Not available"}
                        </dd>
                      </div>


                      {details.changeType ===
                        "Reschedule" && (
                        <>
                          <div>
                            <dt>
                              Student preference
                            </dt>

                            <dd>
                              {requestedWhen ||
                                "Not specified"}
                            </dd>
                          </div>


                          <div>
                            <dt>
                              Student timezone
                            </dt>

                            <dd>
                              {details.timezone ||
                                "Not provided"}
                            </dd>
                          </div>


                          <div>
                            <dt>
                              UK equivalent
                            </dt>

                            <dd>
                              {ukEquivalent ||
                                "Not available"}
                            </dd>
                          </div>
                        </>
                      )}

                    </dl>


                    <p
                      style={{
                        whiteSpace:
                          "pre-line",
                      }}
                    >
                      <strong>
                        Session
                      </strong>
                      <br />
                      {sessionRecord?.topic ||
                        details.sessionTopic ||
                        "Tutoring session"}
                    </p>


                    <p
                      style={{
                        whiteSpace:
                          "pre-line",
                      }}
                    >
                      <strong>
                        Reason
                      </strong>
                      <br />
                      {details.reason ||
                        "No reason provided."}
                    </p>


                    <Link
                      href={`/admin/students/${request.student_id}`}
                    >
                      Open student record →
                    </Link>

                  </div>


                  <div className="admin-support-action">

                    {!canApply && (
                      <div className="admin-empty compact">
                        This request is
                        missing the session
                        details required to
                        apply it.
                      </div>
                    )}


                    {canApply &&
                      details.changeType ===
                        "Reschedule" && (
                        <form
                          action={
                            acceptSessionRescheduleRequest
                          }
                          className="admin-compact-form"
                        >
                          <input
                            type="hidden"
                            name="requestId"
                            value={
                              request.id
                            }
                          />

                          <input
                            type="hidden"
                            name="sessionId"
                            value={
                              details.sessionId ||
                              ""
                            }
                          />


                          <label>
                            <span>
                              Confirmed new
                              date & time (UK)
                            </span>

                            <input
                              name="scheduledFor"
                              type="datetime-local"
                              required
                              defaultValue={
                                defaultUkDateTime
                              }
                            />
                          </label>


                          <label className="admin-email-toggle admin-email-toggle-block">
                            <input
                              name="notifyStudent"
                              type="checkbox"
                              defaultChecked
                            />

                            Email the student
                            when the new time
                            is confirmed
                          </label>


                          <button
                            className="admin-primary-button"
                            type="submit"
                          >
                            Accept new time
                          </button>
                        </form>
                      )}


                    {canApply &&
                      details.changeType ===
                        "Cancellation" && (
                        <form
                          action={
                            acceptSessionCancellationRequest
                          }
                          className="admin-compact-form"
                        >
                          <input
                            type="hidden"
                            name="requestId"
                            value={
                              request.id
                            }
                          />

                          <input
                            type="hidden"
                            name="sessionId"
                            value={
                              details.sessionId ||
                              ""
                            }
                          />


                          <label className="admin-email-toggle admin-email-toggle-block">
                            <input
                              name="notifyStudent"
                              type="checkbox"
                              defaultChecked
                            />

                            Email the student
                            when cancellation
                            is confirmed
                          </label>


                          <button
                            className="admin-danger-button"
                            type="submit"
                          >
                            Cancel session
                          </button>
                        </form>
                      )}


                    {request.status !==
                      "in_progress" && (
                      <form
                        action={
                          updateSupportRequest
                        }
                      >
                        <input
                          type="hidden"
                          name="requestId"
                          value={
                            request.id
                          }
                        />

                        <input
                          type="hidden"
                          name="status"
                          value="in_progress"
                        />

                        <input
                          type="hidden"
                          name="adminNote"
                          value={
                            request.admin_note ||
                            ""
                          }
                        />

                        <button
                          type="submit"
                        >
                          Mark in progress
                        </button>
                      </form>
                    )}


                    <form
                      action={
                        updateSupportRequest
                      }
                    >
                      <input
                        type="hidden"
                        name="requestId"
                        value={
                          request.id
                        }
                      />

                      <input
                        type="hidden"
                        name="status"
                        value="resolved"
                      />

                      <input
                        type="hidden"
                        name="adminNote"
                        value={
                          request.admin_note ||
                          ""
                        }
                      />

                      <button
                        type="submit"
                      >
                        Resolve without
                        applying change
                      </button>
                    </form>

                  </div>
                </article>
              );
            }
          )}


          {!sessionChangeRequests.length && (
            <div className="admin-empty compact">
              No open session change
              requests.
            </div>
          )}

        </div>
      </section>


      {/* ================================================================
          STUDENT SESSION REQUEST QUEUE
         ================================================================ */}

      <section
        className="admin-panel admin-detail-card"
        id="session-requests"
      >
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Student portal
            </span>

            <h2>
              Session requests
            </h2>
          </div>

          <span>
            {
              sessionRequests.length
            }{" "}
            open
          </span>
        </div>


        <div className="admin-support-list">

          {sessionRequests.map(
            (request) => {

              const engagement =
                request.engagement_id
                  ? engagementById.get(
                      request.engagement_id
                    )
                  : undefined;

              const details =
                parseSessionRequest(
                  request.message
                );

              const studentName =
                engagement
                  ?.students
                  ?.name ||
                "Student";

              const subject =
                engagement
                  ?.subject ||
                "Tutoring";

              const requestedWhen = [
                details.preferredDate,
                details.preferredTime,
              ]
                .filter(Boolean)
                .join(" · ");

              const ukEquivalent =
                details.preferredUtc
                  ? formatDateTimeInZone(
                      details.preferredUtc,
                      "Europe/London"
                    )
                  : null;

              const defaultUkDateTime =
                details.preferredUtc
                  ? toDateTimeLocalInZone(
                      details.preferredUtc,
                      "Europe/London"
                    )
                  : "";

              const lessonNotes = [
                details.preferredDate ||
                details.preferredTime
                  ? `Student requested: ${
                      requestedWhen ||
                      "Not specified"
                    }`
                  : null,

                details.timezone
                  ? `Student timezone: ${details.timezone}`
                  : null,

                details.urgency
                  ? `Urgency: ${details.urgency}`
                  : null,

                details.notes &&
                details.notes !==
                  "None"
                  ? `Student note: ${details.notes}`
                  : null,
              ]
                .filter(Boolean)
                .join("\n");

              return (
                <article
                  key={request.id}
                >
                  <div className="admin-support-copy">

                    <div>
                      <span>
                        {requestStatusLabel(
                          request.status
                        )}
                      </span>

                      <strong>
                        {studentName}
                      </strong>

                      <small>
                        <ViewerLocalDateTime value={
                          request.created_at
                        } />
                      </small>
                    </div>


                    <p>
                      <strong>
                        {subject}
                      </strong>
                    </p>


                    <dl className="admin-details-list">

                      <div>
                        <dt>
                          Preferred
                        </dt>

                        <dd>
                          {requestedWhen ||
                            "Not specified"}
                        </dd>
                      </div>


                      <div>
                        <dt>
                          Timezone
                        </dt>

                        <dd>
                          {details.timezone ||
                            "Not provided"}
                        </dd>
                      </div>


                      <div>
                        <dt>
                          UK equivalent
                        </dt>

                        <dd>
                          {ukEquivalent ||
                            "Not available"}
                        </dd>
                      </div>


                      <div>
                        <dt>
                          Duration
                        </dt>

                        <dd>
                          {details.durationMinutes
                            ? `${details.durationMinutes} minutes`
                            : `${engagement?.session_duration_minutes || 60} minutes`}
                        </dd>
                      </div>


                      <div>
                        <dt>
                          Urgency
                        </dt>

                        <dd>
                          {details.urgency ||
                            "Flexible"}
                        </dd>
                      </div>

                    </dl>


                    <p
                      style={{
                        whiteSpace:
                          "pre-line",
                      }}
                    >
                      <strong>
                        Topic / goal
                      </strong>
                      <br />
                      {details.topic ||
                        "Student did not provide a topic."}
                    </p>


                    {details.notes &&
                      details.notes !==
                        "None" && (
                        <p
                          style={{
                            whiteSpace:
                              "pre-line",
                          }}
                        >
                          <strong>
                            Additional
                            notes
                          </strong>
                          <br />
                          {
                            details.notes
                          }
                        </p>
                      )}


                    <Link
                      href={`/admin/students/${request.student_id}`}
                    >
                      Open student record →
                    </Link>

                  </div>


                  <div className="admin-support-action">

                    {engagement ? (

                      <form
                        action={
                          createTutoringSessionFromAdmin
                        }
                        className="admin-compact-form"
                      >
                        <input
                          type="hidden"
                          name="supportRequestId"
                          value={
                            request.id
                          }
                        />

                        <input
                          type="hidden"
                          name="engagementId"
                          value={
                            engagement.id
                          }
                        />

                        <input
                          type="hidden"
                          name="status"
                          value="planned"
                        />


                        <label>
                          <span>
                            Confirmed date &
                            time (UK)
                          </span>

                          <input
                            name="scheduledFor"
                            type="datetime-local"
                            required
                            defaultValue={
                              defaultUkDateTime
                            }
                          />
                        </label>


                        <label>
                          <span>
                            Duration
                          </span>

                          <input
                            name="durationMinutes"
                            type="number"
                            min="15"
                            max="480"
                            defaultValue={
                              details.durationMinutes ||
                              engagement.session_duration_minutes ||
                              60
                            }
                          />
                        </label>


                        <label>
                          <span>
                            Topic / lesson
                            title
                          </span>

                          <input
                            name="topic"
                            required
                            defaultValue={
                              details.topic ||
                              subject
                            }
                          />
                        </label>


                        <label>
                          <span>
                            Tutor override
                          </span>

                          <select
                            name="tutorId"
                            defaultValue=""
                          >
                            <option value="">
                              Use engagement
                              tutor
                            </option>

                            {tutors.map(
                              (tutor) => (
                                <option
                                  key={
                                    tutor.id
                                  }
                                  value={
                                    tutor.id
                                  }
                                >
                                  {
                                    tutor.name
                                  }
                                </option>
                              )
                            )}
                          </select>
                        </label>



                        <label className="admin-email-toggle admin-email-toggle-block">
                          <input
                            name="createZoomMeeting"
                            type="checkbox"
                            defaultChecked={
                              zoomReady
                            }
                            disabled={
                              !zoomReady
                            }
                          />

                          {zoomReady
                            ? "Create Zoom meeting automatically using the shared MAT Pro account"
                            : "Zoom automation is not configured yet"}
                        </label>

          <label className="admin-email-toggle admin-email-toggle-block">
            <input
              name="recordZoomMeeting"
              type="checkbox"
              disabled
            />
            <span>
              Record this lesson to Zoom cloud
            </span>
            <small>
              Automatic recording is paused while the permission and release workflow is being prepared.
            </small>
          </label>


                        <label>
                          <span>
                            Meeting link
                          </span>

                          <input
                            name="meetingUrl"
                            type="url"
                            placeholder="Manual fallback link if Zoom automation is off"
                          />
                        </label>


                        <label>
                          <span>
                            Preparation /
                            internal note
                          </span>

                          <textarea
                            name="lessonNotes"
                            defaultValue={
                              lessonNotes
                            }
                          />
                        </label>


                        <label className="admin-email-toggle admin-email-toggle-block">
                          <input
                            name="notifyStudent"
                            type="checkbox"
                            defaultChecked
                          />

                          Email the student
                          when this session is
                          scheduled
                        </label>


                        <button
                          className="admin-primary-button"
                          type="submit"
                        >
                          Schedule session
                        </button>

                      </form>

                    ) : (

                      <div className="admin-empty compact">
                        This request is not
                        linked to an active
                        engagement. Open the
                        student record before
                        scheduling.
                      </div>

                    )}


                    {request.status !==
                      "in_progress" && (
                      <form
                        action={
                          updateSupportRequest
                        }
                      >
                        <input
                          type="hidden"
                          name="requestId"
                          value={
                            request.id
                          }
                        />

                        <input
                          type="hidden"
                          name="status"
                          value="in_progress"
                        />

                        <input
                          type="hidden"
                          name="adminNote"
                          value={
                            request.admin_note ||
                            ""
                          }
                        />

                        <button
                          type="submit"
                        >
                          Mark in progress
                        </button>
                      </form>
                    )}


                    <form
                      action={
                        updateSupportRequest
                      }
                    >
                      <input
                        type="hidden"
                        name="requestId"
                        value={
                          request.id
                        }
                      />

                      <input
                        type="hidden"
                        name="status"
                        value="resolved"
                      />

                      <input
                        type="hidden"
                        name="adminNote"
                        value={
                          request.admin_note ||
                          ""
                        }
                      />

                      <button
                        type="submit"
                      >
                        Resolve without
                        scheduling
                      </button>
                    </form>

                  </div>
                </article>
              );
            }
          )}


          {!sessionRequests.length && (
            <div className="admin-empty compact">
              No open student session
              requests.
            </div>
          )}

        </div>
      </section>


      </>}
      {view === "history" && <>
      <section className="admin-panel">

        <div className="admin-card-head admin-session-table-head">

          <div>
            <h2>
              Session records
            </h2>

            <span>
              {historyRows.length} of {sessions.length} loaded sessions
            </span>
          </div>

        </div>


        <form className="mat-admin-session-filter" action="/admin/sessions" method="get">
          <input type="hidden" name="view" value="history" />
          <label>Search records<input name="q" defaultValue={search} placeholder="Student, tutor or lesson" /></label>
          <label>Status<select name="status" defaultValue={status}><option value="all">All statuses</option>{sessionStatuses.map((value) => <option key={value} value={value}>{sessionStatusLabels[value]}</option>)}</select></label>
          <button className="admin-primary-button" type="submit">Filter</button>
          <Link className="admin-row-link" href="/admin/sessions?view=history">Clear</Link>
        </form>
        <div className="admin-table-wrap">

          <table className="admin-table">

            <thead>
              <tr>
                <th>
                  Student
                </th>

                <th>
                  Session
                </th>

                <th>
                  When
                </th>

                <th>
                  Tutor
                </th>

                <th>
                  Status
                </th>

                <th />
              </tr>
            </thead>


            <tbody>

              {historyRows.map(
                (item) => (

                  <tr
                    key={
                      item.id
                    }
                  >

                    <td>
                      <strong>
                        {item
                          .tutoring_engagements
                          ?.students
                          ?.name ||
                          "Student"}
                      </strong>

                      <span>
                        {item
                          .tutoring_engagements
                          ?.subject ||
                          ""}
                      </span>
                    </td>


                    <td>
                      <strong>
                        {
                          item.topic
                        }
                      </strong>

                      <span>
                        {
                          item.duration_minutes
                        }{" "}
                        minutes
                      </span>

                      {item.understanding_rating && (
                        <small>
                          Understanding{" "}
                          {
                            item.understanding_rating
                          }
                          /5
                        </small>
                      )}
                    </td>


                    <td>
                      <span>
                        <ViewerLocalDateTime value={
                          item.scheduled_for
                        } />
                      </span>
                    </td>


                    <td>
                      <span>
                        {item.session_tutor
                          ?.name ||
                          item
                            .tutoring_engagements
                            ?.tutors
                            ?.name ||
                          "Not assigned"}
                      </span>
                    </td>


                    <td>
                      <span
                        className={`admin-status session-${item.status}`}
                      >
                        {
                          sessionStatusLabels[
                            item
                              .status
                          ]
                        }
                      </span>
                    </td>


                    <td>
                      <Link
                        className="admin-row-link"
                        href={`/admin/sessions/${item.id}`}
                      >
                        Manage →
                      </Link>
                    </td>

                  </tr>

                )
              )}


              {!historyRows.length && (
                <tr>
                  <td
                    colSpan={
                      6
                    }
                  >
                    <div className="admin-empty">
                      No sessions match these filters.
                    </div>
                  </td>
                </tr>
              )}

            </tbody>

          </table>

        </div>

      </section>

        <details className="admin-panel mat-admin-session-create"><summary><strong>Teaching hours</strong><span>{hours(completedMinutes)} hours across loaded completed sessions</span></summary>
      <div className="admin-session-dashboard-grid">

        <section className="admin-panel admin-detail-card">

          <div className="admin-card-head">
            <h2>
              Tutor hours
            </h2>

            <span>
              Completed sessions
            </span>
          </div>


          <div className="admin-hours-list">

            {topTutors.map(
              ([
                name,
                minutes,
              ]) => (
                <div
                  key={name}
                >
                  <span>
                    {name}
                  </span>

                  <strong>
                    {hours(
                      minutes
                    )}{" "}
                    h
                  </strong>
                </div>
              )
            )}


            {!topTutors.length && (
              <div className="admin-empty compact">
                No completed teaching
                hours yet.
              </div>
            )}

          </div>
        </section>


        <section className="admin-panel admin-detail-card">

          <div className="admin-card-head">
            <h2>
              Student hours
            </h2>

            <span>
              Completed sessions
            </span>
          </div>


          <div className="admin-hours-list">

            {topStudents.map(
              ([
                name,
                minutes,
              ]) => (
                <div
                  key={name}
                >
                  <span>
                    {name}
                  </span>

                  <strong>
                    {hours(
                      minutes
                    )}{" "}
                    h
                  </strong>
                </div>
              )
            )}


            {!topStudents.length && (
              <div className="admin-empty compact">
                No completed student
                hours yet.
              </div>
            )}

          </div>
        </section>

      </div>


        </details>
      </>}
      {view === "payments" && <>
        <p className="admin-help">These figures cover the loaded completed sessions only. Use the finance ledger for dedicated financial review. Recording a payment does not initiate a charge or transfer.</p>
      <section className="admin-metrics admin-metrics-4">
        <div>
          <span>
            Unpaid sessions
          </span>

          <strong>
            {unpaidPayments.length}
          </strong>
        </div>

        <div>
          <span>
            Outstanding value
          </span>

          <strong>
            {outstandingValue}
          </strong>
        </div>

        <div>
          <span>
            Untracked payments
          </span>

          <strong>
            {untrackedPayments.length}
          </strong>
        </div>

        <div>
          <span>
            Paid / waived
          </span>

          <strong>
            {paidPayments.length} /{" "}
            {waivedPayments.length}
          </strong>
        </div>
      </section>


      {paymentReview.length > 0 && (
        <section
          className="admin-panel admin-detail-card"
          id="payments-due"
        >
          <div className="admin-card-head">
            <div>
              <span className="admin-eyebrow">
                Finance
              </span>

              <h2>
                Payments to review
              </h2>
            </div>

            <span>
              {paymentReview.length} session
              {paymentReview.length === 1
                ? ""
                : "s"}
            </span>
          </div>

          <p className="admin-help">
            Unpaid sessions are confirmed amounts still due.
            Untracked sessions are older or unclassified records
            that need review. Only explicitly unpaid sessions are
            included in the outstanding-value total.
          </p>

          <div className="admin-session-queue">
            {paymentReview.map(
              (item) => {
                const amount =
                  sessionPaymentValue(
                    item
                  );

                const statusLabel =
                  item.payment_status ===
                  "unpaid"
                    ? "Unpaid"
                    : "Untracked";

                return (
                  <Link
                    key={item.id}
                    href={`/admin/sessions/${item.id}#payment`}
                  >
                    <div>
                      <strong>
                        {item
                          .tutoring_engagements
                          ?.students?.name ||
                          "Student"}
                      </strong>

                      <span>
                        {item
                          .tutoring_engagements
                          ?.subject ||
                          "Tutoring"}
                      </span>
                    </div>

                    <div>
                      <strong>
                        {item.topic}
                      </strong>

                      <span>
                        Completed{" "}
                        <ViewerLocalDateTime
                          value={
                            item.completed_at ||
                            item.scheduled_for
                          }
                        />
                      </span>
                    </div>

                    <b>
                      {formatPaymentAmount(
                        amount,
                        item.currency
                      )}{" "}
                      · {statusLabel} →
                    </b>
                  </Link>
                );
              }
            )}
          </div>
        </section>
      )}


      {tutorPayoutReview.length > 0 && (
        <section
          className="admin-panel admin-detail-card"
          id="tutor-payouts-due"
        >
          <div className="admin-card-head">
            <div>
              <span className="admin-eyebrow">
                Finance
              </span>

              <h2>
                Tutor payouts due
              </h2>
            </div>

            <span>
              {tutorPayoutReview.length} session
              {tutorPayoutReview.length === 1
                ? ""
                : "s"}
            </span>
          </div>

          <p className="admin-help">
            Unpaid tutor payouts are confirmed
            amounts still owed for completed
            teaching. Untracked payouts are
            older or unclassified records that
            should be reviewed.
          </p>

          <div className="admin-session-queue">
            {tutorPayoutReview.map(
              (item) => {
                const amount =
                  tutorPayoutValue(item);

                const statusLabel =
                  item.tutor_payout_status ===
                  "unpaid"
                    ? "Unpaid"
                    : "Untracked";

                const tutorName =
                  item.session_tutor
                    ?.name ||
                  item
                    .tutoring_engagements
                    ?.tutors?.name ||
                  "Tutor not assigned";

                return (
                  <Link
                    key={item.id}
                    href={`/admin/sessions/${item.id}#tutor-payout`}
                  >
                    <div>
                      <strong>
                        {tutorName}
                      </strong>

                      <span>
                        {item
                          .tutoring_engagements
                          ?.students?.name ||
                          "Student"}{" "}
                        ·{" "}
                        {item
                          .tutoring_engagements
                          ?.subject ||
                          "Tutoring"}
                      </span>
                    </div>

                    <div>
                      <strong>
                        {item.topic}
                      </strong>

                      <span>
                        Completed{" "}
                        <ViewerLocalDateTime
                          value={
                            item.completed_at ||
                            item.scheduled_for
                          }
                        />
                      </span>
                    </div>

                    <b>
                      {formatPaymentAmount(
                        amount,
                        item.currency
                      )}{" "}
                      · {statusLabel} →
                    </b>
                  </Link>
                );
              }
            )}
          </div>
        </section>
      )}


        {!paymentReview.length && !tutorPayoutReview.length && <div className="admin-empty">No loaded payments or payouts require review.</div>}
      </>}
    </div>
  );
}
