import { Suspense } from "react";
import type { Metadata } from "next";
import Link from "next/link";
import MatCourseCatalogue from "@/components/MatCourseCatalogue";
import { publicCatalogueCourses, type PublicCourse, type PublicCourseCard } from "@/lib/public-course-catalogue";
import { createAdminClient } from "@/lib/supabase/admin";

export const dynamic = "force-dynamic";
export const metadata: Metadata = {
  title: "Academic Courses",
  alternates: { canonical: "/courses" },
  description: "Explore university-level courses in quantitative and life sciences. Compare published curricula, learning outcomes, prerequisites and study commitments.",
  openGraph: { title: "Academic Courses | My Academic Tutor", description: "Compare structured academic learning programmes, prerequisites and published curricula.", url: "/courses" },
};

async function PublishedCourseCatalogue() {
  const supabase = createAdminClient();
  const { data, error } = await supabase.from("academic_courses")
    .select("id, slug, code, title, description, academic_level")
    .eq("lifecycle_status", "published")
    .order("academic_level", { ascending: true })
    .order("sort_order", { ascending: true });
  if (error) throw new Error("Unable to load the course catalogue.");
  const published = publicCatalogueCourses((data || []) as PublicCourse[]);
  const cards: PublicCourseCard[] = await Promise.all(published.map(async course => {
    const modules = await supabase.from("academic_course_modules")
      .select("id", { count: "exact" }).eq("course_id", course.id)
      .eq("lifecycle_status", "published");
    if (modules.error || modules.count == null) return { ...course, moduleCount: null, lessonCount: null };
    const ids = (modules.data || []).map(module => module.id);
    if (ids.length !== modules.count) return { ...course, moduleCount: modules.count, lessonCount: null };
    if (!ids.length) return { ...course, moduleCount: 0, lessonCount: 0 };
    const lessons = await supabase.from("academic_lessons")
      .select("id", { count: "exact", head: true }).in("module_id", ids)
      .eq("lifecycle_status", "published");
    return { ...course, moduleCount: modules.count, lessonCount: lessons.error ? null : lessons.count };
  }));
  return <MatCourseCatalogue courses={cards} />;
}

export default function CoursesPage() {
  return <div className="mat-courses-page">
    <section className="mat-course-hero"><div className="shell">
      <p className="mat-course-kicker">Academic courses</p>
      <h1>Build knowledge, one module at a time.</h1>
      <p className="mat-course-lead">Explore structured university-level programmes in quantitative and life sciences. Compare the published curriculum, recommended background and study commitment before enquiring about enrolment.</p>
      <Link className="mat-course-text-link" href="/portal/login">Already enrolled? Sign in <span aria-hidden="true">→</span></Link>
    </div></section>
    <section className="mat-course-section"><div className="shell"><Suspense fallback={<div className="mat-course-empty" role="status">Loading published courses…</div>}><PublishedCourseCatalogue /></Suspense></div></section>
    <section className="mat-course-section mat-a034-access"><div className="shell"><h2>How course access works</h2><div className="mat-a034-process"><article><h3>Explore the curriculum</h3><p>Review topics, learning outcomes and prerequisites. Public course outlines are free to browse.</p></article><article><h3>Discuss your study plan</h3><p>Ask about access, assessment arrangements and optional one-to-one support. Course fees and access periods are confirmed before enrolment.</p></article><article><h3>Learn in your workspace</h3><p>Enrolled learners can access their assigned lessons and track progress in the student portal.</p></article></div><Link className="mat-course-text-link" href="/learn">Explore free learning resources <span aria-hidden="true">→</span></Link></div></section>
    <section className="mat-course-help"><div className="shell mat-course-help-inner"><div><h2>Looking for individual support?</h2><p>Work on a specific module or research skill with a specialist tutor.</p></div><Link className="button button-primary" href="/find-a-tutor">Request tutoring</Link></div></section>
  </div>;
}
