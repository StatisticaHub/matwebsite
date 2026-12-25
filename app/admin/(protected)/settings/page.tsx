import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import Link from "next/link";
import AdminTimeZoneControl from "@/components/AdminTimeZoneControl";
import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { otherAdminTools } from "@/lib/admin-tool-links";

export const metadata = { title: "Settings · MAT Admin" };

const groups = [
  { title: "Account and access", links: [
    ["/admin/student-access", "Student access", "Manage student sign-in and invitations."],
    ["/admin/tutors", "Tutor accounts", "Open a tutor profile to manage access."],
    ["/admin/portals", "Portal management", "Review student access, support and submissions."],
  ] },
  { title: "Support and safeguarding", links: [
    ["/admin/requests", "Student requests", "Review teaching, technical and other support requests."],
    ["/admin/parent-enquiries", "Parent interest", "Pre-admission register only; child bookings remain closed."],
    ["/admin/students", "Learner readiness", "Open an individual student profile to review safeguarding documentation."],
    ["/admin/tutors", "Tutor readiness", "Open an individual tutor profile to review suitability documentation."],
  ] },
  { title: "System and communication", links: [
    ["/admin/notifications", "Notifications", "Review notification records."],
    ["/admin/system-health", "System health", "Inspect existing operational checks."],
  ] },
] as const;

export default async function AdminSettingsPage() {
  if (!await getAdminSession()) redirect("/admin/login");
  const adminTimeZone = await getAdminTimeZone();
  return (
    <div className="admin-page mat-admin-settings">
      <header className="admin-page-head">
        <div><h1>Settings</h1><p>Scheduling preferences, account access and system tools.</p></div>
      </header>
      <section className="admin-panel admin-detail-card mat-admin-settings-timezone">
        <div><h2>Session timezone</h2><p>Applies to admin scheduling in this browser. It does not change existing lesson timestamps or other users’ preferences.</p></div>
        <AdminTimeZoneControl initialTimeZone={adminTimeZone} />
      </section>
      {groups.map(group => (
        <section className="admin-panel admin-detail-card mat-admin-settings-group" key={group.title}>
          <h2>{group.title}</h2>
          {group.links.map(([href, title, description]) => (
            <Link key={href} href={href} className="mat-admin-settings-link">
              <div><strong>{title}</strong><span>{description}</span></div>
              <span aria-hidden="true">→</span>
            </Link>
          ))}
        </section>
      ))}
      <details className="admin-panel admin-detail-card mat-admin-settings-group mat-admin-other-tools" id="other-tools">
        <summary>Other tools &amp; archives <span>{otherAdminTools.length} destinations</span></summary>
        <p className="mat-admin-settings-note">Less frequently used tools and historical records. Moving a link here does not disable its underlying functionality. AI execution and automated enquiry nurture have been disabled separately.</p>
        {otherAdminTools.map(item => (
          <Link key={item.href} href={item.href} className="mat-admin-settings-link">
            <div><strong>{item.label}</strong><span>{item.description}</span></div>
            <span aria-hidden="true">→</span>
          </Link>
        ))}
      </details>
      <p className="mat-admin-settings-note">Access to this workspace requires an administrator account. This page does not change account roles or permissions.</p>
    </div>
  );
}
