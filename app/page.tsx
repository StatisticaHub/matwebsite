import { Suspense } from "react";
import Link from "next/link";
import type { Metadata } from "next";
import TrackedLink from "@/components/TrackedLink";
import TestimonialCard from "@/components/TestimonialCard";
import { tutoringStartingPrice } from "@/lib/public-pricing";
import MatFounders from "@/components/MatFounders";
import MatHeroArt from "@/components/MatHeroArt";
import { getApprovedTestimonials } from "@/lib/testimonials";

export const dynamic = "force-dynamic";
const homeTitle = "Specialist Online Tutoring | My Academic Tutor";
const homeDescription = "One-to-one online tutoring and structured learning in statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology for adult learners from undergraduate to research level.";
export const metadata: Metadata = {
  title: { absolute: homeTitle },
  description: homeDescription,
  alternates: { canonical: "/" },
  openGraph: {
    type: "website", locale: "en_GB", siteName: "My Academic Tutor", title: homeTitle, description: homeDescription,
    url: "/", images: [{ url: "/mat/science-editorial.webp", width: 1266, height: 1024, alt: "Illustration of quantitative and life sciences" }],
  },
  twitter: { card: "summary_large_image", title: homeTitle, description: homeDescription, images: ["/mat/science-editorial.webp"] },
};

// Testimonials are public, consent-filtered records. Keep them uncached so
// withdrawal of publication consent is respected on subsequent requests.
async function HomeTestimonials() {
  const testimonials = await getApprovedTestimonials({ featuredFirst: true, limit: 3 });
  if (!testimonials.length) return null;
  return <section className="mat2-section mat2-soft"><div className="mat2-shell"><p className="mat2-kicker">Student experiences</p><h2>Learning that makes a difference.</h2><div className="mat2-reviews">{testimonials.map(testimonial => <TestimonialCard key={testimonial.id} testimonial={testimonial}/>)}</div><Link href="/testimonials" className="mat2-text-link">Read student experiences ↗</Link></div></section>;
}

export default function HomePage() {
  return <div className="mat2-public">
    <section className="mat-home-hero" aria-labelledby="mat-home-title">
      <div className="mat2-shell mat-home-hero-grid">
        <div className="mat-home-hero-copy">
          <p className="mat2-kicker">Quantitative &amp; life sciences</p>
          <h1 id="mat-home-title">Specialist online tutoring in <em>quantitative and life sciences.</em></h1>
          <p className="mat-home-lead">Build understanding in statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology with one-to-one teaching, practical examples and structured courses.</p>
          <div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat2_home_tutoring" className="mat2-primary">Request tutoring <span aria-hidden="true">↗</span></TrackedLink><Link href="/courses" className="mat2-secondary">Explore courses</Link></div>
          <p className="mat-home-note">Online worldwide · Adults aged 18+ · University to research level</p>
          <div className="mat-a03-hero-details"><Link href="/pricing">From {tutoringStartingPrice}/hour</Link><span aria-hidden="true">·</span><Link href="#mat-academic-leads">Meet our academic leads</Link></div>
        </div>
        <div className="mat-home-art" aria-hidden="true">
          <img src="/mat/science-editorial.webp"
            srcSet="/mat/science-editorial-480.webp 480w, /mat/science-editorial-768.webp 768w, /mat/science-editorial-960.webp 960w, /mat/science-editorial.webp 1266w"
            sizes="(max-width: 700px) calc(100vw - 36px), (max-width: 900px) 50vw, (max-width: 1244px) calc(56vw - 55px), 640px"
            alt="" width={1266} height={1024} fetchPriority="high" decoding="async"/>
        </div>
      </div>
    </section>
    <section className="mat-a03-principles" aria-label="Our approach to tutoring"><div className="mat2-shell mat-a03-principles-grid">
      <div><strong>Specialist teaching</strong><span>Six focused disciplines</span></div>
      <div><strong>Clear fees</strong><span>A quote before you agree to book</span></div>
      <div><strong>Independent learning</strong><span>Guidance, not completion of assessed work</span></div>
    </div></section>
    <section className="mat2-section mat-home-subjects" aria-labelledby="mat-home-subjects-title"><div className="mat2-shell">
      <h2 id="mat-home-subjects-title">Explore our subjects</h2>
      <p className="mat-home-section-intro">Choose a discipline to see the topics we teach and find the right academic support.</p>
      <MatHeroArt/>
    </div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell"><h2>Choose how to study.</h2><div className="mat2-option-grid">
      <article><h3>One-to-one tutoring</h3><p>Bring a difficult concept, module, exam topic or research method. Work through explanations and examples with a tutor, at a pace that suits your learning.</p><Link href="/tutoring" className="mat2-text-link">Explore tutoring ↗</Link><Link href="/pricing" className="mat2-text-link">From {tutoringStartingPrice}/hour ↗</Link></article>
      <article><h3>Structured learning</h3><p>Explore organised curricula with mathematical theory, worked examples and computational practice. Enquire about access to a course, or start with our free guides.</p><Link href="/courses" className="mat2-text-link">Browse courses ↗</Link><Link href="/learn" className="mat2-text-link">Free learning resources ↗</Link></article>
    </div></div></section>
    <section className="mat2-section" id="mat-academic-leads" aria-labelledby="mat-academic-leads-title"><div className="mat2-shell"><p className="mat2-kicker">Academic expertise</p><h2 id="mat-academic-leads-title">Meet our academic leads.</h2><MatFounders/><Link href="/about" className="mat2-text-link">About our approach ↗</Link></div></section>
    <section className="mat2-section mat2-soft mat-a03-process" aria-labelledby="mat-a03-process-title"><div className="mat2-shell">
      <p className="mat2-kicker">Getting started</p><h2 id="mat-a03-process-title">From enquiry to your first lesson.</h2>
      <ol className="mat-a03-steps">
        <li><span aria-hidden="true">01</span><h3>Tell us what you need</h3><p>Share your subject, level, study goals and preferred times.</p></li>
        <li><span aria-hidden="true">02</span><h3>Review your recommendation</h3><p>We suggest suitable support and confirm the tutor, availability and quote.</p></li>
        <li><span aria-hidden="true">03</span><h3>Decide and arrange a lesson</h3><p>Agree the details before booking. There is no obligation to proceed.</p></li>
      </ol>
      <div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat_a03_home_process" className="mat2-primary">Request tutoring</TrackedLink><Link href="/how-it-works" className="mat2-secondary">How tutoring works</Link></div>
    </div></section>
    <section className="mat2-section"><div className="mat2-shell mat2-split"><div><h2>Learn from wherever you are.</h2><p>Online tutoring in English, with sessions arranged around your time zone and tutor availability. International enquiries are welcome.</p><Link href="/pricing" className="mat2-text-link">Fees and currencies ↗</Link></div><div className="mat2-region-links"><Link href="/uk">United Kingdom <span>GBP ↗</span></Link><Link href="/us">United States <span>USD ↗</span></Link><Link href="/ca">Canada <span>CAD ↗</span></Link><Link href="/find-a-tutor#tutoring-enquiry">Other countries <span>Enquire ↗</span></Link></div></div></section>
    <Suspense fallback={null}><HomeTestimonials/></Suspense>
    <section className="mat2-section mat2-closing"><div className="mat2-shell mat2-split"><div><h2>Find the right support.</h2><p>Tell us what you are studying so we can recommend a tutor and confirm the fees before you book.</p></div><div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat2_home_final" className="mat2-primary">Request tutoring <span aria-hidden="true">↗</span></TrackedLink></div></div></section>
  </div>;
}
