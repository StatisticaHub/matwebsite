import type { Metadata } from "next";
import Link from "next/link";
import { coreSubjects } from "@/lib/tutoring-data";
import { coreSubjectContent } from "@/lib/core-subject-content";

export const metadata: Metadata = {
  title: "Academic subjects",
  description: "Explore specialist tutoring in statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology for adult learners.",
};

export default function Page() {
  return <div className="mat2-public mat-subject-page">
    <section className="mat-subject-hero"><div className="mat2-shell">
      <h1>Academic subjects</h1>
      <p className="mat2-lead">Explore six connected disciplines, from university foundations to advanced research skills.</p>
    </div></section>
    <section className="mat2-section"><div className="mat2-shell mat-subject-directory">
      {coreSubjects.map((subject, index) => <article key={subject.slug}>
        <span className="mat-subject-number" aria-hidden="true">0{index + 1}</span>
        <div><h2><Link href={`/subjects/${subject.slug}`}>{subject.name}</Link></h2><p>{coreSubjectContent[subject.slug].headline}</p></div>
        <div><ul>{coreSubjectContent[subject.slug].areas.map((area) => <li key={area.title}>{area.title}</li>)}</ul><Link href={`/subjects/${subject.slug}`} className="mat2-text-link">Explore {subject.name.toLowerCase()} <span aria-hidden="true">↗</span></Link></div>
      </article>)}
      <div className="mat-subject-directory-help"><p>Not sure which discipline fits your topic?</p><Link className="mat2-primary" href="/find-a-tutor">Request tutoring</Link></div>
    </div></section>
  </div>;
}
