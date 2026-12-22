import { tutoringStartingPrice } from "@/lib/public-pricing";
import type { Metadata } from "next";
import Link from "next/link";


export const metadata: Metadata = {
  title: "FAQs",
  description:
    "Questions about MAT courses, the Learning Hub, personalised tutoring, pricing, academic integrity and the Student Portal.",
};


const faqs = [
  [
    "What does My Academic Tutor provide?",
    "My Academic Tutor provides structured academic courses, free Learning Hub resources and personalised one-to-one online tutoring. Learners can follow a complete course, study individual concepts independently or request tutoring for focused or ongoing support.",
  ],
  [
    "How do I start tutoring?",
    "Tell us your subject, academic level, topic, goal and any useful availability. We review the academic context and arrange suitable one-to-one support before you decide whether to proceed.",
  ],
  [
    "How do you choose a tutor?",
    "We review the subject, academic level, specific topic, teaching need and practical fit before arranging suitable tutoring. You do not need to search through a public tutor directory.",
  ],
  [
    "How much does tutoring cost?",
    `One-to-one tutoring starts from ${tutoringStartingPrice} an hour. The exact rate depends on the subject, academic level and specialist requirements, and is confirmed before you decide whether to book.`,
  ],
  [
    "Can I book only one session?",
    "Yes. Tutoring can be used for one focused session, a short series of lessons or regular ongoing support. You do not need to commit to a long-term package before speaking to us.",
  ],
  [
    "Can I get regular weekly lessons?",
    "Yes. Regular one-to-one tutoring can follow your course or module over time, while one-off and short-term support can focus on a particular topic, method or assessment.",
  ],
  [
    "Do you help with exams?",
    "Yes. Exam preparation can combine topic review, exam-style questions, timing, feedback and revision planning. The aim is to improve both understanding and assessment performance.",
  ],
  [
    "Do you support university and Master's students?",
    "MAT currently accepts personalised tutoring enquiries from learners aged 18 and over, including undergraduate, Master's, postgraduate and research-level students. Public learning resources may also cover school-level topics.",
  ],
  [
    "Can you help with dissertations and research?",
    "Yes, within academic-integrity boundaries. Tutors can help learners understand study design, methods, analysis, software, interpretation and methodological reasoning, but assessed work must remain the student's own.",
  ],
  [
    "Can I get help with R, Python, SPSS or Stata?",
    "Yes. Coding and software tutoring focuses on understanding workflows, commands, errors and interpretation so that the learner can reproduce the work independently.",
  ],
  [
    "Will a tutor do my assignment for me?",
    "No. MAT supports learning and academic development. Tutors can explain, demonstrate, review and guide, but assessed work must remain the student's own.",
  ],
  [
    "What is the student learning portal?",
    "Enrolled MAT students can use the private Student Portal to access their assigned courses and learning activity. Tutoring students may also use it for sessions, homework, learning files and support.",
  ],
  [
    "Can I use the Learning Hub without booking tutoring?",
    "Yes. The Learning Hub is available for independent learning and can be used without booking a tutoring session.",
  ],
  [
    "Do you currently tutor students under 18?",
    "No. Personalised tutoring enquiries are currently limited to learners aged 18 and over. Some public Learning Hub resources may cover school-level topics, but under-18 tutoring is not currently being offered.",
  ],
  [
    "Are structured MAT courses available?",
    "Yes. Published MAT courses are available through the public Courses catalogue. Course overview pages are public, while enrolled students access the full learning experience through the Student Portal.",
  ],
];


export default function Page() {
  return (
    <>
      <section className="page-hero compact-hero">

        <div className="shell narrow">

          <div className="eyebrow">
            FREQUENTLY ASKED QUESTIONS
          </div>

          <h1>
            Questions about learning and personalised tutoring.
          </h1>

          <p className="page-lead">
            How MAT courses, independent learning and personalised tutoring
            work, what support is available and what to expect.
          </p>

        </div>

      </section>


      <section className="section">

        <div className="shell narrow faq-list">

          {faqs.map(([q, a]) => (
            <details key={q}>
              <summary>{q}</summary>
              <p>{a}</p>
            </details>
          ))}


          <div className="center-cta">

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
              Request personalised tutoring
            </Link>

          </div>

        </div>

      </section>
    </>
  );
}
