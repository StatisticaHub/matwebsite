import type { Metadata } from "next";
import Link from "next/link";

import TrackedLink from "@/components/TrackedLink";
import { tutoringServices } from "@/lib/tutoring-services";
import { highIntentTutoringPages } from "@/lib/high-intent-tutoring";

const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export const metadata: Metadata = {
  title: "Personalised Online Tutoring",
  description:
    "Specialist one-to-one tutoring for university study, exams, statistics, coding, data analysis and research methods.",
  alternates: {
    canonical: `${siteUrl}/tutoring`,
  },
};

export default function Page() {
  return (
    <>
      {/* ============================================================
          HERO
          ============================================================ */}

      <section className="tutoring-v3-hero">
        <div className="shell tutoring-v3-hero-grid">
          <div className="tutoring-v3-hero-copy">
            <span className="eyebrow">
              PERSONALISED ONE-TO-ONE TUTORING
            </span>

            <h1>
              Understand difficult material with specialist teaching built
              around what you are studying.
            </h1>

            <p>
              Bring the topic, method, software problem or course material that
              is not clicking. MAT arranges focused one-to-one teaching around
              your academic level, current goal and learning needs.
            </p>

            <div className="button-row">
              <TrackedLink
                href="/find-a-tutor"
                className="button button-primary button-large"
                trackingId="tutoring_v3_hero"
              >
                Request tutoring
              </TrackedLink>

              <Link
                href="/subjects"
                className="button button-secondary button-large"
              >
                Explore subjects
              </Link>
            </div>

            <div className="tutoring-v3-hero-facts">
              <span>From £20/hour</span>
              <span>Online 1:1 teaching</span>
              <span>University to research level</span>
            </div>
          </div>

          <aside className="tutoring-v3-hero-panel">
            <span className="tutoring-v3-panel-label">
              WHAT A SESSION CAN DO
            </span>

            <div className="tutoring-v3-panel-list">
              <div>
                <span>01</span>
                <p>
                  <strong>Explain the difficult part</strong>
                  Break down concepts, assumptions and methods clearly.
                </p>
              </div>

              <div>
                <span>02</span>
                <p>
                  <strong>Work through examples</strong>
                  Practise the method with guided questions and feedback.
                </p>
              </div>

              <div>
                <span>03</span>
                <p>
                  <strong>Build independence</strong>
                  Leave knowing how to approach the next problem yourself.
                </p>
              </div>
            </div>
          </aside>
        </div>
      </section>

      {/* ============================================================
          HOW IT WORKS
          ============================================================ */}

      <section className="section tutoring-v3-process">
        <div className="shell">
          <div className="tutoring-v3-section-head">
            <div>
              <span className="eyebrow">
                HOW TUTORING WORKS
              </span>

              <h2>
                Start with the academic problem.
              </h2>
            </div>

            <p>
              You do not need to search through tutor profiles. Tell us what you
              are studying and where you need help; we review the requirement
              and arrange suitable support.
            </p>
          </div>

          <div className="tutoring-v3-process-grid">
            <article>
              <span>01</span>
              <h3>Tell us what you are studying</h3>
              <p>
                Share the subject, academic level, topic and what you want to
                understand or improve.
              </p>
            </article>

            <article>
              <span>02</span>
              <h3>We review the learning need</h3>
              <p>
                We consider the required depth, teaching need, availability and
                practical fit.
              </p>
            </article>

            <article>
              <span>03</span>
              <h3>Start focused one-to-one learning</h3>
              <p>
                Work through explanations, examples, questions and practice
                with your tutor online.
              </p>
            </article>
          </div>
        </div>
      </section>

      {/* ============================================================
          WAYS TO USE TUTORING
          ============================================================ */}

      <section className="section tutoring-v3-services">
        <div className="shell">
          <div className="tutoring-v3-section-head">
            <div>
              <span className="eyebrow">
                WAYS TO USE TUTORING
              </span>

              <h2>
                Choose support around the goal you have now.
              </h2>
            </div>

            <p>
              Tutoring can be a single focused intervention or continue
              alongside a course, module, project or research programme.
            </p>
          </div>

          <div className="tutoring-v3-service-grid">
            {tutoringServices.map((service, index) => (
              <Link
                href={`/tutoring/${service.slug}`}
                key={service.slug}
                className="tutoring-v3-service-card"
              >
                <span>
                  {String(index + 1).padStart(2, "0")}
                </span>

                <h3>{service.title}</h3>

                <p>{service.short}</p>

                <strong>
                  Explore support →
                </strong>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* ============================================================
          SPECIALIST AREAS
          ============================================================ */}

      <section className="section tutoring-v3-specialist">
        <div className="shell">
          <div className="tutoring-v3-section-head">
            <div>
              <span className="eyebrow">
                SPECIALIST SUPPORT
              </span>

              <h2>
                Looking for help with a specific method or technical area?
              </h2>
            </div>

            <p>
              Explore focused support in statistics, quantitative methods,
              software, data science and research.
            </p>
          </div>

          <div className="tutoring-v3-specialist-grid">
            {highIntentTutoringPages.map((page) => (
              <Link
                href={`/tutoring/${page.slug}`}
                key={page.slug}
              >
                <span>{page.title}</span>
                <strong>→</strong>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* ============================================================
          MAT ECOSYSTEM
          ============================================================ */}

      <section className="section tutoring-v3-ecosystem">
        <div className="shell tutoring-v3-ecosystem-grid">
          <div>
            <span className="eyebrow">
              MORE THAN TUTORING
            </span>

            <h2>
              Use the amount of structure and support that fits your learning.
            </h2>

            <p>
              Tutoring is one part of MAT. You can also follow a complete
              academic course or study an individual concept independently in
              the Learning Hub.
            </p>
          </div>

          <div className="tutoring-v3-learning-links">
            <Link href="/courses">
              <span>STRUCTURED LEARNING</span>
              <strong>Explore MAT courses</strong>
              <small>
                Follow complete academic pathways lesson by lesson.
              </small>
              <b>Explore courses →</b>
            </Link>

            <Link href="/learn">
              <span>INDEPENDENT LEARNING</span>
              <strong>Use the Learning Hub</strong>
              <small>
                Review concepts, methods and technical ideas independently.
              </small>
              <b>Browse Learning Hub →</b>
            </Link>
          </div>
        </div>
      </section>

      {/* ============================================================
          APPROACH
          ============================================================ */}

      <section className="section tutoring-v3-approach">
        <div className="shell tutoring-v3-approach-grid">
          <div>
            <span className="eyebrow">
              OUR TEACHING APPROACH
            </span>

            <h2>
              The aim is to understand it, not simply get through it.
            </h2>
          </div>

          <div>
            <p>
              A tutor can change the explanation, work through another example,
              question your reasoning and adapt the session to what you have
              actually understood.
            </p>

            <p>
              Tutors explain and guide your practice while assessed work,
              dissertations and academic submissions remain your own.
            </p>

            <Link
              href="/academic-integrity"
              className="text-link"
            >
              Read our academic integrity approach →
            </Link>
          </div>
        </div>
      </section>

      {/* ============================================================
          FINAL CTA
          ============================================================ */}

      <section className="tutoring-v3-final">
        <div className="shell tutoring-v3-final-inner">
          <div>
            <span>
              READY TO START?
            </span>

            <h2>
              Tell us what you are studying and where you need help.
            </h2>

            <p>
              Tutoring starts from £20 an hour. We confirm the proposed tutor,
              format and exact rate before you decide whether to book.
            </p>
          </div>

          <TrackedLink
            href="/find-a-tutor"
            className="button button-light button-large"
            trackingId="tutoring_v3_footer"
          >
            Request tutoring
          </TrackedLink>
        </div>
      </section>
    </>
  );
}
