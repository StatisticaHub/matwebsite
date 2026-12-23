import { tutoringStartingPrice } from "@/lib/public-pricing";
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
    "Specialist one-to-one tutoring in quantitative and life sciences, from university study to research-level learning.",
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
              Specialist tutoring for your academic goals.
            </h1>

            <p>
              Bring a difficult concept, module or research method. We match you with a tutor who can help you understand it and practise independently.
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
              <span>From {tutoringStartingPrice}/hour</span>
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
                Tutoring options
              </h2>
            </div>

            <p>
              Choose a focused lesson or ongoing support for your course or research methods.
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
                  View details →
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
                Specialist topics and methods
              </h2>
            </div>

            <p>
              Find support for a specific statistical method, software tool or research topic.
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
          APPROACH
          ============================================================ */}

      <section className="section tutoring-v3-approach">
        <div className="shell tutoring-v3-approach-grid">
          <div>
            <span className="eyebrow">
              OUR TEACHING APPROACH
            </span>

            <h2>
              Learn through practice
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
              Academic integrity policy →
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
            <h2>
              Ready to arrange a lesson?
            </h2>

            <p>
              <Link href="/how-it-works" className="mat-tutoring-process-link">How tutoring works</Link> · No obligation to book.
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
