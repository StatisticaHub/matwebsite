import {
  learningHubCategoryTutoringHref,
  learningHubResourceTutoringHref,
} from "@/lib/learning-hub-conversion";
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";

import LearningBreadcrumbs from "@/components/LearningBreadcrumbs";
import LearningResourceCard from "@/components/LearningResourceCard";
import TrackedLink from "@/components/TrackedLink";
import {
  getRelatedResources,
  getResource,
  getResourceCategory,
  getResourcesByCategory,
  resourceCategories,
  resources,
} from "@/lib/resources";

const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export function generateStaticParams() {
  return [
    ...resources.map((resource) => ({ slug: resource.slug })),
    ...resourceCategories.map((category) => ({ slug: category.slug })),
  ];
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const category = getResourceCategory(slug);

  if (category) {
    const canonical = `${siteUrl}/learn/${category.slug}`;
    return {
      title: `${category.name} Guides | Learning Hub`,
      description: category.description,
      alternates: { canonical },
      openGraph: {
        type: "website",
        url: canonical,
        siteName: "My Academic Tutor",
        title: `${category.name} Guides | My Academic Tutor`,
        description: category.description,
      },
    };
  }

  const resource = getResource(slug);
  if (!resource) return {};

  const canonical = `${siteUrl}/learn/${resource.slug}`;

  return {
    title: resource.title,
    description: resource.description,
    keywords: resource.keywords,
    authors: [{ name: "My Academic Tutor Academic Team", url: `${siteUrl}/about` }],
    alternates: { canonical },
    openGraph: {
      type: "article",
      url: canonical,
      siteName: "My Academic Tutor",
      title: resource.title,
      description: resource.description,
      publishedTime: resource.publishedAt,
      modifiedTime: resource.updatedAt,
      section: resource.category,
      tags: resource.keywords,
    },
    twitter: {
      card: "summary",
      title: resource.title,
      description: resource.description,
    },
  };
}

function CategoryPage({ slug }: { slug: string }) {
  const category = getResourceCategory(slug);
  if (!category) notFound();

  const categoryResources = getResourcesByCategory(category.slug);
  const pageUrl = `${siteUrl}/learn/${category.slug}`;

  const breadcrumbSchema = {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    itemListElement: [
      { "@type": "ListItem", position: 1, name: "Home", item: siteUrl },
      { "@type": "ListItem", position: 2, name: "Learning Hub", item: `${siteUrl}/learn` },
      { "@type": "ListItem", position: 3, name: category.name, item: pageUrl },
    ],
  };

  const collectionSchema = {
    "@context": "https://schema.org",
    "@type": "CollectionPage",
    name: `${category.name} learning guides`,
    description: category.description,
    url: pageUrl,
    mainEntity: {
      "@type": "ItemList",
      itemListElement: categoryResources.map((resource, index) => ({
        "@type": "ListItem",
        position: index + 1,
        name: resource.title,
        url: `${siteUrl}/learn/${resource.slug}`,
      })),
    },
  };

  return (
    <>
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(breadcrumbSchema).replace(/</g, "\\u003c") }} />
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(collectionSchema).replace(/</g, "\\u003c") }} />

      <div className="mat-learn">
      <section className="page-hero compact-hero learning-category-hero">
        <div className="shell narrow">
          <LearningBreadcrumbs items={[{ label: "Learning Hub", href: "/learn" }, { label: category.name }]} />
          <h1>{category.name} guides</h1>
          <p className="page-lead">{category.description}</p>

        </div>
      </section>

      <section className="section" id="guides">
        <div className="shell">
          <h2>{categoryResources.length} {categoryResources.length === 1 ? "guide" : "guides"}</h2>
          <div className="resource-grid resource-grid-page">
            {categoryResources.map((resource) => (
              <LearningResourceCard key={resource.slug} resource={resource} />
            ))}
          </div>
        </div>
      </section>

      <div className="shell mat-learn-end">
        <Link href="/learn">← All learning guides</Link>
        <TrackedLink href={category.tutoringHref || learningHubCategoryTutoringHref(category.slug, category.name)} trackingId={`learn_category_${category.slug}_bottom`} contentType="learning_hub_cta">Request tutoring →</TrackedLink>
      </div>
      </div>
    </>
  );
}

function ResourcePage({ slug }: { slug: string }) {
  const resource = getResource(slug);
  if (!resource) notFound();

  const category = getResourceCategory(resource.categorySlug);
  const related = getRelatedResources(resource, 3);
  const pageUrl = `${siteUrl}/learn/${resource.slug}`;

  const articleSchema = {
    "@context": "https://schema.org",
    "@type": "Article",
    headline: resource.title,
    description: resource.description,
    url: pageUrl,
    mainEntityOfPage: pageUrl,
    ...(resource.publishedAt ? { datePublished: resource.publishedAt } : {}),
    ...(resource.updatedAt ? { dateModified: resource.updatedAt } : {}),
    author: {
      "@type": "Organization",
      name: "My Academic Tutor Academic Team",
      url: `${siteUrl}/about`,
    },
    publisher: {
      "@type": "Organization",
      name: "My Academic Tutor",
      url: siteUrl,
    },
    articleSection: resource.category,
    keywords: resource.keywords.join(", "),
    inLanguage: "en",
  };

  const breadcrumbSchema = {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    itemListElement: [
      { "@type": "ListItem", position: 1, name: "Home", item: siteUrl },
      { "@type": "ListItem", position: 2, name: "Learning Hub", item: `${siteUrl}/learn` },
      ...(category ? [{ "@type": "ListItem", position: 3, name: category.name, item: `${siteUrl}/learn/${category.slug}` }] : []),
      { "@type": "ListItem", position: category ? 4 : 3, name: resource.title, item: pageUrl },
    ],
  };

  return (
    <>
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(articleSchema).replace(/</g, "\\u003c") }} />
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(breadcrumbSchema).replace(/</g, "\\u003c") }} />

      <div className="mat-learn">
      <section className="page-hero compact-hero learning-article-hero">
        <div className="shell article-shell">
          <LearningBreadcrumbs
            items={[
              { label: "Learning Hub", href: "/learn" },
              ...(category ? [{ label: category.name, href: `/learn/${category.slug}` }] : []),
              { label: resource.title },
            ]}
          />
          <div className="eyebrow">{resource.category}</div>
          <h1>{resource.title}</h1>
          <p className="page-lead">{resource.description}</p>
          <div className="learning-article-byline">
            <span>{resource.readTime} read</span>
            <span>{resource.level}</span>
            <span>My Academic Tutor Academic Team</span>
            {resource.updatedAt ? <span>Updated {new Intl.DateTimeFormat("en-GB", { day: "numeric", month: "short", year: "numeric", timeZone: "UTC" }).format(new Date(`${resource.updatedAt}T00:00:00Z`))}</span> : null}
          </div>
        </div>
      </section>

      <article className="section learning-article">
        <div className="shell article-shell">
          <nav className="mat-learn-contents" aria-label="Guide contents">
            <h2>In this guide</h2>
            <ol>{resource.sections.map((section, index) => <li key={index}><a href={`#guide-section-${index + 1}`}>{section.heading}</a></li>)}</ol>
          </nav>
          <aside className="learning-takeaways" aria-label="Key takeaways">
            <div className="eyebrow">KEY TAKEAWAYS</div>
            <ul>
              {resource.takeaways.map((takeaway) => <li key={takeaway}>{takeaway}</li>)}
            </ul>
          </aside>

          <div className="learning-article-body">
            {resource.sections.map((section, index) => (
              <section key={index} id={`guide-section-${index + 1}`}>
                <h2>{section.heading}</h2>
                {section.body.map((paragraph, index) => <p key={index}>{paragraph}</p>)}
                {section.bullets?.length ? (
                  <ul className="learning-article-list">
                    {section.bullets.map((bullet) => <li key={bullet}>{bullet}</li>)}
                  </ul>
                ) : null}
                {section.note ? <div className="learning-note"><strong>Keep in mind</strong><p>{section.note}</p></div> : null}
              </section>
            ))}
          </div>

          <div className="mat-learn-support">
            <div><h2>Need help with this topic?</h2><p>Work through the method with a tutor, using your own learning goals.</p></div>
            <TrackedLink href={learningHubResourceTutoringHref(resource)} className="button button-primary" trackingId={`learn_${resource.slug}_topic_help`} contentType="learning_hub_cta">Request tutoring</TrackedLink>
          </div>
          {resource.tutoringLinks.length ? <nav className="mat-learn-other-support" aria-label="Related tutoring">{resource.tutoringLinks.map((link, index) => <TrackedLink key={`${link.href}-${index}`} href={link.href} trackingId={`learn_${resource.slug}_support_${index + 1}`} contentType="learning_hub_cta">{link.label}</TrackedLink>)}</nav> : null}

          {related.length ? (
            <section className="learning-related-section">
              <div className="section-head">
                <div>
                  <h2>Related guides</h2>
                </div>
                {category ? <Link className="text-link" href={`/learn/${category.slug}`}>All {category.name} guides</Link> : null}
              </div>
              <div className="resource-grid">
                {related.map((item) => <LearningResourceCard key={item.slug} resource={item} />)}
              </div>
            </section>
          ) : null}

          <div className="learning-editorial-note">
            <p><strong>About this guide:</strong> Educational content from My Academic Tutor. It is intended to support understanding and independent study, not replace course-specific teaching, supervision or assessed work.</p>
            <Link href="/learn/editorial-policy">Editorial policy</Link>
          </div>
        </div>
      </article>
      </div>
    </>
  );
}

export default async function Page({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  if (getResourceCategory(slug)) return <CategoryPage slug={slug} />;
  if (getResource(slug)) return <ResourcePage slug={slug} />;
  notFound();
}
