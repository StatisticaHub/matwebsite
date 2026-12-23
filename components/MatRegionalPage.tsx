import Link from "next/link";
import { marketPages, marketSlugs, type MarketSlug } from "@/lib/market-pages";
import { statisticsMarketPages } from "@/lib/market-statistics-pages";
import { dataAnalysisMarketPages } from "@/lib/market-data-analysis-pages";
import { coreSubjects } from "@/lib/tutoring-data";
import { tutoringStartingPrice } from "@/lib/public-pricing";

type RegionalKind = "overview" | "statistics" | "software";

export default function MatRegionalPage({ market, kind }: { market: MarketSlug; kind: RegionalKind }) {
  const region = marketPages[market];
  const stats = statisticsMarketPages[market];
  const software = dataAnalysisMarketPages[market];
  const suffix = kind === "overview" ? "" : kind === "statistics" ? "/statistics" : "/r-spss-data-analysis";
  const anchor = kind === "overview" ? "market-enquiry" : kind === "statistics" ? "statistics-enquiry" : "data-analysis-enquiry";
  const query = new URLSearchParams({ country: region.country, market, service: kind });
  if (kind !== "overview") query.set("subject", "Statistics");
  if (kind === "software") query.set("support", "Software / coding support");
  const enquiry = `/find-a-tutor?${query.toString()}#tutoring-enquiry`;
  const heading = kind === "overview" ? `Specialist online tutoring in ${region.country === "United States" ? "the United States" : region.country === "United Kingdom" ? "the United Kingdom" : region.country}.` : kind === "statistics" ? stats.headline : software.headline;
  const description = kind === "overview" ? "One-to-one academic support in quantitative and life sciences, from university foundations to research methods." : kind === "statistics" ? stats.lead : software.lead;
  const siteUrl = process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") || "https://www.myacademictutor.com";
  const schema = { "@context": "https://schema.org", "@type": "Service", name: heading, serviceType: "Online academic tutoring", url: `${siteUrl}/${market}${suffix}`, provider: { "@type": "Organization", name: "My Academic Tutor", url: siteUrl }, areaServed: { "@type": "Country", name: region.country }, audience: { "@type": "EducationalAudience", audienceType: "Adult learners" } };
  return <div className="mat2-public mat-region-page">
    <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(schema).replace(/</g, "\\u003c") }} />
    <section className="mat2-section mat2-soft"><div className="mat2-shell mat-region-hero">
      <div><nav className="mat-region-crumb" aria-label="Breadcrumb"><Link href="/">Home</Link><span aria-hidden="true">/</span>{kind === "overview" ? <span>{region.country}</span> : <><Link href={`/${market}`}>{region.country}</Link><span aria-hidden="true">/</span><span>{kind === "statistics" ? "Statistics" : "Statistical software"}</span></>}</nav>
      <h1>{heading}</h1><p className="mat2-lead">{description}</p><div className="mat-region-actions"><Link className="mat2-primary" href={enquiry}>Request tutoring</Link><Link className="mat2-secondary" href="/pricing">View fees</Link></div></div>
      <aside className="mat-region-facts" aria-label="Session information"><h2>Study online</h2><dl><div><dt>Academic level</dt><dd>University, postgraduate and research</dd></div><div><dt>Quote currency</dt><dd>{region.currency}</dd></div><div><dt>Guide rate</dt><dd>From {tutoringStartingPrice}/hour (GBP)</dd></div><div><dt>Eligibility</dt><dd>Adult learners aged 18+</dd></div></dl><p>Exact fees and session times are confirmed before booking.</p></aside>
    </div></section>
    <section className="mat2-section"><div className="mat2-shell"><h2>{kind === "overview" ? "Choose your subject" : kind === "statistics" ? "Statistics topics" : "Methods and software"}</h2>
      {kind === "overview" ? <div className="mat-region-subjects">{coreSubjects.map(subject => <article key={subject.slug}><h3><Link href={`/subjects/${subject.slug}`}>{subject.name}</Link></h3><p>{subject.short}</p><Link className="mat2-text-link" href={`${enquiry.split("#")[0]}&subject=${encodeURIComponent(subject.name)}#tutoring-enquiry`}>Request {subject.name.toLowerCase()} tutoring</Link></article>)}</div> : <><ul className="mat-region-topics">{(kind === "statistics" ? stats.topics : software.methods).map(topic => <li key={topic}>{topic}</li>)}</ul>{kind === "software" && <div className="mat-region-subjects">{software.software.map(tool => <article key={tool.name}><h3>{tool.name}</h3><p>{tool.copy}</p></article>)}</div>}</>}
    </div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell mat-region-detail"><div><h2>{region.timingTitle}</h2><p>{region.timingCopy}</p><p>Share your local time zone and preferred times in your enquiry. Availability is agreed individually.</p></div><div><h2>Fees and booking</h2><p>{region.priceCopy}</p><Link className="mat2-text-link" href="/pricing">Compare hourly guide rates</Link></div></div></section>
    <section className="mat2-section" id={anchor}><div className="mat2-shell mat-region-detail"><div><h2>Request a session</h2><p>Tell us your topic, academic level and availability. We will confirm a suitable tutor and quote before you decide.</p><Link className="mat2-primary" href={enquiry}>Send an enquiry</Link></div><div><h2>Explore related support</h2><nav className="mat-region-links" aria-label="Related academic support">{kind !== "overview" && <Link href={`/${market}`}>All subjects in {region.country}</Link>}{kind !== "statistics" && <Link href={`/${market}/statistics`}>Statistics tutoring</Link>}{kind !== "software" && <Link href={`/${market}/r-spss-data-analysis`}>R, SPSS, Stata and data analysis</Link>}<Link href="/courses">Academic courses</Link><Link href="/learn">Free learning guides</Link></nav></div></div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell"><h2>Studying elsewhere?</h2><nav className="mat-region-links mat-region-switch" aria-label="Choose your region">{marketSlugs.filter(slug => slug !== market).map(slug => <Link key={slug} href={`/${slug}${suffix}`}>{marketPages[slug].country}</Link>)}<Link href="/find-a-tutor">Other countries</Link></nav></div></section>
  </div>;
}
