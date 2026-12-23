import type { Metadata } from "next";
import Link from "next/link";

import LearningHubExplorer from "@/components/LearningHubExplorer";
import { getCategoryCounts, learningHubStats } from "@/lib/learning-hub";
import { resourceCategories, resources } from "@/lib/resources";

const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export const metadata: Metadata = {
  title: "Learning Hub | Free Academic Guides",
  description:
    "Free academic guides to statistics, mathematics, biostatistics, bioinformatics, programming and research methods.",
  alternates: { canonical: `${siteUrl}/learn` },
  openGraph: {
    type: "website",
    url: `${siteUrl}/learn`,
    siteName: "My Academic Tutor",
    title: "My Academic Tutor Learning Hub",
    description:
      "Practical academic guides that explain difficult quantitative and research topics clearly.",
  },
};

export default function Page() {
  const categories = getCategoryCounts();


  const collectionSchema = {
    "@context": "https://schema.org",
    "@type": "CollectionPage",
    name: "My Academic Tutor Learning Hub",
    url: `${siteUrl}/learn`,
    description: metadata.description,
    isPartOf: { "@id": `${siteUrl}/#website` },
    mainEntity: {
      "@type": "ItemList",
      itemListElement: resources.map((resource, index) => ({
        "@type": "ListItem",
        position: index + 1,
        name: resource.title,
        url: `${siteUrl}/learn/${resource.slug}`,
      })),
    },
  };

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: JSON.stringify(collectionSchema).replace(/</g, "\\u003c"),
        }}
      />

      <div className="mat-learn">
        <section className="mat-learn-hero">
          <div className="shell mat-learn-intro">
            <div>
              <span className="mat-learn-kicker">Learning Hub</span>
              <h1>Ideas worth understanding.</h1>
              <p>Free academic guides to quantitative methods, life sciences and research. Find explanations, common pitfalls and related reading.</p>
            </div>
            <div className="mat-learn-counts" aria-label="Library size">
              <div><strong>{learningHubStats.guides}</strong><span>Published guides</span></div>
              <div><strong>{learningHubStats.categories}</strong><span>Topic areas</span></div>
            </div>
          </div>
        </section>
        <section className="shell mat-learn-library" id="all-guides">
          <h2>Find a guide</h2>
          <LearningHubExplorer resources={resources.map(({ slug, title, category, categorySlug, description, readTime, level, keywords, takeaways, featured }) => ({ slug, title, category, categorySlug, description, readTime, level, keywords, takeaways, featured }))} categories={resourceCategories} />
        </section>
        <section className="mat-learn-topics">
          <div className="shell">
            <h2>Browse by topic</h2>
            <nav aria-label="Learning topics" className="mat-learn-topic-list">
              {categories.map(category => <Link key={category.slug} href={`/learn/${category.slug}`}><strong>{category.name}</strong><span>{category.count} {category.count === 1 ? "guide" : "guides"} <span aria-hidden="true">→</span></span></Link>)}
            </nav>
            <div className="mat-learn-end"><Link href="/learn/editorial-policy">Editorial policy</Link><Link href="/find-a-tutor">Request tutoring <span aria-hidden="true">→</span></Link></div>
          </div>
        </section>
      </div>
    </>
  );
}
