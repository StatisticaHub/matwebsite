import Link from "next/link";
import TrackedLink from "@/components/TrackedLink";
import { coreSubjectContent } from "@/lib/core-subject-content";
import { coreSubjects, type Subject } from "@/lib/tutoring-data";
import { tutoringStartingPrice } from "@/lib/public-pricing";
import type { Resource } from "@/lib/resources";

type Course = {
  id: string;
  slug: string;
  code: string;
  title: string;
  description: string | null;
  academic_level: "undergraduate" | "postgraduate";
};

export default function MatSubjectPage({ subject, courses, resources }: {
  subject: Subject;
  courses: Course[];
  resources: Resource[];
}) {
  const content = coreSubjectContent[subject.slug];
  const request = `/find-a-tutor?subject=${encodeURIComponent(subject.name)}`;
  return (
    <div className="mat2-public mat-subject-page">
      <section className="mat-subject-hero">
        <div className="mat2-shell">
          <nav className="mat-subject-breadcrumb" aria-label="Breadcrumb"><Link href="/subjects">Subjects</Link><span aria-hidden="true">/</span><span aria-current="page">{subject.name}</span></nav>
          <div className="mat-subject-hero-grid">
            <div>
              <p className="mat2-kicker">{subject.name} tutoring</p>
              <h1>{content.headline}</h1>
              <p className="mat2-lead">{content.introduction}</p>
              <div className="mat2-actions">
                <TrackedLink href={request} className="mat2-primary" trackingId={`subject_${subject.slug}_hero`}>Request tutoring</TrackedLink>
                <Link href="#subject-topics" className="mat2-secondary">Explore topics</Link>
              </div>
              <p className="mat-subject-facts">From {tutoringStartingPrice}/hour · Online · Ages 18+ · <Link href="/pricing">View fees</Link></p>
            </div>
            <aside className="mat-subject-index" aria-label="Study options">
              <h2>Study options</h2>
              <dl>
                <div><dt>Undergraduate</dt><dd>Core modules, problem sheets and exam preparation.</dd></div>
                <div><dt>Postgraduate</dt><dd>Advanced methods and independent learning.</dd></div>
                <div><dt>Research &amp; professional</dt><dd>Specialist concepts and practical skills, subject to availability.</dd></div>
              </dl>
              <Link href="/how-it-works">How tutoring works <span aria-hidden="true">↗</span></Link>
            </aside>
          </div>
        </div>
      </section>
      <section id="subject-topics" className="mat2-section mat-subject-topics">
        <div className="mat2-shell mat-subject-section-grid">
          <div><h2>Topics you can explore</h2><p>Explore these topic areas and tell us what you need. Teaching is tailored to your level, goals and suitable tutor availability.</p></div>
          <div className="mat-subject-rows">
            {content.areas.map((area, index) => <article key={area.title}><span className="mat-subject-number" aria-hidden="true">0{index + 1}</span><div><h3>{area.title}</h3><p>{area.detail}</p></div></article>)}
          </div>
        </div>
      </section>
      <section className="mat2-section mat-subject-outcomes">
        <div className="mat2-shell mat-subject-section-grid">
          <div><h2>Skills to develop</h2><p>Work towards independent understanding rather than outsourcing assessed work.</p><Link href="/academic-integrity" className="mat2-text-link">Academic integrity <span aria-hidden="true">↗</span></Link></div>
          <ul>{content.outcomes.map((outcome) => <li key={outcome}>{outcome}</li>)}</ul>
        </div>
      </section>
      {courses.length > 0 && <section className="mat2-section"><div className="mat2-shell"><div className="mat-subject-heading"><h2>Related courses</h2><Link href="/courses" className="mat2-text-link">All courses ↗</Link></div><div className="mat-subject-resource-grid">{courses.map((course) => <Link key={course.id} href={`/courses/${course.slug}`} className="mat-subject-resource"><span>{course.academic_level === "undergraduate" ? "Undergraduate" : "Postgraduate"} · {course.code}</span><h3>{course.title}</h3>{course.description && <p>{course.description}</p>}<strong>View course outline ↗</strong></Link>)}</div></div></section>}
      {resources.length > 0 && <section className="mat2-section mat-subject-resources"><div className="mat2-shell"><div className="mat-subject-heading"><h2>Free learning resources</h2><Link href="/learn" className="mat2-text-link">Learning Hub ↗</Link></div><div className="mat-subject-resource-grid">{resources.map((resource) => <Link key={resource.slug} href={`/learn/${resource.slug}`} className="mat-subject-resource"><span>{resource.category} · {resource.readTime} read</span><h3>{resource.title}</h3><p>{resource.description}</p><strong>Read guide ↗</strong></Link>)}</div></div></section>}
      <section className="mat2-section mat-subject-next"><div className="mat2-shell mat-subject-section-grid"><div><h2>Explore another subject</h2><p>Connect your learning across the quantitative and life sciences.</p></div><nav aria-label="Other subjects">{coreSubjects.filter((item) => item.slug !== subject.slug).map((item) => <Link key={item.slug} href={`/subjects/${item.slug}`}>{item.name}<span aria-hidden="true">↗</span></Link>)}</nav></div></section>
    </div>
  );
}
