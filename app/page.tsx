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
export const metadata: Metadata = { title: { absolute: "My Academic Tutor | Quantitative & Life Sciences" }, description: "Specialist tutoring and structured learning in statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology for university and postgraduate learners.", alternates: { canonical: "/" } };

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
          <h1 id="mat-home-title">From mathematics to <em>molecular science.</em></h1>
          <p className="mat-home-lead">Specialist tutoring in mathematics, statistics, data science and the life sciences. Learn through clear explanations, practical examples and structured courses.</p>
          <div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat2_home_tutoring" className="mat2-primary">Request tutoring <span aria-hidden="true">↗</span></TrackedLink><Link href="/courses" className="mat2-secondary">Explore courses</Link></div>
          <p className="mat-home-note">Online worldwide · Live tutoring for adults aged 18+</p>
        </div>
        <div className="mat-home-art" aria-hidden="true">
          <img src="/mat/science-editorial.webp"
            srcSet="/mat/science-editorial-480.webp 480w, /mat/science-editorial-768.webp 768w, /mat/science-editorial-960.webp 960w, /mat/science-editorial.webp 1266w"
            sizes="(max-width: 700px) calc(100vw - 36px), (max-width: 900px) 50vw, (max-width: 1244px) calc(56vw - 55px), 640px"
            alt="" width={1266} height={1024} fetchPriority="high" decoding="async"/>
        </div>
      </div>
    </section>
    <section className="mat2-section mat-home-subjects" aria-labelledby="mat-home-subjects-title"><div className="mat2-shell">
      <h2 id="mat-home-subjects-title">Explore our subjects</h2>
      <p className="mat-home-section-intro">Choose a discipline to see the topics we teach and find the right academic support.</p>
      <MatHeroArt/>
    </div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell"><h2>Choose how to study.</h2><div className="mat2-option-grid">
      <article><h3>One-to-one tutoring</h3><p>Work with a tutor on the methods and concepts you need.</p><Link href="/tutoring" className="mat2-text-link">Explore tutoring ↗</Link><Link href="/pricing" className="mat2-text-link">From {tutoringStartingPrice}/hour ↗</Link></article>
      <article><h3>Structured learning</h3><p>Study organised modules and lessons at your own pace.</p><Link href="/courses" className="mat2-text-link">Browse courses ↗</Link><Link href="/learn" className="mat2-text-link">Free learning resources ↗</Link></article>
    </div></div></section>
    <section className="mat2-section"><div className="mat2-shell"><h2>Meet our academic leads.</h2><MatFounders/><Link href="/about" className="mat2-text-link">About our approach ↗</Link></div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell mat2-split"><div><h2>Learn from wherever you are.</h2><p>Online tutoring in English, with sessions arranged around your time zone and tutor availability. International enquiries are welcome.</p><Link href="/pricing" className="mat2-text-link">Fees and currencies ↗</Link></div><div className="mat2-region-links"><Link href="/uk">United Kingdom <span>GBP ↗</span></Link><Link href="/us">United States <span>USD ↗</span></Link><Link href="/ca">Canada <span>CAD ↗</span></Link><Link href="/find-a-tutor#tutoring-enquiry">Other countries <span>Enquire ↗</span></Link></div></div></section>
    <Suspense fallback={null}><HomeTestimonials/></Suspense>
    <section className="mat2-section mat2-closing"><div className="mat2-shell mat2-split"><div><h2>Find the right support.</h2><p>Tell us what you are studying so we can recommend a tutor and confirm the fees before you book.</p></div><div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat2_home_final" className="mat2-primary">Request tutoring ↗</TrackedLink></div></div></section>
  </div>;
}
