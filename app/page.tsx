import Link from "next/link";

import TestimonialCard from "@/components/TestimonialCard";
import TrackedLink from "@/components/TrackedLink";

import { getApprovedTestimonials } from "@/lib/testimonials";
import { subjects } from "@/lib/tutoring-data";
import { resources } from "@/lib/resources";

export const dynamic = "force-dynamic";

export default async function HomePage() {
  const approvedTestimonials = await getApprovedTestimonials({
    featuredFirst: true,
    limit: 30,
  });

  const homepageTestimonialNames = [
    "Rajvi Shah",
    "Darshan Patil",
    "Sercan Gokdemir",
  ];

  const preferredTestimonials = homepageTestimonialNames
    .map((name) =>
      approvedTestimonials.find(
        (testimonial) =>
          testimonial.display_name.trim().toLowerCase() ===
          name.toLowerCase(),
      ),
    )
    .filter(
      (testimonial): testimonial is (typeof approvedTestimonials)[number] =>
        Boolean(testimonial),
    );

  const fallbackTestimonials = approvedTestimonials.filter(
    (testimonial) =>
      !preferredTestimonials.some(
        (preferred) => preferred.id === testimonial.id,
      ),
  );

  const testimonials = [
    ...preferredTestimonials,
    ...fallbackTestimonials,
  ].slice(0, 3);

  return (
    <>
      {/* ============================================================
          HERO
          ============================================================ */}

      <section className="home-v2-hero">
        <div className="shell home-v2-hero-grid">

          <div className="home-v2-hero-copy">

            <span className="home-v2-kicker">
              STRUCTURED LEARNING · SPECIALIST TUTORING
            </span>

            <h1>
              Learn difficult quantitative and technical subjects
              <span> properly.</span>
            </h1>

            <p>
              Structured courses, free academic learning and specialist
              one-to-one tutoring across statistics, mathematics, data science,
              bioinformatics, computer science and research methods.
            </p>


            <div className="home-v2-actions">

              <Link
                href="/courses"
                className="button button-primary button-large"
              >
                Explore courses
              </Link>

              <Link
                href="/find-a-tutor"
                className="button button-secondary button-large"
              >
                Get 1:1 tutoring
              </Link>

              <Link
                href="/portal/login"
                className="home-v2-text-action"
              >
                Continue learning
                <span>→</span>
              </Link>

            </div>


            <div className="home-v2-trust">
              <span>Structured academic pathways</span>
              <span>Specialist 1:1 teaching</span>
              <span>University to research level</span>
            </div>

          </div>


          <aside className="home-v2-hero-card">

            <span className="home-v2-card-kicker">
              ONE LEARNING SYSTEM
            </span>

            <h2>
              Start independently. Add teaching when you need it.
            </h2>

            <p>
              MAT connects self-directed learning, structured courses and
              personalised tutoring instead of treating them as separate
              experiences.
            </p>


            <div className="home-v2-principles">

              <div>
                <span>01</span>

                <div>
                  <strong>
                    Learn
                  </strong>

                  <p>
                    Use courses and clear academic explanations to build the
                    foundation.
                  </p>
                </div>
              </div>


              <div>
                <span>02</span>

                <div>
                  <strong>
                    Get support
                  </strong>

                  <p>
                    Work with a specialist tutor when a concept, method or
                    application needs personalised teaching.
                  </p>
                </div>
              </div>


              <div>
                <span>03</span>

                <div>
                  <strong>
                    Keep progressing
                  </strong>

                  <p>
                    Continue through your MAT course, lessons, assignments and
                    tutoring in one learning environment.
                  </p>
                </div>
              </div>

            </div>

          </aside>

        </div>
      </section>

      {/* ============================================================
          THREE LEARNING JOURNEYS
          ============================================================ */}

      <section className="section home-platform-journeys">
        <div className="shell">

          <div className="home-v2-section-heading">

            <div>
              <span className="home-v2-kicker">
                CHOOSE HOW YOU WANT TO LEARN
              </span>

              <h2>
                One platform, three simple ways to begin.
              </h2>
            </div>

            <p>
              Start with structured learning, ask for personalised tutoring,
              or return to the course you are already studying.
            </p>

          </div>


          <div className="home-platform-journey-grid">

            <Link
              href="/courses"
              className="home-platform-journey-card"
            >
              <span>01</span>

              <h3>
                Learn independently
              </h3>

              <p>
                Follow structured MAT courses and build understanding lesson
                by lesson at your own pace.
              </p>

              <strong>
                Explore courses →
              </strong>
            </Link>


            <Link
              href="/find-a-tutor"
              className="home-platform-journey-card"
            >
              <span>02</span>

              <h3>
                Learn with a tutor
              </h3>

              <p>
                Get specialist one-to-one teaching adapted to your subject,
                course and current learning problem.
              </p>

              <strong>
                Get 1:1 tutoring →
              </strong>
            </Link>


            <Link
              href="/portal/login"
              className="home-platform-journey-card"
            >
              <span>03</span>

              <h3>
                Continue learning
              </h3>

              <p>
                Return to your MAT courses, tutoring sessions and assignments
                from your private learning portal.
              </p>

              <strong>
                Open student portal →
              </strong>
            </Link>

          </div>

        </div>
      </section>


      {/* ============================================================
          LEVELS
          ============================================================ */}

      <section className="home-v2-level-bar">
        <div className="shell">
          <span className="home-v2-level-label">
            SUPPORT ACROSS YOUR EDUCATION
          </span>

          <div className="home-v2-levels">
            <Link href="/levels/school-secondary">
              Secondary
            </Link>

            <Link href="/levels/gcse-igcse">
              GCSE / IGCSE
            </Link>

            <Link href="/levels/a-level-ib">
              A-Level / IB
            </Link>

            <Link href="/levels/undergraduate">
              Undergraduate
            </Link>

            <Link href="/levels/masters">
              Master&apos;s
            </Link>

            <Link href="/levels/phd-research">
              PhD & research
            </Link>
          </div>
        </div>
      </section>

      {/* ============================================================
          EDUCATIONAL MODEL
          ============================================================ */}

      <section className="section home-v2-learning">
        <div className="shell">
          <div className="home-v2-section-heading">
            <div>
              <span className="home-v2-kicker">
                LEARN IN THE WAY THAT FITS YOU
              </span>

              <h2>
                Learn independently, follow a structured pathway or work one-to-one.
              </h2>
            </div>

            <p>
              Use MAT as a place to learn independently, develop
              technical skills and access one-to-one teaching when
              deeper explanation or feedback would help.
            </p>
          </div>

          <div className="home-v2-learning-grid">
            <article>
              <span className="home-v2-card-number">01</span>

              <h3>Learn concepts clearly</h3>

              <p>
                Read free explanations and study guides designed to
                make difficult academic ideas more approachable.
              </p>

              <Link href="/learn">
                Visit the learning hub →
              </Link>
            </article>

            <article>
              <span className="home-v2-card-number">02</span>

              <h3>Practise the method</h3>

              <p>
                Move from reading an explanation to solving,
                interpreting and applying ideas in realistic
                academic problems.
              </p>

              <Link href="/subjects">
                Explore subjects →
              </Link>
            </article>

            <article>
              <span className="home-v2-card-number">03</span>

              <h3>Work one-to-one</h3>

              <p>
                Get live teaching, guided practice and feedback
                centred on your course, current level and learning
                goals.
              </p>

              <Link href="/tutoring">
                Explore tutoring →
              </Link>
            </article>
          </div>
        </div>
      </section>

      {/* ============================================================
          SUBJECTS
          ============================================================ */}

      <section className="section home-v2-subject-section">
        <div className="shell">
          <div className="home-v2-section-heading">
            <div>
              <span className="home-v2-kicker">
                SUBJECTS
              </span>

              <h2>
                From core academic study to advanced quantitative
                and technical work.
              </h2>
            </div>

            <Link
              href="/subjects"
              className="home-v2-section-link"
            >
              View every subject →
            </Link>
          </div>

          <div className="home-v2-subject-grid">
            {subjects.slice(0, 6).map((subject, index) => (
              <Link
                key={subject.slug}
                href={`/subjects/${subject.slug}`}
                className="home-v2-subject-card"
              >
                <span>
                  {String(index + 1).padStart(2, "0")}
                </span>

                <h3>{subject.name}</h3>

                <p>{subject.short}</p>

                <strong>
                  Explore subject
                  <i>→</i>
                </strong>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* ============================================================
          HOW TUTORING WORKS
          ============================================================ */}

      <section className="section home-v2-process">
        <div className="shell home-v2-process-layout">
          <div className="home-v2-process-copy">
            <span className="home-v2-kicker">
              PERSONALISED TUTORING
            </span>

            <h2>
              Start with the academic problem, not a directory of
              tutor profiles.
            </h2>

            <p>
              Tell us what you are studying and where you need help.
              We review the academic context and organise suitable
              one-to-one support around it.
            </p>

            <div className="home-v2-price-note">
              Tutoring from <strong>£20/hour</strong>
              <small>
                Your rate is confirmed before tutoring is arranged.
              </small>
            </div>

            <TrackedLink
              href="/find-a-tutor"
              className="button button-primary"
              trackingId="home_v2_process_request"
            >
              Tell us what you need help with
            </TrackedLink>
          </div>

          <div className="home-v2-process-steps">
            <article>
              <span>1</span>

              <div>
                <h3>Tell us what you are studying</h3>
                <p>
                  Share your subject, level, topic and learning
                  goal.
                </p>
              </div>
            </article>

            <article>
              <span>2</span>

              <div>
                <h3>We review the academic context</h3>
                <p>
                  We consider the required depth, teaching need and
                  practical fit.
                </p>
              </div>
            </article>

            <article>
              <span>3</span>

              <div>
                <h3>Start focused one-to-one learning</h3>
                <p>
                  Your tutor explains, demonstrates and practises
                  the material with you.
                </p>
              </div>
            </article>

            <article>
              <span>4</span>

              <div>
                <h3>Build continuity and progress</h3>
                <p>
                  Sessions can follow your course and develop skills
                  over time.
                </p>
              </div>
            </article>
          </div>
        </div>
      </section>

      {/* ============================================================
          WHY STUDENTS CHOOSE MAT
          ============================================================ */}

      <section className="section home-v2-trust-section">

        <div className="shell">

          <div className="home-v2-section-heading">

            <div>

              <span className="home-v2-kicker">
                MORE THAN A SINGLE LESSON
              </span>

              <h2>
                Tutoring built around clarity, continuity and responsible support.
              </h2>

            </div>


            <p>
              MAT combines personalised one-to-one teaching with clear
              expectations, ongoing learning records and a private student
              workspace.
            </p>

          </div>


          <div className="home-v2-trust-grid">

            <article>

              <span className="home-v2-trust-number">
                01
              </span>

              <h3>
                Matched to the academic need
              </h3>

              <p>
                We review the subject, academic level, topic, teaching need and
                practical fit before arranging tutoring.
              </p>

              <Link href="/tutors">
                How tutor matching works →
              </Link>

            </article>


            <article>

              <span className="home-v2-trust-number">
                02
              </span>

              <h3>
                One private learning space
              </h3>

              <p>
                Active tutoring students can keep sessions, homework, learning
                files, progress and support in their private MAT learning portal.
              </p>

              <Link href="/how-it-works">
                See how tutoring works →
              </Link>

            </article>


            <article>

              <span className="home-v2-trust-number">
                03
              </span>

              <h3>
                Clear pricing before you book
              </h3>

              <p>
                One-to-one tutoring starts from £20 an hour. The exact rate and
                proposed support are confirmed before you decide whether to proceed.
              </p>

              <Link href="/pricing">
                See pricing →
              </Link>

            </article>


            <article>

              <span className="home-v2-trust-number">
                04
              </span>

              <h3>
                Academically responsible support
              </h3>

              <p>
                Tutors can explain, demonstrate and guide your practice, while
                assessed work and academic submissions remain your own.
              </p>

              <Link href="/academic-integrity">
                Academic integrity →
              </Link>

            </article>

          </div>

        </div>

      </section>


      {/* ============================================================
          TESTIMONIALS
          ============================================================ */}

      {testimonials.length ? (
        <section className="section home-v2-testimonials">
          <div className="shell">
            <div className="home-v2-section-heading">
              <div>
                <span className="home-v2-kicker">
                  STUDENT EXPERIENCES
                </span>

                <h2>
                  What students say about learning with MAT.
                </h2>
              </div>

              <Link
                href="/testimonials"
                className="home-v2-section-link"
              >
                Read all feedback →
              </Link>
            </div>

            <div className="testimonial-grid testimonial-grid-home">
              {testimonials.map((item) => (
                <TestimonialCard
                  key={item.id}
                  testimonial={item}
                />
              ))}
            </div>
          </div>
        </section>
      ) : null}

      {/* ============================================================
          LEARNING HUB
          ============================================================ */}

      <section className="section home-v2-resource-section">
        <div className="shell">
          <div className="home-v2-section-heading">
            <div>
              <span className="home-v2-kicker">
                FREE LEARNING HUB
              </span>

              <h2>
                Start learning before you ever book a lesson.
              </h2>

              <p>
                Read clear explanations across statistics,
                mathematics, data science and research methods.
              </p>
            </div>

            <Link
              href="/learn"
              className="home-v2-section-link"
            >
              Browse all learning →
            </Link>
          </div>

          <div className="home-v2-resource-grid">
            {resources.slice(0, 3).map((resource) => (
              <Link
                href={`/learn/${resource.slug}`}
                key={resource.slug}
                className="home-v2-resource-card"
              >
                <span>{resource.category}</span>

                <h3>{resource.title}</h3>

                <p>{resource.description}</p>

                <small>
                  {resource.readTime} read
                  <strong>→</strong>
                </small>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* ============================================================
          FINAL CTA
          ============================================================ */}

      <section className="home-v2-final">
        <div className="shell">
          <div className="home-v2-final-card">
            <div>
              <span className="home-v2-kicker">
                WHEN YOU NEED MORE THAN A GUIDE
              </span>

              <h2>
                Get one-to-one teaching built around what you are
                learning now.
              </h2>

              <p>
                Tell us the subject, your academic level and the
                problem you want to understand. We will review your
                requirements and organise the next step.
              </p>
            </div>

            <div className="home-v2-final-actions">
              <TrackedLink
                href="/find-a-tutor"
                className="button button-light button-large"
                trackingId="home_v2_final_request"
              >
                Request tutoring
              </TrackedLink>

              <Link href="/how-it-works">
                How MAT works →
              </Link>
            </div>
          </div>
        </div>
      </section>

      <div
        className="home-v2-mobile-cta"
        aria-label="Request tutoring"
      >
        <TrackedLink
          href="/find-a-tutor"
          className="button button-primary"
          trackingId="home_v2_mobile_request"
        >
          Request tutoring
        </TrackedLink>
      </div>
    </>
  );
}
