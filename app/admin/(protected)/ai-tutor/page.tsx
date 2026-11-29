import styles from "../academic/academic.module.css";

export const metadata = { title: "AI Tutor Academic Intelligence · MAT Admin" };

export default function AiTutorAcademicPage() {
  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Teaching intelligence runtime</span>
          <h1>AI Tutor</h1>
          <p>
            Academic readiness layer for the AI Tutor. Only reviewed content should
            become trusted teaching material.
          </p>
        </div>
      </header>

      <section className="admin-panel admin-detail-card">
        <div className={styles.stack}>
          <article className={styles.stackCard}><h3>Knowledge retrieval</h3><p>Retrieve approved concepts, derivations, examples, references and course context rather than relying on unstructured generation.</p></article>
          <article className={styles.stackCard}><h3>Learner-state diagnosis</h3><p>Infer likely prerequisite gaps, misconceptions and mastery level from the learner&apos;s responses.</p></article>
          <article className={styles.stackCard}><h3>Adaptive teaching policy</h3><p>Select explanation depth, example difficulty, Socratic prompting and intervention strategy from Teaching Intelligence.</p></article>
          <article className={styles.stackCard}><h3>Assessment selection</h3><p>Draw from the canonical Question Bank and mastery map to verify learning before progressing.</p></article>
          <article className={styles.stackCard}><h3>Academic safety boundary</h3><p>Draft content remains available for internal authoring but must not be treated as trusted AI teaching material until it clears academic review.</p></article>
        </div>
      </section>
    </div>
  );
}
