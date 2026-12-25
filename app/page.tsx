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
    url: "/", images: [{ url: "/mat/science-atlas-r04.webp", width: 1200, height: 950, alt: "Original visual atlas of quantitative and life sciences" }],
  },
  twitter: { card: "summary_large_image", title: homeTitle, description: homeDescription, images: ["/mat/science-atlas-r04.webp"] },
};

// Testimonials are public, consent-filtered records. Keep them uncached so
// withdrawal of publication consent is respected on subsequent requests.
async function HomeTestimonials() {
  const testimonials = await getApprovedTestimonials({ featuredFirst: true, limit: 3 });
  if (!testimonials.length) return null;
  return <section className="mat2-section mat2-soft"><div className="mat2-shell"><p className="mat2-kicker">Student experiences</p><h2>Learning that makes a difference.</h2><div className="mat2-reviews">{testimonials.map(testimonial => <TestimonialCard key={testimonial.id} testimonial={testimonial}/>)}</div><Link href="/testimonials" className="mat2-text-link">Read student experiences ↗</Link></div></section>;
}

// Original schematic SVGs; every open path has explicit fill="none" via the SVG root.
const notation: Record<string, string> = {
  statistics: "X ∼ N(μ, σ²)", mathematics: "f(x) = ax²", "data-science": "ŷ = β₀ + β₁x",
  biostatistics: "S(t) = exp(−λt)", bioinformatics: "log₂ fold change", biotechnology: "5′ → 3′ DNA"
};
function SubjectMark({ slug }: { slug: string }) {
  const normal = Array.from({length:81},(_,i)=>{const x=-3+6*i/80;return `${i===0?"M":"L"}${18+i*204/80},${88-62*Math.exp(-x*x/2)}`}).join(" ");
  const quadratic = Array.from({length:81},(_,i)=>{const x=-2+4*i/80;return `${i===0?"M":"L"}${18+i*204/80},${76-13*x*x}`}).join(" ");
  return <svg className={styles.subjectMark} viewBox="0 0 240 108" aria-hidden="true" focusable="false" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    {slug === "statistics" && <><path d="M18 18V88H222M120 21V88" opacity=".28"/><path d={`${normal} L222 88 L18 88 Z`} fill="currentColor" stroke="none" opacity=".12"/><path d={normal} strokeWidth="3"/><path d="M86 82V88M154 82V88" opacity=".6"/><text x="120" y="103" textAnchor="middle" fill="currentColor" stroke="none" fontSize="10">μ</text></>}
    {slug === "mathematics" && <><path d="M18 76H222M120 17V94" opacity=".36"/><path d={quadratic} strokeWidth="3"/><circle cx="120" cy="76" r="3" fill="currentColor" stroke="none"/><text x="225" y="90" fill="currentColor" stroke="none" fontSize="10">x</text></>}
    {slug === "data-science" && <><path d="M18 16V88H222" opacity=".35"/><path d="M26 79L212 21" strokeDasharray="5 4" strokeWidth="2.5"/>{[[38,70],[57,78],[74,54],[94,62],[115,42],[139,49],[162,25],[181,37],[200,20]].map(([x,y],i)=><circle key={i} cx={x} cy={y} r="3.5" fill="currentColor" stroke="none"/>)}</>}
    {slug === "biostatistics" && <><path d="M18 16V88H222" opacity=".35"/>{[.10,.22].map((h,i)=><path key={h} d={Array.from({length:61},(_,j)=>`${j===0?"M":"L"}${18+j*204/60},${88-70*Math.exp(-h*j/6)}`).join(" ")} strokeWidth="2.8" strokeDasharray={i?"5 4":undefined} opacity={i?.65:1}/>)}<text x="120" y="103" textAnchor="middle" fill="currentColor" stroke="none" fontSize="10">Time</text></>}
    {slug === "bioinformatics" && <>{[[-2,-1,1,2,1,2],[-1,0,1,2,2,1],[2,1,-1,-2,-1,-2],[1,2,0,-1,-2,-1]].map((row,r)=>row.map((v,c)=><rect key={`${r}-${c}`} x={24+c*26} y={12+r*18} width="22" height="14" rx="2" fill={["#476c95","#9bb3cc","#e4e5ec","#d8b789","#ad704c"][v+2]} stroke="none"/>))}{["#476c95","#9bb3cc","#e4e5ec","#d8b789","#ad704c"].map((c,i)=><rect key={c} x="190" y={12+i*14} width="13" height="12" fill={c} stroke="none"/>)}<text x="120" y="103" textAnchor="middle" fill="currentColor" stroke="none" fontSize="10">Simulated expression</text></>}
    {slug === "biotechnology" && <>{Array.from({length:19},(_,i)=>{const x=20+i*11; const q=Math.sin(i*Math.PI/6)*27; return <line key={i} x1={x} x2={x} y1={48-q} y2={48+q} strokeWidth="1.8" opacity=".5"/>})}{[-1,1].map((sign,i)=><path key={sign} d={Array.from({length:91},(_,j)=>`${j===0?"M":"L"}${20+j*198/90},${48+sign*27*Math.sin(j*18/90*Math.PI/6)}`).join(" ")} strokeWidth="3" opacity={i?.65:1}/>)}<text x="20" y="99" fill="currentColor" stroke="none" fontSize="11">5′</text><text x="217" y="99" textAnchor="end" fill="currentColor" stroke="none" fontSize="11">3′</text></>}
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
    {courses.length > 0 && <ul className={styles.courseGrid} aria-label="Featured published courses">{courses.map((course,index)=><li key={course.id} className={styles.courseCard}><div className={styles.courseArt} aria-hidden="true"><SubjectMark slug={/probability/i.test(course.title)?"statistics":/regression|linear models/i.test(course.title)?"data-science":"statistics"}/></div><span className={styles.courseEyebrow}>{courseLevel(course.academic_level)} · Course {String(index+1).padStart(2,"0")}</span><h3><Link href={`/courses/${course.slug}`} prefetch={false}>{course.title}</Link></h3><Link href={`/courses/${course.slug}`} className="mat2-text-link" prefetch={false} aria-label={`View ${course.title} curriculum`}>View curriculum <span aria-hidden="true">↗</span></Link></li>)}</ul>}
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
        <figure className={`mat-home-art ${styles.atlas}`}>
          <img src="/mat/science-atlas-r04.svg" alt="Scientific atlas showing a normal density, quadratic function, DNA double helix and simulated gene expression patterns." width={960} height={760} fetchPriority="high" decoding="async"/>
          <figcaption className={styles.atlasCaption}>The science of understanding <span>Original illustrative models · not research data</span></figcaption>
        </figure>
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
            <span className={styles.notation}>{notation[subject.slug]}</span>
            <h3><Link href={`/subjects/${subject.slug}`} prefetch={false}>{subject.name}<span aria-hidden="true">↗</span></Link></h3>
            <p>{subject.short}</p>
            <details className={styles.subjectDetails}><summary>Explore topics <span className={styles.disclosureMark} aria-hidden="true"/></summary><ul className={styles.topics} aria-label={`${subject.name} example topics`}>{subject.topics.slice(0, 6).map(topic => <li key={topic}>{topic}</li>)}</ul><Link href={`/find-a-tutor?subject=${encodeURIComponent(subject.name)}#tutoring-enquiry`} className="mat2-text-link" prefetch={false}>Request {subject.name} tutoring <span aria-hidden="true">↗</span></Link></details>
          </li>
        ))}
      </ul>
      <div className={styles.subjectFooter}><Link href="/subjects" className="mat2-text-link">View all subject information ↗</Link><Link href="/tutoring" className="mat2-text-link">Try our interactive science showcase ↗</Link></div>
    </div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell"><p className="mat2-kicker">Your learning pathway</p><h2>Two ways to learn.</h2><div className="mat2-option-grid">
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
