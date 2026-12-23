import { tutoringStartingPrice } from "@/lib/public-pricing";
import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = { title: "Frequently Asked Questions", description: "Answers about tutoring, fees, academic integrity, courses and the student portal." };

const groups = [
  { title: "Tutoring and fees", items: [
    ["How do I book tutoring?", "Send an enquiry with your subject, level and learning goals. We check tutor availability and send a recommendation and quote before you decide to book."],
    ["How much does tutoring cost?", `One-to-one tutoring starts at ${tutoringStartingPrice} per hour. The exact fee depends on the academic level, topic and tutor expertise.`, "/pricing", "View tutoring fees"],
    ["Can I book just one lesson?", "Yes. Arrange one focused session, a short series or regular weekly lessons. You do not need to commit to a long-term package."],
    ["Can I study from outside the UK?", "Yes. Online sessions are arranged in English, subject to tutor availability and your time zone. We confirm the quotation currency before you book."],
    ["Who can request tutoring?", "Live tutoring is currently available to learners aged 18 and over, including university students, postgraduates, researchers and adult learners."],
  ] },
  { title: "Academic support", items: [
    ["Which subjects do you teach?", "Our main specialisms are statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology.", "/subjects", "Explore subjects"],
    ["Can I prepare for an exam?", "Yes. Sessions can include topic revision, exam-style questions, feedback and revision planning."],
    ["Can you help with R, Python, SPSS or Stata?", "Yes. Tutors can explain software workflows, help you understand errors and interpret results so you can reproduce the work yourself."],
    ["Can you help with a dissertation or assignment?", "We teach research methods, analysis and interpretation, but do not complete assessed work on your behalf.", "/academic-integrity", "Read our academic integrity policy"],
  ] },
  { title: "Courses and learning resources", items: [
    ["What is the difference between courses and tutoring?", "Courses provide structured modules and lessons. Tutoring is live, one-to-one teaching tailored to your requirements.", "/courses", "Browse courses"],
    ["Can I use the Learning Hub without booking tutoring?", "Yes. Public Learning Hub resources are available for independent study.", "/learn", "Browse free resources"],
    ["How do I access my learning materials?", "Sign in to the Student Portal to access assigned courses, sessions, homework and materials made available by your tutor.", "/portal/login", "Student login"],
  ] },
];
export default function Page() {
  return <>
    <section className="page-hero compact-hero"><div className="shell narrow"><h1>Frequently asked questions</h1><p className="page-lead">Find answers about booking, academic support and learning with MAT.</p></div></section>
    <section className="section"><div className="shell narrow mat-faq-groups">
      {groups.map(group=><section key={group.title} className="faq-list"><h2>{group.title}</h2>{group.items.map(([question,answer,href,label])=><details key={question}><summary>{question}</summary><p>{answer}{href && <> <Link className="text-link" href={href}>{label}</Link>.</>}</p></details>)}</section>)}
      <div className="center-cta"><Link className="button button-primary" href="/find-a-tutor#tutoring-enquiry">Request tutoring</Link><Link className="button button-secondary" href="/contact">Contact us</Link></div>
    </div></section>
  </>;
}
