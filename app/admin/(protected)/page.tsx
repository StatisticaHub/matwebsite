import Link from "next/link";
import AdminCommandCentre from "@/components/AdminCommandCentre";

export const metadata = { title: "MAT Admin · Overview" };
export const dynamic = "force-dynamic";

export default function AdminDashboard() {
  return (
    <div className="admin-page mat-admin-home">
      <header className="admin-page-head mat-admin-home-head">
        <div><h1>Overview</h1><p>Keep track of enquiries, students and upcoming teaching.</p></div>
      </header>
      <AdminCommandCentre />
      <section className="mat-admin-quick-links" aria-label="Other management tools">
        <h2>Management tools</h2>
        <div className="mat-admin-quick-row">
          <Link href="/admin/tutors">Tutors <span aria-hidden="true">→</span></Link>
          <Link href="/admin/academic-courses">Courses <span aria-hidden="true">→</span></Link>
          <Link href="/admin/finance">Finance <span aria-hidden="true">→</span></Link>
        </div>
      </section>
    </div>
  );
}
