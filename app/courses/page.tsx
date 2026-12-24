import { Suspense } from "react";
import type { Metadata } from "next";
import Link from "next/link";
import MatCourseCatalogue from "@/components/MatCourseCatalogue";
import { publicCatalogueCourses, type PublicCourse } from "@/lib/public-course-catalogue";
import { createAdminClient } from "@/lib/supabase/admin";

export const dynamic = "force-dynamic";
export const metadata: Metadata = {
  title: "Academic Courses",
  description: "Explore university-level courses in quantitative and life sciences. Browse published curricula, learning outcomes and prerequisites.",
};

async function PublishedCourseCatalogue() {
  const supabase = createAdminClient();
  const { data, error } = await supabase.from("academic_courses")
    .select("id, slug, code, title, description, academic_level")
    .eq("lifecycle_status", "published")
    .order("academic_level", { ascending: true })
    .order("sort_order", { ascending: true });
  if (error) throw new Error("Unable to load the course catalogue.");
  return <MatCourseCatalogue courses={publicCatalogueCourses((data || []) as PublicCourse[])} />;
}

export default function CoursesPage() {
  return <div className="mat-courses-page">
    <section className="mat-course-hero"><div className="shell">
      <p className="mat-course-kicker">Academic courses</p>
      <h1>Build knowledge, one module at a time.</h1>
      <p className="mat-course-lead">Explore structured university-level courses. Review the curriculum before enquiring about access to full lessons and progress tracking.</p>
      <Link className="mat-course-text-link" href="/portal/login">Already enrolled? Sign in <span aria-hidden="true">→</span></Link>
    </div></section>
    <section className="mat-course-section"><div className="shell"><Suspense fallback={<div className="mat-course-empty" role="status">Loading published courses…</div>}><PublishedCourseCatalogue /></Suspense></div></section>
    <section className="mat-course-help"><div className="shell mat-course-help-inner"><div><h2>Looking for individual support?</h2><p>Work on a specific module or research skill with a specialist tutor.</p></div><Link className="button button-primary" href="/find-a-tutor">Request tutoring</Link></div></section>
  </div>;
}
