import type { Metadata } from "next";
import Link from "next/link";
import MatFounders from "@/components/MatFounders";

const title = "About My Academic Tutor";
const description = "Meet Rahul and Mrinalini Gupta, the academic leads behind specialist tutoring in quantitative and life sciences. Explore their postgraduate backgrounds and teaching approach.";
export const metadata: Metadata = {
  title: "About",
  description,
  alternates: { canonical: "/about" },
  openGraph: { title, description, url: "/about", type: "website", images: [{ url: "/mat/science-editorial.webp", width: 1266, height: 1024, alt: "Illustration of quantitative and life sciences" }] },
};

export default function Page() {
  return <div className="mat2-public mat-a033-about">
    <section className="mat2-section mat2-soft" aria-labelledby="mat-about-title">
      <div className="mat2-shell mat2-split">
        <div>
          <p className="mat2-kicker">About My Academic Tutor</p>
          <h1 id="mat-about-title">Education built around understanding.</h1>
          <p className="mat2-lead">Specialist online tutoring and structured learning across quantitative and life sciences.</p>
        </div>
        <div>
          <p>My Academic Tutor brings together complementary postgraduate backgrounds in statistics, medical statistics, bioinformatics and botany. Our aim is to help learners build the knowledge and reasoning needed to work independently.</p>
          <div className="mat2-actions"><Link href="#academic-leads" className="mat2-primary">Meet our academic leads</Link><Link href="/subjects" className="mat2-secondary">Explore subjects</Link></div>
        </div>
      </div>
    </section>
    <section className="mat2-section" id="academic-leads" aria-labelledby="mat-about-leads-title">
      <div className="mat2-shell">
        <p className="mat2-kicker">The people behind MAT</p>
        <h2 id="mat-about-leads-title">Postgraduate expertise. Personalised learning.</h2>
        <p>Our academic leads combine quantitative and biological perspectives across six specialist disciplines.</p>
        <MatFounders detailed/>
      </div>
    </section>
    <section className="mat2-section mat2-soft" aria-labelledby="mat-about-principles">
      <div className="mat2-shell">
        <p className="mat2-kicker">Our approach</p>
        <h2 id="mat-about-principles">Learn to work independently.</h2>
        <div className="mat-a033-principles">
          <article><h3>Understand the foundations</h3><p>Build knowledge from first principles, connecting concepts with mathematical or biological reasoning.</p></article>
          <article><h3>Apply the methods</h3><p>Use worked examples, guided practice and computational exercises where appropriate.</p></article>
          <article><h3>Develop independent judgement</h3><p>Interpret results, question assumptions and practise explaining your own reasoning.</p></article>
        </div>
        <p>We provide educational guidance, not completion of assessed work on behalf of students. <Link href="/academic-integrity" className="mat2-text-link">Read our academic integrity policy</Link>.</p>
      </div>
    </section>
    <section className="mat2-section mat2-closing">
      <div className="mat2-shell mat2-split">
        <div><h2>Find the right academic support.</h2><p>Tell us what you are studying and the topics you want to understand.</p></div>
        <div className="mat2-actions"><Link href="/find-a-tutor" className="mat2-primary">Request tutoring</Link><Link href="/courses" className="mat2-secondary">Explore courses</Link></div>
      </div>
    </section>
  </div>;
}
