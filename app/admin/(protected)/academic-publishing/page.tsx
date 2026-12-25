import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import Link from "next/link";
import { academicDeliveryTargets } from "@/lib/academic-catalog";
import styles from "../academic/academic.module.css";

export const metadata = { title: "Academic Publishing · MAT Admin" };

export default async function AcademicPublishingPage() {
  if (!(await getAdminSession())) redirect("/admin/login");
  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Academic delivery control</span>
          <h1>Publishing</h1>
          <p>
            Academic lifecycle and delivery destination are separate. A single
            approved asset can be enabled for one or more audiences without
            duplicating the canonical source.
          </p>
        </div>
      </header>

      <section className="admin-panel admin-detail-card">
        <div className="admin-table-wrap">
          <table className={styles.matrix}>
            <thead>
              <tr><th>Delivery target</th><th>Purpose</th><th>Typical material</th><th>Default exposure</th></tr>
            </thead>
            <tbody>
              <tr><td>Tutor training</td><td>Train human MAT tutors in subject mastery and pedagogy.</td><td>Full lessons, solutions, teaching strategy, diagnostics and misconception handling.</td><td>Internal tutor access</td></tr>
              <tr><td>AI Tutor (paused)</td><td>Trusted teaching and diagnostic knowledge for AI-led tutoring.</td><td>Approved knowledge, teaching policies, examples, mastery criteria and assessments.</td><td>Execution paused</td></tr>
              <tr><td>Student learning</td><td>Structured learner-facing lessons and course progression.</td><td>Lessons, worked examples, practice, selected hints and assessments.</td><td>Authenticated learners</td></tr>
              <tr><td>Public Learn</td><td>Open educational material and discovery content.</td><td>Selected explanations, examples and learning resources.</td><td>Public website</td></tr>
            </tbody>
          </table>
        </div>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className={styles.channelGrid}>
          {academicDeliveryTargets.map((target) => (
            <article key={target.key} className={styles.channelCard}>
              <span>{target.name}{target.key === "ai_tutor" ? " (paused)" : ""}</span><strong>Independent toggle</strong><p>{target.description}</p>
            </article>
          ))}
        </div>
      </section>

      <Link href="/admin/academic-courses" className="admin-primary-button">Open course catalogue and release reviews →</Link>
      <p className={styles.note}>
        This page describes delivery policy; it does not publish content. Open a course and its release review to inspect actual readiness. Draft → review → approved → published describes governance; Tutor /
        AI / Student / Public describes where approved material may be used.
      </p>
    </div>
  );
}
