import { academicCollection } from "@/lib/admin-academic-overview";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "../academic/academic.module.css";

export const metadata = {
  title: "Academic Courses · MAT Admin",
};

export const dynamic = "force-dynamic";

type SubjectRow = {
  id: string;
  slug: string;
  name: string;
  description: string | null;
  lifecycle_status: string;
  sort_order: number;
};

type CourseRow = {
  id: string;
  subject_id: string;
  slug: string;
  code: string;
  title: string;
  description: string | null;
  academic_level: "undergraduate" | "postgraduate";
  minimum_lessons: number;
  target_min_lessons: number;
  target_max_lessons: number;
  lifecycle_status: string;
  sort_order: number;
  benchmark_note: string | null;
};

function label(value: string) {
  return value.replaceAll("_", " ").replace(/^./, (char) => char.toUpperCase());
}

export default async function AcademicCoursesPage({
  searchParams,
}: {
  searchParams: Promise<{ q?: string; subject?: string; level?: string; status?: string }>;
}) {
  const filters = await searchParams;
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();

  const [subjects, courses] = await Promise.all([
    academicCollection<SubjectRow>((from, to) => supabase.from("academic_subjects")
      .select("id,slug,name,description,lifecycle_status,sort_order", { count: "exact" })
      .order("sort_order").order("name").order("id").range(from, to)),
    academicCollection<CourseRow>((from, to) => supabase.from("academic_courses")
      .select("id,subject_id,slug,code,title,description,academic_level,minimum_lessons,target_min_lessons,target_max_lessons,lifecycle_status,sort_order,benchmark_note", { count: "exact" })
      .order("sort_order").order("title").order("id").range(from, to)),
  ]);

  const q = typeof filters.q === "string" ? filters.q.trim() : "";
  const subjectFilter = typeof filters.subject === "string" ? filters.subject : "";
  const level = typeof filters.level === "string" ? filters.level : "";
  const status = typeof filters.status === "string" ? filters.status : "";
  const subjectNames = new Map(subjects.map((subject) => [subject.id, subject.name]));
  const statuses = [...new Set(courses.map((course) => course.lifecycle_status))].sort();
  const visible = courses.filter((course) =>
    (!subjectFilter || course.subject_id === subjectFilter) &&
    (!level || course.academic_level === level) &&
    (!status || course.lifecycle_status === status) &&
    (!q || [course.title, course.code, course.description, subjectNames.get(course.subject_id)]
      .filter(Boolean).join(" ").toLowerCase().includes(q.toLowerCase())),
  );
  const groups = subjects.map((subject) => ({ id: subject.id, name: subject.name, courses: visible.filter((course) => course.subject_id === subject.id) }));
  const unmatched = visible.filter((course) => !subjectNames.has(course.subject_id));
  if (unmatched.length) groups.push({ id: "unmatched", name: "Other course records", courses: unmatched });

  return (
    <div className="admin-page mat-admin-academic-catalogue">
      <header className="admin-page-head">
        <div>
          <h1>Academic courses</h1>
          <p>Manage structured MAT curriculum separately from individual tutoring.</p>
        </div>
        <Link href="/admin/students" className="admin-secondary-button">Student directory →</Link>
      </header>
      <section className="admin-panel admin-detail-card">
        <form method="get" className="mat-admin-tutor-filter">
          <label>Search courses<input name="q" defaultValue={q} placeholder="Course name or code" /></label>
          <label>Subject<select name="subject" defaultValue={subjectFilter}>
            <option value="">All subjects</option>
            {subjects.map((subject) => <option key={subject.id} value={subject.id}>{subject.name}</option>)}
          </select></label>
          <label>Level<select name="level" defaultValue={level}>
            <option value="">All levels</option><option value="undergraduate">Undergraduate</option><option value="postgraduate">Postgraduate</option>
          </select></label>
          <label>Status<select name="status" defaultValue={status}>
            <option value="">All statuses</option>
            {statuses.map((value) => <option key={value} value={value}>{label(value)}</option>)}
          </select></label>
          <button className="admin-primary-button" type="submit">Filter</button>
          {(q || subjectFilter || level || status) ? <Link className="admin-row-link" href="/admin/academic-courses">Clear</Link> : null}
        </form>
        <p className={styles.catalogueCount}>{visible.length} of {courses.length} verified course records · {subjects.length} subjects</p>
        {groups.filter((group) => group.courses.length).map((group) => (
          <section className={styles.catalogueGroup} key={group.id}>
            <h2>{group.name} <small>{group.courses.length}</small></h2>
            <div className={styles.catalogueList}>
              {group.courses.map((course) => (
                <Link key={course.id} href={`/admin/academic-courses/${course.id}`} className={styles.catalogueRow}>
                  <div><span className={styles.catalogueCode}>{course.code} · {label(course.academic_level)}</span><h3>{course.title}</h3></div>
                  <span className={styles.catalogueStatus}>{label(course.lifecycle_status)}</span>
                  <span className={styles.catalogueOpen}>Open course →</span>
                </Link>
              ))}
            </div>
          </section>
        ))}
        {!visible.length ? <p className={styles.note}>No matching course records.</p> : null}
      </section>
      <details className={styles.catalogueDisclosure}>
        <summary>Curriculum standard</summary>
        <p>MAT targets at least 30 substantial lessons for each full university-level course. Benchmark universities guide breadth and depth; MAT does not claim affiliation, endorsement or course equivalence. A target is not a count of authored or published lessons.</p>
      </details>
    </div>
  );
}
