import Link from "next/link";

import AdminCommandCentre from "@/components/AdminCommandCentre";

export const metadata = {
  title: "MAT Admin",
};

export const dynamic = "force-dynamic";

const areas = [
  {
    href: "/admin/ai-operations",
    number: "01",
    title: "AI Team",
    copy: "See what the Chief and specialist agents are working on.",
  },
  {
    href: "/admin/leads",
    number: "02",
    title: "People",
    copy: "Leads, students and tutors across the MAT journey.",
  },
  {
    href: "/admin/sessions",
    number: "03",
    title: "Teaching",
    copy: "Sessions, matching, progress, requests and retention.",
  },
  {
    href: "/admin/academic",
    number: "04",
    title: "Academics",
    copy: "Courses, assessments, tutor development and AI teaching.",
  },
  {
    href: "/admin/content-growth",
    number: "05",
    title: "Growth",
    copy: "Content, acquisition, nurture and conversion performance.",
  },
  {
    href: "/admin/business-intelligence",
    number: "06",
    title: "Business",
    copy: "Revenue, teaching value, payouts and business performance.",
  },
  {
    href: "/admin/system-health",
    number: "07",
    title: "System",
    copy: "Health, notifications, settings and operational reliability.",
  },
];

export default function AdminDashboard() {
  return (
    <div className="admin-page admin-owner-home">
      <header className="admin-page-head admin-owner-head">
        <div>
          <span className="admin-eyebrow">
            Owner dashboard
          </span>

          <h1>MAT today</h1>

          <p>
            Understand the business quickly, see what needs
            attention and let the AI Team coordinate the
            underlying work.
          </p>
        </div>

        <div className="admin-owner-head-actions">
          <Link
            className="admin-primary-button"
            href="/admin/ai-operations"
          >
            Open AI Team
          </Link>

          <Link
            className="admin-secondary-button"
            href="/admin/leads"
          >
            Lead inbox
          </Link>
        </div>
      </header>

      <section
        className="admin-owner-map"
        aria-label="MAT operating areas"
      >
        <div className="admin-owner-map-intro">
          <span>How MAT operates</span>

          <strong>
            One business, seven connected operating areas
          </strong>

          <p>
            Start from the outcome you care about. The detailed
            tools stay underneath each area rather than filling
            your sidebar.
          </p>
        </div>

        <div className="admin-owner-map-flow">
          {areas.map((area) => (
            <Link
              key={area.title}
              href={area.href}
              className="admin-owner-area"
            >
              <span>{area.number}</span>
              <strong>{area.title}</strong>
              <small>{area.copy}</small>
            </Link>
          ))}
        </div>
      </section>

      <AdminCommandCentre />

      <section className="admin-owner-workflow admin-panel">
        <div className="admin-owner-section-head">
          <div>
            <span className="admin-eyebrow">
              Business journey
            </span>

            <h2>
              From attention to successful tutoring
            </h2>
          </div>

          <Link href="/admin/business-intelligence">
            View business performance →
          </Link>
        </div>

        <div
          className="admin-owner-journey"
          aria-label="MAT student journey"
        >
          <Link href="/admin/content-growth">
            <span>1</span>
            <strong>Attract</strong>
            <small>Content & growth</small>
          </Link>

          <i aria-hidden="true">→</i>

          <Link href="/admin/leads">
            <span>2</span>
            <strong>Enquire</strong>
            <small>Lead & follow-up</small>
          </Link>

          <i aria-hidden="true">→</i>

          <Link href="/admin/matching">
            <span>3</span>
            <strong>Match</strong>
            <small>Student & tutor</small>
          </Link>

          <i aria-hidden="true">→</i>

          <Link href="/admin/sessions">
            <span>4</span>
            <strong>Teach</strong>
            <small>Sessions & progress</small>
          </Link>

          <i aria-hidden="true">→</i>

          <Link href="/admin/retention">
            <span>5</span>
            <strong>Retain</strong>
            <small>Progress & success</small>
          </Link>
        </div>
      </section>

      <section className="admin-owner-shortcuts">
        <Link href="/admin/students">
          <span>People</span>
          <strong>Students</strong>
          <small>Profiles, tutoring and progress</small>
        </Link>

        <Link href="/admin/tutors">
          <span>People</span>
          <strong>Tutors</strong>
          <small>Records, applications and onboarding</small>
        </Link>

        <Link href="/admin/academic-courses">
          <span>Academics</span>
          <strong>Courses</strong>
          <small>Curriculum, lessons and review</small>
        </Link>

        <Link href="/admin/analytics">
          <span>Growth</span>
          <strong>Analytics</strong>
          <small>Acquisition and conversion signals</small>
        </Link>

        <Link href="/admin/business-intelligence">
          <span>Business</span>
          <strong>Performance</strong>
          <small>Revenue and delivery economics</small>
        </Link>

        <Link href="/admin/system-health">
          <span>System</span>
          <strong>Health</strong>
          <small>Operational checks and reliability</small>
        </Link>
      </section>
    </div>
  );
}
