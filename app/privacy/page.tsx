import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = { title: "Privacy" };

export default function PrivacyPage() {
  return (
    <>
      <section className="page-hero compact-hero">
        <div className="shell narrow"><div className="eyebrow">PRIVACY</div><h1>Privacy notice.</h1><p className="page-lead">How My Academic Tutor uses information submitted through tutoring enquiries, student onboarding and learning delivery.</p></div>
      </section>
      <section className="section">
        <div className="shell article-shell">
          <section><h2>Information we collect</h2><p>Depending on how you use the service, we may collect your name, contact details, country, academic level, institution or programme, subject and topic information, learning goals, availability, tutoring notes, homework, progress information and messages you send to us.</p></section>
          <section><h2>Why we use it</h2><p>We use this information to respond to enquiries, arrange and deliver tutoring, prepare learning plans, maintain student progress records, provide secure student portal access, communicate about sessions and homework, and operate and improve the service.</p></section>
          <section><h2>Parent and guardian interest</h2><p>When the separate parent interest form is open, we ask an adult parent or guardian for their own email, country, the learner’s broad age band, curriculum and subject. We use this information only to review interest and contact the adult about future availability; it does not create a student account or booking. Please do not provide a child’s identifying details or documents. We schedule a review after 90 days and remove records when they are no longer needed. Contact us using the details below to withdraw your request.</p></section>
          <section><h2>Younger visitors and privacy</h2><p>Public learning resources can be read without creating a student account. Technical information, such as IP addresses, may be processed to deliver and protect the website. Under-18 tutoring and learning account admissions are not open. Younger visitors can read our <Link href="/child-privacy">plain-language privacy information</Link>.</p></section>
          <section><h2>Recording arrangements</h2><p>Automatic recording of new MAT meetings is disabled in the updated application. Access to recordings requires a documented release decision and appropriate account permissions. Please contact us with any recording concerns or requests to withdraw permission. Restricting access in MAT does not automatically invalidate an external Zoom sharing link; we also need to review the relevant provider settings.</p></section>
          <section><h2>Service providers</h2><p>We use specialist service providers to operate the website and tutoring workflow. These currently include Vercel for website hosting, Supabase for application database and authentication infrastructure, Resend for transactional email delivery, and Zoom for live online tutoring sessions. Providers process information only as needed to provide their services to us.</p></section>
          <section><h2>Student portal and intake links</h2><p>Secure intake and learning-portal links are intended only for the student they are issued to. We store cryptographic hashes of access tokens rather than the raw token itself. Students should not forward these links to other people.</p></section>
          <section><h2>Retention and security</h2><p>We keep information only for as long as reasonably required for tutoring delivery, administration, legal or accounting obligations, and legitimate business records. We use access controls and server-side processing for private student and administrative information.</p></section>
          <section><h2>Your choices and questions</h2><p>You can contact My Academic Tutor if you want to ask about the personal information we hold, correct inaccurate details, request deletion or restriction, object to certain uses, or raise a privacy question. These rights depend on the circumstances and applicable law. You can also raise a concern with the <a href="https://ico.org.uk/make-a-complaint/">Information Commissioner’s Office</a>. Contact us at <a href="mailto:Contact@myacademictutor.com">Contact@myacademictutor.com</a>.</p></section>
          <section><h2>Updates</h2><p>This notice may be updated as the service, legal requirements or our technology providers change. The version displayed on this website is the current version.</p></section>
        </div>
      </section>
    </>
  );
}
