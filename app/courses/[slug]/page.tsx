import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { cache } from "react";
import { courseArea, courseLevel } from "@/lib/public-course-catalogue";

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


const loadCourse = cache(async (slug: string) => {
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

  if (courseError) throw new Error("Unable to load the course.");
  if (!course) return null;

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
});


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
      result.course.title,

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

  const area = courseArea(course.code);
  const level = courseLevel(course.academic_level);
  const enquiry = new URLSearchParams({
    topic: course.title.slice(0, 240),
    ...(area.key !== "computing" && area.key !== "other" ? { subject: area.label } : {}),
    ...(course.academic_level === "undergraduate" ? { level: "Undergraduate" } : {}),
  });
  const enquiryHref = `/find-a-tutor?${enquiry.toString()}`;

  return <div className="mat-courses-page">
    <section className="mat-course-hero"><div className="shell">
      <nav className="mat-course-breadcrumb" aria-label="Breadcrumb"><Link href="/courses">Courses</Link><span aria-hidden="true">/</span><span>{area.label}</span></nav>
      <div className="mat-course-detail-top">
        <div><p className="mat-course-kicker">{course.code} · {level}</p><h1>{course.title}</h1>{course.description && <p className="mat-course-lead">{course.description}</p>}</div>
        <aside className="mat-course-at-glance" aria-label="Course at a glance"><h2>At a glance</h2><dl><div><dt>Level</dt><dd>{level}</dd></div><div><dt>Published modules</dt><dd>{modules.length}</dd></div><div><dt>Published lessons</dt><dd>{lessons.length}</dd></div></dl><Link className="button button-primary" href={enquiryHref}>Enquire about enrolment</Link><Link className="mat-course-text-link" href="/portal/login">Already enrolled? Sign in</Link></aside>
      </div>
    </div></section>
    <section className="mat-course-section"><div className="shell mat-course-detail-grid">
      <div className="mat-course-detail-content">
        {outcomes.length > 0 && <section id="outcomes"><h2>Learning outcomes</h2><ul className="mat-course-outcomes">{outcomes.map((outcome) => <li key={outcome.id}>{outcome.outcome}</li>)}</ul></section>}
        <section id="curriculum"><h2>Curriculum</h2><p>Expand a module to see its published lessons.</p>
          {modules.length ? <div className="mat-course-modules">{modules.map((module, index) => {
            const moduleLessons = lessons.filter((lesson) => lesson.module_id === module.id);
            return <details key={module.id} open={index === 0 || undefined}><summary><span className="mat-course-module-number">{String(index + 1).padStart(2, "0")}</span><span className="mat-course-module-title"><strong>{module.title}</strong><small>{moduleLessons.length} {moduleLessons.length === 1 ? "lesson" : "lessons"}</small></span><span className="mat-course-chevron" aria-hidden="true" /></summary>
              <div className="mat-course-module-body">{module.description && <p>{module.description}</p>}{moduleLessons.length ? <ol>{moduleLessons.map((lesson, lessonIndex) => <li key={lesson.id}><span className="mat-course-lesson-number">{lesson.lesson_number ?? lessonIndex + 1}</span><div><strong>{lesson.title}</strong>{lesson.summary && <p>{lesson.summary}</p>}</div>{lesson.estimated_minutes != null && lesson.estimated_minutes > 0 && <small>{lesson.estimated_minutes} min</small>}</li>)}</ol> : <p>No lessons published for this module yet.</p>}</div>
            </details>;
          })}</div> : <p>No modules published yet.</p>}
        </section>
      </div>
      <aside className="mat-course-before"><h2>Before you begin</h2><h3>Who it is for</h3><p>{course.audience_note || `${level} learners.`}</p><h3>Prerequisites</h3><p>{course.prerequisites_note || "Ask about the recommended background before enrolling."}</p><h3>Course access</h3><p>Full lessons and progress tracking are available to enrolled students in the learning workspace.</p></aside>
    </div></section>
  </div>;
}
