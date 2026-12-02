import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";

import { createAdminClient } from "@/lib/supabase/admin";


export const dynamic = "force-dynamic";


type PageProps = {
  params: Promise<{
    slug: string;
  }>;
};


type Course = {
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
  prerequisites_note: string | null;
  audience_note: string | null;
  benchmark_note: string | null;
};


type Module = {
  id: string;
  module_key: string;
  title: string;
  description: string | null;
  learning_purpose: string | null;
  sort_order: number;
};


type Lesson = {
  id: string;
  module_id: string;
  lesson_number: number | null;
  title: string;
  summary: string | null;
  lesson_role: string;
  estimated_minutes: number | null;
  sort_order: number;
};


type Outcome = {
  id: string;
  outcome: string;
  outcome_type: string;
  sort_order: number;
};


function familyName(
  code: string,
) {
  if (
    code.startsWith("MEDSTAT-")
  ) {
    return "Medical Statistics";
  }

  if (
    code.startsWith("STAT-")
  ) {
    return "Statistics";
  }

  if (
    code.startsWith("MATH-")
  ) {
    return "Mathematics";
  }

  if (
    code.startsWith("BIOINF-")
  ) {
    return "Bioinformatics";
  }

  if (
    code.startsWith("DS-") ||
    code.startsWith("DATA-")
  ) {
    return "Data Science";
  }

  return "Academic course";
}


function levelLabel(
  level:
    | "undergraduate"
    | "postgraduate",
) {
  return level === "undergraduate"
    ? "Undergraduate"
    : "Postgraduate";
}


async function loadCourse(
  slug: string,
) {
  const supabase =
    createAdminClient();

  const {
    data: course,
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
        target_min_lessons,
        target_max_lessons,
        prerequisites_note,
        audience_note,
        benchmark_note
      `,
    )
    .eq(
      "slug",
      slug,
    )
    .eq(
      "lifecycle_status",
      "published",
    )
    .maybeSingle();

  if (
    courseError ||
    !course
  ) {
    return null;
  }

  const typedCourse =
    course as Course;

  const [
    modulesResult,
    outcomesResult,
  ] = await Promise.all([
    supabase
      .from(
        "academic_course_modules",
      )
      .select(
        `
          id,
          module_key,
          title,
          description,
          learning_purpose,
          sort_order
        `,
      )
      .eq(
        "course_id",
        typedCourse.id,
      )
      .eq(
        "lifecycle_status",
        "published",
      )
      .order(
        "sort_order",
        { ascending: true },
      ),

    supabase
      .from(
        "academic_course_learning_outcomes",
      )
      .select(
        `
          id,
          outcome,
          outcome_type,
          sort_order
        `,
      )
      .eq(
        "course_id",
        typedCourse.id,
      )
      .order(
        "sort_order",
        { ascending: true },
      ),
  ]);

  if (
    modulesResult.error ||
    outcomesResult.error
  ) {
    throw new Error(
      "Unable to load public course structure.",
    );
  }

  const modules =
    (modulesResult.data ||
      []) as Module[];

  let lessons: Lesson[] = [];

  if (modules.length > 0) {
    const {
      data: lessonData,
      error: lessonError,
    } = await supabase
      .from("academic_lessons")
      .select(
        `
          id,
          module_id,
          lesson_number,
          title,
          summary,
          lesson_role,
          estimated_minutes,
          sort_order
        `,
      )
      .in(
        "module_id",
        modules.map(
          (module) =>
            module.id,
        ),
      )
      .eq(
        "lifecycle_status",
        "published",
      )
      .order(
        "sort_order",
        { ascending: true },
      );

    if (lessonError) {
      throw new Error(
        "Unable to load public course lessons.",
      );
    }

    lessons =
      (lessonData ||
        []) as Lesson[];
  }

  return {
    course:
      typedCourse,

    modules,

    lessons,

    outcomes:
      (outcomesResult.data ||
        []) as Outcome[],
  };
}


export async function generateMetadata(
  {
    params,
  }: PageProps,
): Promise<Metadata> {
  const {
    slug,
  } = await params;

  const result =
    await loadCourse(slug);

  if (!result) {
    return {
      title:
        "Course not found",
    };
  }

  return {
    title:
      `${result.course.title} | MAT Courses`,

    description:
      result.course.description ||
      `Study ${result.course.title} with My Academic Tutor.`,
  };
}


export default async function CoursePage(
  {
    params,
  }: PageProps,
) {
  const {
    slug,
  } = await params;

  const result =
    await loadCourse(slug);

  if (!result) {
    notFound();
  }

  const {
    course,
    modules,
    lessons,
    outcomes,
  } = result;

  return (
    <>
      <section className="page-hero courses-detail-hero">
        <div className="shell narrow">
          <div className="courses-detail-breadcrumb">
            <Link href="/courses">
              Courses
            </Link>

            <span>
              /
            </span>

            <span>
              {familyName(
                course.code,
              )}
            </span>
          </div>

          <div className="eyebrow">
            {course.code}
          </div>

          <h1>
            {course.title}
          </h1>

          <p className="page-lead">
            {course.description}
          </p>

          <div className="courses-detail-meta">
            <span>
              {levelLabel(
                course.academic_level,
              )}
            </span>

            <span>
              {modules.length}{" "}
              {modules.length === 1
                ? "module"
                : "modules"}
            </span>

            <span>
              {lessons.length}{" "}
              published{" "}
              {lessons.length === 1
                ? "lesson"
                : "lessons"}
            </span>
          </div>

          <div className="button-row">
            <Link
              href="/portal/login"
              className="button button-primary button-large"
            >
              Continue learning
            </Link>

            <Link
              href="/find-a-tutor"
              className="button button-secondary button-large"
            >
              Add 1:1 tutoring
            </Link>
          </div>
        </div>
      </section>


      {outcomes.length > 0 ? (
        <section className="section">
          <div className="shell narrow">
            <div className="eyebrow">
              LEARNING OUTCOMES
            </div>

            <h2>
              What you will develop
              through this course.
            </h2>

            <div className="courses-outcome-list">
              {outcomes.map(
                (
                  outcome,
                  index,
                ) => (
                  <div
                    key={
                      outcome.id
                    }
                    className="courses-outcome"
                  >
                    <span>
                      {String(
                        index + 1,
                      ).padStart(
                        2,
                        "0",
                      )}
                    </span>

                    <p>
                      {
                        outcome.outcome
                      }
                    </p>
                  </div>
                ),
              )}
            </div>
          </div>
        </section>
      ) : null}


      <section className="section section-soft">
        <div className="shell">
          <div className="section-head">
            <div>
              <div className="eyebrow">
                COURSE STRUCTURE
              </div>

              <h2>
                Modules and lessons
              </h2>

              <p>
                The published academic
                structure for this MAT
                course.
              </p>
            </div>
          </div>


          <div className="courses-module-list">
            {modules.map(
              (
                module,
                moduleIndex,
              ) => {
                const moduleLessons =
                  lessons.filter(
                    (lesson) =>
                      lesson.module_id ===
                      module.id,
                  );

                return (
                  <article
                    key={
                      module.id
                    }
                    className="courses-module"
                  >
                    <div className="courses-module-head">
                      <span>
                        Module{" "}
                        {
                          moduleIndex +
                          1
                        }
                      </span>

                      <div>
                        <h3>
                          {
                            module.title
                          }
                        </h3>

                        {module.description ? (
                          <p>
                            {
                              module.description
                            }
                          </p>
                        ) : null}
                      </div>
                    </div>

                    {moduleLessons.length >
                    0 ? (
                      <ol className="courses-lesson-list">
                        {moduleLessons.map(
                          (
                            lesson,
                            lessonIndex,
                          ) => (
                            <li
                              key={
                                lesson.id
                              }
                            >
                              <span>
                                {lesson.lesson_number ??
                                  lessonIndex +
                                    1}
                              </span>

                              <div>
                                <strong>
                                  {
                                    lesson.title
                                  }
                                </strong>

                                {lesson.summary ? (
                                  <p>
                                    {
                                      lesson.summary
                                    }
                                  </p>
                                ) : null}
                              </div>

                              {lesson.estimated_minutes ? (
                                <small>
                                  {
                                    lesson.estimated_minutes
                                  }{" "}
                                  min
                                </small>
                              ) : null}
                            </li>
                          ),
                        )}
                      </ol>
                    ) : null}
                  </article>
                );
              },
            )}
          </div>
        </div>
      </section>


      <section className="section">
        <div className="shell courses-detail-information">
          <div>
            <div className="eyebrow">
              COURSE INFORMATION
            </div>

            <h2>
              Before you begin
            </h2>
          </div>

          <div className="courses-detail-info-grid">
            <article>
              <span>
                Designed for
              </span>

              <p>
                {course.audience_note ||
                  `${levelLabel(
                    course.academic_level,
                  )} learners.`}
              </p>
            </article>

            <article>
              <span>
                Prerequisites
              </span>

              <p>
                {course.prerequisites_note ||
                  "Course-specific prerequisites are provided during enrolment."}
              </p>
            </article>

            <article>
              <span>
                Course depth
              </span>

              <p>
                MAT full courses contain
                at least{" "}
                {
                  course.minimum_lessons
                }{" "}
                substantial lessons,
                with a target structure
                of{" "}
                {
                  course.target_min_lessons
                }
                –
                {
                  course.target_max_lessons
                }{" "}
                lessons.
              </p>
            </article>
          </div>
        </div>
      </section>


      <section className="section section-soft">
        <div className="shell courses-public-choice">
          <div>
            <div className="eyebrow">
              PERSONAL SUPPORT
            </div>

            <h2>
              Use the course
              independently or learn
              with a specialist tutor.
            </h2>

            <p>
              MAT tutoring can sit
              alongside the same course
              pathway, so teaching,
              sessions and assigned
              lessons can remain aligned.
            </p>
          </div>

          <div className="courses-public-choice-actions">
            <Link
              href="/find-a-tutor"
              className="button button-primary"
            >
              Request tutoring
            </Link>

            <Link
              href="/courses"
              className="button button-secondary"
            >
              Browse all courses
            </Link>
          </div>
        </div>
      </section>
    </>
  );
}
