import Link from "next/link";

import AdminCommandCentre from "@/components/AdminCommandCentre";
import AdminVisualIntelligence from "@/components/AdminVisualIntelligence";

export const metadata = {
  title: "MAT Admin",
};

export const dynamic = "force-dynamic";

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
            See what needs attention, understand how the
            business is performing and monitor what the
            AI Team is doing.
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

      <AdminCommandCentre />

      <AdminVisualIntelligence />

      <section className="admin-owner-workflow admin-panel">
        <div className="admin-owner-section-head">
          <div>
            <span className="admin-eyebrow">
              How MAT works
            </span>

            <h2>
              Student journey
            </h2>

            <p>
              The core path from finding MAT to long-term
              tutoring success.
            </p>
          </div>

          <Link href="/admin/business-intelligence">
            View performance →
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
    </div>
  );
}
