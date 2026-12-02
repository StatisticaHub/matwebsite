import type { Metadata } from "next";
import Link from "next/link";

import { createAdminClient } from "@/lib/supabase/admin";


export const dynamic = "force-dynamic";


export const metadata: Metadata = {
  title: "Academic Courses",
  description:
    "Explore published My Academic Tutor university-level courses across statistics, medical statistics, mathematics, bioinformatics and data science.",
};


type CourseRow = {
  id: string;
  slug: string;
  code: string;
  title: string;
  description: string | null;
  academic_level:
    | "undergraduate"
    | "postgraduate";
  minimum_lessons: number;
  target_min_lessons: number;
  target_max_lessons: number;
  sort_order: number;
};


type CourseFamily = {
  key: string;
  title: string;
  description: string;
  prefixes: string[];
};


const families: CourseFamily[] = [
  {
    key: "statistics",
    title: "Statistics",
    description:
      "Probability, inference, modelling, statistical computing and advanced statistical reasoning.",
    prefixes: ["STAT-"],
  },
  {
    key: "medical-statistics",
    title: "Medical Statistics",
    description:
      "Biostatistics, clinical trials, epidemiology, survival analysis and health-data methods.",
    prefixes: ["MEDSTAT-"],
  },
  {
    key: "mathematics",
    title: "Mathematics",
    description:
      "Calculus, analysis, algebra, probability, numerical methods and advanced mathematical foundations.",
    prefixes: ["MATH-"],
  },
  {
    key: "bioinformatics",
    title: "Bioinformatics",
    description:
      "Genomics, transcriptomics, biological data analysis and reproducible computational biology.",
    prefixes: ["BIOINF-"],
  },
  {
    key: "data-science",
    title: "Data Science",
    description:
      "Programming, data analysis, modelling, machine learning and reproducible computational workflows.",
    prefixes: ["DS-", "DATA-"],
  },
];


function familyForCourse(
  code: string,
) {
  return families.find((family) =>
    family.prefixes.some((prefix) =>
      code.startsWith(prefix),
    ),
  );
}


function levelLabel(
  level: CourseRow["academic_level"],
) {
  return level === "undergraduate"
    ? "Undergraduate"
    : "Postgraduate";
}


export default async function CoursesPage() {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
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
        target_min_lessons,
        target_max_lessons,
        sort_order
      `,
    )
    .eq(
      "lifecycle_status",
      "published",
    )
    .order(
      "academic_level",
      { ascending: true },
    )
    .order(
      "sort_order",
      { ascending: true },
    );

  if (error) {
    throw new Error(
      `Unable to load MAT courses: ${error.message}`,
    );
  }

  const courses =
    (data || []) as CourseRow[];

  const grouped = families
    .map((family) => ({
      family,
      courses: courses.filter(
        (course) =>
          familyForCourse(
            course.code,
          )?.key ===
          family.key,
      ),
    }))
    .filter(
      (group) =>
        group.courses.length > 0,
    );

  return (
    <>
      <section className="page-hero courses-public-hero">
        <div className="shell narrow">
          <div className="eyebrow">
            MAT COURSES
          </div>

          <h1>
            University-level learning,
            built course by course.
          </h1>

          <p className="page-lead">
            MAT courses are structured
            academic programmes with
            substantial lessons,
            organised modules and
            clear learning outcomes.
            Published courses have
            completed MAT&apos;s
            academic review and
            release process.
          </p>

          <div className="button-row">
            <Link
              href="#published-courses"
              className="button button-primary button-large"
            >
              Browse published courses
            </Link>

            <Link
              href="/portal/login"
              className="button button-secondary button-large"
            >
              Student portal
            </Link>
          </div>
        </div>
      </section>


      <section
        className="section courses-live-section"
        id="published-courses"
      >
        <div className="shell">
          <div className="section-head">
            <div>
              <div className="eyebrow">
                PUBLISHED COURSES
              </div>

              <h2>
                Learn through a complete
                academic pathway.
              </h2>

              <p>
                Only courses that have
                completed MAT&apos;s
                review and publication
                lifecycle appear here.
                Public pages show the
                academic course overview;
                enrolled MAT students
                access the full learning
                experience through the
                Student Portal.
              </p>
            </div>
          </div>


          {grouped.length > 0 ? (
            <div className="courses-live-families">
              {grouped.map(
                ({
                  family,
                  courses:
                    familyCourses,
                }) => (
                  <section
                    key={family.key}
                    className="courses-live-family"
                  >
                    <div className="courses-live-family-head">
                      <div>
                        <span>
                          Course area
                        </span>

                        <h2>
                          {family.title}
                        </h2>

                        <p>
                          {
                            family.description
                          }
                        </p>
                      </div>

                      <strong>
                        {
                          familyCourses.length
                        }{" "}
                        published{" "}
                        {familyCourses.length ===
                        1
                          ? "course"
                          : "courses"}
                      </strong>
                    </div>


                    <div className="courses-live-grid">
                      {familyCourses.map(
                        (course) => (
                          <Link
                            key={
                              course.id
                            }
                            href={`/courses/${course.slug}`}
                            className="courses-live-card"
                          >
                            <div className="courses-live-card-meta">
                              <span>
                                {
                                  course.code
                                }
                              </span>

                              <span>
                                {levelLabel(
                                  course.academic_level,
                                )}
                              </span>
                            </div>

                            <h3>
                              {
                                course.title
                              }
                            </h3>

                            <p>
                              {course.description ||
                                "A structured MAT academic course."}
                            </p>

                            <div className="courses-live-card-foot">
                              <span>
                                {
                                  course.minimum_lessons
                                }
                                + substantial
                                lessons
                              </span>

                              <strong>
                                View course →
                              </strong>
                            </div>
                          </Link>
                        ),
                      )}
                    </div>
                  </section>
                ),
              )}
            </div>
          ) : (
            <div className="courses-live-empty">
              <span className="eyebrow">
                COURSE DEVELOPMENT
              </span>

              <h2>
                The MAT academic
                catalogue is being
                prepared for public
                release.
              </h2>

              <p>
                Our university-level
                courses are currently
                moving through academic
                authoring, review and
                publishing. Courses will
                appear here automatically
                once they complete that
                process.
              </p>

              <div className="button-row">
                <Link
                  href="/learn"
                  className="button button-secondary"
                >
                  Browse free learning
                </Link>

                <Link
                  href="/find-a-tutor"
                  className="button button-primary"
                >
                  Get 1:1 tutoring
                </Link>
              </div>
            </div>
          )}
        </div>
      </section>


      <section className="section section-soft">
        <div className="shell courses-public-choice">
          <div>
            <div className="eyebrow">
              LEARN YOUR WAY
            </div>

            <h2>
              Study independently or
              add specialist teaching.
            </h2>

            <p>
              MAT courses provide the
              structured academic path.
              The Learning Hub provides
              focused explanations, and
              one-to-one tutoring adds
              personalised teaching when
              you need it.
            </p>
          </div>

          <div className="courses-public-choice-actions">
            <Link
              href="/learn"
              className="button button-secondary"
            >
              Browse free learning
            </Link>

            <Link
              href="/find-a-tutor"
              className="button button-primary"
            >
              Get 1:1 tutoring
            </Link>
          </div>
        </div>
      </section>
    </>
  );
}
