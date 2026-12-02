import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";


type Props = {
  studentId: string;
  engagementId: string;
};


export default async function TutorStudentAcademicPathway({
  studentId,
  engagementId,
}: Props) {
  const auth =
    await getTutorSession();

  if (!auth) {
    return null;
  }

  const supabase =
    createAdminClient();


  // Confirm the tutor owns this tutoring engagement.
  const {
    data: engagement,
    error: engagementError,
  } =
    await supabase
      .from("tutoring_engagements")
      .select(
        "id,student_id,tutor_id,academic_course_id",
      )
      .eq(
        "id",
        engagementId,
      )
      .eq(
        "student_id",
        studentId,
      )
      .maybeSingle();

  if (
    engagementError ||
    !engagement ||
    engagement.tutor_id !==
      auth.tutor.id
  ) {
    return null;
  }


  const {
    data: learner,
    error: learnerError,
  } =
    await supabase
      .from("learner_profiles")
      .select("id")
      .eq(
        "student_id",
        studentId,
      )
      .maybeSingle();

  if (
    learnerError ||
    !learner
  ) {
    return null;
  }


  const {
    data: enrollmentRows,
    error: enrollmentError,
  } =
    await supabase
      .from(
        "learner_course_enrollments",
      )
      .select(
        "id,course_id,current_lesson_id,status",
      )
      .eq(
        "learner_id",
        learner.id,
      )
      .in(
        "status",
        [
          "assigned",
          "active",
          "paused",
          "completed",
        ],
      )
      .order(
        "assigned_at",
        {
          ascending: true,
        },
      );

  if (
    enrollmentError ||
    !enrollmentRows?.length
  ) {
    return null;
  }


  const courseIds =
    enrollmentRows.map(
      (item) =>
        item.course_id,
    );


  const [
    courseResult,
    moduleResult,
  ] =
    await Promise.all([
      supabase
        .from(
          "academic_courses",
        )
        .select(
          "id,code,title",
        )
        .in(
          "id",
          courseIds,
        ),

      supabase
        .from(
          "academic_course_modules",
        )
        .select(
          "id,course_id,module_number,title,sort_order",
        )
        .in(
          "course_id",
          courseIds,
        )
        .order(
          "sort_order",
          {
            ascending: true,
          },
        ),
    ]);


  if (
    courseResult.error ||
    moduleResult.error
  ) {
    return null;
  }


  const courses =
    courseResult.data || [];

  const modules =
    moduleResult.data || [];

  const moduleIds =
    modules.map(
      (item) =>
        item.id,
    );


  let lessons:
    Array<{
      id: string;
      module_id: string;
      lesson_number: number;
      title: string;
      sort_order: number;
    }> = [];

  if (moduleIds.length) {
    const {
      data,
      error,
    } =
      await supabase
        .from(
          "academic_lessons",
        )
        .select(
          "id,module_id,lesson_number,title,sort_order",
        )
        .in(
          "module_id",
          moduleIds,
        )
        .order(
          "sort_order",
          {
            ascending: true,
          },
        );

    if (!error) {
      lessons =
        data || [];
    }
  }


  const courseById =
    new Map(
      courses.map(
        (course) => [
          course.id,
          course,
        ],
      ),
    );

  const lessonById =
    new Map(
      lessons.map(
        (lesson) => [
          lesson.id,
          lesson,
        ],
      ),
    );

  const moduleById =
    new Map(
      modules.map(
        (module) => [
          module.id,
          module,
        ],
      ),
    );


  return (
    <section
      className="tutor-panel tutor-student-academic-pathway"
      id="mat-course-path"
    >
      <div className="tutor-panel-head">
        <div>
          <span className="tutor-eyebrow">
            MAT curriculum
          </span>

          <h2>
            Academic course path
          </h2>

          <p className="tutor-help">
            The structured MAT course assigned to this student.
          </p>
        </div>
      </div>


      <div className="tutor-student-academic-course-list">
        {enrollmentRows.map(
          (enrollment) => {
            const course =
              courseById.get(
                enrollment.course_id,
              );

            if (!course) {
              return null;
            }

            const currentLesson =
              enrollment.current_lesson_id
                ? lessonById.get(
                    enrollment.current_lesson_id,
                  ) || null
                : null;

            const currentModule =
              currentLesson
                ? moduleById.get(
                    currentLesson.module_id,
                  ) || null
                : null;

            const courseModules =
              modules.filter(
                (module) =>
                  module.course_id ===
                  course.id,
              );

            return (
              <article
                className="tutor-student-academic-course"
                key={enrollment.id}
              >
                <div className="tutor-student-academic-course-top">
                  <div>
                    <span>
                      {course.code}
                    </span>

                    <strong>
                      {course.title}
                    </strong>
                  </div>

                  <small>
                    {enrollment.status}
                  </small>
                </div>


                <div className="tutor-student-academic-current">
                  <span>
                    Current lesson
                  </span>

                  <strong>
                    {currentLesson
                      ? `Lesson ${currentLesson.lesson_number} · ${currentLesson.title}`
                      : "Not started"}
                  </strong>

                  {currentModule && (
                    <small>
                      Module {currentModule.module_number} ·{" "}
                      {currentModule.title}
                    </small>
                  )}
                </div>


                <details className="tutor-student-academic-path-details">
                  <summary>
                    Open course path
                  </summary>

                  <div>
                    {courseModules.map(
                      (module) => {
                        const moduleLessons =
                          lessons
                            .filter(
                              (lesson) =>
                                lesson.module_id ===
                                module.id,
                            )
                            .sort(
                              (a, b) =>
                                a.sort_order -
                                  b.sort_order ||
                                a.lesson_number -
                                  b.lesson_number,
                            );

                        return (
                          <div
                            className="tutor-student-academic-module"
                            key={module.id}
                          >
                            <strong>
                              Module {module.module_number} ·{" "}
                              {module.title}
                            </strong>

                            <ul>
                              {moduleLessons.map(
                                (lesson) => (
                                  <li
                                    key={lesson.id}
                                    className={
                                      lesson.id ===
                                      enrollment.current_lesson_id
                                        ? "is-current"
                                        : undefined
                                    }
                                  >
                                    Lesson {lesson.lesson_number} ·{" "}
                                    {lesson.title}
                                  </li>
                                ),
                              )}
                            </ul>
                          </div>
                        );
                      },
                    )}
                  </div>
                </details>
              </article>
            );
          },
        )}
      </div>
    </section>
  );
}
