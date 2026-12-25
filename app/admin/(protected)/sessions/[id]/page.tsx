import MatAdjustmentPreview from "@/components/MatAdjustmentPreview";
import { adjustmentBaseline } from "@/lib/financial-adjustment";
import { payoutVersion } from "@/lib/manual-payout";
import { receiptVersion, ukReceiptDate } from "@/lib/manual-receipt";
import { sessionRows, sessionCount, safeMeetingHref, recordedRelease } from "@/lib/admin-session-overview";
import Link from "next/link";
import { reconcileStudentReceipt, receiptIsLocked, reconcileTutorPayout, payoutIsLocked } from "@/lib/session-finance";
import { saveRecordingRelease } from "@/app/admin/recording-release-actions";
import ViewerLocalDateTime from "@/components/ViewerLocalDateTime";
import { notFound, redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import PostSessionHomeworkFields from "@/components/PostSessionHomeworkFields";
import { createAdminClient } from "@/lib/supabase/admin";
import { sessionStatusLabels, sessionStatuses, type SessionStatus } from "@/lib/delivery-data";
import {
  attachZoomMeetingToSession,
  cancelTutoringSession,
  completeTutoringSession,
  markTutoringSessionNoShow,
  sendTutoringSessionReminder,
  updateTutoringSession,
  updateTutoringSessionPayment,
  updateTutorSessionPayout,
} from "@/app/admin/session-management-actions";

import { getAdminTimeZone } from "@/lib/admin-time-zone";
import {
  formatDateTimeInTimeZone,
  formatDateTimeLocalInput,
  friendlyTimeZoneLabel,
} from "@/lib/time-zone";
export const dynamic = "force-dynamic";
type Params = Promise<{ id: string }>;

type PaymentStatus =
  | "untracked"
  | "unpaid"
  | "paid"
  | "waived";

const paymentStatusLabels: Record<PaymentStatus, string> = {
  untracked: "Untracked",
  unpaid: "Unpaid",
  paid: "Receipt recorded",
  waived: "Waived",
};

type TutorPayoutStatus =
  | "untracked"
  | "unpaid"
  | "paid"
  | "not_applicable";

const tutorPayoutStatusLabels: Record<
  TutorPayoutStatus,
  string
> = {
  untracked: "Untracked",
  unpaid: "Unpaid",
  paid: "Paid",
  not_applicable: "Not applicable",
};

type SessionDetail = {
  id: string;
  created_at: string;
  scheduled_for: string | null;
  completed_at: string | null;
  duration_minutes: number;
  status: SessionStatus;
  topic: string;
  lesson_notes: string | null;
  understanding_rating: number | null;
  next_topic: string | null;
  homework_summary: string | null;
  meeting_url: string | null;
  zoom_meeting_id: string | null;
  zoom_meeting_uuid: string | null;
  zoom_host_user_id: string | null;
  zoom_synced_at: string | null;
  zoom_started_at: string | null;
  zoom_ended_at: string | null;
  zoom_last_event_at: string | null;
  tutor_id: string | null;
  session_tutor: { name: string } | null;
  student_rate: number | null;
  tutor_rate: number | null;
  currency: string;
  payment_status: PaymentStatus;
  paid_at: string | null;
  payment_method: string | null;
  payment_reference: string | null;
  payment_note: string | null;
  amount_paid: number | null;
  tutor_payout_status: TutorPayoutStatus;
  tutor_payout_amount: number | null;
  tutor_paid_at: string | null;
  tutor_payment_method: string | null;
  tutor_payment_reference: string | null;
  tutor_payment_note: string | null;
  engagement_id: string;
  tutoring_engagements: {
    student_id: string;
    subject: string;
    title: string;
    students: { name: string; email: string } | null;
    tutors: { name: string } | null;
  } | null;
};

function formatDateTime(value: string | null) {
  if (!value) return "Not scheduled";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", timeStyle: "short", timeZone: "Europe/London" }).format(new Date(value));
}

function toDateTimeLocalUk(value: string | null) {
  if (!value) return "";
  const parts = new Intl.DateTimeFormat("en-GB", {
    timeZone: "Europe/London",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
    hourCycle: "h23",
  }).formatToParts(new Date(value));
  const map = Object.fromEntries(parts.filter((part) => part.type !== "literal").map((part) => [part.type, part.value]));
  return `${map.year}-${map.month}-${map.day}T${map.hour}:${map.minute}`;
}

function money(value: number | null, currency: string | null) {
  if (value === null) return "—";
  if (!currency || !/^[A-Z]{3}$/.test(currency)) {
    return `${Number(value).toFixed(2)} (currency missing or invalid)`;
  }
  return `${currency} ${Number(value).toFixed(2)}`;
}

export default async function SessionDetailPage({ params }: { params: Params }) {
  if (!(await getAdminSession())) redirect("/admin/login");
  const adminTimeZone =
    await getAdminTimeZone();

  const formatDateTime = (
    value: string | null,
  ) =>
    formatDateTimeInTimeZone(
      value,
      adminTimeZone,
    );

  const toDateTimeLocalUk = (
    value: string | null,
  ) =>
    formatDateTimeLocalInput(
      value,
      adminTimeZone,
    );

  const { id } = await params;
  const supabase = createAdminClient();
  const [{ data, error }, tutorResult] = await Promise.all([
    supabase
      .from("tutoring_sessions")
      .select("id,created_at,scheduled_for,completed_at,duration_minutes,status,topic,lesson_notes,understanding_rating,next_topic,homework_summary,meeting_url,zoom_meeting_id,zoom_meeting_uuid,zoom_host_user_id,zoom_synced_at,zoom_started_at,zoom_ended_at,zoom_last_event_at,tutor_id,session_tutor:tutors(name),student_rate,tutor_rate,currency,payment_status,paid_at,payment_method,payment_reference,payment_note,amount_paid,tutor_payout_status,tutor_payout_amount,tutor_paid_at,tutor_payment_method,tutor_payment_reference,tutor_payment_note,engagement_id,tutoring_engagements(student_id,subject,title,students(name,email),tutors(name))")
      .eq("id", id)
      .single(),
    supabase.from("tutors").select("id,name,status", {count:"exact"}).order("name").order("id"),
  ]);
  if (error || !data || data.id !== id) notFound();

  const session = data as unknown as SessionDetail;
  const recordingResult = await supabase.from("session_recordings")
    .select("id,session_id,file_type,file_extension,file_size_bytes,status,student_visible,tutor_visible,release_student_id,release_tutor_id,release_reviewed_at", {count:"exact"})
    .eq("session_id", session.id).order("created_at", { ascending: true }).order("id").limit(100);
  type RecordingRow = {id:string;session_id:string;file_type:string|null;file_extension:string|null;file_size_bytes:number|null;status:string|null;student_visible:boolean|null;tutor_visible:boolean|null;release_student_id:string|null;release_tutor_id:string|null;release_reviewed_at:string|null};
  let recordings: RecordingRow[] = [];
  let recordingTotal: number | null = null;
  try {
    const rows = sessionRows(recordingResult, 100) as unknown as RecordingRow[];
    if (rows.some(row=>row.session_id !== session.id)) throw new Error("Recording session mismatch.");
    recordingTotal = sessionCount(recordingResult);
    recordings = rows;
  } catch { /* Unavailable, not an empty collection. */ }
  const tutors = sessionRows(tutorResult) as Array<{id:string;name:string;status:string}>;
  const meetingHref = safeMeetingHref(session.meeting_url);
  const student = session.tutoring_engagements?.students;
  const studentId = session.tutoring_engagements?.student_id;
  const canRemind = session.status === "planned" && Boolean(session.scheduled_for);
  const canCancel = session.status === "planned";
  const canCloseOut = session.status === "planned";
  const reviewDue = canCloseOut && Boolean(session.zoom_ended_at || (session.scheduled_for && Date.parse(session.scheduled_for) + session.duration_minutes * 60000 <= Date.now()));
  const canAttachZoom =
    session.status === "planned" &&
    Boolean(session.scheduled_for) &&
    !session.zoom_meeting_id;
  const needsSessionTimeForZoom =
    session.status === "planned" &&
    !session.scheduled_for &&
    !session.zoom_meeting_id;

  const receipt = reconcileStudentReceipt(session);
  const recordedSessionValue = receipt.expected;
  const lockedReceipt = receiptIsLocked(session);

  const payout = reconcileTutorPayout(session);
  const expectedTutorPayout = payout.expected;
  const lockedPayout = payoutIsLocked(session);

  return (
    <div className="admin-page mat-admin-sessions mat-admin-session-detail">
      <div className="admin-breadcrumb"><Link href="/admin/sessions">← Sessions</Link><span>{session.topic}</span></div>
      <header className="admin-page-head admin-session-detail-head">
        <div><span className="admin-eyebrow">{session.tutoring_engagements?.subject || "Tutoring session"}</span><h1>{session.topic}</h1><p>{student?.name || "Student"} · {formatDateTime(session.scheduled_for)} · {session.duration_minutes} min</p></div>
        <span className={`admin-status session-${session.status}`}>{sessionStatusLabels[session.status]}</span>
      </header>

      <div className="admin-detail-grid">
        <div className="admin-detail-main">
          {session.zoom_ended_at && session.status === "planned" && (
            <section className="admin-panel admin-action-card">
              <h2>Zoom meeting ended</h2>
              <p className="admin-help">
                Zoom reported this meeting ended at <ViewerLocalDateTime value={session.zoom_ended_at} />.
                Review the lesson outcome below and complete the tutoring record, or mark a no-show if appropriate.
              </p>
            </section>
          )}


          {canCloseOut && (
            <details className="admin-panel admin-detail-card mat-admin-session-create" open={reviewDue}>
              <summary><strong>Complete session</strong><span>After teaching</span></summary>


              <p className="admin-help">
                Close out the lesson once teaching has finished.
                The notes, understanding rating, next topic and
                practice summary will feed the student&apos;s
                learning record and progress history.
              </p>


              <form
                action={completeTutoringSession}
                className="admin-compact-form admin-session-edit-form"
              >
                <input
                  type="hidden"
                  name="sessionId"
                  value={session.id}
                />


                <div className="admin-form-grid-2">
                  <label>
                    <span>
                      Actual duration
                    </span>

                    <input
                      name="durationMinutes"
                      type="number"
                      min="15"
                      max="480"
                      defaultValue={session.duration_minutes}
                    />
                  </label>


                  <label>
                    <span>
                      Understanding (1–5)
                    </span>

                    <input
                      name="understandingRating"
                      type="number"
                      min="1"
                      max="5"
                      defaultValue={
                        session.understanding_rating ?? ""
                      }
                      placeholder="4"
                    />
                  </label>
                </div>


                <label>
                  <span>
                    Lesson notes
                  </span>

                  <textarea
                    name="lessonNotes"
                    defaultValue={session.lesson_notes || ""}
                    placeholder="What was covered, what the student understood well, misconceptions addressed, examples used..."
                  />
                </label>


                <label>
                  <span>
                    Next topic / next lesson focus
                  </span>

                  <input
                    name="nextTopic"
                    defaultValue={session.next_topic || ""}
                    placeholder="For example: hypothesis testing for regression coefficients"
                  />
                </label>


                <label>
                  <span>
                    Homework / practice summary
                  </span>

                  <textarea
                    name="homeworkSummary"
                    defaultValue={session.homework_summary || ""}
                    placeholder="Exercises, reading, revision or coding practice to complete before the next lesson."
                  />
                </label>


                <PostSessionHomeworkFields
                  defaultTitle={`${session.topic} — practice`}
                  defaultDescription={session.homework_summary}
                />


                <label className="admin-email-toggle admin-email-toggle-block">
                  <input
                    name="notifyStudent"
                    type="checkbox"
                  />

                  Email the student the completed-session follow-up
                </label>


                <button
                  className="admin-primary-button"
                  type="submit"
                >
                  Complete session & publish follow-up
                </button>
              </form>


              <details className="admin-disclosure">
                <summary>
                  Student did not attend?
                </summary>

                <form
                  action={markTutoringSessionNoShow}
                  className="admin-compact-form"
                >
                  <input
                    type="hidden"
                    name="sessionId"
                    value={session.id}
                  />

                  <label>
                    <span>
                      No-show note
                    </span>

                    <textarea
                      name="noShowNote"
                      placeholder="Optional: how long the tutor waited, whether the student contacted you, or any follow-up needed."
                    />
                  </label>

                  <button
                    className="admin-danger-button"
                    type="submit"
                  >
                    Mark student no-show
                  </button>
                </form>
              </details>
            </details>
          )}


          <details className="admin-panel admin-detail-card mat-admin-session-create" open={!reviewDue}>
            <summary><strong>{canCloseOut ? "Edit booking & preparation" : "Edit session record"}</strong><span>{friendlyTimeZoneLabel(adminTimeZone)}</span></summary>
            <form action={updateTutoringSession} className="admin-compact-form admin-session-edit-form">
              <input type="hidden" name="sessionId" value={session.id} />
              <div className="admin-form-grid-3"><label><span>Date & time</span><input name="scheduledFor" type="datetime-local" defaultValue={toDateTimeLocalUk(session.scheduled_for)} /></label><label><span>Status</span><select name="status" defaultValue={session.status}>{sessionStatuses.map((status) => <option key={status} value={status}>{sessionStatusLabels[status]}</option>)}</select></label><label><span>Duration</span><input name="durationMinutes" type="number" min="15" max="480" defaultValue={session.duration_minutes} /></label></div>
              <label><span>Topic / lesson title</span><input name="topic" required defaultValue={session.topic} /></label>
              <label><span>Tutor</span><select name="tutorId" defaultValue={session.tutor_id || ""}><option value="">Not assigned</option>{tutors.map((tutor) => <option key={tutor.id} value={tutor.id}>{tutor.name}{tutor.status !== "active" ? ` (${tutor.status})` : ""}</option>)}</select></label>
              <label>
                <span>
                  {session.zoom_meeting_id
                    ? "Zoom join link (managed automatically)"
                    : "Meeting link"}
                </span>

                <input
                  name="meetingUrl"
                  type="url"
                  defaultValue={session.meeting_url || ""}
                  readOnly={Boolean(session.zoom_meeting_id)}
                  placeholder={
                    session.zoom_meeting_id
                      ? "Managed by MAT Zoom integration"
                      : "https://…"
                  }
                />
              </label>
              <label><span>Lesson / preparation notes</span><textarea name="lessonNotes" defaultValue={session.lesson_notes || ""} placeholder="Concepts covered, preparation notes, misconceptions addressed…" /></label>
              <div className="admin-form-grid-2"><label><span>Understanding (1–5)</span><input name="understandingRating" type="number" min="1" max="5" defaultValue={session.understanding_rating ?? ""} /></label><label><span>Next topic</span><input name="nextTopic" defaultValue={session.next_topic || ""} /></label></div>
              <label><span>Homework / practice summary</span><textarea name="homeworkSummary" defaultValue={session.homework_summary || ""} /></label>
              <label className="admin-email-toggle admin-email-toggle-block"><input name="notifyStudent" type="checkbox" /> Email the student this updated session information</label>
              <button className="admin-primary-button" type="submit">Save session</button>
            </form>
          </details>


          <section className="admin-panel admin-detail-card" id="recordings">
            <div className="admin-card-head"><h2>Recordings</h2><span>{recordingTotal === null ? "Unavailable" : `${recordings.length} of ${recordingTotal} loaded`}</span></div>
            {recordingTotal === null ? <p className="admin-help" role="alert">Recording records could not be loaded. Check again later; this does not indicate that a recording is missing.</p> : recordings.length === 0 ? <p className="admin-help">No recording records received for this session.</p> : <div className="mat-admin-recording-list">
              {recordings.map((recording) => {
                const type = String(recording.file_type || "").toUpperCase();
                const label = type === "MP4" ? "Video" : type === "M4A" ? "Audio" : type === "VTT" || type === "TRANSCRIPT" ? "Transcript" : "Recording file";
                const release = recordedRelease(recording, studentId, session.tutor_id);
                return <div key={recording.id}><div><strong>{label}</strong><small>{recording.status || "Unknown status"} · {release.discrepancy ? "Release needs review" : release.student && release.tutor ? "Student and tutor releases recorded" : release.student ? "Student release recorded" : release.tutor ? "Tutor release recorded" : "Held or awaiting review"}</small><small>{recording.release_reviewed_at ? `Last decision: ${formatDateTime(recording.release_reviewed_at)}` : "No release review recorded"}</small></div><form action={saveRecordingRelease} className="admin-stack-form"><input type="hidden" name="sessionId" value={session.id}/><input type="hidden" name="recordingId" value={recording.id}/><label><input type="checkbox" name="permissionConfirmed"/> Permission for this recording and selected recipients documented</label><label><input type="checkbox" name="sharingReviewed"/> Zoom sharing and retention reviewed</label><label><input type="checkbox" name="releaseStudent" defaultChecked={release.student}/> Release to verified adult student</label><label><input type="checkbox" name="releaseTutor" defaultChecked={release.tutor}/> Release to actual lesson tutor</label><button className="admin-primary-button" type="submit" name="decision" value="release">Save release decision</button><button className="admin-secondary-button" type="submit" name="decision" value="hold">Hold recording</button></form></div>;
              })}
            </div>}
            <p className="admin-help">Review each displayed file (up to 100). {recordingTotal !== null && recordingTotal > recordings.length ? "Additional recording files exist and are not shown here. Review them before concluding the recording audit." : ""} Keep evidence separately; do not release recordings without documented permission. Child recordings remain blocked. Holding a file in MAT does not revoke previously shared Zoom links.</p>
          </section>

          <details className="admin-panel admin-detail-card mat-admin-session-create">
            <summary><strong>Delivery details</strong><span>{session.status === "completed" ? "Delivered" : "Session record"}</span></summary>
            <dl className="admin-details-list">
              <div><dt>Student</dt><dd>{student?.name || "—"}</dd></div>
              <div><dt>Email</dt><dd>{student?.email || "—"}</dd></div>
              <div><dt>Tutor</dt><dd>{session.session_tutor?.name || session.tutoring_engagements?.tutors?.name || "Not assigned"}</dd></div>
              <div><dt>Scheduled</dt><dd>{formatDateTime(session.scheduled_for)}</dd></div>
              <div><dt>Completed</dt><dd>{session.completed_at ? formatDateTime(session.completed_at) : "—"}</dd></div>
              <div><dt>Duration</dt><dd>{session.duration_minutes} minutes</dd></div>
              <div><dt>Meeting link</dt><dd>{meetingHref ? <a href={meetingHref} target="_blank" rel="noreferrer">Open link ↗</a> : session.meeting_url ? "Invalid or non-HTTPS link — review" : "—"}</dd></div>
              {session.zoom_meeting_id && (
                <>
                  <div>
                    <dt>Video platform</dt>
                    <dd>Zoom · shared MAT Pro host</dd>
                  </div>

                  <div>
                    <dt>Zoom meeting ID</dt>
                    <dd>{session.zoom_meeting_id}</dd>
                  </div>

                  <div>
                    <dt>Zoom last synced</dt>
                    <dd>
                      {session.zoom_synced_at
                        ? formatDateTime(session.zoom_synced_at)
                        : "—"}
                    </dd>
                  </div>

                  <div>
                    <dt>Zoom started</dt>
                    <dd>
                      {session.zoom_started_at
                        ? formatDateTime(session.zoom_started_at)
                        : "—"}
                    </dd>
                  </div>

                  <div>
                    <dt>Zoom ended</dt>
                    <dd>
                      {session.zoom_ended_at
                        ? formatDateTime(session.zoom_ended_at)
                        : "—"}
                    </dd>
                  </div>
                </>
              )}
              <div><dt>Student rate</dt><dd>{money(session.student_rate, session.currency)}</dd></div>
              <div><dt>Tutor rate</dt><dd>{money(session.tutor_rate, session.currency)}</dd></div>
            </dl>
          </details>
        </div>

        <aside className="admin-detail-side">
          <section className="admin-panel admin-action-card">
            <h2>Student record</h2>
            <p className="admin-help">{student?.name || "Student"}<br />{session.tutoring_engagements?.title || "Tutoring engagement"}</p>
            {studentId && <Link className="admin-contact-button" href={`/admin/students/${studentId}`}>Open student →</Link>}
          </section>

          {session.status === "completed" && (
            <section
              className="admin-panel admin-action-card"
              id="payment"
            >
              <div className="admin-card-head">
                <div>
                  <span className="admin-eyebrow">Finance</span>
                  <h2>Student payment</h2>
                </div>

                <span>
                  {paymentStatusLabels[session.payment_status]}
                </span>
              </div>

              <p className="admin-help">
                Expected session value:{" "}
                <strong>
                  {money(recordedSessionValue, session.currency)}
                </strong>
                . Record the actual amount received below. Payment
                tracking is internal and does not charge the student
                automatically.
              </p>

              <dl>
                <div><dt>Recorded receipt</dt><dd>{money(receipt.received, session.currency)}</dd></div>
                <div><dt>Estimated remaining fee</dt><dd>{money(receipt.balance, session.currency)}</dd></div>
                {receipt.excess !== null && <div><dt>Receipt exceeds expected fee by</dt><dd>{money(receipt.excess, session.currency)}</dd></div>}
              </dl>
              {receipt.kind === "review" && <p className="admin-help">Fee or receipt details need review before settlement can be confirmed.</p>}
              {receipt.kind === "partial" && <p className="admin-help">Partial receipt recorded. The difference is an estimate, not an invoice.</p>}
              {lockedReceipt ? (
                <div>
                  <p className="admin-help">Recorded payment is protected from overwrite. Additional receipts, refunds and corrections require a separate reviewed adjustment workflow.</p>
                  <p className="admin-muted">Reference: {session.payment_reference || "Not recorded"} · Method: {session.payment_method || "Not recorded"} · Date: {session.paid_at ? formatDateTime(session.paid_at) : "Not recorded"}</p>
                  {session.payment_note && <p className="admin-muted">{session.payment_note}</p>}
                </div>
              ) : (
              <form
                action={updateTutoringSessionPayment}
                className="admin-compact-form"
              >
                <input
                  type="hidden"
                  name="sessionId"
                  value={session.id}
                />
                <input type="hidden" name="originalPaymentStatus" value={session.payment_status} />
                <input type="hidden" name="receiptVersion" value={receiptVersion(session)} />

                <label>
                  <span>Payment status</span>
                  <select
                    name="paymentStatus"
                    defaultValue={session.payment_status}
                  >
                    <option value="untracked">
                      Untracked
                    </option>
                    <option value="unpaid">
                      Unpaid
                    </option>
                    <option value="paid">
                      Receipt recorded
                    </option>
                    <option value="waived">
                      Waived
                    </option>
                  </select>
                </label>

                <div className="admin-form-grid-2">
                  <label>
                    <span>Payment method</span>
                    <select
                      name="paymentMethod"
                      defaultValue={session.payment_method || ""}
                    >
                      <option value="">
                        Choose method for a receipt
                      </option>
                      <option value="bank_transfer">
                        Bank transfer
                      </option>
                      <option value="card">
                        Card
                      </option>
                      <option value="cash">
                        Cash
                      </option>
                      <option value="paypal">
                        PayPal
                      </option>
                      <option value="other">
                        Other
                      </option>
                    </select>
                  </label>

                  <label>
                    <span>Paid on</span>
                    <input
                      type="date"
                      name="paidAt"
                      defaultValue={
                        session.paid_at
                          ? session.paid_at.slice(0, 10)
                          : ""
                      }
                    />
                  </label>
                </div>

                <label>
                  <span>
                    Actual amount received
                  </span>

                  <input
                    name="amountPaid"
                    type="number"
                    min="0.01"
                    max="99999999.99"
                    step="0.01"
                    inputMode="decimal"
                    defaultValue=""
                    placeholder="0.00"
                  />

                  <small>
                    Used when recording an actual receipt. Enter the amount
                    and date from your payment evidence, not the expected fee.
                    Only one receipt per session is supported at present.
                    For free sessions choose Waived.
                  </small>
                </label>

                <label>
                  <span>Payment reference</span>
                  <input
                    name="paymentReference"
                    defaultValue={session.payment_reference || ""}
                    maxLength={200}
                    placeholder="Unique transaction / cash receipt reference"
                  />
                </label>

                <label>
                  <span>Internal note</span>
                  <textarea
                    name="paymentNote"
                    defaultValue={session.payment_note || ""}
                    maxLength={1000}
                    placeholder="Required reason for waiver; otherwise optional"
                  />
                </label>

                <p className="admin-help">For a receipt, enter its actual amount, date, method and transaction-specific reference. For other statuses clear all receipt fields. Do not reuse a transfer reference or allocate one transfer across multiple lessons. Partial receipts stay locked until a separate adjustment workflow is available.</p>
                <label>
                  <span><input type="checkbox" name="confirmReceipt" value="yes" required /> I have checked the payment evidence or confirmed the selected non-payment status.</span>
                </label>
                <button
                  className="admin-primary-button"
                  type="submit"
                >
                  Save payment
                </button>
              </form>
              )}
            </section>
          )}


          {session.status === "completed" && (
            <section
              className="admin-panel admin-action-card"
              id="tutor-payout"
            >
              <div className="admin-card-head">
                <div>
                  <span className="admin-eyebrow">
                    Tutor finance
                  </span>

                  <h2>
                    Tutor payout
                  </h2>
                </div>

                <span>
                  {
                    tutorPayoutStatusLabels[
                      session.tutor_payout_status
                    ]
                  }
                </span>
              </div>

              <p className="admin-help">
                Tutor:{" "}
                <strong>
                  {session.session_tutor?.name || (session.tutor_id ? "Recorded tutor name unavailable" : "No session tutor recorded")}
                </strong>
                <br />
                Expected payout:{" "}
                <strong>
                  {money(
                    expectedTutorPayout,
                    session.currency
                  )}
                </strong>
                . Payout is independent of student receipt status.
              </p>

              <p className="admin-help">This records a verified transfer only; it does not send money. {payout.kind === "partial" ? `Estimated remaining payout: ${money(payout.balance, payout.currency)}.` : payout.kind === "excess" ? `Recorded payout exceeds expected value by ${money(payout.excess, payout.currency)}.` : payout.kind === "review" ? "Payout details need review." : ""}</p>
              {lockedPayout ? <div className="admin-help"><strong>Recorded payout: {money(payout.received, payout.currency)}</strong><p>Recorded on: {formatDateTime(session.tutor_paid_at)}</p><p>Reference: {session.tutor_payment_reference || "Not recorded"}</p><p>Method: {session.tutor_payment_method || "Not recorded"}</p><p>This record is locked against replacement in this form. Review any correction separately.</p></div> : !session.tutor_id ? <p className="admin-help">Record the actual session tutor before updating remuneration.</p> : (
              <form
                action={updateTutorSessionPayout}
                className="admin-compact-form"
              >
                <input
                  type="hidden"
                  name="sessionId"
                  value={session.id}
                />

                <input type="hidden" name="originalTutorPayoutStatus" value={session.tutor_payout_status}/>
                <input type="hidden" name="payoutVersion" value={payoutVersion(session)}/>
                <label>
                  <span>Payout status</span>

                  <select
                    name="tutorPayoutStatus"
                    defaultValue={
                      session.tutor_payout_status
                    }
                  >
                    <option value="untracked">
                      Untracked
                    </option>

                    <option value="unpaid">
                      Unpaid
                    </option>

                    <option value="paid">
                      Transfer recorded (full or partial)
                    </option>

                    <option value="not_applicable" disabled={expectedTutorPayout !== 0 || Number(session.tutor_rate) !== 0 || session.tutor_rate === null}>
                      No remuneration due (zero rate)
                    </option>
                  </select>
                </label>

                <label>
                  <span>
                    Actual payout amount
                  </span>

                  <input
                    name="tutorPayoutAmount"
                    type="number"
                    min="0.01"
                    max="99999999.99"
                    step="0.01"
                    inputMode="decimal"
                    defaultValue=""
                    placeholder="0.00"
                  />

                  <small>
                    Used when recording a verified transfer.
                    Enter the amount actually paid to
                    the tutor.
                  </small>
                </label>

                <div className="admin-form-grid-2">
                  <label>
                    <span>Payout method</span>

                    <select
                      name="tutorPaymentMethod"
                      defaultValue={
                        session.tutor_payment_method ||
                        ""
                      }
                    >
                      <option value="">
                        Not recorded
                      </option>

                      <option value="bank_transfer">
                        Bank transfer
                      </option>

                      <option value="paypal">
                        PayPal
                      </option>

                      <option value="cash">
                        Cash
                      </option>

                      <option value="other">
                        Other
                      </option>
                    </select>
                  </label>

                  <label>
                    <span>Paid on</span>

                    <input
                      type="date"
                      name="tutorPaidAt"
                      max={ukReceiptDate(new Date())}
                      defaultValue={
                        session.tutor_paid_at
                          ? session.tutor_paid_at.slice(
                              0,
                              10
                            )
                          : ""
                      }
                    />
                  </label>
                </div>

                <label>
                  <span>
                    Payout reference
                  </span>

                  <input
                    name="tutorPaymentReference"
                    defaultValue={
                      session.tutor_payment_reference ||
                      ""
                    }
                    maxLength={200}
                    placeholder="Required unique transfer or cash receipt reference"
                  />
                </label>

                <label>
                  <span>
                    Internal payout note
                  </span>

                  <textarea
                    name="tutorPaymentNote"
                    defaultValue={
                      session.tutor_payment_note ||
                      ""
                    }
                    maxLength={1000}
                    placeholder="Required explanation for zero remuneration; otherwise optional"
                  />
                </label>

                {session.tutor_paid_at && (
                  <p className="admin-muted">
                    Recorded payout date:{" "}
                    {formatDateTime(
                      session.tutor_paid_at
                    )}
                  </p>
                )}

                <p className="admin-help">Only one payout record per session is supported. Clear transfer fields when no transfer is recorded. Further instalments and corrections require separate reconciliation.</p>
                <label className="admin-help"><span><input type="checkbox" name="confirmPayout" value="yes" required /> I have checked the actual transfer evidence or confirmed the remuneration arrangement.</span></label>
                <button
                  className="admin-primary-button"
                  type="submit"
                >
                  Record payout status
                </button>
              </form>
              )}
            </section>
          )}


          {session.status === "completed" && <MatAdjustmentPreview key={JSON.stringify([session.id,session.currency,session.duration_minutes,session.student_rate,session.tutor_rate,session.payment_status,session.amount_paid,session.tutor_payout_status,session.tutor_payout_amount])}
            student={adjustmentBaseline({status:session.status,currency:session.currency,rate:session.student_rate,duration:session.duration_minutes,state:session.payment_status,amount:session.amount_paid,hasEvidence:Boolean(session.paid_at && session.payment_method && session.payment_reference) || (session.payment_status !== "paid" && Boolean(session.paid_at || session.payment_method || session.payment_reference)),side:"student"})}
            tutor={session.tutor_id ? adjustmentBaseline({status:session.status,currency:session.currency,rate:session.tutor_rate,duration:session.duration_minutes,state:session.tutor_payout_status,amount:session.tutor_payout_amount,hasEvidence:Boolean(session.tutor_paid_at && session.tutor_payment_method && session.tutor_payment_reference) || (session.tutor_payout_status !== "paid" && Boolean(session.tutor_paid_at || session.tutor_payment_method || session.tutor_payment_reference)),side:"tutor"}) : null}/>}

          {!session.zoom_meeting_id &&
            session.status === "planned" && (
              <section className="admin-panel admin-action-card">
                <h2>
                  Zoom meeting
                </h2>

                {canAttachZoom ? (
                  <>
                    <p className="admin-help">
                      Create a managed Zoom meeting for this
                      existing session using the shared MAT Pro
                      account. MAT will run the same overlap check
                      used by the scheduler and save the participant
                      join link to the student portal.
                    </p>

                    {session.meeting_url && (
                      <p className="admin-muted">
                        This session currently has a manual meeting
                        link. Creating Zoom will replace that link.
                      </p>
                    )}

                    <form
                      action={attachZoomMeetingToSession}
                      className="admin-compact-form"
                    >
                      <input
                        type="hidden"
                        name="sessionId"
                        value={session.id}
                      />

                      <label className="admin-email-toggle admin-email-toggle-block">
                        <input
                          name="notifyStudent"
                          type="checkbox"
                          defaultChecked
                        />

                        Email the student with the Zoom join link
                      </label>

                      <button
                        className="admin-primary-button"
                        type="submit"
                      >
                        Create Zoom meeting
                      </button>
                    </form>
                  </>
                ) : needsSessionTimeForZoom ? (
                  <p className="admin-help">
                    Set a session date and time first, save the
                    session, then return here to create its Zoom
                    meeting.
                  </p>
                ) : null}
              </section>
            )}


          <section className="admin-panel admin-action-card">
            <h2>Session reminder</h2>
            <p className="admin-help">Send a reminder email using the current session date, time, duration and tutor.</p>
            {canRemind ? <form action={sendTutoringSessionReminder}><input type="hidden" name="sessionId" value={session.id} /><button className="admin-primary-button" type="submit">Send reminder email</button></form> : <p className="admin-muted">Available for planned sessions with a scheduled date.</p>}
          </section>

          <details className="admin-panel admin-action-card admin-danger-card mat-admin-session-create">
            <summary><strong>Cancel session</strong></summary>
            {canCancel ? <form action={cancelTutoringSession} className="admin-compact-form"><input type="hidden" name="sessionId" value={session.id} /><label className="admin-email-toggle admin-email-toggle-block"><input name="notifyStudent" type="checkbox" defaultChecked /> Email the student about the cancellation</label><button className="admin-danger-button" type="submit">Cancel session</button></form> : <p className="admin-help">This session is already {sessionStatusLabels[session.status].toLowerCase()}.</p>}
          </details>
        </aside>
      </div>
    </div>
  );
}
