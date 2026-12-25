import Link from "next/link";
import { redirect } from "next/navigation";
import AdminSignOutButton from "@/components/AdminSignOutButton";
import AdminSidebarNav from "@/components/AdminSidebarNav";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { exactCount, generalSupportCount } from "@/lib/admin-dashboard-overview";
import styles from "./admin-dashboard.module.css";
import "./mat-admin.css";

export const metadata = {
  robots: {
    index: false,
    follow: false,
  },
};

export default async function ProtectedAdminLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const session = await getAdminSession();

  if (!session) {
    redirect("/admin/login");
  }

  const supabase = createAdminClient();

  const [
    sessionRequestResult,
    supportRequestResult,
  ] = await Promise.all([
    supabase
      .from("student_support_requests")
      .select("id", {
        count: "exact",
        head: true,
      })
      .eq("category", "session_request")
      .in("status", ["new", "in_progress"]),

    supabase
      .from("student_support_requests")
      .select("id", {
        count: "exact",
        head: true,
      })
      .in("status", ["new", "in_progress"]),
  ]);

  const openSessionRequests = exactCount(sessionRequestResult);
  const totalOpenSupport = exactCount(supportRequestResult);
  const openGeneralSupport = generalSupportCount(totalOpenSupport, openSessionRequests);

  return (
    <div className={`${styles.shell} admin-app mat-admin-workspace`}>
      <a className="mat-admin-skip" href="#mat-admin-content">Skip to administration</a>
      <aside className="admin-sidebar">
        <div className="admin-sidebar-header">
          <Link href="/admin" className="admin-brand">
            MAT <span>Admin</span>
          </Link>

          <span className="admin-brand-subtitle">
            Management workspace
          </span>
        </div>

        <AdminSidebarNav
          openSessionRequests={openSessionRequests}
          openGeneralSupport={openGeneralSupport}
        />

        <div className="admin-sidebar-footer">
          <span title={session.user.email || ""}>
            {session.user.email}
          </span>

          <Link
            href="/"
            target="_blank"
            rel="noreferrer"
            className="admin-sidebar-site-link"
          >
            View website ↗
          </Link>

          <AdminSignOutButton />
        </div>
      </aside>

      <main className="admin-main" id="mat-admin-content" tabIndex={-1}>
        {children}
      </main>
    </div>
  );
}
