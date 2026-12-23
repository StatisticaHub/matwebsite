import type { ReactNode } from "react";
import Link from "next/link";

type PolicySection = { id: string; title: string; content: ReactNode };
export default function MatPolicyPage({ title, description, sections }: { title: string; description: string; sections: PolicySection[] }) {
  return <div className="mat-policy">
    <section className="page-hero compact-hero"><div className="shell narrow">
      <div className="eyebrow">MY ACADEMIC TUTOR · POLICIES</div>
      <h1>{title}</h1><p className="page-lead">{description}</p>
      <p className="mat-policy-date">Last updated: 23 December 2026</p>
    </div></section>
    <section className="section"><div className="shell mat-policy-layout">
      <nav className="mat-policy-contents" aria-label="On this page"><h2>On this page</h2><ol>{sections.map(section => <li key={section.id}><a href={`#${section.id}`}>{section.title}</a></li>)}</ol></nav>
      <div className="article-shell mat-policy-body">{sections.map(section => <section key={section.id} id={section.id}><h2>{section.title}</h2>{section.content}</section>)}
        <nav className="mat-policy-related" aria-label="Related policies"><Link href="/academic-integrity">Academic integrity</Link><Link href="/safeguarding">Safeguarding</Link><Link href="/privacy">Privacy</Link><Link href="/terms">Terms of service</Link></nav>
      </div>
    </div></section>
  </div>;
}
