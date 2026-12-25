import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { notFound } from "next/navigation";
import AcademicMarkdown from "@/components/AcademicMarkdown";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "../../../../academic/academic.module.css";

export const dynamic = "force-dynamic";

function label(value: string) {
  return value.replaceAll("_", " ");
}

type SectionRow = {
  id: string;
  section_key: string;
  section_type: string;
  title: string | null;
  body: string | null;
  sort_order: number;
  lifecycle_status: string;
};

type TeachingRow = {
  id: string;
  intelligence_type: string;
  title: string | null;
  body: string;
  intended_for: string;
  learner_level: string | null;
  rigor_level: number | null;
  lifecycle_status: string;
  sort_order: number;
};

export default async function AcademicLessonPage({
  params,
}: {
  params: Promise<{ courseId: string; lessonId: string }>;
}) {
  const { courseId, lessonId } = await params;
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();

  const { data: lesson, error: lessonError } = await supabase
    .from("academic_lessons")
    .select(
      "id,module_id,slug,lesson_number,title,summary,lesson_role,rigor_level,estimated_minutes,prerequisites_note,tutor_focus,student_focus,ai_teaching_note,lifecycle_status",
    )
    .eq("id", lessonId)
    .maybeSingle();

  if (lessonError) throw new Error(lessonError.message);
  if (!lesson) notFound();

  const { data: module, error: moduleError } = await supabase
    .from("academic_course_modules")
    .select("id,course_id,module_key,title,description")
    .eq("id", lesson.module_id)
    .maybeSingle();

  if (moduleError) throw new Error(moduleError.message);
  if (!module || module.course_id !== courseId) notFound();

  const { data: course, error: courseError } = await supabase
    .from("academic_courses")
    .select("id,code,title,subject_id,academic_level")
    .eq("id", courseId)
    .maybeSingle();

  if (courseError) throw new Error(courseError.message);
  if (!course) notFound();

  const [
    subjectResult,
    sectionResult,
    teachingResult,
    siblingResult,
  ] = await Promise.all([
    supabase
      .from("academic_subjects")
      .select("id,name")
      .eq("id", course.subject_id)
      .single(),

    supabase
      .from("academic_lesson_sections")
      .select(
        "id,section_key,section_type,title,body,sort_order,lifecycle_status",
      )
      .eq("lesson_id", lesson.id)
      .order("sort_order"),

    supabase
      .from("academic_teaching_intelligence")
      .select(
        "id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order",
      )
      .eq("lesson_id", lesson.id)
      .order("sort_order"),

    supabase
      .from("academic_lessons")
      .select("id,lesson_number,title,sort_order")
      .eq("module_id", module.id)
      .order("sort_order"),
  ]);

  if (subjectResult.error) throw new Error(subjectResult.error.message);
  if (sectionResult.error) throw new Error(sectionResult.error.message);
  if (teachingResult.error) throw new Error(teachingResult.error.message);
  if (siblingResult.error) throw new Error(siblingResult.error.message);

  const sections = (sectionResult.data || []) as SectionRow[];
  const teaching = (teachingResult.data || []) as TeachingRow[];
  const siblings = siblingResult.data || [];

  const currentIndex = siblings.findIndex(
    (item) => item.id === lesson.id,
  );

  const previous =
    currentIndex > 0 ? siblings[currentIndex - 1] : null;

  const next =
    currentIndex >= 0 && currentIndex < siblings.length - 1
      ? siblings[currentIndex + 1]
      : null;

  return (
    <div className="admin-page academic-course-mobile">
      <div className={styles.breadcrumbs}>
        <Link href="/admin/academic-courses">
          Academic courses
        </Link>
        <span>›</span>
        <Link href={`/admin/academic-courses/${course.id}`}>
          {course.code}
        </Link>
        <span>›</span>
        <span>{module.module_key}</span>
        <span>›</span>
        <span>Lesson {lesson.lesson_number}</span>
      </div>

      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            {subjectResult.data.name} · {label(course.academic_level)} ·{" "}
            {module.module_key}
          </span>
          <h1>
            {lesson.lesson_number
              ? `${lesson.lesson_number}. `
              : ""}
            {lesson.title}
          </h1>
          <p>{module.title} · rendered scholarly lesson</p>
        </div>

        <Link
          href={`/admin/academic-courses/${course.id}`}
          className="admin-secondary-button"
        >
          ← Course
        </Link>
      </header>

      <section className="admin-metrics admin-metrics-4">
        <div>
          <span>Lifecycle</span>
          <strong>{lesson.lifecycle_status}</strong>
        </div>
        <div>
          <span>Role</span>
          <strong>{label(lesson.lesson_role)}</strong>
        </div>
        <div>
          <span>Teaching time</span>
          <strong>
            {lesson.estimated_minutes
              ? `${lesson.estimated_minutes} min`
              : "—"}
          </strong>
        </div>
        <div>
          <span>Rigor</span>
          <strong>
            {lesson.rigor_level
              ? `${lesson.rigor_level}/5`
              : "—"}
          </strong>
          <small>
            {sections.length} scholarly sections ·{" "}
            {teaching.length} teaching-intelligence items
          </small>
        </div>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Scholarly lesson
            </span>
            <h2>What to know</h2>
          </div>
          <span>{sections.length} sections</span>
        </div>

        {sections.length ? (
          <div className={styles.lessonSectionStack}>
            {sections.map((section) => (
              <article
                className={styles.lessonSectionCard}
                key={section.id}
              >
                <div className={styles.lessonSectionHead}>
                  <div>
                    <span className="admin-eyebrow">
                      {label(section.section_type)}
                    </span>
                    {section.title ? (
                      <h3>{section.title}</h3>
                    ) : null}
                  </div>
                  <span>{section.lifecycle_status}</span>
                </div>

                {section.body ? (
                  <AcademicMarkdown content={section.body} />
                ) : null}
              </article>
            ))}
          </div>
        ) : (
          <p className={styles.note}>
            No scholarly lesson sections have been authored yet.
          </p>
        )}
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Tutor Academy + AI Tutor
            </span>
            <h2>How to teach it</h2>
          </div>
          <span>{teaching.length} items</span>
        </div>

        {teaching.length ? (
          <div className={styles.teachingGrid}>
            {teaching.map((item) => (
              <article
                className={styles.teachingCard}
                key={item.id}
              >
                <div className={styles.lessonSectionHead}>
                  <div>
                    <span className="admin-eyebrow">
                      {label(item.intelligence_type)}
                    </span>
                    {item.title ? <h3>{item.title}</h3> : null}
                  </div>
                  <span>{item.lifecycle_status}</span>
                </div>

                <AcademicMarkdown content={item.body} />

                <div className={styles.courseMeta}>
                  <span>{label(item.intended_for)}</span>
                  {item.learner_level ? (
                    <span>{label(item.learner_level)}</span>
                  ) : null}
                  {item.rigor_level ? (
                    <span>rigor {item.rigor_level}/5</span>
                  ) : null}
                </div>
              </article>
            ))}
          </div>
        ) : (
          <p className={styles.note}>
            No teaching intelligence authored yet.
          </p>
        )}
      </section>

      <nav className={styles.lessonPager}>
        <div>
          {previous ? (
            <Link
              href={`/admin/academic-courses/${course.id}/lessons/${previous.id}`}
              className="admin-secondary-button"
            >
              ← {previous.lesson_number}. {previous.title}
            </Link>
          ) : null}
        </div>

        <div>
          {next ? (
            <Link
              href={`/admin/academic-courses/${course.id}/lessons/${next.id}`}
              className="admin-secondary-button"
            >
              {next.lesson_number}. {next.title} →
            </Link>
          ) : null}
        </div>
      </nav>
    </div>
  );
}
