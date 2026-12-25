import { Suspense } from "react";
import Link from "next/link";
import type { Metadata } from "next";
import TrackedLink from "@/components/TrackedLink";
import TestimonialCard from "@/components/TestimonialCard";
import { tutoringStartingPrice } from "@/lib/public-pricing";
import MatFounders from "@/components/MatFounders";
import { coreSubjects } from "@/lib/tutoring-data";
import { createAdminClient } from "@/lib/supabase/admin";
import { publicCatalogueCourses, courseLevel, type PublicCourse } from "@/lib/public-course-catalogue";
import styles from "./home-release.module.css";
import { getApprovedTestimonials } from "@/lib/testimonials";

export const dynamic = "force-dynamic";
const homeTitle = "Online Statistics, Mathematics & Life Sciences Tutoring | My Academic Tutor";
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

// Decorative, schematic subject icons: no external images or client-side code.
function SubjectMark({ slug }: { slug: string }) {
  return <svg className={styles.subjectMark} viewBox="0 0 80 48" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round">
    {slug === "statistics" && <><path d="M5 40H75M7 38C20 38 24 8 40 8S60 38 73 38"/><path d="M40 8V40" strokeDasharray="3 4" opacity=".55"/></>}
    {slug === "mathematics" && <><path d="M8 24H72M40 5V43" opacity=".45"/><path d="M12 9Q40 76 68 9"/></>}
    {slug === "data-science" && <><path d="M9 6V41H74" opacity=".45"/><path d="M15 35L69 10"/>{[[18,29],[27,34],[34,24],[45,20],[54,24],[63,12]].map(([x,y],i)=><circle key={i} cx={x} cy={y} r="2.4" fill="currentColor" stroke="none"/>)}</>}
    {slug === "biostatistics" && <><path d="M8 6V41H74" opacity=".45"/><path d="M9 11H25V17H38V22H54V28H72"/><path d="M9 11H19V22H32V30H48V35H72" strokeDasharray="3 3" opacity=".72"/></>}
    {slug === "bioinformatics" && <>{Array.from({length:4},(_,r)=>Array.from({length:7},(_,c)=><rect key={`${r}-${c}`} x={12+c*8} y={7+r*9} width="6" height="7" rx="1" fill="currentColor" stroke="none" opacity={.16+((r*7+c*3+r*c)%5)*.17}/>))}</>}
    {slug === "biotechnology" && <><ellipse cx="40" cy="24" rx="31" ry="18"/><circle cx="40" cy="24" r="9"/><path d="M15 22l6 3m39-7l5 3M25 34l5-2M37 19l6 10M43 19l-6 10"/></>}
  </svg>;
}

// Reuse the public catalogue contract; no draft/private course data is requested.
// One bounded, uncached read, with a generic fallback on missing configuration/errors.
async function FeaturedCourses() {
  let courses: PublicCourse[] = [];
  try {
    const {data, error, count} = await createAdminClient().from("academic_courses")
      .select("id, slug, code, title, description, academic_level", {count: "exact"})
      .eq("lifecycle_status", "published").order("sort_order", {ascending: true}).limit(100);
    if (!error && Array.isArray(data) && count === data.length && data.length <= 100) {
      const rows = data as PublicCourse[];
      if (rows.every(c => c && typeof c.id === "string" && c.id && typeof c.slug === "string" && /^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(c.slug) && typeof c.code === "string" && typeof c.title === "string" && c.title.trim() && (c.academic_level === "undergraduate" || c.academic_level === "postgraduate")) && new Set(rows.map(c=>c.id)).size === rows.length) {
        const published = publicCatalogueCourses(rows);
        const unique = published.filter(c=>published.filter(other=>other.slug === c.slug).length === 1);
        const candidates = unique.filter(c=>c.code.startsWith("STAT-") && c.academic_level === "undergraduate");
        for (const pattern of [/probability/i, /statistical inference/i, /regression|linear models/i]) {
          const match = candidates.find(c=>pattern.test(c.title) && !courses.some(existing=>existing.id===c.id));
          if (match) courses.push(match);
        }
      }
    }
  } catch { /* The public catalogue link remains available. */ }
  return <section className="mat2-section" aria-labelledby="mat-featured-title"><div className="mat2-shell">
    <p className="mat2-kicker">Structured academic learning</p><h2 id="mat-featured-title">Build your knowledge, step by step.</h2>
    <p className="mat-home-section-intro">Explore published course outlines and enquire about access. Enrolled learners study in their private workspace.</p>
    {courses.length > 0 && <ul className={styles.courseGrid} aria-label="Featured published courses">{courses.map((course,index)=><li key={course.id} className={styles.courseCard}><span className={styles.courseEyebrow}>{courseLevel(course.academic_level)} · Course {String(index+1).padStart(2,"0")}</span><h3><Link href={`/courses/${course.slug}`} prefetch={false}>{course.title}</Link></h3><Link href={`/courses/${course.slug}`} className="mat2-text-link" prefetch={false} aria-label={`View ${course.title} curriculum`}>View curriculum <span aria-hidden="true">↗</span></Link></li>)}</ul>}
    <Link href="/courses" className="mat2-text-link" prefetch={false}>Browse academic courses <span aria-hidden="true">↗</span></Link>
  </div></section>;
}

export default function HomePage() {
  return <div className={`mat2-public ${styles.home}`}>
    <section className="mat-home-hero" aria-labelledby="mat-home-title">
      <div className="mat2-shell mat-home-hero-grid">
        <div className="mat-home-hero-copy">
          <p className="mat2-kicker">Quantitative &amp; life sciences</p>
          <h1 id="mat-home-title">Master statistics, mathematics and <em>life sciences.</em></h1>
          <p className="mat-home-lead">Specialist online tutoring in statistics, mathematics, data science and the life sciences. Learn with academic specialists through one-to-one lessons and structured courses.</p>
          <div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat2_home_tutoring" className="mat2-primary">Request tutoring <span aria-hidden="true">↗</span></TrackedLink><Link href="/courses" className="mat2-secondary">Explore courses</Link></div>
          <p className="mat-home-note">Undergraduate · Postgraduate · Research level · Live tutoring for adults 18+</p>
          <div className="mat-a03-hero-details"><Link href="/pricing">Tutoring from {tutoringStartingPrice}/hour</Link><span aria-hidden="true">·</span><Link href="#mat-academic-leads">Meet our academic leads</Link></div>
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
      <p className="mat2-kicker">Six specialist disciplines</p>
      <h2 id="mat-home-subjects-title">Find your subject.</h2>
      <p className="mat-home-section-intro">Explore our teaching areas, from foundations to advanced methods. Tutoring is subject to suitable tutor availability.</p>
      <ul className={styles.subjectGrid} aria-label="Specialist disciplines">
        {coreSubjects.map((subject, index) => (
          <li key={subject.slug} className={styles.subjectCard}>
            <div className={styles.subjectTop}><span className={styles.subjectNumber} aria-hidden="true">{String(index + 1).padStart(2, "0")}</span><SubjectMark slug={subject.slug}/></div>
            <h3><Link href={`/subjects/${subject.slug}`} prefetch={false}>{subject.name}<span aria-hidden="true">↗</span></Link></h3>
            <p>{subject.short}</p>
            <details className={styles.subjectDetails}><summary>Explore topics <span className={styles.disclosureMark} aria-hidden="true"/></summary><ul className={styles.topics} aria-label={`${subject.name} example topics`}>{subject.topics.slice(0, 6).map(topic => <li key={topic}>{topic}</li>)}</ul><Link href={`/find-a-tutor?subject=${encodeURIComponent(subject.name)}#tutoring-enquiry`} className="mat2-text-link" prefetch={false}>Request {subject.name} tutoring <span aria-hidden="true">↗</span></Link></details>
          </li>
        ))}
      </ul>
      <Link href="/subjects" className="mat2-text-link">View all subject information ↗</Link>
    </div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell"><h2>Two ways to learn.</h2><div className="mat2-option-grid">
      <article><h3>One-to-one tutoring</h3><p>Bring a difficult concept, module, exam topic or research method. Work through explanations and examples with a tutor, at a pace that suits your learning.</p><Link href="/tutoring" className="mat2-text-link">Explore tutoring ↗</Link><Link href="/pricing" className="mat2-text-link">From {tutoringStartingPrice}/hour ↗</Link></article>
      <article><h3>Structured learning</h3><p>Explore organised curricula with mathematical theory, worked examples and computational practice. Enquire about access to a course, or start with our free guides.</p><Link href="/courses" className="mat2-text-link">Browse courses ↗</Link><Link href="/learn" className="mat2-text-link">Free learning resources ↗</Link></article>
    </div></div></section>
    <Suspense fallback={null}><FeaturedCourses/></Suspense>
    <Suspense fallback={null}><HomeTestimonials/></Suspense>
    <section className="mat2-section" id="mat-academic-leads" data-home-leads aria-labelledby="mat-academic-leads-title"><div className="mat2-shell"><p className="mat2-kicker">Academic expertise</p><h2 id="mat-academic-leads-title">Meet our academic leads.</h2><MatFounders/><Link href="/about" className="mat2-text-link">About our approach ↗</Link></div></section>
    <section className="mat2-section mat2-soft mat-a03-process" aria-labelledby="mat-a03-process-title"><div className="mat2-shell">
      <p className="mat2-kicker">Getting started</p><h2 id="mat-a03-process-title">Start in three simple steps.</h2>
      <ol className="mat-a03-steps">
        <li><span aria-hidden="true">01</span><h3>Tell us what you need</h3><p>Share your subject, level, study goals and preferred times.</p></li>
        <li><span aria-hidden="true">02</span><h3>Review your recommendation</h3><p>We suggest suitable support and confirm the tutor, availability and quote.</p></li>
        <li><span aria-hidden="true">03</span><h3>Decide and arrange a lesson</h3><p>Agree the details before booking. There is no obligation to proceed.</p></li>
      </ol>
      <div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat_a03_home_process" className="mat2-primary">Request tutoring</TrackedLink><Link href="/how-it-works" className="mat2-secondary">How tutoring works</Link></div>
    </div></section>
    <section className="mat2-section"><div className="mat2-shell mat2-split"><div><h2>Learn from wherever you are.</h2><p>Online tutoring in English, with sessions arranged around your time zone and tutor availability. International enquiries are welcome.</p><Link href="/pricing" className="mat2-text-link">Fees and currencies ↗</Link></div><div className="mat2-region-links"><Link href="/uk">United Kingdom <span>GBP ↗</span></Link><Link href="/us">United States <span>USD ↗</span></Link><Link href="/ca">Canada <span>CAD ↗</span></Link><Link href="/find-a-tutor#tutoring-enquiry">Other countries <span>Enquire ↗</span></Link></div></div></section>
    <section className="mat2-section mat2-closing"><div className="mat2-shell mat2-split"><div><h2>Ready to learn with MAT?</h2><p>Tell us what you are studying so we can recommend a tutor and confirm the fees before you book.</p></div><div className="mat2-actions"><TrackedLink href="/find-a-tutor" trackingId="mat2_home_final" className="mat2-primary">Request tutoring <span aria-hidden="true">↗</span></TrackedLink></div></div></section>
  </div>;
}
