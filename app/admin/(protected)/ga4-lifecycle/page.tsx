import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";

export const metadata = { title: "Website analytics — paused" };
export const dynamic = "force-dynamic";

export default async function Ga4LifecyclePage() {
  if (!(await getAdminSession())) redirect("/admin/login");
  return (
    <div className="admin-page ga4-sync-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Privacy and operations</span>
          <h1>Website analytics</h1>
          <p>Google Analytics tracking and CRM lifecycle transmission are paused.</p>
        </div>
      </header>
      <section className="admin-panel">
        <h2>Tracking disabled</h2>
        <p>New tutoring enquiries do not capture Google Analytics client or session identifiers. Configured keys cannot enable tracking in this release.</p>
        <p>Historical analytics records remain stored for retention review. This page does not transmit or delete those records.</p>
      </section>
    </div>
  );
}
