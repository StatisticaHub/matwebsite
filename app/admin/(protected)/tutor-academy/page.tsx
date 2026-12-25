import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import { academicSubjectPlans, plannedCourseCount } from "@/lib/academic-catalog";
import styles from "../academic/academic.module.css";

export const metadata = { title: "Tutor Academy · MAT Admin" };

export default async function TutorAcademyPage() {
  if (!(await getAdminSession())) redirect("/admin/login");
  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Human tutor development</span>
          <h1>MAT Tutor Academy</h1>
          <p>
            Internal subject mastery and teaching competency programmes built from
            the same canonical courses that can later support student learning.
          </p>
        </div>
      </header>

      <section className="admin-metrics admin-metrics-4">
        <div><span>Subject tracks</span><strong>{academicSubjectPlans.length}</strong></div>
        <div><span>Levels</span><strong>UG + PG</strong></div>
        <div><span>Course pool</span><strong>{plannedCourseCount}</strong></div>
        <div><span>Certification</span><strong>Planned</strong></div>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className={styles.stack}>
          <article className={styles.stackCard}><h3>1. Subject competency</h3><p>Tutor demonstrates genuine command of course theory, computation, interpretation and applications.</p></article>
          <article className={styles.stackCard}><h3>2. Teaching competency</h3><p>Tutor explains the same concept at multiple levels, chooses examples well and scaffolds difficult ideas.</p></article>
          <article className={styles.stackCard}><h3>3. Diagnostic competency</h3><p>Tutor identifies misconceptions and prerequisite gaps from learner responses rather than simply correcting final answers.</p></article>
          <article className={styles.stackCard}><h3>4. Assessment competency</h3><p>Tutor distinguishes procedural fluency from conceptual mastery and selects appropriate next tasks.</p></article>
          <article className={styles.stackCard}><h3>5. Certification evidence</h3><p>Course mastery, simulated teaching, viva-style defence and reviewed teaching performance can later feed MAT tutor certification.</p></article>
        </div>
      </section>
    </div>
  );
}
