import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import styles from "../academic/academic.module.css";

export const metadata = { title: "Teaching Intelligence · MAT Admin" };

const areas = [
  ["Teaching strategies", "Recommended instructional sequence for each concept: diagnosis, intuition, formalism, worked example, guided practice and mastery verification."],
  ["Explanation variants", "Multiple academically correct explanations adapted to learner level, mathematical maturity, computational background and preferred representation."],
  ["Misconception library", "Common wrong beliefs, why they arise, how to diagnose them and how a tutor or AI Tutor should correct them."],
  ["Diagnostic questions", "Short questions that identify prerequisite gaps and distinguish memorised procedure from genuine understanding."],
  ["Intervention strategies", "What to do when a learner is stuck: prerequisite routing, alternative examples, visual explanation, algebraic scaffolding or reduced-complexity practice."],
  ["Socratic sequences", "Progressive prompts that help tutors guide learners without prematurely revealing complete answers."],
  ["Example ladders", "Very easy, standard, difficult, advanced and research-style examples so teaching can adapt continuously to learner performance."],
  ["Mastery criteria", "Observable evidence that a learner can define, calculate, derive, interpret, critique and transfer a concept."],
] as const;

export default async function TeachingIntelligencePage() {
  if (!(await getAdminSession())) redirect("/admin/login");
  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Tutor + AI pedagogy</span>
          <h1>Teaching intelligence</h1>
          <p>
            Structured pedagogical knowledge attached to canonical academic concepts
            and lessons. This is the layer that turns subject knowledge into effective teaching.
          </p>
        </div>
      </header>
      <section className="admin-panel admin-detail-card">
        <div className={styles.stack}>
          {areas.map(([title, body]) => (
            <article key={title} className={styles.stackCard}>
              <h3>{title}</h3><p>{body}</p>
            </article>
          ))}
        </div>
      </section>
    </div>
  );
}
