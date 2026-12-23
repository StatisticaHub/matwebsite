import { tutoringStartingPrice } from "@/lib/public-pricing";
import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "How Tutoring Works",
  description: "From your first enquiry to one-to-one lessons: tutor matching, fees, scheduling and learning support.",
};
const steps = [
  ["Send an enquiry", "Share your subject, topic, academic level and availability."],
  ["Receive a recommendation", "We check tutor availability and confirm the proposed session length, rate and format."],
  ["Agree a session", "If the arrangement suits you, we agree a time with your tutor. There is no commitment before you accept."],
  ["Learn and practise", "Bring your questions and course material. Your tutor explains the method, works through examples and helps you practise independently."],
];
export default function Page() {
  return <>
    <section className="page-hero compact-hero"><div className="shell narrow"><h1>How tutoring works</h1><p className="page-lead">One focused lesson or regular support, arranged around your learning goals and availability.</p></div></section>
    <section className="section"><div className="shell narrow">
      <div className="timeline">{steps.map(([title,description],i)=><div key={title}><strong>{i+1}</strong><section><h2>{title}</h2><p>{description}</p></section></div>)}</div>
      <div className="center-cta"><Link className="button button-primary" href="/find-a-tutor#tutoring-enquiry">Request tutoring</Link><Link className="button button-secondary" href="/pricing">Fees from {tutoringStartingPrice}/hour</Link></div>
    </div></section>
  </>;
}
