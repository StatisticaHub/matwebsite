import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import { operationCount, operationRows, operationDateTime } from "@/lib/admin-operations-overview";
import { createAdminClient } from "@/lib/supabase/admin";
import { runNotificationsNow, updateNotificationSettings } from "@/app/admin/notification-actions";

export const dynamic = "force-dynamic";

function dateTime(value: string) { return operationDateTime(value); }

const labels: Record<string, string> = {
  session_24h: "Session · 24h",
  session_same_day: "Session · starting soon",
  trial_24h_student: "Trial · student",
  trial_24h_tutor: "Trial · tutor",
  homework_overdue: "Homework overdue",
  tutor_missing_notes: "Tutor notes missing",
  admin_overdue_followups: "Overdue follow-ups",
  monthly_progress_due: "Monthly progress due",
};

export default async function NotificationsPage({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
  if (!await getAdminSession()) redirect("/admin/login");
  const params = await searchParams;
  const supabase = createAdminClient();
  const since = new Date(Date.now() - 7 * 86400000).toISOString();
  const [{ data: settings, error: settingsError }, logResult, sentResult, failedResult, lastResult] = await Promise.all([
    supabase.from("notification_settings").select("*").eq("id", 1).single(),
    supabase.from("notification_log").select("*", {count:"exact"}).order("created_at", {ascending:false}).order("id", {ascending:false}).limit(100),
    supabase.from("notification_log").select("id", {count:"exact",head:true}).eq("status","sent").gte("created_at",since),
    supabase.from("notification_log").select("id", {count:"exact",head:true}).eq("status","failed").gte("created_at",since),
    supabase.from("notification_log").select("id,created_at,notification_type", {count:"exact"}).eq("status","sent").order("created_at", {ascending:false}).order("id", {ascending:false}).limit(1),
  ]);
  if (settingsError || !settings) {
    return <div className="admin-page"><h1>Notifications</h1><div className="admin-alert error">Notification settings unavailable. Verify configuration before continuing.</div></div>;
  }
  const countOrUnknown = (r: {count:number|null;error:unknown}) => { try {return operationCount(r);} catch {return null;} };
  const sent7 = countOrUnknown(sentResult), failed7 = countOrUnknown(failedResult);
  let logs: NonNullable<typeof logResult.data> = [], logsError = false;
  try { logs = operationRows(logResult,0,100); } catch { logsError = true; }
  let lastSent: NonNullable<typeof lastResult.data>[number] | undefined, lastError = false;
  try { lastSent = operationRows(lastResult,0,1)[0]; } catch { lastError = true; }

  return (
    <div className="admin-page notification-admin-page">
      <div className="admin-page-head">
        <div><span className="admin-eyebrow">Teaching operations</span><h1>Notifications & reminders</h1><p>Manage teaching reminders and review recent delivery records.</p></div>
        <form action={runNotificationsNow}><label><input type="checkbox" name="confirmRun" required /> Confirm sending eligible reminder emails now</label> <button className="admin-primary-button" type="submit">Run reminders now</button></form>
      </div>

      {params.saved ? <div className="admin-alert success">Notification settings saved.</div> : null}
      {params.run ? <div className="admin-alert success">Manual run finished — sent {String(params.sent || 0)}, failed {String(params.failed || 0)}, skipped {String(params.skipped || 0)}.</div> : null}
      {params.error ? <div className="admin-alert error">{String(params.error)}</div> : null}
      {logsError ? <div className="admin-alert error">Notification history unavailable or incomplete.</div> : null}

      <section className="notification-summary-grid">
        <article className="notification-stat"><span>Automation</span><strong>{settings.automation_enabled ? "On" : "Off"}</strong><small>Scheduled email checks; deployment schedule not shown</small></article>
        <article className="notification-stat"><span>Sent · last 7 days</span><strong>{sent7 ?? "Unavailable"}</strong><small>Exact count · rolling seven days</small></article>
        <article className="notification-stat"><span>Failed · last 7 days</span><strong>{failed7 ?? "Unavailable"}</strong><small>Exact count · rolling seven days</small></article>
        <article className="notification-stat"><span>Last sent</span><strong>{lastError ? "Unavailable" : lastSent ? dateTime(lastSent.created_at) : "—"}</strong><small>{lastError ? "Could not verify last delivery" : lastSent ? labels[lastSent.notification_type] || lastSent.notification_type : "No sent notifications"}</small></article>
      </section>

      <section className="admin-panel admin-detail-card notification-settings-card">
        <div><span className="admin-eyebrow">Controls</span><h2>Reminder rules</h2><p className="admin-muted">Reminder records use deduplication keys. Monthly progress-report reminders and automated enquiry sequences are disabled; reports can still be created manually.</p></div>
        <form action={updateNotificationSettings} className="notification-settings-form">
          <label className="notification-toggle"><input type="checkbox" name="automation_enabled" defaultChecked={settings.automation_enabled} /><span><strong>Enable scheduled automation</strong><small>Controls scheduled reminder emails, not the separate student follow-up scan. Manual reminder runs still work when this is off.</small></span></label>
          <label className="notification-toggle"><input type="checkbox" name="session_24h_enabled" defaultChecked={settings.session_24h_enabled} /><span><strong>Session reminder ~24 hours before</strong><small>Sent once to active students.</small></span></label>
          <label className="notification-toggle"><input type="checkbox" name="session_same_day_enabled" defaultChecked={settings.session_same_day_enabled} /><span><strong>Session starting-soon reminder</strong><small>Sent roughly 1–3 hours before the session.</small></span></label>
          <label className="notification-toggle"><input type="checkbox" name="trial_24h_enabled" defaultChecked={settings.trial_24h_enabled} /><span><strong>Trial reminder ~24 hours before</strong><small>Sent to the student and assigned tutor.</small></span></label>
          <label className="notification-toggle"><input type="checkbox" name="overdue_homework_enabled" defaultChecked={settings.overdue_homework_enabled} /><span><strong>Overdue homework reminder</strong><small>One reminder per overdue homework item — no daily nagging.</small></span></label>
          <label className="notification-toggle"><input type="checkbox" name="tutor_missing_notes_enabled" defaultChecked={settings.tutor_missing_notes_enabled} /><span><strong>Missing tutor notes</strong><small>Reminds the tutor once when a completed session has no lesson notes after 3 hours.</small></span></label>
          <label className="notification-toggle"><input type="checkbox" name="overdue_followups_enabled" defaultChecked={settings.overdue_followups_enabled} /><span><strong>Admin overdue-follow-up digest</strong><small>One daily digest to the MAT lead email when follow-ups are overdue.</small></span></label>
          <button className="admin-primary-button" type="submit">Save notification settings</button>
        </form>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head"><div><span className="admin-eyebrow">Audit trail</span><h2>Notification history</h2></div><span className="admin-status">Latest 100</span></div>
        <div className="admin-table-wrap">
          <table className="admin-table notification-table">
            <thead><tr><th>When</th><th>Type</th><th>Recipient</th><th>Status</th><th>Subject</th><th>Trigger</th></tr></thead>
            <tbody>
              {(logs || []).length ? (logs || []).map((log) => (
                <tr key={log.id}>
                  <td>{dateTime(log.created_at)}</td>
                  <td>{labels[log.notification_type] || log.notification_type}</td>
                  <td><strong>{log.recipient_kind}</strong><br/><span className="admin-muted">{log.recipient_email}</span></td>
                  <td><span className={`notification-status ${log.status}`}>{log.status}</span>{log.error ? <small className="notification-error">{log.error}</small> : null}</td>
                  <td>{log.subject}</td>
                  <td>{log.trigger_source}</td>
                </tr>
              )) : <tr><td colSpan={6}>{logsError ? "History unavailable" : "No notifications have been recorded yet."}</td></tr>}
            </tbody>
          </table>
        </div>
      </section>
    </div>
  );
}
