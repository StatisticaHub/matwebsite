import Link from "next/link";
import { notFound } from "next/navigation";

import AcademicMarkdown from "@/components/AcademicMarkdown";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const metadata = {
  title: "Tutor Training",
};

export const dynamic = "force-dynamic";

type SearchParams = Promise<{
  course?: string;
  lesson?: string;
}>;

type Enrollment = {
  id: string;
  course_id: string;
  current_lesson_id: string | null;
  status: string;
  assigned_at: string;
  started_at: string | null;
  completed_at: string | null;
};

type Course = {
  id: string;
  code: string;
  title: string;
  academic_level: string | null;
  lifecycle_status: string;
};

type Module = {
  id: string;
  course_id: string;
  module_key: string;
  title: string;
  description: string | null;
  sort_order: number;
};

type Lesson = {
  id: string;
  module_id: string;
  lesson_number: number | null;
  title: string;
  summary: string | null;
  lesson_role: string | null;
  estimated_minutes: number | null;
  sort_order: number;
};

type LessonSection = {
  id: string;
  section_key: string;
  section_type: string;
  title: string | null;
  body: string | null;
  sort_order: number;
  lifecycle_status: string;
};

function label(value: string | null | undefined) {
  if (!value) return "";
  return value.replaceAll("_", " ");
}

export default async function TutorTrainingPage({
  searchParams,
}: {
  searchParams: SearchParams;
}) {
  const auth = await getTutorSession();

  if (!auth) {
    return null;
  }

  const query = await searchParams;
  const tutor = auth.tutor;
  const supabase = createAdminClient();

  // ----------------------------------------------------------
  // Tutor's assigned training courses only
  // ----------------------------------------------------------

  const { data: enrollmentData, error: enrollmentError } =
    await supabase
      .from("tutor_course_enrollments")
      .select(
        "id,course_id,current_lesson_id,status,assigned_at,started_at,completed_at",
      )
      .eq("tutor_id", tutor.id)
      .in("status", [
        "assigned",
        "active",
        "paused",
        "completed",
      ])
      .order("assigned_at", {
        ascending: false,
      });

  if (enrollmentError) {
    throw new Error(enrollmentError.message);
  }

  const enrollments =
    (enrollmentData || []) as Enrollment[];

  const courseIds = enrollments.map(
    (item) => item.course_id,
  );

  let courses: Course[] = [];

  if (courseIds.length) {
    const { data, error } = await supabase
      .from("academic_courses")
      .select(
        "id,code,title,academic_level,lifecycle_status",
      )
      .in("id", courseIds)
      .order("code");

    if (error) {
      throw new Error(error.message);
    }

    courses = (data || []) as Course[];
  }

  const courseById = new Map(
    courses.map((course) => [
      course.id,
      course,
    ]),
  );

  const enrollmentByCourseId = new Map(
    enrollments.map((enrollment) => [
      enrollment.course_id,
      enrollment,
    ]),
  );

  // ----------------------------------------------------------
  // Selected course
  // ----------------------------------------------------------

  const selectedCourseId =
    query.course &&
    enrollmentByCourseId.has(query.course)
      ? query.course
      : courses[0]?.id || null;

  const selectedCourse = selectedCourseId
    ? courseById.get(selectedCourseId) || null
    : null;

  let modules: Module[] = [];
  let lessons: Lesson[] = [];

  if (selectedCourse) {
    const [moduleResult, lessonResult] =
      await Promise.all([
        supabase
          .from("academic_course_modules")
          .select(
            "id,course_id,module_key,title,description,sort_order",
          )
          .eq("course_id", selectedCourse.id)
          .order("sort_order"),

        supabase
          .from("academic_lessons")
          .select(
            "id,module_id,lesson_number,title,summary,lesson_role,estimated_minutes,sort_order",
          )
          .order("sort_order"),
      ]);

    if (moduleResult.error) {
      throw new Error(
        moduleResult.error.message,
      );
    }

    if (lessonResult.error) {
      throw new Error(
        lessonResult.error.message,
      );
    }

    modules =
      (moduleResult.data || []) as Module[];

    const moduleIds = new Set(
      modules.map((module) => module.id),
    );

    lessons = (
      (lessonResult.data || []) as Lesson[]
    ).filter((lesson) =>
      moduleIds.has(lesson.module_id),
    );
  }

  // ----------------------------------------------------------
  // Selected lesson validation
  // ----------------------------------------------------------

  let selectedLesson: Lesson | null = null;
  let selectedLessonModule: Module | null = null;
  let lessonSections: LessonSection[] = [];

  if (query.lesson && selectedCourse) {
    const lesson =
      lessons.find(
        (item) => item.id === query.lesson,
      ) || null;

    if (!lesson) {
      notFound();
    }

    const lessonModule =
      modules.find(
        (item) =>
          item.id === lesson.module_id,
      ) || null;

    if (
      !lessonModule ||
      lessonModule.course_id !==
        selectedCourse.id
    ) {
      notFound();
    }

    selectedLesson = lesson;
    selectedLessonModule =
      lessonModule;

    const { data, error } = await supabase
      .from("academic_lesson_sections")
      .select(
        "id,section_key,section_type,title,body,sort_order,lifecycle_status",
      )
      .eq("lesson_id", lesson.id)
      .order("sort_order");

    if (error) {
      throw new Error(error.message);
    }

    lessonSections =
      (data || []) as LessonSection[];
  }

  // ----------------------------------------------------------
  // UI
  // ----------------------------------------------------------

  return (
    <div className="tutor-page tutor-training-page">
      <header className="tutor-page-head">
        <div>
          <span className="tutor-eyebrow">
            MAT development
          </span>

          <h1>Tutor Training</h1>

          <p>
            Access the MAT academic courses
            assigned to you for subject
            development and teaching preparation.
          </p>
        </div>
      </header>

      {!courses.length ? (
        <section className="tutor-panel">
          <div className="tutor-training-empty">
            <h2>No training courses assigned</h2>

            <p>
              Your assigned MAT courses will
              appear here once they are added by
              the academic team.
            </p>
          </div>
        </section>
      ) : (
        <>
          <section className="tutor-training-course-grid">
            {courses.map((course) => {
              const enrollment =
                enrollmentByCourseId.get(
                  course.id,
                );

              const active =
                selectedCourse?.id ===
                course.id;

              return (
                <Link
                  key={course.id}
                  href={`/tutor/training?course=${encodeURIComponent(
                    course.id,
                  )}`}
                  className={`tutor-panel tutor-training-course-card ${
                    active ? "is-active" : ""
                  }`}
                >
                  <span className="tutor-eyebrow">
                    {course.code}
                  </span>

                  <h2>{course.title}</h2>

                  <p>
                    {course.academic_level
                      ? label(
                          course.academic_level,
                        )
                      : "Academic course"}
                  </p>

                  <div className="tutor-training-course-meta">
                    <span>
                      {enrollment?.status ||
                        "assigned"}
                    </span>

                    <strong>
                      Open course →
                    </strong>
                  </div>
                </Link>
              );
            })}
          </section>

          {selectedCourse && (
            <section className="tutor-panel tutor-training-course">
              <div className="tutor-training-course-head">
                <div>
                  <span className="tutor-eyebrow">
                    {selectedCourse.code}
                  </span>

                  <h2>
                    {selectedCourse.title}
                  </h2>

                  <p>
                    {modules.length} modules ·{" "}
                    {lessons.length} lessons
                  </p>
                </div>

                {selectedLesson && (
                  <Link
                    href={`/tutor/training?course=${encodeURIComponent(
                      selectedCourse.id,
                    )}`}
                    className="tutor-secondary-button"
                  >
                    ← Course contents
                  </Link>
                )}
              </div>

              {!selectedLesson ? (
                <div className="tutor-training-modules">
                  {modules.map((module) => {
                    const moduleLessons =
                      lessons.filter(
                        (lesson) =>
                          lesson.module_id ===
                          module.id,
                      );

                    return (
                      <details
                        key={module.id}
                        className="tutor-training-module"
                        open={
                          modules.length <= 3
                        }
                      >
                        <summary>
                          <div>
                            <span>
                              {module.module_key}
                            </span>

                            <strong>
                              {module.title}
                            </strong>
                          </div>

                          <small>
                            {
                              moduleLessons.length
                            }{" "}
                            lessons
                          </small>
                        </summary>

                        {module.description && (
                          <p className="tutor-training-module-description">
                            {module.description}
                          </p>
                        )}

                        <div className="tutor-training-lessons">
                          {moduleLessons.map(
                            (lesson) => (
                              <Link
                                key={
                                  lesson.id
                                }
                                href={`/tutor/training?course=${encodeURIComponent(
                                  selectedCourse.id,
                                )}&lesson=${encodeURIComponent(
                                  lesson.id,
                                )}`}
                                className="tutor-training-lesson-row"
                              >
                                <div>
                                  <span>
                                    {lesson.lesson_number
                                      ? `Lesson ${lesson.lesson_number}`
                                      : "Lesson"}
                                  </span>

                                  <strong>
                                    {lesson.title}
                                  </strong>

                                  {lesson.summary && (
                                    <p>
                                      {
                                        lesson.summary
                                      }
                                    </p>
                                  )}
                                </div>

                                <small>
                                  {lesson.estimated_minutes
                                    ? `${lesson.estimated_minutes} min`
                                    : "Open"}{" "}
                                  →
                                </small>
                              </Link>
                            ),
                          )}
                        </div>
                      </details>
                    );
                  })}
                </div>
              ) : (
                <article className="tutor-training-reader">
                  <header className="tutor-training-reader-head">
                    <span className="tutor-eyebrow">
                      {
                        selectedLessonModule?.module_key
                      }{" "}
                      ·{" "}
                      {selectedLesson.lesson_number
                        ? `Lesson ${selectedLesson.lesson_number}`
                        : "Lesson"}
                    </span>

                    <h2>
                      {selectedLesson.title}
                    </h2>

                    {selectedLesson.summary && (
                      <p>
                        {
                          selectedLesson.summary
                        }
                      </p>
                    )}

                    <div className="tutor-training-reader-meta">
                      {selectedLesson.lesson_role && (
                        <span>
                          {label(
                            selectedLesson.lesson_role,
                          )}
                        </span>
                      )}

                      {selectedLesson.estimated_minutes && (
                        <span>
                          {
                            selectedLesson.estimated_minutes
                          }{" "}
                          min
                        </span>
                      )}
                    </div>
                  </header>

                  <div className="tutor-training-reader-sections">
                    {lessonSections.length ? (
                      lessonSections.map(
                        (section) => (
                          <section
                            key={
                              section.id
                            }
                            className="tutor-training-reader-section"
                          >
                            {section.title && (
                              <h3>
                                {
                                  section.title
                                }
                              </h3>
                            )}

                            {section.body && (
                              <AcademicMarkdown
                                content={
                                  section.body
                                }
                              />
                            )}
                          </section>
                        ),
                      )
                    ) : (
                      <div className="tutor-training-empty">
                        No lesson content has
                        been published here yet.
                      </div>
                    )}
                  </div>
                </article>
              )}
            </section>
          )}
        </>
      )}
    </div>
  );
}
