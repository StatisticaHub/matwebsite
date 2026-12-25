import { tutoringStartingPrice, planningMinutes, planningSessions } from "@/lib/public-pricing";
import type { Metadata } from "next";
import Link from "next/link";
import TutoringLeadForm from "@/components/TutoringLeadForm";
import { countries } from "@/lib/tutoring-data";
import { marketPages, marketSlugs } from "@/lib/market-pages";

export const metadata: Metadata = {
  title: "Request Online Tutoring",
  description: "Request specialist online tutoring. Share your subject and goals, then receive a tutor recommendation and quote before booking.",
  alternates: { canonical: "/find-a-tutor" },
};

type SearchParams = Promise<Record<string, string | string[] | undefined>>;
function firstParam(value: string | string[] | undefined) {
  return Array.isArray(value) ? value[0] || "" : value || "";
}

export default async function Page({ searchParams }: { searchParams: SearchParams }) {
  const params = await searchParams;
  const defaultSubject = firstParam(params.subject);
  const defaultLevel = firstParam(params.level);
  const defaultTopic = firstParam(params.topic);
  const defaultSupportType = firstParam(params.support);
  const minutes = Number(firstParam(params.minutes));
  const sessions = Number(firstParam(params.sessions));
  const defaultAvailability = planningMinutes.some(value => value === minutes) && planningSessions.some(value => value === sessions)
    ? `Preferred plan: ${sessions} ${sessions === 1 ? "session" : "sessions"}, ${minutes} minutes each. Preferred times: `
    : "";
  const requestedCountry = firstParam(params.country);
  const defaultCountry = countries.includes(requestedCountry) ? requestedCountry : "";
  const market = marketSlugs.find(slug => slug === firstParam(params.market) && marketPages[slug].country === defaultCountry);
  const service = firstParam(params.service);
  const defaultSource = market ? `market_${market}${service === "statistics" ? "_statistics" : service === "software" ? "_data_analysis" : ""}` : "website";
  const fromLearningHub = firstParam(params.utm_source) === "learning_hub" && Boolean(defaultSubject || defaultTopic);

  return (
    <>
      <section className="mat-request-page">
        <div className="shell mat-request-shell">
          <header className="mat-request-intro">
            <h1>Request tutoring</h1>
            <p>Tell us what you are studying and what you want to achieve. We will review your requirements and recommend suitable support, subject to tutor availability. No payment or booking is required to enquire.</p>
            <div className="mat-request-facts">
              <span>From {tutoringStartingPrice}/hour</span>
              <span>Online worldwide · Ages 18+</span>
              <Link href="/pricing">View pricing</Link>
              <Link href="/parent-enquiries">For parents and guardians</Link>
            </div>
          </header>
          <div className="mat-request-layout">
            <div id="tutoring-enquiry" className="mat-request-form">
              {fromLearningHub && <div className="conversion-prefill-context"><div className="conversion-prefill-copy"><strong>Continuing from the Learning Hub</strong><p>Your topic has been carried over. You can edit it below.</p></div></div>}
              <TutoringLeadForm defaultCountry={defaultCountry} defaultSource={defaultSource} defaultSubject={defaultSubject || undefined} defaultLevel={defaultLevel || undefined} defaultTopic={defaultTopic || undefined} defaultAvailability={defaultAvailability} defaultSupportType={defaultSupportType || undefined} />
            </div>
            <aside className="mat-request-aside" aria-labelledby="request-next-title">
              <h2 id="request-next-title">What happens next?</h2>
              <ol>
                <li><strong>Review</strong><p>We check your requirements and tutor availability.</p></li>
                <li><strong>Recommendation</strong><p>We send a proposed tutor, session details and a quote.</p></li>
                <li><strong>Booking</strong><p>Decide whether to proceed. There is no obligation.</p></li>
              </ol>
              <nav aria-label="Enquiry help">
                <Link href="/faq">Frequently asked questions</Link>
                <Link href="/academic-integrity">Academic integrity</Link>
                <Link href="/privacy">Privacy notice</Link>
              </nav>
            </aside>
          </div>
        </div>
      </section>
    </>
  );
}
