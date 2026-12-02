import type { Metadata } from "next";
import Link from "next/link";


export const metadata: Metadata = {
  title: "Academic Courses",
  description:
    "Explore structured My Academic Tutor learning pathways across statistics, mathematics, data science, bioinformatics, computer science and research methods.",
};


const courseAreas = [
  {
    title: "Statistics",
    href: "/subjects/statistics",
    description:
      "Probability, distributions, inference, regression, modelling and advanced statistical reasoning.",
  },
  {
    title: "Mathematics",
    href: "/subjects/mathematics",
    description:
      "Foundations through calculus, analysis, algebra and mathematical problem-solving.",
  },
  {
    title: "Data Science",
    href: "/subjects/data-science",
    description:
      "Data analysis, programming, modelling and computational workflows.",
  },
  {
    title: "Bioinformatics",
    href: "/subjects/bioinformatics",
    description:
      "Genomics, biological data analysis and computational research methods.",
  },
  {
    title: "Computer Science",
    href: "/subjects/computer-science",
    description:
      "Programming, computational thinking and technical foundations.",
  },
  {
    title: "Research Methods",
    href: "/subjects/research-methods",
    description:
      "Study design, quantitative reasoning, analysis and research interpretation.",
  },
];


export default function CoursesPage() {
  return (
    <>
      <section className="page-hero courses-public-hero">
        <div className="shell narrow">
          <div className="eyebrow">
            MAT COURSES
          </div>

          <h1>
            Structured courses for difficult quantitative and technical subjects.
          </h1>

          <p className="page-lead">
            Build understanding systematically through organised modules,
            lessons and academic pathways. Use MAT independently, or combine
            your course with one-to-one tutoring when you need personalised
            explanation.
          </p>

          <div className="button-row">
            <Link
              href="#course-areas"
              className="button button-primary button-large"
            >
              Explore course areas
            </Link>

            <Link
              href="/portal/login"
              className="button button-secondary button-large"
            >
              Continue learning
            </Link>
          </div>
        </div>
      </section>


      <section
        className="section courses-public-section"
        id="course-areas"
      >
        <div className="shell">
          <div className="section-head">
            <div>
              <div className="eyebrow">
                COURSE AREAS
              </div>

              <h2>
                Choose the subject you want to study.
              </h2>

              <p>
                Each subject pathway brings together structured MAT courses,
                academic concepts and related learning resources.
              </p>
            </div>
          </div>

          <div className="courses-public-grid">
            {courseAreas.map(
              (area) => (
                <Link
                  href={area.href}
                  key={area.href}
                  className="courses-public-card"
                >
                  <span>
                    Structured learning
                  </span>

                  <h3>
                    {area.title}
                  </h3>

                  <p>
                    {area.description}
                  </p>

                  <strong>
                    Explore courses →
                  </strong>
                </Link>
              ),
            )}
          </div>
        </div>
      </section>


      <section className="section section-soft">
        <div className="shell courses-public-choice">
          <div>
            <div className="eyebrow">
              LEARN YOUR WAY
            </div>

            <h2>
              Study independently or add specialist teaching when you need it.
            </h2>

            <p>
              MAT courses give you the structured path. The Learning Hub gives
              you free explanations. One-to-one tutoring gives you personalised
              teaching around the parts that need more attention.
            </p>
          </div>

          <div className="courses-public-choice-actions">
            <Link
              href="/learn"
              className="button button-secondary"
            >
              Browse free learning
            </Link>

            <Link
              href="/find-a-tutor"
              className="button button-primary"
            >
              Get 1:1 tutoring
            </Link>
          </div>
        </div>
      </section>
    </>
  );
}
