import { exactCount, displayCount } from "@/lib/admin-dashboard-overview";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import {
  academicDeliveryTargets,
  academicSubjectPlans,
  minimumPlannedLessons,
  plannedCourseCount,
} from "@/lib/academic-catalog";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "./academic.module.css";
import { academicResourceTools } from "@/lib/admin-tool-links";

export const metadata = { title: "Academic resources · MAT Admin" };
export const dynamic = "force-dynamic";

export default async function AcademicOverviewPage() {
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();
  const [conceptResult, blockResult, questionResult] =
    await Promise.all([
      supabase.from("academic_concepts").select("id", { count: "exact", head: true }),
      supabase.from("academic_content_blocks").select("id", { count: "exact", head: true }),
      supabase.from("academic_questions").select("id", { count: "exact", head: true }),
    ]);

  const conceptCount = exactCount(conceptResult);
  const blockCount = exactCount(blockResult);
  const questionCount = exactCount(questionResult);

  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">MAT academic system</span>
          <h1>Academic resources</h1>
          <p>
            Manage existing teaching content, assessments and publication controls.
          </p>
        </div>
        <div className={styles.heroActions}>
          <Link href="/admin/academic-courses" className="admin-primary-button">
            Open courses
          </Link>
          <Link href="/admin/progress" className="admin-secondary-button">Student progress</Link>
        </div>
      </header>

      <section className="admin-panel admin-detail-card mat-admin-settings-group">
        <h2>Resource management</h2>
        {academicResourceTools.map(item => (
          <Link key={item.href} href={item.href} className="mat-admin-settings-link">
            <div><strong>{item.label}</strong><span>{item.description}</span></div>
            <span aria-hidden="true">→</span>
          </Link>
        ))}
      </section>

      <section className="admin-metrics admin-metrics-4">
        <div><span>Planned courses</span><strong>{plannedCourseCount}</strong><small>UG + PG curriculum</small></div>
        <div><span>Concepts</span><strong>{displayCount(conceptCount)}</strong><small>Knowledge library</small></div>
        <div><span>Content blocks</span><strong>{displayCount(blockCount)}</strong><small>Existing teaching content</small></div>
        <div><span>Assessment questions</span><strong>{displayCount(questionCount)}</strong><small>Question bank</small></div>
      </section>

      <details className="admin-panel admin-detail-card mat-admin-other-tools">
        <summary>Curriculum architecture and delivery targets</summary>
        <div className={styles.flow}>
          <div className={styles.flowCard}><span>1 · Knowledge</span><strong>Canonical subject mastery</strong><p>Concepts, objectives, theory, derivations, proofs, examples, computation and references.</p></div>
          <div className={styles.flowCard}><span>2 · Courses</span><strong>UG / PG teaching sequences</strong><p>Every full course contains at least 30 substantial lessons, normally 36–50+.</p></div>
          <div className={styles.flowCard}><span>3 · Teaching intelligence</span><strong>How to teach effectively</strong><p>Diagnostics, misconceptions, explanation variants, interventions and mastery criteria.</p></div>
          <div className={styles.flowCard}><span>4 · Delivery</span><strong>Selective deployment</strong><p>Approved material can serve tutors, students and public Learn without duplicating source content. AI execution is paused.</p></div>
        </div>

        <section className="mat-admin-settings-group">
          <div className="admin-card-head">
            <div><span className="admin-eyebrow">Curriculum</span><h2>Five subject families</h2></div>
            <span>Minimum planned lesson capacity: {minimumPlannedLessons.toLocaleString()}+</span>
          </div>
          <div className={styles.subjectGrid}>
            {academicSubjectPlans.map((subject) => (
              <article key={subject.key} className={styles.subjectCard}>
                <div className={styles.subjectHead}>
                  <h3>{subject.name}</h3>
                  <span>{subject.undergraduate.length + subject.postgraduate.length} courses</span>
                </div>
                <p>{subject.description}</p>
                <div className={styles.levelGrid}>
                  <div className={styles.levelCard}><span>Undergraduate</span><strong>{subject.undergraduate.length} courses</strong></div>
                  <div className={styles.levelCard}><span>Postgraduate</span><strong>{subject.postgraduate.length} courses</strong></div>
                </div>
              </article>
            ))}
          </div>
        </section>

        <section className="mat-admin-settings-group">
          <div className="admin-card-head">
            <div><span className="admin-eyebrow">Deployment</span><h2>Stored delivery targets</h2></div>
          </div>
          <div className={styles.channelGrid}>
            {academicDeliveryTargets.map((target) => (
              <article key={target.key} className={styles.channelCard}>
                <span>{target.name}{target.key === "ai_tutor" ? " (paused)" : ""}</span>
                <strong>Shared canonical source</strong>
                <p>{target.description}</p>
              </article>
            ))}
          </div>
        </section>
      </details>
    </div>
  );
}
