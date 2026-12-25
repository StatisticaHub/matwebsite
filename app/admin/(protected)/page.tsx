import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import Link from "next/link";
import AdminCommandCentre from "@/components/AdminCommandCentre";

export const metadata = { title: "MAT Admin · Overview" };
export const dynamic = "force-dynamic";

export default async function AdminDashboard() {
  if (!(await getAdminSession())) redirect("/admin/login");
  return (
    <div className="admin-page mat-admin-home">
      <header className="admin-page-head mat-admin-home-head">
        <div><span className="admin-eyebrow">MAT · MANAGEMENT WORKSPACE</span><h1>Overview</h1><p>Review daily work, upcoming teaching and recruitment in one place.</p></div>
      </header>
      <AdminCommandCentre />
      <section className="mat-admin-quick-links" aria-label="Other management tools">
        <h2>Core management tools</h2>
        <div className="mat-admin-quick-row">
          <Link href="/admin/students">Students <span aria-hidden="true">→</span></Link>
          <Link href="/admin/tutors">Tutors <span aria-hidden="true">→</span></Link>
          <Link href="/admin/academic-courses">Courses <span aria-hidden="true">→</span></Link>
          <Link href="/admin/sessions">Sessions <span aria-hidden="true">→</span></Link>
          <Link href="/admin/finance">Finance <span aria-hidden="true">→</span></Link>
        </div>
      </section>
    </div>
  );
}
