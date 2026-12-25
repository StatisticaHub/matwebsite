import { createAdminClient } from "@/lib/supabase/admin";
import { isValidTimeZone, formatDateTimeInTimeZone } from "@/lib/time-zone";
import { supportLabel, requestStatus, accountSupportMessage } from "@/lib/student-account-overview";
import StudentSupportForm from "@/components/StudentSupportForm";
import PortalTimeZoneControl from "@/components/PortalTimeZoneControl";
import MatStudentNavigation from "@/components/MatStudentNavigation";
import MatWorkspaceNav from "@/components/MatWorkspaceNav";
import "../app/portal/mat-student-account.css";

// Only called with a student identity verified on the server by the calling route.
export default async function MatStudentAccount({ student, token }: {
  student: { id: string; name: string; email: string }; token?: string;
}) {
  const db = createAdminClient();
  const [preferences, requests] = await Promise.all([
    db.from("student_onboarding").select("student_id,timezone").eq("student_id", student.id).maybeSingle(),
    db.from("student_support_requests").select("id,student_id,category,message,status,created_at").eq("student_id", student.id)
      .order("created_at", { ascending: false }).order("id", { ascending: false }).limit(10),
  ]);
  const preferenceUnavailable = Boolean(preferences.error || (preferences.data && preferences.data.student_id !== student.id));
  const savedZone = preferenceUnavailable ? null : preferences.data?.timezone ?? null;
  const zone = isValidTimeZone(savedZone) ? savedZone : null;
  const historyUnavailable = Boolean(requests.error || !requests.data || requests.data.some(row => row.student_id !== student.id));
  const history = historyUnavailable ? [] : requests.data ?? [];
  const workspace = token ? `/portal/${encodeURIComponent(token)}` : "/portal/open";
  return <div className="mat-account-shell">
    <a className="mat-account-skip" href="#mat-account-main">Skip to account</a>
    <header className="mat-account-header">
      <a href="/" className="mat-account-brand">My Academic Tutor <small>Student workspace</small></a>
      {token ? <MatStudentNavigation token={token} active="help"/> : <MatWorkspaceNav className="mat-account-nav mat-a05-nav" label="Student account navigation" studentDisclosure><a href={workspace}>My learning</a><a href="/portal/payments">Payments</a><a href="/portal/me" aria-current="page">My account</a><a href="/portal/open?view=help">Get help</a></MatWorkspaceNav>}
      <form method="post" action="/portal/logout" className="mat-account-signout"><button type="submit" className="mat-student-signout-button">Sign out</button></form>
    </header>
    <div id="mat-account-main" tabIndex={-1} className="mat-account-main">
      <div className="mat-account-hero"><div><span className="mat-account-kicker">Your student account</span><h1>{token ? "Account & support" : "My account"}</h1><p>Manage your learning preferences and contact the MAT team.</p></div><a href={workspace} className="mat-account-primary">Open my learning workspace</a></div>
      <div className="mat-account-grid">
        <section className="mat-account-card" aria-labelledby="mat-profile-title"><h2 id="mat-profile-title">Personal information</h2><dl><div><dt>Student name</dt><dd>{student.name || "Not recorded"}</dd></div><div><dt>Email on student record</dt><dd>{student.email || "Not recorded"}</dd></div><div><dt>Account status</dt><dd>Active</dd></div></dl><p>Contact MAT if your name or email needs correcting. These details are read-only here.</p></section>
        <section className="mat-account-card" aria-labelledby="mat-preferences-title"><h2 id="mat-preferences-title">Learning preferences</h2><p>Session times use your selected time zone; stored session times are unchanged.</p>{preferenceUnavailable ? <p role="status">Time zone could not be loaded. Refresh to try again.</p> : <><dl><div><dt>Saved time zone</dt><dd>{zone || "Not set"}</dd></div></dl>{token ? <PortalTimeZoneControl token={token} initialTimeZone={zone ?? ""}/> : <a href="/portal/open?view=help#mat-preferences-title">Open time zone settings</a>}</>}</section>
        <section className="mat-account-card" aria-labelledby="mat-support-title"><h2 id="mat-support-title">Contact the MAT team</h2><p>Ask about learning, assignments, resources or technical issues. For fees and account queries, choose General support.</p><div className="mat-account-links"><a href="/portal/payments">Payment records</a><a href={token ? `${workspace}?view=calendar` : workspace}>{token ? "Sessions" : "Learning workspace"}</a><a href="/safeguarding">Safeguarding information</a><a href="/contact">Contact MAT</a></div><p>For confidential safeguarding or privacy concerns, use the contact guidance on the safeguarding or privacy page rather than including sensitive details in a routine tutoring request.</p><a href="/privacy">Privacy information</a>{token ? <StudentSupportForm token={token} accountWide/> : <a className="mat-account-primary" href="/portal/open?view=help#mat-support-title">Send a support request</a>}</section>
        <section className="mat-account-card" aria-labelledby="mat-history-title"><h2 id="mat-history-title">Recent support requests</h2><p>Up to 10 of your most recent requests across all tutoring subjects.</p>{historyUnavailable ? <p role="status">Request history could not be loaded. Refresh to try again.</p> : history.length === 0 ? <p>No support requests recorded yet.</p> : <ul className="mat-account-history">{history.map(row => <li key={row.id}><div><strong>{supportLabel(row.category)}</strong><span>{requestStatus(row.status)}</span></div><small>{formatDateTimeInTimeZone(row.created_at, zone)}</small><p>{accountSupportMessage(row.category, row.message)}</p></li>)}</ul>}</section>
      </div>
    </div>
  </div>;
}
