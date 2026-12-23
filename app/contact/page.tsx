import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = { title: "Contact", description: "Contact My Academic Tutor for tutoring enquiries, account support, tutor applications or partnerships." };
export default function Page() {
  return <>
    <section className="page-hero compact-hero"><div className="shell narrow"><h1>Contact us</h1><p className="page-lead">Choose the route that suits your enquiry.</p></div></section>
    <section className="section"><div className="shell contact-grid">
      <article className="contact-card"><h2>New tutoring enquiries</h2><p>Tell us your subject and learning goals for a personalised quote.</p><Link className="button button-primary" href="/find-a-tutor#tutoring-enquiry">Request tutoring</Link></article>
      <article className="contact-card"><h2>Student support</h2><p>Existing students can request support in their learning workspace.</p><Link className="text-link" href="/portal/login">Student login</Link></article>
      <article className="contact-card"><h2>Teach with MAT</h2><p>Interested in joining our specialist tutor network?</p><Link className="text-link" href="/become-a-tutor">Tutor applications</Link></article>
      <article className="contact-card"><h2>General enquiries</h2><p>For partnerships or other questions, email our team.</p><a className="text-link" href="mailto:Contact@myacademictutor.com">Contact@myacademictutor.com</a></article>
    </div><div className="center-cta"><Link href="/faq" className="text-link">Frequently asked questions</Link></div></section>
  </>;
}
