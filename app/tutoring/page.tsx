import type { Metadata } from "next";
import Link from "next/link";
import TrackedLink from "@/components/TrackedLink";
import { tutoringStartingPrice } from "@/lib/public-pricing";
import { tutoringServices } from "@/lib/tutoring-services";
import { highIntentTutoringPages } from "@/lib/high-intent-tutoring";
import { coreSubjects } from "@/lib/tutoring-data";
import MatScienceShowcase from "./MatScienceShowcase";
import styles from "./tutoring-release.module.css";

const siteUrl = process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") || "https://www.myacademictutor.com";
export const metadata: Metadata = {
  title: "Personalised Online Tutoring | Quantitative & Life Sciences",
  description: "Specialist one-to-one tutoring for adult learners in statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology, from university study to research-level learning.",
  alternates: { canonical: `${siteUrl}/tutoring` },
};

const disciplineDetails: Record<string, { summary: string; topics: string[] }> = {
  statistics: { summary: "Reason with data, uncertainty and statistical models.", topics: ["Probability & inference", "Regression & design", "R, SPSS & Stata"] },
  mathematics: { summary: "Develop intuition, mathematical reasoning and problem-solving skills.", topics: ["Algebra & calculus", "Linear algebra", "Analysis & differential equations"] },
  "data-science": { summary: "Turn data into meaningful, reproducible analyses.", topics: ["Python, R & SQL", "Machine learning", "Data visualisation"] },
  biostatistics: { summary: "Understand quantitative methods for health and medical research.", topics: ["Clinical trials", "Epidemiology", "Survival analysis"] },
  bioinformatics: { summary: "Connect biological questions with computational methods.", topics: ["Genomics & NGS", "RNA-seq", "Reproducible workflows"] },
  biotechnology: { summary: "Connect molecular and cellular mechanisms with experimental evidence.", topics: ["Genetics & biochemistry", "Plant biology & botany", "PCR & experimental principles"] },
};

const focusedTopics: Record<string, { topics: string[]; guides: string[] }> = {
  statistics: { topics: ["Probability & inference", "Regression & econometrics", "R, SPSS & statistical software"], guides: ["statistics-tutor-online", "r-statistics-tutor", "spss-tutor", "econometrics-tutor"] },
  mathematics: { topics: ["Calculus & analysis", "Linear algebra & matrices", "Differential equations"], guides: [] },
  "data-science": { topics: ["Python, R & SQL", "Machine learning & clustering", "Data cleaning & visualisation"], guides: ["data-science-tutor"] },
  biostatistics: { topics: ["Clinical trials & study design", "Epidemiology", "Survival & health-data analysis"], guides: ["medical-statistics-tutor"] },
  bioinformatics: { topics: ["Genomics & sequencing", "RNA-seq & gene expression", "Computational workflows"], guides: [] },
  biotechnology: { topics: ["Molecular biology & genetics", "Biochemistry & plant biology", "PCR & experimental principles"], guides: [] },
};

const serviceDescriptions: Record<string, string> = {
  "one-to-one-tutoring": "Build understanding with regular, personalised sessions in your chosen subject.",
  "exam-preparation": "Revise difficult concepts and practise exam-style questions with feedback.",
  "university-tutoring": "Work through lecture material, problem sheets, scientific concepts and practical methods.",
  "masters-support": "Explore advanced theory, specialist methods, scientific computing and research preparation.",
  "statistics-data-analysis": "Connect method choice, calculations, software and the interpretation of evidence.",
  "dissertation-research": "Develop your understanding of research design, methodology and interpretation while keeping your work your own.",
  "coding-software": "Understand programming, scientific software, errors and reproducible analytical workflows.",
};

function SubjectVisual({ slug }: { slug: string }) {
  return <svg aria-hidden="true" focusable="false" viewBox="0 0 96 64" fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round">
    {slug === "statistics" ? <><path d="M8 53H88M10 49C28 49 27 11 48 11S68 49 86 49"/><path d="M48 11V53" strokeDasharray="3 4" opacity=".65"/></> :
     slug === "mathematics" ? <><path d="M8 32H88M48 6V58" opacity=".4"/><path d="M13 9Q48 104 83 9"/><circle cx="48" cy="56" r="2" fill="currentColor"/></> :
     slug === "data-science" ? <><path d="M10 8V54H88" opacity=".45"/><path d="M15 49L85 12" strokeDasharray="4 4"/>{[[20,42],[31,45],[36,32],[48,33],[56,21],[67,25],[80,13]].map(([x,y])=><circle key={x} cx={x} cy={y} r="3" fill="currentColor" stroke="none"/>)}</> :
     slug === "biostatistics" ? <><path d="M10 8V54H88" opacity=".45"/><path d="M11 13H28V20H44V28H65V34H85"/><path d="M11 13H23V29H42V39H60V47H85" strokeDasharray="3 3"/></> :
     slug === "bioinformatics" ? <>{Array.from({length:35},(_,i)=><rect key={i} x={14+(i%7)*10} y={7+Math.floor(i/7)*10} width="8" height="8" rx="1" fill="currentColor" stroke="none" opacity={.16+((i*3+Math.floor(i/7))%5)*.18}/>)}</> :
     <><ellipse cx="48" cy="32" rx="35" ry="24"/><ellipse cx="48" cy="32" rx="12" ry="10"/><path d="M21 27q8 -9 13 2t-8 8M67 18q12 7 0 13M65 44l8 -4M29 46l6 -5M44 29l8 6M52 29l-8 6"/></>}
  </svg>;
}

export default function Page() {
  return <div className={styles.page}>
    <section className={styles.hero}>
      <div className={`${styles.wrap} ${styles.heroGrid}`}>
        <div>
          <p className={styles.eyebrow}>PERSONALISED ONLINE TUTORING</p>
          <h1>Specialist tutoring.<br/> <span>Deeper understanding.</span></h1>
          <p className={styles.lead}>One-to-one teaching across mathematics, statistics, data science and life sciences. Work through difficult concepts, university modules and research methods with guidance tailored to your learning goals.</p>
          <div className={styles.actions}>
            <TrackedLink href="/find-a-tutor" className={styles.primary} trackingId="tutoring_v3_hero">Request tutoring <span aria-hidden="true">→</span></TrackedLink>
            <Link href="#tutoring-disciplines" className={styles.secondary}>Explore disciplines</Link>
          </div>
          <ul className={styles.facts}><li>From {tutoringStartingPrice}/hour</li><li>Online 1:1 teaching</li><li>Adult learners (18+)</li></ul>
        </div>
        <aside className={styles.panel} aria-label="What a tutoring session can do">
          <p className={styles.eyebrow}>A SESSION BUILT AROUND YOU</p>
          <h2>Understand. Practise. Apply.</h2>
          <ol className={styles.steps}>
            <li><span aria-hidden="true">01</span><div><strong>Start with the concept</strong><p>Explore the principles, definitions and mechanisms behind the topic.</p></div></li>
            <li><span aria-hidden="true">02</span><div><strong>Work through an example</strong><p>Use calculations, diagrams, code or scientific evidence to build understanding.</p></div></li>
            <li><span aria-hidden="true">03</span><div><strong>Develop independence</strong><p>Practise explaining and applying what you have learned.</p></div></li>
          </ol>
        </aside>
      </div>
    </section>
    <section id="tutoring-disciplines" className={styles.section}>
      <div className={styles.wrap}>
        <header className={styles.sectionHead}><div><p className={styles.eyebrow}>QUANTITATIVE & LIFE SCIENCES</p><h2>Find your subject.</h2></div><p>Six specialist disciplines, from undergraduate foundations to advanced postgraduate and research-level learning. Tutor availability depends on the topic and level.</p></header>
        <div className={styles.disciplines}>
          {coreSubjects.map((subject, index) => { const detail = disciplineDetails[subject.slug]; return <article key={subject.slug} className={styles.discipline}>
            <div className={styles.disciplineTop}><span className={styles.number}>{String(index+1).padStart(2,"0")}</span><div className={styles.visual} data-discipline={subject.slug}><SubjectVisual slug={subject.slug}/></div></div>
            <h3><Link href={`/subjects/${subject.slug}`}>{subject.name}</Link></h3>
            <p>{detail.summary}</p><details className={styles.topicDisclosure}><summary>Explore topics</summary><ul className={styles.topics}>{detail.topics.map(topic=><li key={topic}>{topic}</li>)}</ul></details>
            <Link className={styles.more} href={`/subjects/${subject.slug}`}>Explore {subject.name.toLowerCase()} <span aria-hidden="true">→</span></Link>
          </article>; })}
        </div>
      </div>
    </section>
    <section className={`${styles.section} ${styles.labSection}`} aria-labelledby="mat-science-title">
      <div className={styles.wrap}>
        <header className={styles.sectionHead}><div><p className={styles.eyebrow}>A TASTE OF MAT TEACHING</p><h2 id="mat-science-title">Explore a concept.</h2></div><p>Choose a discipline, change a parameter and see what happens. Six small examples of learning through visual reasoning.</p></header>
        <MatScienceShowcase />
        <p className={styles.topicNote}>These demonstrations are illustrative, not assessments or research results.</p>
      </div>
    </section>
    <section className={`${styles.section} ${styles.soft}`} id="tutoring-options">
      <div className={styles.wrap}>
        <header className={styles.sectionHead}><div><p className={styles.eyebrow}>FLEXIBLE ACADEMIC SUPPORT</p><h2>Choose how you learn.</h2></div><p>Arrange a focused lesson or ongoing support for your subject, module, examination or research methods.</p></header>
        <div className={styles.services}>{tutoringServices.map((service,index)=><Link key={service.slug} href={`/tutoring/${service.slug}`} className={styles.service}><span className={styles.number}>{String(index+1).padStart(2,"0")}</span><div><h3>{service.title}</h3><p>{serviceDescriptions[service.slug] || service.short}</p></div><span className={styles.more} aria-hidden="true">View details →</span></Link>)}</div>
      </div>
    </section>
    <section className={styles.section} aria-labelledby="focused-support-title">
      <div className={styles.wrap}>
        <header className={styles.sectionHead}><div><p className={styles.eyebrow}>FOCUSED SUPPORT</p><h2 id="focused-support-title">Find support for the topic you need.</h2></div><p>Explore a method, scientific concept or software tool across all six disciplines. Choose a subject to see its learning topics and available tutoring pathways.</p></header>
        <div className={styles.focusGrid}>
          {coreSubjects.map(subject=>{const detail=focusedTopics[subject.slug];return <article className={styles.focusCard} key={subject.slug}>
            <div className={styles.focusHeading}><div className={styles.focusVisual} data-discipline={subject.slug}><SubjectVisual slug={subject.slug}/></div><h3>{subject.name}</h3></div>
            <ul className={styles.focusTopics}>{detail.topics.map(topic=><li key={topic}>{topic}</li>)}</ul>
            <Link href={`/subjects/${subject.slug}`} className={styles.more}>Explore {subject.name.toLowerCase()} <span aria-hidden="true">→</span></Link>
            {detail.guides.length>0 && <details className={styles.focusDisclosure}><summary>Specialist tutoring pages</summary><div className={styles.focusLinks}>{detail.guides.map(slug=>{const guide=highIntentTutoringPages.find(page=>page.slug===slug);return guide?<Link key={slug} href={`/tutoring/${guide.slug}`}>{guide.title} <span aria-hidden="true">→</span></Link>:null;})}</div></details>}
          </article>;})}
        </div>
        <div className={styles.researchSupport}><div><p className={styles.eyebrow}>ACROSS DISCIPLINES</p><h3>Research methods & independent projects</h3><p>Understand study design, evidence, analysis choices and reproducible workflows. Your assessed work remains your own.</p></div><div className={styles.focusLinks}>{highIntentTutoringPages.filter(page=>page.slug==="research-methods-tutor"||page.slug==="dissertation-statistics-support").map(page=><Link key={page.slug} href={`/tutoring/${page.slug}`}>{page.title} <span aria-hidden="true">→</span></Link>)}<Link href="/tutoring/dissertation-research">Dissertation & research project support <span aria-hidden="true">→</span></Link></div></div>
        <p className={styles.topicNote}>Not sure which topic fits? <Link href="/find-a-tutor">Tell us what you are studying</Link> and we can discuss suitable support. Tutor availability depends on your topic and level.</p>
      </div>
    </section>
    <section className={`${styles.section} ${styles.soft}`}>
      <div className={`${styles.wrap} ${styles.approach}`}>
        <div><p className={styles.eyebrow}>OUR TEACHING APPROACH</p><h2>Learn through practice.</h2></div>
        <div><p>We adapt explanations, examples and practice to what you understand. From mathematical derivations and code to biological diagrams and experimental reasoning, the aim is to build transferable understanding.</p><p>Tutors explain and guide your practice. Assessed work, dissertations and academic submissions remain your own.</p><Link href="/academic-integrity" className={styles.more}>Academic integrity policy <span aria-hidden="true">→</span></Link></div>
      </div>
    </section>
    <section className={styles.final}><div className={`${styles.wrap} ${styles.finalInner}`}><div><h2>Ready to arrange a lesson?</h2><p><Link href="/how-it-works">How tutoring works</Link> · No obligation to book.</p></div><TrackedLink href="/find-a-tutor" trackingId="tutoring_v3_footer" className={styles.lightButton}>Request tutoring <span aria-hidden="true">→</span></TrackedLink></div></section>
  </div>;
}
