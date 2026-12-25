import type { Metadata } from "next";
import Link from "next/link";
import MatCourseArtwork from "@/components/MatCourseArtwork";
import AcademicMarkdown from "@/components/AcademicMarkdown";
import AcademicProbabilityLab from "@/components/AcademicProbabilityLab";
import { notFound, redirect } from "next/navigation";
import { cache } from "react";
import { courseArea, courseLevel, publicCourseLookupSlugs, selectPublicCourse, publicCourseCanonicalSlug, isPublicProbabilityV2, publicCourseCode } from "@/lib/public-course-catalogue";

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
        target_min_lessons,
        target_max_lessons,
        prerequisites_note,
        audience_note,
        benchmark_note
      `,
    )
    .in("slug", publicCourseLookupSlugs(slug))
    .eq(
      "lifecycle_status",
      "published",
    );

  if (courseError) throw new Error("Unable to load the course.");
  const rows = (courseRows || []) as Course[];
  const typedCourse = selectPublicCourse(slug, rows);
  if (!typedCourse) return null;
  const canonicalSlug = publicCourseCanonicalSlug(typedCourse, rows);

  const [
    modulesResult,
    outcomesResult,
    assessmentResult,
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
    supabase.from("academic_course_assessments")
      .select("id, title, marks, estimated_minutes", { count: "exact" })
      .eq("course_id", typedCourse.id)
      .in("lifecycle_status", ["approved", "published"])
      .order("sort_order", { ascending: true }),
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
    canonicalSlug,

    modules,

    lessons,

    assessments: assessmentResult.error ? null : (assessmentResult.data || []) as { id: string; title: string; marks: number | null; estimated_minutes: number | null }[],
    assessmentCount: assessmentResult.error ? null : assessmentResult.count,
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
    alternates: { canonical: `/courses/${result.canonicalSlug}` },
    openGraph: { title: `${result.course.title} | My Academic Tutor`, description: result.course.description || `Explore the curriculum for ${result.course.title}.`, url: `/courses/${result.canonicalSlug}` },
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

  if (slug !== result.canonicalSlug) {
    redirect(`/courses/${result.canonicalSlug}`);
  }

  const {
    course,
    modules,
    lessons,
    outcomes,
    assessments,
    assessmentCount,
  } = result;

  const area = courseArea(course.code);
  const level = courseLevel(course.academic_level);
  const enquiry = new URLSearchParams({
    topic: course.title.slice(0, 240),
    ...(area.key !== "other" ? { subject: area.label } : {}),
    level: course.academic_level === "undergraduate" ? "Undergraduate" : "Master's",
  });
  const enquiryHref = `/find-a-tutor?${enquiry.toString()}#tutoring-enquiry`;

  const isProbability = isPublicProbabilityV2(course);
  const timedLessons = lessons.filter(l => l.estimated_minutes != null && l.estimated_minutes > 0);
  const totalMinutes = timedLessons.reduce((sum,l)=>sum+(l.estimated_minutes ?? 0),0);
  return <div className="mat-courses-page mat-flagship-course">
    <section className="mat-course-hero"><div className="shell">
      <nav className="mat-course-breadcrumb" aria-label="Breadcrumb"><Link href="/courses">Courses</Link><span aria-hidden="true">/</span><span>{area.label}</span></nav>
      <div className="mat-course-detail-top">
        <div><p className="mat-course-kicker">{publicCourseCode(course)} · {level}</p><h1>{course.title}</h1>{course.description && <div className="mat-course-lead"><AcademicMarkdown content={course.description}/></div>}
          <dl className="mat-flagship-facts"><div><dt>Modules</dt><dd>{modules.length}</dd></div><div><dt>Lessons</dt><dd>{lessons.length}</dd></div>{timedLessons.length===lessons.length&&lessons.length>0&&<div><dt>Estimated study time</dt><dd>{Math.round(totalMinutes/60)} h</dd></div>}{assessmentCount !== null && assessmentCount > 0 && <div><dt>Assessment papers</dt><dd>{assessmentCount}</dd></div>}</dl>
          <div className="mat-flagship-actions"><Link className="button button-primary" href={enquiryHref}>Enquire about enrolment</Link><Link className="button button-secondary" href="/portal/login">Student sign in</Link></div>
        </div>
        <aside className="mat-flagship-hero-note"><MatCourseArtwork code={course.code}/><span>My Academic Tutor · Academic courses</span><h2>Learn the reasoning, not just the formula.</h2><p>Explore the curriculum, build concepts in sequence and develop your subject understanding through examples and practice.</p><a href="#curriculum">Explore curriculum ↓</a></aside>
      </div>
    </div></section>
    <div className="shell mat-flagship-jump"><nav aria-label="On this page"><a href="#outcomes">Learning outcomes</a><a href="#curriculum">Curriculum</a>{isProbability&&<a href="#learning-preview">Interactive preview</a>}<a href="#assessment">Assessment</a><a href="#before-you-begin">Before you begin</a></nav></div>
    <section className="mat-course-section"><div className="shell mat-course-detail-grid">
      <div className="mat-course-detail-content">
        <section id="outcomes"><p className="mat-course-kicker">01 · Course outcomes</p><h2>What you will learn</h2>{outcomes.length>0?<ul className="mat-course-outcomes">{outcomes.map(outcome=><li key={outcome.id}><AcademicMarkdown content={outcome.outcome}/></li>)}</ul>:<p>Explore the published lessons below.</p>}</section>
        {isProbability&&<section id="learning-preview"><p className="mat-course-kicker">02 · Try it yourself</p><h2>Explore the mathematics</h2><p>Change the parameters and observe what happens. This public preview does not require a student account.</p><AcademicProbabilityLab allowSwitch/></section>}
        <section id="curriculum"><p className="mat-course-kicker">{isProbability?"03":"02"} · Curriculum</p><h2>Your learning path</h2><p>{modules.length} modules · {lessons.length} published lessons. Expand each module to explore its topics. The time estimates describe study blocks, not live tutoring appointments.</p>
          {modules.length ? <div className="mat-course-modules">{modules.map((module,index)=>{
            const moduleLessons=lessons.filter(lesson=>lesson.module_id===module.id);
            return <details key={module.id} open={index===0||undefined}><summary><span className="mat-course-module-number">{String(index+1).padStart(2,"0")}</span><span className="mat-course-module-title"><strong>{module.title}</strong><small>{moduleLessons.length} {moduleLessons.length===1?"lesson":"lessons"}</small></span><span className="mat-course-chevron" aria-hidden="true"/></summary>
            <div className="mat-course-module-body">{module.description&&<AcademicMarkdown content={module.description}/>} {module.learning_purpose&&<div className="mat-flagship-purpose"><strong>Learning purpose</strong><AcademicMarkdown content={module.learning_purpose}/></div>}{moduleLessons.length?<ol>{moduleLessons.map((lesson,lessonIndex)=><li key={lesson.id}><span className="mat-course-lesson-number">{lesson.lesson_number??lessonIndex+1}</span><div><strong>{lesson.title}</strong>{lesson.summary&&<AcademicMarkdown content={lesson.summary}/>}</div>{lesson.estimated_minutes!=null&&lesson.estimated_minutes>0&&<small>{lesson.estimated_minutes} min</small>}</li>)}</ol>:<p>No lessons published for this module yet.</p>}</div></details>;
          })}</div>:<p>No modules published yet.</p>}
        </section>
        <section id="assessment" className="mat-a034-assessment"><p className="mat-course-kicker">Assessment & feedback</p><h2>Check your understanding</h2>
          {assessmentCount !== null && assessmentCount > 0 ? <><p>{assessmentCount} approved or published assessment {assessmentCount === 1 ? "paper is" : "papers are"} recorded for this curriculum. Confirm the delivery format, marking and feedback arrangements before enrolling.</p>{assessments && assessments.length > 0 && <ul className="mat-a034-assessment-list">{assessments.map(a => <li key={a.id}><strong>{a.title}</strong><span>{[a.marks != null && a.marks > 0 ? `${a.marks} marks` : null, a.estimated_minutes != null && a.estimated_minutes > 0 ? `${a.estimated_minutes} min` : null].filter(Boolean).join(" · ")}</span></li>)}</ul>}{assessments && assessments.length < assessmentCount && <p>Showing the available assessment outline; ask for the complete list.</p>}</> : <p>Ask about the assessment and feedback arrangements for this course before enrolling.</p>}
          <p>Formal questions and solutions are not part of this public outline.</p>
        </section>
      </div>
      <aside id="before-you-begin" className="mat-course-before"><h2>Before you begin</h2><h3>Who it is for</h3><AcademicMarkdown content={course.audience_note||`${level} learners.`}/><h3>Prerequisites</h3><AcademicMarkdown content={course.prerequisites_note||"Ask about the recommended background before enrolling."}/><h3>Study commitment</h3><p>Work through the material in manageable 15–30 minute study blocks, with extra time for practice and assessment as needed. Estimates are indicative, not a fixed course duration or a promise of completion.</p><h3>Course access & fees</h3><p>Full lessons and progress tracking are available in the enrolled student workspace. Ask for the course fee, access period and any tutoring or assessment arrangements before enrolling.</p><p><Link href="/pricing">View one-to-one tutoring guide rates</Link> · <Link href="/learn">Free learning resources</Link></p><Link className="button button-primary" href={enquiryHref}>Enquire about enrolment</Link></aside>
    </div></section>
  </div>;
}
