import { tutoringStartingPrice } from "@/lib/public-pricing";
import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";

import TutoringLeadForm from "@/components/TutoringLeadForm";
import { tutoringServices } from "@/lib/tutoring-services";
import {
  getHighIntentTutoringPage,
  highIntentTutoringPages,
} from "@/lib/high-intent-tutoring";

import ConversionFaq from "@/components/ConversionFaq";
import StickyTutoringCta from "@/components/StickyTutoringCta";
import ConversionProofBar from "@/components/ConversionProofBar";
import TrackedLink from "@/components/TrackedLink";
import { serviceConversionFaqs, specialistConversionFaqs } from "@/lib/seo-conversion";
import LearningResourceCard from "@/components/LearningResourceCard";
import { getResourcesForTutoring } from "@/lib/resources";
const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export function generateStaticParams() {
  return [
    ...tutoringServices.map((service) => ({ slug: service.slug })),
    ...highIntentTutoringPages.map((page) => ({ slug: page.slug })),
  ];
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const specialist = getHighIntentTutoringPage(slug);

  if (specialist) {
    const canonical = `${siteUrl}/tutoring/${specialist.slug}`;

    return {
      title: specialist.metaTitle,
      description: specialist.metaDescription,
      alternates: { canonical },
      openGraph: {
        type: "website",
        url: canonical,
        siteName: "My Academic Tutor",
        title: specialist.metaTitle,
        description: specialist.metaDescription,
      },
      twitter: {
        card: "summary",
        title: specialist.metaTitle,
        description: specialist.metaDescription,
      },
    };
  }

  const service = tutoringServices.find((item) => item.slug === slug);

  if (!service) return {};

  const canonical = `${siteUrl}/tutoring/${service.slug}`;

  const metadataTitle =
    service.slug === "statistics-data-analysis"
      ? "Statistics & Data Analysis Support | Methods, Software & Interpretation"
      : service.title;

  const metadataDescription =
    service.slug === "statistics-data-analysis"
      ? "Broader one-to-one support with statistical method choice, data analysis, R, SPSS, Stata, Python and interpretation across university and research work."
      : service.short;

  return {
    title: metadataTitle,
    description: metadataDescription,
    alternates: { canonical },
  };
}

function SpecialistPage({
  page,
}: {
  page: NonNullable<ReturnType<typeof getHighIntentTutoringPage>>;
}) {
  const pageUrl = `${siteUrl}/tutoring/${page.slug}`;
  const relatedLearning = getResourcesForTutoring(page.slug, page.subject, 3);

  const serviceSchema = {
    "@context": "https://schema.org",
    "@type": "Service",
    "@id": `${pageUrl}#service`,
    name: page.title,
    serviceType: page.title,
    url: pageUrl,
    description: page.metaDescription,
    provider: { "@id": `${siteUrl}/#organisation` },
    areaServed: "Worldwide",
  };

  const breadcrumbSchema = {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    itemListElement: [
      { "@type": "ListItem", position: 1, name: "Home", item: siteUrl },
      { "@type": "ListItem", position: 2, name: "Tutoring", item: `${siteUrl}/tutoring` },
      { "@type": "ListItem", position: 3, name: page.title, item: pageUrl },
    ],
  };

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: JSON.stringify(serviceSchema).replace(/</g, "\\u003c"),
        }}
      />
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: JSON.stringify(breadcrumbSchema).replace(/</g, "\\u003c"),
        }}
      />

      <section className="page-hero compact-hero">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">{page.eyebrow}</div>
            <h1>{page.hero}</h1>
            <p className="page-lead">{page.intro}</p>
            <div className="button-row">
              <TrackedLink
                className="button button-primary button-large"
                href={`/find-a-tutor?subject=${encodeURIComponent(page.subject)}&support=${encodeURIComponent(page.supportType)}`}
                trackingId={`specialist_${page.slug}_hero`}
              >
                Request tutoring
              </TrackedLink>
              <Link className="button button-secondary button-large" href="/tutoring">
                Explore tutoring services
              </Link>
            </div>
          </div>

          <aside className="card detail-card">
            <div className="eyebrow">THIS MAY SUIT YOU IF</div>
            <h3>Bring the topic, method or problem you're working on.</h3>
            <ul className="check-list">
              {page.bestFor.map((item) => <li key={item}>{item}</li>)}
            </ul>
          </aside>
        </div>
      </section>

      {/* specialist_conversion_proof_marker */}
      <ConversionProofBar />

      <section className="section">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">WHAT WE CAN COVER</div>
            <h2>Start with the exact concept, method or software skill that is giving you trouble.</h2>
            <div className="tag-row tags-large">
              {page.topics.map((topic) => <span className="tag" key={topic}>{topic}</span>)}
            </div>
          </div>

          <div>
            <div className="eyebrow">WHAT A SESSION CAN LOOK LIKE</div>
            <h2>Understand it, work through it, then try it yourself.</h2>
            <div className="mini-timeline">
              {page.sessionFlow.map((item, index) => (
                <div key={item}><span>{index + 1}</span><p>{item}</p></div>
              ))}
            </div>
          </div>
        </div>
      </section>

      <section className="section section-soft">
        <div className="shell">
          <div className="eyebrow">WHAT YOU SHOULD GET FROM IT</div>
          <h2>The aim is to help you handle the next problem with less help.</h2>
          <div className="outcome-grid">
            {page.outcomes.map((item) => <article key={item}><strong>{item}</strong></article>)}
          </div>
        </div>
      </section>

            {/* specialist_related_learning_marker */}
      {relatedLearning.length ? (
        <section className="section learning-on-tutoring-section">
          <div className="shell">
            <div className="section-head">
              <div>
                <div className="eyebrow">FREE GUIDES</div>
                <h2>Free guides related to {page.title.toLowerCase()}.</h2>
                <p>Use a free guide to review the idea, then bring the difficult part to a tutor if you still need help.</p>
              </div>
              <div className="button-row">
                <Link href="/learn" className="text-link">
                  Browse Learning Hub →
                </Link>

                <Link href="/courses" className="text-link">
                  Explore structured courses →
                </Link>
              </div>
            </div>
            <div className="resource-grid">
              {relatedLearning.map((resource) => <LearningResourceCard key={resource.slug} resource={resource} />)}
            </div>
          </div>
        </section>
      ) : null}

<section className="section">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">RELATED TUTORING</div>
            <h2>Explore the wider subject if the problem goes beyond one topic.</h2>
            <div className="service-grid" style={{ gridTemplateColumns: "1fr" }}>
              {page.relatedLinks.map((item) => (
                <Link className="service-card" href={item.href} key={item.href}>
                  <h3>{item.label}</h3>
                  <span className="text-link">Explore this tutoring</span>
                </Link>
              ))}
            </div>
          </div>

          <div className="quote-card">
            <div className="eyebrow">ACADEMIC INTEGRITY</div>
            <strong>We can teach the method. Your assessed work stays yours.</strong>
            <p>
              A tutor can explain concepts, discuss methods, practise analysis and help you interpret results. We will not write or complete assessed work, dissertations or research for you.
            </p>
            <Link className="text-link" href="/academic-integrity">Read our academic integrity approach</Link>
          </div>
        </div>
      </section>

            {/* specialist_conversion_faq_marker */}
      <ConversionFaq
        title={`Questions about ${page.title.toLowerCase()}`}
        items={specialistConversionFaqs(page.title, page.subject)}
      />

<section className="section section-soft">
        <div className="shell lead-section-grid">
          <div className="section-copy-block">
            <div className="eyebrow">REQUEST TUTORING</div>
            <h2>Tell us what you are studying and where you are stuck.</h2>
            <p>
              Share your academic level and a short description of the topic, analysis or software problem. We’ll review the context and arrange suitable one-to-one support.
            </p>
          </div>

          <div className="card form-card">
            <TutoringLeadForm
              compact
              defaultSubject={page.subject}
              defaultSupportType={page.supportType}
              submitLabel={`Request ${page.title}`}
            />
          </div>
        </div>
      </section>
      {/* specialist_sticky_cta_marker */}
      <StickyTutoringCta
        label={`Request ${page.title}`}
        trackingId={`specialist_${page.slug}_sticky`}
        href={`/find-a-tutor?subject=${encodeURIComponent(page.subject)}&support=${encodeURIComponent(page.supportType)}`}
      />
    </>
  );
}

export default async function Page({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const specialist = getHighIntentTutoringPage(slug);

  if (specialist) {
    return <SpecialistPage page={specialist} />;
  }

  const service = tutoringServices.find((item) => item.slug === slug);
  if (!service) notFound();

  return (
    <>
      <section className="page-hero">
        <div className="shell hero-grid">
          <div>
            <div className="eyebrow">{service.title.toUpperCase()}</div>
            <h1>{service.title}</h1>
            <p className="page-lead">{service.hero}</p>
            <div className="button-row">
              <TrackedLink
                href={`/find-a-tutor?support=${encodeURIComponent(service.defaultSupportType)}`}
                className="button button-primary button-large"
                trackingId={`service_${service.slug}_hero`}
              >
                Request tutoring
              </TrackedLink>
              <Link href="/tutoring" className="button button-secondary button-large">All tutoring services</Link>
            </div>
          </div>
          <div className="hero-panel">
            <div className="hero-panel-label">THIS MAY SUIT YOU IF</div>
            <ul className="check-list">{service.bestFor.map((item) => <li key={item}>{item}</li>)}</ul>
          </div>
        </div>
      </section>

      {/* service_conversion_proof_marker */}
      <ConversionProofBar />

      <section className="section">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">WHAT WE CAN WORK ON</div>
            <h2>Start with the work you actually need to understand.</h2>
            <ul className="check-list">{service.includes.map((item) => <li key={item}>{item}</li>)}</ul>
          </div>
          <div>
            <div className="eyebrow">WHAT A SESSION CAN LOOK LIKE</div>
            <h2>We explain the difficult part, practise it together and then let you try it yourself.</h2>
            <div className="mini-timeline">
              {service.sessionFlow.map((item, index) => <div key={item}><span>{index + 1}</span><p>{item}</p></div>)}
            </div>
          </div>
        </div>
      </section>

      <section className="section section-soft">
        <div className="shell">
          <div className="eyebrow">WHAT YOU SHOULD GET FROM IT</div>
          <h2>The aim is to help you tackle the next problem with less help.</h2>
          <div className="outcome-grid">
            {service.outcomes.map((item) => <article key={item}><strong>{item}</strong></article>)}
          </div>
        </div>
      </section>

      {/* generic_service_learning_bridge_marker */}
      <section className="section learning-on-tutoring-section">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">
              FREE LEARNING HUB
            </div>

            <h2>
              Review the idea before deciding whether you need a lesson.
            </h2>

            <p>
              Use MAT’s free guides to revisit concepts, methods and technical
              skills at your own pace. If the difficult part is still unclear,
              you can then bring that exact problem into one-to-one tutoring.
            </p>
          </div>

          <div className="quote-card">
            <div className="eyebrow">
              LEARN FIRST
            </div>

            <strong>
              Start with an explanation. Ask for tutoring when you need the
              explanation adapted to your course.
            </strong>

            <div className="button-row">
              <Link href="/learn" className="text-link">
                Browse the Learning Hub →
              </Link>

              <Link href="/courses" className="text-link">
                Explore structured courses →
              </Link>
            </div>
          </div>
        </div>
      </section>

            {/* service_conversion_faq_marker */}
      <ConversionFaq
        title={`Questions about ${service.title.toLowerCase()}`}
        items={serviceConversionFaqs(service)}
      />

<section className="section">
        <div className="shell lead-section-grid">
          <div className="section-copy-block">
            <div className="eyebrow">REQUEST TUTORING</div>
            <h2>Tell us what you are studying and what you want to improve.</h2>
            <p>Send us the course, topic and any useful deadline or assessment context. We'll match you with a suitable tutor. Tutoring starts from {tutoringStartingPrice} an hour, with the exact rate confirmed before you book.</p>
            <p className="service-integrity-note">We can explain the method, discuss your reasoning and help you practise. We will not complete assessed work for you.</p>
          </div>
          <div className="card form-card">
            <TutoringLeadForm compact defaultSupportType={service.defaultSupportType} submitLabel="Request tutoring" />
          </div>
        </div>
      </section>
      {/* service_sticky_cta_marker */}
      <StickyTutoringCta
        label="Request tutoring"
        trackingId={`service_${service.slug}_sticky`}
        href={`/find-a-tutor?support=${encodeURIComponent(service.defaultSupportType)}`}
      />
    </>
  );
}
