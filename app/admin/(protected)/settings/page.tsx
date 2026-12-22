import AdminTimeZoneControl from "@/components/AdminTimeZoneControl";
import { getAdminTimeZone } from "@/lib/admin-time-zone";

export const metadata = {
  title: "Settings · MAT Admin",
};

export default async function AdminSettingsPage() {
  const adminTimeZone =
    await getAdminTimeZone();

  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            System
          </span>

          <h1>Settings</h1>

          <p>
            Configure the small number of global preferences
            that affect how the MAT admin operates.
          </p>
        </div>
      </header>

      <section className="admin-panel admin-settings-panel">
        <div>
          <span className="admin-eyebrow">
            Regional
          </span>

          <h2>Session timezone</h2>

          <p>
            Admin session times use this timezone. This setting
            belongs here rather than permanently occupying the
            navigation sidebar.
          </p>
        </div>

        <AdminTimeZoneControl
          initialTimeZone={
            adminTimeZone
          }
        />
      </section>
    </div>
  );
}
