import { createAdminClient } from "@/lib/supabase/admin";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect } from "next/navigation";
import Link from "next/link";

export const dynamic = "force-dynamic";

function dateTime(value: string | null) {
  if (!value) return "—";
  return new Intl.DateTimeFormat("en-GB", { dateStyle: "medium", timeStyle: "short", timeZone: "Europe/London" }).format(new Date(value));
}

const labels: Record<string, string> = {
  service_checkin_day1: "Service check-in · day 1",
  education_day3: "Educational resource · day 3",
  education_day7: "Study preparation · day 7",
  final_checkin_day14: "Final check-in · day 14",
};

export default async function NurturePage({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
  if (!(await getAdminSession())) redirect("/admin/login");
  const params = await searchParams;
  const supabase = createAdminClient();
  const [{ data: settings, error: settingsError }, { data: logs, error: logsError }, { data: leads, error: leadsError }] = await Promise.all([
    supabase.from("lead_nurture_settings").select("*").eq("id", 1).single(),
    supabase.from("lead_nurture_log").select("*").order("created_at", { ascending: false }).limit(100),
    supabase.from("tutoring_leads").select("id,reference,name,email,subject,status,nurture_started_at,nurture_paused,marketing_email_consent,marketing_email_unsubscribed_at").not("nurture_started_at", "is", null).order("created_at", { ascending: false }).limit(100),
  ]);

  if (settingsError) {
    return <div className="admin-page"><h1>Lead nurture</h1><div className="admin-alert error">Nurture tables are not ready: {settingsError.message}</div></div>;
  }

  const now = Date.now();
  const sent7 = (logs || []).filter((x) => x.status === "sent" && new Date(x.created_at).getTime() >= now - 7 * 86400000).length;
  const failed7 = (logs || []).filter((x) => x.status === "failed" && new Date(x.created_at).getTime() >= now - 7 * 86400000).length;
  const optedIn = (leads || []).filter((x) => x.marketing_email_consent && !x.marketing_email_unsubscribed_at).length;

  return (
    <div className="admin-page nurture-admin-page">
      <div className="admin-page-head">
        <div><span className="admin-eyebrow">Archived tools</span><h1>Enquiry email archive</h1><p>Previous automated enquiry emails and recorded preferences. Automated delivery is disabled.</p></div>
        <Link className="admin-primary-button" href="/admin/leads">Open enquiries</Link>
      </div>

      {params.disabled ? <div className="admin-alert">Automated enquiry sequences are disabled.</div> : null}
      <div className="admin-alert">Read-only archive. Stored preferences and email logs are preserved. Contact students directly through Enquiries.</div>
      {logsError ? <div className="admin-alert error">Could not load nurture history: {logsError.message}</div> : null}
      {leadsError ? <div className="admin-alert error">Could not load nurture leads: {leadsError.message}</div> : null}

      <section className="notification-summary-grid">
        <article className="notification-stat"><span>Automation</span><strong>Disabled</strong><small>Stored setting: {settings.automation_enabled ? "On" : "Off"} (inactive)</small></article>
        <article className="notification-stat"><span>Loaded records</span><strong>{(leads || []).length}</strong><small>Historical sequence records</small></article>
        <article className="notification-stat"><span>Educational opt-in</span><strong>{optedIn}</strong><small>Explicit marketing-email consent</small></article>
        <article className="notification-stat"><span>Sent · 7 days (loaded)</span><strong>{sent7}</strong><small>{failed7 ? `${failed7} failed` : "No recent failures"}</small></article>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head"><div><span className="admin-eyebrow">Recorded audience</span><h2>Enquiry email preferences</h2></div><span className="admin-status">Latest 100</span></div>
        <div className="admin-table-wrap"><table className="admin-table nurture-table"><thead><tr><th>Lead</th><th>Subject</th><th>Status</th><th>Educational email</th><th>Started</th><th>Stored preference</th></tr></thead><tbody>
          {(leads || []).length ? (leads || []).map((lead) => (
            <tr key={lead.id}>
              <td><strong>{lead.name}</strong><br/><span className="admin-muted">{lead.reference} · {lead.email}</span></td>
              <td>{lead.subject}</td>
              <td>{lead.status}</td>
              <td>{lead.marketing_email_consent && !lead.marketing_email_unsubscribed_at ? <span className="notification-status sent">opted in</span> : lead.marketing_email_unsubscribed_at ? <span className="notification-status skipped">unsubscribed</span> : <span className="admin-muted">not opted in</span>}</td>
              <td>{dateTime(lead.nurture_started_at)}</td>
              <td>{lead.nurture_paused ? "Paused" : "Not paused"} · inactive</td>
            </tr>
          )) : <tr><td colSpan={6}>No historical sequence records found.</td></tr>}
        </tbody></table></div>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head"><div><span className="admin-eyebrow">Audit trail</span><h2>Nurture history</h2></div><span className="admin-status">Latest 100</span></div>
        <div className="admin-table-wrap"><table className="admin-table nurture-table"><thead><tr><th>When</th><th>Sequence</th><th>Recipient</th><th>Status</th><th>Subject</th><th>Trigger</th></tr></thead><tbody>
          {(logs || []).length ? (logs || []).map((log) => (
            <tr key={log.id}><td>{dateTime(log.created_at)}</td><td>{labels[log.sequence_key] || log.sequence_key}</td><td>{log.recipient_email}</td><td><span className={`notification-status ${log.status}`}>{log.status}</span>{log.error ? <small className="notification-error">{log.error}</small> : null}</td><td>{log.subject}</td><td>{log.trigger_source}</td></tr>
          )) : <tr><td colSpan={6}>No nurture emails have been recorded yet.</td></tr>}
        </tbody></table></div>
      </section>
    </div>
  );
}
