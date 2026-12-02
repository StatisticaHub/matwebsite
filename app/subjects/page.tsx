import type { Metadata } from "next";
import Link from "next/link";
import { subjects } from "@/lib/tutoring-data";

export const metadata: Metadata = {
  title: "Subjects",
  description: "Explore structured learning, free academic resources and personalised tutoring across mathematics, statistics, science, computing, data science and research methods.",
};

export default function Page() {
  return (
    <>
      <section className="page-hero compact-hero">
        <div className="shell">
          <div className="eyebrow">SUBJECTS</div>
          <h1>Explore subjects through structured learning, clear resources and specialist support.</h1>

          <p className="page-lead">
            Choose a subject to explore the learning available across MAT.
            Published courses, free Learning Hub resources and personalised
            one-to-one tutoring can support different stages of the same
            learning journey.
          </p>

          <div className="button-row">
            <Link
              className="button button-primary button-large"
              href="/courses"
            >
              Explore courses
            </Link>

            <Link
              className="button button-secondary button-large"
              href="/learn"
            >
              Learning Hub
            </Link>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="shell">
          <div className="subject-grid subject-grid-page">
            {subjects.map((subject, index) => (
              <Link key={subject.slug} href={`/subjects/${subject.slug}`} className="subject-card">
                <span className="subject-index">{String(index + 1).padStart(2, "0")}</span>
                <h2>{subject.name}</h2>
                <p>{subject.short}</p>
                <div className="tag-row">{subject.topics.slice(0, 4).map((topic) => <span className="tag" key={topic}>{topic}</span>)}</div>
                <span className="text-link">Explore {subject.name} learning</span>
              </Link>
            ))}
          </div>
          <div className="center-cta">
            <p>
              Need individual help with a subject, course or topic?
            </p>

            <Link
              className="button button-primary"
              href="/find-a-tutor"
            >
              Request personalised tutoring
            </Link>
          </div>
        </div>
      </section>
    </>
  );
}
