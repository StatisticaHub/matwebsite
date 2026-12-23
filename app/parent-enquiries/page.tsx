import Link from 'next/link';
import ParentInterestForm from '@/components/ParentInterestForm';
import { parentInterestEnabled } from '@/lib/parent-interest-config';
export const dynamic = 'force-dynamic';
export const metadata = { title: 'Parent and guardian enquiries', robots: { index: false, follow: true } };
export default function Page() {
  const enabled = parentInterestEnabled();
  return <section className="mat-request-page"><div className="shell mat-request-shell">
    <header className="mat-request-intro"><h1>For parents and guardians</h1><p>We are preparing specialist tutoring for younger learners. Under-18 admissions and lessons are not yet available.</p></header>
    <div className="mat-request-layout"><div className="mat-request-form">{enabled ? <><h2>Register interest</h2><p>This is a parent-led expression of interest only. No child account, payment or booking is created.</p><ParentInterestForm /></> : <><h2>Registration is not open yet</h2><p>We are completing safeguarding and privacy arrangements before accepting parent enquiries. Please do not send children's information.</p><Link className="button button-secondary" href="/learn">Explore free learning resources</Link></>}</div>
    <aside className="mat-request-aside"><h2>Current eligibility</h2><p>Live personalised tutoring is currently limited to verified adult learners.</p><nav aria-label="Further information"><Link href="/safeguarding">Safeguarding</Link><Link href="/privacy">Privacy</Link><Link href="/child-privacy">Privacy for younger learners</Link><Link href="/find-a-tutor">Adult tutoring enquiries</Link></nav></aside></div>
  </div></section>;
}
