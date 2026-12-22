import Link from "next/link";
import AdminCommandCentre from "@/components/AdminCommandCentre";

export const metadata = { title: "MAT Admin · Overview" };
export const dynamic = "force-dynamic";

const workspaces = [
  { number: "01", title: "Students", description: "Enquiries, enrolments, tutor assignments and support.", href: "/admin/students", links: [["Enquiries", "/admin/leads"], ["Student support", "/admin/requests"]] },
  { number: "02", title: "Tutors", description: "Tutor profiles, recruitment and training.", href: "/admin/tutors", links: [["Applications", "/admin/tutor-applications"], ["Training", "/admin/tutor-academy"]] },
  { number: "03", title: "Sessions", description: "Schedule lessons, manage attendance and review teaching records.", href: "/admin/sessions", links: [["Session management", "/admin/sessions"], ["Progress reports", "/admin/progress"]] },
  { number: "04", title: "Academics", description: "Courses, teaching content, assessments and publication.", href: "/admin/academic", links: [["Courses", "/admin/academic-courses"], ["Assessments", "/admin/question-bank"]] },
  { number: "05", title: "Finance & reporting", description: "Review recorded payments, outstanding balances and tutor payouts.", href: "/admin/finance", links: [["Payment records", "/admin/finance"], ["Business reports", "/admin/business-intelligence"]] },
];

export default function AdminDashboard() {
  return (
    <div className="admin-page mat-admin-home">
      <header className="admin-page-head mat-admin-home-head">
        <div>
          <span className="admin-eyebrow">Management workspace</span>
          <h1>MAT overview</h1>
          <p>Manage your students, teaching and business in one place.</p>
        </div>
        <div className="mat-admin-head-actions">
          <Link className="admin-primary-button" href="/admin/leads">Review enquiries</Link>
          <Link className="admin-secondary-button" href="/admin/sessions">Manage sessions</Link>
        </div>
      </header>
      <AdminCommandCentre />
      <section aria-labelledby="mat-admin-areas">
        <div className="mat-admin-section-heading"><div><span className="admin-eyebrow">Your workspace</span><h2 id="mat-admin-areas">Manage MAT</h2></div></div>
        <div className="mat-admin-area-grid">
          {workspaces.map(area => <article className="mat-admin-area" key={area.href}>
            <span className="mat-admin-area-number">{area.number}</span>
            <h3><Link href={area.href}>{area.title} <span aria-hidden="true">↗</span></Link></h3>
            <p>{area.description}</p>
            <div className="mat-admin-area-links">{area.links.map(([label, href]) => <Link key={label} href={href}>{label} <span aria-hidden="true">→</span></Link>)}</div>
          </article>)}
        </div>
      </section>
    </div>
  );
}
