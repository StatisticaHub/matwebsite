import { notFound } from "next/navigation";
import type { Metadata } from "next";
import Link from "next/link";

import { createAdminClient } from "@/lib/supabase/admin";

import MatSubjectPage from "@/components/MatSubjectPage";
import { coreSubjectContent } from "@/lib/core-subject-content";
import TutoringLeadForm from "@/components/TutoringLeadForm";
import { subjects } from "@/lib/tutoring-data";
import { getResourcesForSubject } from "@/lib/resources";

import ConversionFaq from "@/components/ConversionFaq";
import StickyTutoringCta from "@/components/StickyTutoringCta";
import SubjectRelatedSupport from "@/components/SubjectRelatedSupport";
import TrackedLink from "@/components/TrackedLink";
import { subjectConversionFaqs } from "@/lib/seo-conversion";
// MAT_SUBJECT_COURSE_PREFIXES
const subjectCoursePrefixes: Record<string, string[]> = {
  statistics: ["STAT-", "MEDSTAT-"],
  biostatistics: ["MEDSTAT-"],
  mathematics: ["MATH-"],
  bioinformatics: ["BIOINF-"],
  "data-science": ["DS-", "DATA-"],
  "machine-learning-ai": ["DS-", "DATA-"],
};


const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export function generateStaticParams() {
  return subjects.map((subject) => ({
    slug: subject.slug,
  }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;

  const subject = subjects.find(
    (item) => item.slug === slug
  );

  if (!subject) {
    return {};
  }

  const canonical =
    `${siteUrl}/subjects/${subject.slug}`;

  const editorial = coreSubjectContent[subject.slug];
  const audienceText =
    subject.audiences.slice(0, 4).join(", ");

  const description =
    editorial ? `Online ${subject.name.toLowerCase()} tutoring for university students, postgraduates and adult learners. ${editorial.areas[0].detail}` :
    `Online ${subject.name} tutoring for learners aged 18+ studying ${audienceText}. Get one-to-one help with ${subject.topics
      .slice(0, 4)
      .join(", ")} and more.`;

  return {
    title:
      `Online ${subject.name} Tutor | One-to-One Tutoring`,

    description,

    alternates: {
      canonical,
    },

    openGraph: {
      type: "website",
      url: canonical,
      title:
        `Online ${subject.name} Tutoring | My Academic Tutor`,
      description,
      siteName: "My Academic Tutor",
    },

    twitter: {
      card: "summary",
      title:
        `Online ${subject.name} Tutoring | My Academic Tutor`,
      description,
    },
  };
}

export default async function Page({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;

  const subject = subjects.find(
    (item) => item.slug === slug
  );

  if (!subject) {
    notFound();
  }

  const related =
    getResourcesForSubject(subject.slug, 3);

  // MAT_SUBJECT_PUBLISHED_COURSES
  const coursePrefixes =
    subjectCoursePrefixes[subject.slug] || [];

  let publishedCourses: Array<{
    id: string;
    slug: string;
    code: string;
    title: string;
    description: string | null;
    academic_level: "undergraduate" | "postgraduate";
    minimum_lessons: number;
    sort_order: number;
  }> = [];

  if (coursePrefixes.length) {
    const supabase =
      createAdminClient();

    const {
      data: courseRows,
      error: courseError,
    } = await supabase
      .from("academic_courses")
      .select(
        `
          id,
          slug,
          code,
          title,
          description,
          academic_level,
          minimum_lessons,
          sort_order
        `,
      )
      .eq("lifecycle_status", "published")
      .order("sort_order", { ascending: true });

    if (courseError) {
      throw new Error(
        `Unable to load published ${subject.name} courses: ${courseError.message}`,
      );
    }

    publishedCourses = (courseRows || []).filter(
      (course) =>
        coursePrefixes.some((prefix) =>
          course.code.startsWith(prefix),
        ),
    );
  }

  const pageUrl =
    `${siteUrl}/subjects/${subject.slug}`;

  const serviceSchema = {
    "@context": "https://schema.org",
    "@type": "Service",

    "@id": `${pageUrl}#service`,

    name:
      `${subject.name} Tutoring`,

    serviceType:
      `Online ${subject.name} tutoring`,

    url: pageUrl,

    description:
      subject.intro,

    provider: {
      "@id":
        `${siteUrl}/#organisation`,
    },

    areaServed: "Worldwide",

    audience: (coreSubjectContent[subject.slug] ? ["Undergraduate", "Postgraduate", "Research and professional"] : subject.audiences).map(
      (audience) => ({
        "@type": "Audience",
        audienceType: `${audience} learners · live tutoring 18+`,
      })
    ),
  };

  if (coreSubjectContent[subject.slug]) {
    return <>
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(serviceSchema).replace(/</g, "\\u003c") }} />
      <MatSubjectPage subject={subject} courses={publishedCourses} resources={related} />
    </>;
  }

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: JSON.stringify(
            serviceSchema
          ).replace(/</g, "\\u003c"),
        }}
      />

      <section className="page-hero compact-hero">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">
              {subject.name.toUpperCase()} TUTORING
            </div>

            <h1>
              Online {subject.name} tutoring for the course and level you are studying.
            </h1>

            <p className="page-lead">
              {subject.intro}
            </p>

            <p>
              For learners aged 18+, we can arrange one-to-one tutoring
              across{" "}
              {subject.audiences.join(", ")} study levels.
              Bring a single difficult topic, ongoing course work,
              exam preparation or an advanced technical question.
            </p>

            <div className="button-row">
              <TrackedLink
                className="button button-primary button-large"
                href={`/find-a-tutor?subject=${encodeURIComponent(subject.name)}`}
                trackingId={`subject_${subject.slug}_hero`}
              >
                Request {subject.name} tutoring
              </TrackedLink>

              <Link
                className="button button-secondary button-large"
                href="/learn"
              >
                Explore free resources
              </Link>
            </div>
          </div>

          <div className="card detail-card">
            <div className="eyebrow">
              TOPICS WE CAN COVER
            </div>

            <h3>
              Start with the topic that is giving you trouble.
            </h3>

            <div className="tag-row tags-large">
              {subject.topics.map(
                (topic) => (
                  <span
                    key={topic}
                    className="tag"
                  >
                    {topic}
                  </span>
                )
              )}
            </div>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="shell two-col">
          <div>
            <div className="eyebrow">
              HOW TUTORING CAN HELP
            </div>

            <h2>
              Understand the method, then practise using it.
            </h2>

            <div className="mini-timeline">
              <div>
                <span>1</span>

                <p>
                  Pinpoint the concept, notation
                  or method that is causing trouble.
                </p>
              </div>

              <div>
                <span>2</span>

                <p>
                  Work through a useful example
                  together, step by step.
                </p>
              </div>

              <div>
                <span>3</span>

                <p>
                  Try a fresh problem yourself
                  with prompts and feedback
                  when you need them.
                </p>
              </div>

              <div>
                <span>4</span>

                <p>
                  Review mistakes and assumptions,
                  then finish with a clear idea of
                  what to practise next.
                </p>
              </div>
            </div>
          </div>

          <div>
            <div className="eyebrow">
              WHO WE SUPPORT
            </div>

            <h2>
              Tutoring that changes with your level.
            </h2>

            <p>
              These labels describe curriculum or study level. Live one-to-one
              tutoring enquiries are currently available to learners aged 18+.
            </p>

            <div className="audience-list">
              {subject.audiences.map(
                (audience) => (
                  <div key={audience}>
                    {audience}
                  </div>
                )
              )}
            </div>

            <ul className="check-list">
              {subject.outcomes.map(
                (outcome) => (
                  <li key={outcome}>
                    {outcome}
                  </li>
                )
              )}
            </ul>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="shell">
          <div className="conversion-section-head">
            <div className="eyebrow">RELATED TUTORING OPTIONS</div>
            <h2>Choose tutoring that fits how you are studying {subject.name.toLowerCase()}.</h2>
            <p>Choose a focused option below, or simply send us the topic if you are not sure which route fits.</p>
          </div>
          <SubjectRelatedSupport subjectSlug={subject.slug} />
        </div>
      </section>

      {/* MAT_SUBJECT_COURSE_BRIDGE */}
      {publishedCourses.length > 0 && (
        <section className="section section-soft">
          <div className="shell">
            <div className="section-head">
              <div>
                <div className="eyebrow">
                  STRUCTURED {subject.name.toUpperCase()} COURSES
                </div>

                <h2>
                  Follow the subject through a complete academic pathway.
                </h2>

                <p className="section-intro">
                  Published MAT courses organise substantial lessons into a
                  structured sequence when you want more than a single guide
                  or tutoring session.
                </p>
              </div>

              <Link
                href="/courses"
                className="text-link"
              >
                Explore all courses →
              </Link>
            </div>

            <div className="courses-live-grid">
              {publishedCourses.map((course) => (
                <Link
                  key={course.id}
                  href={`/courses/${course.slug}`}
                  className="courses-live-card"
                >
                  <div className="courses-live-card-meta">
                    <span>{course.code}</span>

                    <span>
                      {course.academic_level === "undergraduate"
                        ? "Undergraduate"
                        : "Postgraduate"}
                    </span>
                  </div>

                  <h3>{course.title}</h3>

                  <p>
                    {course.description ||
                      "A structured MAT academic course."}
                  </p>

                  <div className="courses-live-card-foot">
                    <span>
                      {course.minimum_lessons}+ substantial lessons
                    </span>

                    <strong>
                      Explore course →
                    </strong>
                  </div>
                </Link>
              ))}
            </div>
          </div>
        </section>
      )}

      {related.length ? (
      <section className="section section-tint">
        <div className="shell">
          <div className="section-head">
            <div>
              <div className="eyebrow">
                FREE LEARNING RESOURCES
              </div>

              <h2>
                Review a topic in your own time.
              </h2>

              <p className="section-intro">
                Use the free guides to revisit important
                ideas before or after a tutoring session.
              </p>
            </div>

            <Link
              href="/learn"
              className="text-link"
            >
              Browse all learning resources
            </Link>
          </div>

          <div className="resource-grid">
            {related.map(
              (resource) => (
                <Link
                  href={`/learn/${resource.slug}`}
                  className="card resource-card"
                  key={resource.slug}
                >
                  <span>
                    {resource.category}
                  </span>

                  <h3>
                    {resource.title}
                  </h3>

                  <p>
                    {resource.description}
                  </p>

                  <small>
                    {resource.readTime} read
                  </small>
                </Link>
              )
            )}
          </div>
        </div>
      </section>
      ) : null}

            <ConversionFaq
        title={`Common questions about ${subject.name.toLowerCase()} tutoring`}
        intro="A few practical answers about how one-to-one tutoring can work for this subject."
        items={subjectConversionFaqs(subject)}
      />

<section className="section section-soft">
        <div className="shell lead-section-grid">
          <div>
            <div className="eyebrow">
              REQUEST{" "}
              {subject.name.toUpperCase()} TUTORING
            </div>

            <h2>
              Tell us what you’re studying and where you’re stuck.
            </h2>

            <p>
              Send us your level and the specific
              topic or problem you are working on.
              We’ll read the request and match you
              with a suitable tutor.
            </p>

            <ul className="check-list">
              <li>
                One-to-one online sessions
              </li>

              <li>
                Tutoring matched to your course level · 18+ enquiries only
              </li>

              <li>
                Clear explanations and guided practice
              </li>

              <li>
                Flexible support as your needs change
              </li>
            </ul>
          </div>

          <div className="card form-card">
            <TutoringLeadForm
              compact
              defaultSubject={subject.name}
              submitLabel={`Request ${subject.name} tutoring`}
            />
          </div>
        </div>
      </section>
      <StickyTutoringCta
        label={`Request ${subject.name} tutoring`}
        trackingId={`subject_${subject.slug}_sticky`}
        href={`/find-a-tutor?subject=${encodeURIComponent(subject.name)}`}
      />
    </>
  );
}
