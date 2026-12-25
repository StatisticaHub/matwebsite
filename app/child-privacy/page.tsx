import type { Metadata } from 'next';
import Link from 'next/link';

export const metadata: Metadata = {
  title: 'Privacy for younger learners',
  description: 'A short explanation of privacy and staying safe when using My Academic Tutor’s public learning resources.',
};

export default function ChildPrivacyPage() {
  return <>
    <section className="page-hero compact-hero"><div className="shell narrow">
      <div className="eyebrow">PRIVACY FOR YOUNGER LEARNERS</div>
      <h1>Your information and your safety.</h1>
      <p className="page-lead">If you are under 18, you can read our free public learning resources. We are not yet accepting tutoring bookings or opening learning accounts for children.</p>
    </div></section>
    <section className="section"><div className="shell article-shell">
      <section><h2>What information should I share?</h2><p>You do not need to tell us your name, age, school, home address or contact details to read our public learning pages. Please do not send us your passwords, photographs, school documents or other private information.</p><p>Web services can receive technical information, such as your IP address, to deliver pages and protect the website. Read our <Link href="/privacy">full privacy notice</Link> with a trusted adult if you would like to learn more.</p></section>
      <section><h2>What if I want a tutor?</h2><p>Ask your parent or legal guardian to read our <Link href="/parent-enquiries">information for parents and guardians</Link>. They should use their own email address, not yours, if we open registration of interest. Registering interest will not create a lesson booking or a child account.</p></section>
      <section><h2>What if something makes me uncomfortable?</h2><p>Stop the conversation or leave the page if you feel unsafe. You can tell a trusted adult and ask for help. You can also contact us at <a href="mailto:contact@myacademictutor.com">contact@myacademictutor.com</a> if you are worried about something connected with MAT. This email is not an emergency service.</p><p>If you are in immediate danger in the UK, call 999. In another country, use your local emergency number. You can find more information on our <Link href="/safeguarding">safeguarding page</Link>.</p></section>
      <section><h2>Can I ask about my information?</h2><p>Yes. You can ask us what information we hold about you, ask us to correct it or ask us to delete it where the law allows. You can ask a trusted adult to help. We may need to check who you are before sharing private information. We will not automatically give another person access to your private records simply because they ask. If you think we have used your information unfairly, you can complain using the contact email above or ask a trusted adult to help. You can also contact the <a href="https://ico.org.uk/make-a-complaint/">Information Commissioner’s Office</a>.</p></section>
    </div></section>
  </>;
}
