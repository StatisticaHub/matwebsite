import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { notFound } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "../../academic/academic.module.css";

export const dynamic = "force-dynamic";

type CourseRow = {
  id: string;
  subject_id: string;
  slug: string;
  code: string;
  title: string;
  description: string | null;
  academic_level: string;
  minimum_lessons: number;
  target_min_lessons: number;
  target_max_lessons: number;
  prerequisites_note: string | null;
  audience_note: string | null;
  benchmark_note: string | null;
  authoring_standard: string;
  lifecycle_status: string;
  version_number: number;
  reviewed_at: string | null;
  review_notes: string | null;
};

type ModuleRow = {
  id: string;
  module_key: string;
  title: string;
  description: string | null;
  learning_purpose: string | null;
  lifecycle_status: string;
  sort_order: number;
};

type LessonRow = {
  id: string;
  module_id: string;
  title: string;
  lesson_number: number | null;
  lesson_role: string;
  lifecycle_status: string;
  sort_order: number;
};

function label(value: string) {
  const normalized =
    value.replaceAll("_", " ");

  return normalized
    ? normalized.charAt(0).toUpperCase() +
        normalized.slice(1)
    : normalized;
}

export default async function AcademicCoursePage({
  params,
  searchParams,
}: {
  params: Promise<{ courseId: string }>;
  searchParams: Promise<{ view?: string }>;
}) {
  const { courseId } = await params;
  const { view: requestedView } = await searchParams;
  const view = requestedView === "assessments" || requestedView === "information" ? requestedView : "curriculum";
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();

  const { data: courseData, error: courseError } = await supabase
    .from("academic_courses")
    .select(
      "id,subject_id,slug,code,title,description,academic_level,minimum_lessons,target_min_lessons,target_max_lessons,prerequisites_note,audience_note,benchmark_note,authoring_standard,lifecycle_status,version_number,reviewed_at,review_notes",
    )
    .eq("id", courseId)
    .maybeSingle();

  if (courseError) {
    throw new Error(courseError.message);
  }

  if (!courseData) {
    notFound();
  }

  const course = courseData as CourseRow;

  const [
    subjectResult,
    moduleResult,
    outcomeResult,
    assessmentResult,
    teachingResult,
    targetResult,
    bindingResult,
  ] = await Promise.all([
    supabase
      .from("academic_subjects")
      .select("id,slug,name,lifecycle_status")
      .eq("id", course.subject_id)
      .single(),

    supabase
      .from("academic_course_modules")
      .select(
        "id,module_key,title,description,learning_purpose,lifecycle_status,sort_order",
      )
      .eq("course_id", course.id)
      .order("sort_order"),

    supabase
      .from("academic_course_learning_outcomes")
      .select("id,outcome,outcome_type,sort_order")
      .eq("course_id", course.id)
      .order("sort_order"),

    supabase
      .from("academic_course_assessments")
      .select(
        "id,title,assessment_type,marks,estimated_minutes,lifecycle_status,sort_order",
      )
      .eq("course_id", course.id)
      .order("sort_order"),

    supabase
      .from("academic_teaching_intelligence")
      .select("id,intelligence_type,lifecycle_status")
      .eq("course_id", course.id),

    supabase
      .from("academic_delivery_targets")
      .select("id,key,name,active")
      .eq("active", true)
      .order("sort_order"),

    supabase
      .from("academic_delivery_bindings")
      .select("id,target_id,enabled")
      .eq("course_id", course.id),
  ]);

  if (subjectResult.error) throw new Error(subjectResult.error.message);
  if (moduleResult.error) throw new Error(moduleResult.error.message);
  if (outcomeResult.error) throw new Error(outcomeResult.error.message);
  if (assessmentResult.error) throw new Error(assessmentResult.error.message);
  if (teachingResult.error) throw new Error(teachingResult.error.message);
  if (targetResult.error) throw new Error(targetResult.error.message);
  if (bindingResult.error) throw new Error(bindingResult.error.message);

  const subject = subjectResult.data;
  const modules = (moduleResult.data || []) as ModuleRow[];
  const outcomes = outcomeResult.data || [];
  const assessments = assessmentResult.data || [];
  let teachingItems = teachingResult.data || [];
  const targets = targetResult.data || [];
  const bindings = bindingResult.data || [];

  const moduleIds = modules.map((module) => module.id);

  let lessons: LessonRow[] = [];

  if (moduleIds.length) {
    const lessonResult = await supabase
      .from("academic_lessons")
      .select(
        "id,module_id,title,lesson_number,lesson_role,lifecycle_status,sort_order",
      )
      .in("module_id", moduleIds)
      .order("sort_order");

    if (lessonResult.error) {
      throw new Error(lessonResult.error.message);
    }

    lessons = (lessonResult.data || []) as LessonRow[];
  }

  const lessonIds = lessons.map(
    (lesson) => lesson.id,
  );

  if (lessonIds.length) {
    const teachingIntelligenceResult =
      await supabase
        .from("academic_teaching_intelligence")
        .select(
          "id,intelligence_type,lifecycle_status",
        )
        .in("lesson_id", lessonIds);

    if (teachingIntelligenceResult.error) {
      throw new Error(
        teachingIntelligenceResult.error.message,
      );
    }

    teachingItems =
      teachingIntelligenceResult.data || [];
  }

  const targetState = new Map(
    bindings.map((binding) => [
      binding.target_id,
      binding.enabled,
    ]),
  );

  return (
    <div className="admin-page academic-course-mobile mat-admin-academic-catalogue">
      <Link href="/admin/academic-courses" className="admin-row-link">← Academic courses</Link>

      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            {course.code} · {subject.name} · {label(course.academic_level)}
          </span>
          <h1>{course.title}</h1>
          {course.description ? <p>{course.description}</p> : null}
        </div>

        <Link
          href={`/admin/academic-courses/${courseId}/review`}
          className="admin-primary-button"
        >
          Review course →
        </Link>
      </header>

      <section className="admin-metrics admin-metrics-4">
        <div>
          <span>Lifecycle</span>
          <strong>{course.lifecycle_status}</strong>
          <small>Course version {course.version_number}</small>
        </div>

        <div>
          <span>Modules</span>
          <strong>{modules.length}</strong>
          <small>Loaded curriculum modules</small>
        </div>

        <div>
          <span>Lessons</span>
          <strong>{lessons.length}</strong>
          <small>
            Loaded lesson records
          </small>
        </div>

        <div>
          <span>Assessments</span>
          <strong>{assessments.length}</strong>
          <small>
            {teachingItems.length} loaded teaching-support items
          </small>
        </div>
      </section>

      <nav className={styles.catalogueTabs} aria-label="Course views">
        {[["curriculum", "Curriculum"], ["assessments", "Assessments"], ["information", "Course information"]].map(([key, title]) => (
          <Link key={key} href={`/admin/academic-courses/${courseId}?view=${key}`} aria-current={view === key ? "page" : undefined}>{title}</Link>
        ))}
      </nav>
      {view === "curriculum" ? (
      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Curriculum
            </span>
            <h2>Modules & lessons</h2>
          </div>
          <span>
            {modules.length} modules · {lessons.length} lessons
          </span>
        </div>

        {modules.length ? (
          <div className={styles.stack}>
            {modules.map((module) => {
              const moduleLessons = lessons.filter(
                (lesson) => lesson.module_id === module.id,
              );

              return (
                <details
                  className={styles.moduleDisclosure}
                  key={module.id}
                >
                  <summary className={styles.moduleHead}>
                    <span className={styles.moduleTitle}>
                      <span className="admin-eyebrow">
                        {module.module_key}
                      </span>
                      <strong>{module.title}</strong>
                    </span>
                    <span>
                      {moduleLessons.length} lessons · {label(module.lifecycle_status)}
                    </span>
                  </summary>

                  {module.description ? (
                    <p>{module.description}</p>
                  ) : null}

                  {module.learning_purpose ? <p>{module.learning_purpose}</p> : null}

                  {moduleLessons.length ? (
                    <ol className={styles.lessonList}>
                      {moduleLessons.map((lesson) => (
                        <li key={lesson.id}>
                          <Link
                            href={`/admin/academic-courses/${course.id}/lessons/${lesson.id}`}
                            className={styles.lessonLink}
                          >
                            {lesson.lesson_number
                              ? `${lesson.lesson_number}. `
                              : ""}
                            {lesson.title}
                          </Link>
                          <small>
                            {label(lesson.lesson_role)} ·{" "}
                            {lesson.lifecycle_status}
                          </small>
                        </li>
                      ))}
                    </ol>
                  ) : (
                    <p className={styles.emptyLine}>
                      Module exists; lessons have not been authored yet.
                    </p>
                  )}
                </details>
              );
            })}
          </div>
        ) : (
          <p className={styles.note}>
            This benchmark course is ready for module and lesson architecture.
            No modules have been authored yet.
          </p>
        )}
      </section>

      ) : view === "assessments" ? (
      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Assessment architecture
            </span>
            <h2>Course assessments</h2>
          </div>
          <span>{assessments.length}</span>
        </div>

        {assessments.length ? (
          <div className={styles.stack}>
            {assessments.map((assessment) => (
              <article
                className={styles.stackCard}
                key={assessment.id}
              >
                <h3>{assessment.title}</h3>

                    <Link
                      href={`/admin/academic-courses/${courseId}/assessments/${assessment.id}`}
                      className="admin-link-button"
                    >
                      Open assessment →
                    </Link>
                <p>
                  {label(assessment.assessment_type)}
                  {assessment.marks != null
                    ? ` · ${assessment.marks} marks`
                    : ""}
                  {assessment.estimated_minutes
                    ? ` · ${assessment.estimated_minutes} min`
                    : ""}
                  {" · "}
                  {assessment.lifecycle_status}
                </p>
              </article>
            ))}
          </div>
        ) : (
          <p className={styles.note}>
            No course assessment containers authored yet.
          </p>
        )}
      </section>
      ) : (
        <>
      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Curriculum benchmark
            </span>
            <h2>Course standard</h2>
          </div>
        </div>

        <div className={styles.stack}>
          <article className={styles.stackCard}>
            <h3>{course.authoring_standard}</h3>
            <p>
              This MAT course is independently authored and designed to meet a
              rigorous university-level standard.
            </p>
          </article>

          {course.benchmark_note ? (
            <article className={styles.stackCard}>
              <h3>Benchmark approach</h3>
              <p>{course.benchmark_note}</p>
            </article>
          ) : null}

          {course.audience_note ? <article className={styles.stackCard}><h3>Intended learners</h3><p>{course.audience_note}</p></article> : null}
          <article className={styles.stackCard}><h3>Lesson targets</h3><p>Minimum {course.minimum_lessons} · Target {course.target_min_lessons}–{course.target_max_lessons}</p></article>
          {course.review_notes ? <article className={styles.stackCard}><h3>Review notes</h3><p>{course.review_notes}</p></article> : null}
          {course.prerequisites_note ? (
            <article className={styles.stackCard}>
              <h3>Prerequisites</h3>
              <p>{course.prerequisites_note}</p>
            </article>
          ) : null}
        </div>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Learning design
            </span>
            <h2>Course outcomes</h2>
          </div>
          <span>{outcomes.length}</span>
        </div>

        {outcomes.length ? (
          <div className={styles.stack}>
            {outcomes.map((outcome) => (
              <article
                className={styles.stackCard}
                key={outcome.id}
              >
                <h3>{label(outcome.outcome_type)}</h3>
                <p>{outcome.outcome}</p>
              </article>
            ))}
          </div>
        ) : (
          <p className={styles.note}>
            No course-level learning outcomes authored yet.
          </p>
        )}
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Delivery
            </span>
            <h2>Course availability</h2>
          </div>
        </div>

        <div className={styles.channelGrid}>
          {targets.map((target) => {
            const enabled = targetState.get(target.id) === true;

            return (
              <article
                className={styles.channelCard}
                key={target.id}
              >
                <span>{target.name}</span>
                <strong>
                  {enabled ? "Enabled" : "Not enabled"}
                </strong>

              </article>
            );
          })}
        </div>
      </section>

        </>
      )}
    </div>
  );
}
