import type { Metadata } from "next";
import Link from "next/link";


export const metadata: Metadata = {
  title: "About",
  description:
    "My Academic Tutor combines structured academic courses, free educational resources and personalised one-to-one tutoring in one learning environment.",
};


export default function Page() {
  return (
    <>
      <section className="page-hero compact-hero">
        <div className="shell narrow">

          <div className="eyebrow">
            ABOUT MY ACADEMIC TUTOR
          </div>

          <h1>
            An education platform built around understanding.
          </h1>

          <p className="page-lead">
            My Academic Tutor brings structured courses, independent learning
            and personalised teaching together. Students can follow complete
            academic pathways, explore individual learning resources and work
            one-to-one with a tutor when they need deeper explanation, guided
            practice, feedback or individual support.
          </p>

        </div>
      </section>


      <section className="section">
        <div className="shell two-col">

          <div>

            <div className="eyebrow">
              WHAT MAT IS
            </div>

            <h2>
              More than one route to understanding.
            </h2>

            <p>
              Different students need different kinds of support at different
              stages. Sometimes a clear explanation or worked example is enough.
              Sometimes regular guided practice is useful. At other times,
              personalised teaching is the most effective next step.
            </p>

            <p>
              MAT brings structured courses, free educational resources and
              personalised tutoring into one learning environment so students can
              move between complete academic pathways, independent study and more
              direct support when they need it.
            </p>

          </div>


          <div className="quote-card">

            <div className="eyebrow">
              OUR STANDARD
            </div>

            <strong>
              Good education should leave the learner more capable of working
              independently.
            </strong>

            <p>
              Whether someone is following a course, reading a guide or
              working with a tutor, the objective is stronger understanding,
              better reasoning and skills they can use independently.
            </p>

          </div>

        </div>
      </section>


      <section className="section section-soft">

        <div className="shell">

          <div className="eyebrow">
            THE MAT LEARNING MODEL
          </div>

          <h2>
            Learn independently. Practise properly. Get support when you need it.
          </h2>


          <div className="learning-grid">

            <article>

              <strong>
                Structured courses
              </strong>

              <p>
                Reviewed MAT courses organise substantial lessons into complete
                academic pathways that learners can follow systematically.
              </p>

            </article>


            <article>

              <strong>
                Personalised tutoring
              </strong>

              <p>
                One-to-one teaching provides individual explanation, guided
                practice, feedback and continuity around the student's actual
                course and learning needs.
              </p>

            </article>


            <article>

              <strong>
                Free learning
              </strong>

              <p>
                Learning Hub guides and explanations help learners understand
                individual concepts and explore subjects independently.
              </p>

            </article>


            <article>

              <strong>
                Ongoing learning support
              </strong>

              <p>
                Active tutoring students can use a private learning space for
                sessions, homework, resources, progress and support.
              </p>

            </article>

          </div>

        </div>
      </section>


      <section className="section">

        <div className="shell two-col">

          <div>

            <div className="eyebrow">
              EDUCATION FIRST
            </div>

            <h2>
              The product is learning, not access to a tutor list.
            </h2>

            <p>
              MAT is designed around what the learner is trying to understand
              or achieve. The right next step might be a structured course, a
              focused Learning Hub guide or personalised teaching.
            </p>

            <p>
              These routes are designed to work together so students can move
              between structured learning, independent study and one-to-one
              support as their needs change.
            </p>

          </div>


          <div>

            <div className="eyebrow">
              START LEARNING
            </div>

            <h2>
              Start with what you need today.
            </h2>

            <p>
              Explore a published MAT course, use the Learning Hub for a
              focused concept, or request personalised tutoring for a subject or
              academic problem that needs individual attention.
            </p>

            <div className="button-row">

              <Link
                className="button button-primary"
                href="/courses"
              >
                Explore courses
              </Link>

              <Link
                className="button button-secondary"
                href="/learn"
              >
                Learning Hub
              </Link>

              <Link
                className="button button-secondary"
                href="/find-a-tutor"
              >
                Request tutoring
              </Link>

            </div>

          </div>

        </div>
      </section>
    </>
  );
}
