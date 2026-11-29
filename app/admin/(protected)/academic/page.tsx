import Link from "next/link";
import {
  academicDeliveryTargets,
  academicSubjectPlans,
  minimumPlannedLessons,
  plannedCourseCount,
} from "@/lib/academic-catalog";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "./academic.module.css";

export const metadata = { title: "Academic · MAT Admin" };
export const dynamic = "force-dynamic";

export default async function AcademicOverviewPage() {
  const supabase = createAdminClient();
  const [conceptResult, blockResult, questionResult] =
    await Promise.all([
      supabase.from("academic_concepts").select("id", { count: "exact", head: true }),
      supabase.from("academic_content_blocks").select("id", { count: "exact", head: true }),
      supabase.from("academic_questions").select("id", { count: "exact", head: true }),
    ]);

  const conceptCount = conceptResult.error ? 0 : conceptResult.count || 0;
  const blockCount = blockResult.error ? 0 : blockResult.count || 0;
  const questionCount = questionResult.error ? 0 : questionResult.count || 0;

  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">MAT academic system</span>
          <h1>Academic workspace</h1>
          <p>
            One canonical academic corpus for tutor training, AI Tutor teaching
            intelligence, student learning and selected public deployment.
          </p>
        </div>
        <div className={styles.heroActions}>
          <Link href="/admin/academic-courses" className="admin-primary-button">
            Open courses
          </Link>
          <Link href="/admin/academic-knowledge" className="admin-secondary-button">
            Knowledge Engine
          </Link>
        </div>
      </header>

      <section className="admin-metrics admin-metrics-4">
        <div><span>Subjects</span><strong>{academicSubjectPlans.length}</strong><small>core academic families</small></div>
        <div><span>Planned courses</span><strong>{plannedCourseCount}</strong><small>UG + PG curriculum</small></div>
        <div><span>Canonical concepts</span><strong>{conceptCount}</strong><small>Knowledge Engine</small></div>
        <div><span>Assessment questions</span><strong>{questionCount}</strong><small>canonical question bank</small></div>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div><span className="admin-eyebrow">Academic architecture</span><h2>Author once, teach through multiple channels</h2></div>
        </div>
        <div className={styles.flow}>
          <div className={styles.flowCard}><span>1 · Knowledge</span><strong>Canonical subject mastery</strong><p>Concepts, objectives, theory, derivations, proofs, examples, computation and references.</p></div>
          <div className={styles.flowCard}><span>2 · Courses</span><strong>UG / PG teaching sequences</strong><p>Every full course contains at least 30 substantial lessons, normally 36–50+.</p></div>
          <div className={styles.flowCard}><span>3 · Teaching intelligence</span><strong>How to teach effectively</strong><p>Diagnostics, misconceptions, explanation variants, interventions and mastery criteria.</p></div>
          <div className={styles.flowCard}><span>4 · Delivery</span><strong>Selective deployment</strong><p>Approved material can serve tutors, AI Tutor, students and public Learn without duplicating source content.</p></div>
        </div>
      </section>

      <section className="admin-panel admin-detail-card">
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

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div><span className="admin-eyebrow">Existing academic assets</span><h2>Canonical foundation already in place</h2></div>
        </div>
        <section className="admin-metrics admin-metrics-4">
          <div><span>Concepts</span><strong>{conceptCount}</strong></div>
          <div><span>Content blocks</span><strong>{blockCount}</strong></div>
          <div><span>Questions</span><strong>{questionCount}</strong></div>
          <div><span>Delivery targets</span><strong>{academicDeliveryTargets.length}</strong></div>
        </section>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div><span className="admin-eyebrow">Deployment</span><h2>Four delivery targets</h2></div>
          <Link href="/admin/academic-publishing" className="admin-secondary-button">Publishing controls</Link>
        </div>
        <div className={styles.channelGrid}>
          {academicDeliveryTargets.map((target) => (
            <article key={target.key} className={styles.channelCard}>
              <span>{target.name}</span>
              <strong>Shared canonical source</strong>
              <p>{target.description}</p>
            </article>
          ))}
        </div>
      </section>
    </div>
  );
}
