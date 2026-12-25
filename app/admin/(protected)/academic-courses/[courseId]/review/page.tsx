import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { notFound } from "next/navigation";

import {
  approveAcademicCourse,
  publishAcademicCourse,
  updateAcademicCourseReleaseCheck,
} from "@/app/admin/academic-course-review-actions";

import { createAdminClient } from "@/lib/supabase/admin";

import styles from "./review.module.css";

export const dynamic = "force-dynamic";

type ReleaseReport = {
  code: string;
  lifecycle_status: string;

  counts: {
    modules: number;
    modules_review: number;

    lessons: number;
    lessons_review: number;

    sections: number;
    sections_review: number;

    teaching_intelligence: number;
    teaching_intelligence_review: number;

    assessments: number;
    assessments_review: number;

    questions: number;
    questions_review: number;

    solutions: number;
    quality_ready_questions: number;
  };

  gates: {
    course_review: boolean;
    modules_review: boolean;
    lessons_review: boolean;
    sections_complete: boolean;
    teaching_intelligence_complete: boolean;
    assessments_review: boolean;
    questions_review: boolean;
    solutions_complete: boolean;
    quality_ready: boolean;
    academic_qa: boolean;
    mobile_rendering: boolean;
  };

  ready_to_approve: boolean;
};

type ModuleRow = {
  id: string;
  module_key: string;
  title: string;
  lifecycle_status: string;
  sort_order: number;
};

type LessonRow = {
  id: string;
  module_id: string;
  lifecycle_status: string;
};

type ChildRow = {
  lesson_id: string;
  lifecycle_status: string;
};

type AssessmentRow = {
  id: string;
  title: string;
  assessment_type: string;
  marks: number | null;
  estimated_minutes: number | null;
  lifecycle_status: string;
  sort_order: number;
};

type MappingRow = {
  assessment_id: string;
  question_id: string;
};

type ManualCheck = {
  check_key: string;
  check_label: string;
  status: string;
  note: string | null;
  reviewed_by_email: string | null;
  reviewed_at: string | null;
};

function pretty(value: string) {
  return value
    .replaceAll("_", " ")
    .replace(/\b\w/g, (value) =>
      value.toUpperCase(),
    );
}

export default async function CourseReviewPage({
  params,
  searchParams,
}: {
  params: Promise<{
    courseId: string;
  }>;

  searchParams: Promise<{
    error?: string;
    saved?: string;
    approved?: string;

    published?: string;
  }>;
}) {
  const { courseId } = await params;
  const query = await searchParams;

  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();

  const [
    courseResult,
    reportResult,
    modulesResult,
    assessmentsResult,
    manualChecksResult,
  ] = await Promise.all([
    supabase
      .from("academic_courses")
      .select("*")
      .eq("id", courseId)
      .maybeSingle(),

    supabase.rpc(
      "mat_academic_course_release_report",
      {
        p_course_id: courseId,
      },
    ),

    supabase
      .from("academic_course_modules")
      .select(
        "id,module_key,title,lifecycle_status,sort_order",
      )
      .eq("course_id", courseId)
      .order("sort_order"),

    supabase
      .from("academic_course_assessments")
      .select(
        "id,title,assessment_type,marks,estimated_minutes,lifecycle_status,sort_order",
      )
      .eq("course_id", courseId)
      .order("sort_order"),

    supabase
      .from("academic_course_release_checks")
      .select(
        "check_key,check_label,status,note,reviewed_by_email,reviewed_at",
      )
      .eq("course_id", courseId)
      .order("check_key"),
  ]);

  const error =
    courseResult.error ||
    reportResult.error ||
    modulesResult.error ||
    assessmentsResult.error ||
    manualChecksResult.error;

  if (error) {
    throw new Error(error.message);
  }

  if (!courseResult.data) {
    notFound();
  }

  const course =
    courseResult.data as Record<
      string,
      unknown
    >;

  const report =
    reportResult.data as ReleaseReport;

  const modules =
    (modulesResult.data ||
      []) as ModuleRow[];

  const assessments =
    (assessmentsResult.data ||
      []) as AssessmentRow[];

  const manualChecks =
    (manualChecksResult.data ||
      []) as ManualCheck[];

  const moduleIds =
    modules.map(
      (module) => module.id,
    );

  let lessons: LessonRow[] = [];

  if (moduleIds.length) {
    const result = await supabase
      .from("academic_lessons")
      .select(
        "id,module_id,lifecycle_status",
      )
      .in("module_id", moduleIds);

    if (result.error) {
      throw new Error(
        result.error.message,
      );
    }

    lessons =
      (result.data ||
        []) as LessonRow[];
  }

  const lessonIds =
    lessons.map(
      (lesson) => lesson.id,
    );

  let sections: ChildRow[] = [];
  let intelligence: ChildRow[] = [];

  if (lessonIds.length) {
    const [
      sectionsResult,
      intelligenceResult,
    ] = await Promise.all([
      supabase
        .from(
          "academic_lesson_sections",
        )
        .select(
          "lesson_id,lifecycle_status",
        )
        .in(
          "lesson_id",
          lessonIds,
        ),

      supabase
        .from(
          "academic_teaching_intelligence",
        )
        .select(
          "lesson_id,lifecycle_status",
        )
        .in(
          "lesson_id",
          lessonIds,
        ),
    ]);

    if (
      sectionsResult.error ||
      intelligenceResult.error
    ) {
      throw new Error(
        sectionsResult.error?.message ||
          intelligenceResult.error
            ?.message ||
          "Course module readiness failed.",
      );
    }

    sections =
      (sectionsResult.data ||
        []) as ChildRow[];

    intelligence =
      (intelligenceResult.data ||
        []) as ChildRow[];
  }

  const assessmentIds =
    assessments.map(
      (assessment) =>
        assessment.id,
    );

  let mappings: MappingRow[] = [];

  if (assessmentIds.length) {
    const result = await supabase
      .from(
        "academic_course_assessment_questions",
      )
      .select(
        "assessment_id,question_id",
      )
      .in(
        "assessment_id",
        assessmentIds,
      );

    if (result.error) {
      throw new Error(
        result.error.message,
      );
    }

    mappings =
      (result.data ||
        []) as MappingRow[];
  }

  const gates = [
    {
      title: "Course lifecycle",
      detail: "Course is release-ready",
      passed:
        report.gates.course_review,
    },
    {
      title: "Modules",
      detail:
        `${report.counts.modules_review}/${report.counts.modules} release-ready`,
      passed:
        report.gates.modules_review,
    },
    {
      title: "Lessons",
      detail:
        `${report.counts.lessons_review}/${report.counts.lessons} release-ready`,
      passed:
        report.gates.lessons_review,
    },
    {
      title: "Scholarly sections",
      detail:
        `${report.counts.sections_review}/${report.counts.sections} release-ready`,
      passed:
        report.gates.sections_complete,
    },
    {
      title: "Teaching intelligence",
      detail:
        `${report.counts.teaching_intelligence_review}/${report.counts.teaching_intelligence} release-ready`,
      passed:
        report.gates.teaching_intelligence_complete,
    },
    {
      title: "Assessments",
      detail:
        `${report.counts.assessments_review}/${report.counts.assessments} release-ready`,
      passed:
        report.gates.assessments_review,
    },
    {
      title: "Questions",
      detail:
        `${report.counts.questions_review}/${report.counts.questions} release-ready`,
      passed:
        report.gates.questions_review,
    },
    {
      title: "Solutions",
      detail:
        `${report.counts.solutions}/${report.counts.questions} complete`,
      passed:
        report.gates.solutions_complete,
    },
    {
      title: "Question quality",
      detail:
        `${report.counts.quality_ready_questions}/${report.counts.questions} quality-ready`,
      passed:
        report.gates.quality_ready,
    },
    {
      title: "Academic QA",
      detail:
        "Manual academic review",
      passed:
        report.gates.academic_qa,
    },
    {
      title: "Mobile rendering",
      detail:
        "Manual responsive QA",
      passed:
        report.gates.mobile_rendering,
    },
  ];

  const passedCount =
    gates.filter(
      (gate) => gate.passed,
    ).length;

  const published =
    report.lifecycle_status ===
    "published";

  const approved =
    report.lifecycle_status ===
      "approved" ||
    published;

  const readiness =
    approved
      ? 100
      : Math.round(
          (
            passedCount /
            gates.length
          ) * 100,
        );

  const courseTitle =
    String(
      course.title ||
      course.name ||
      report.code,
    );

  return (
    <div className="admin-page academic-course-mobile">

      <div
        className={
          styles.breadcrumbs
        }
      >
        <Link href="/admin/academic-courses">
          Academic courses
        </Link>

        <span>›</span>

        <Link
          href={`/admin/academic-courses/${courseId}`}
        >
          {report.code}
        </Link>

        <span>›</span>
        <span>Review</span>
      </div>


      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            Course Review Cockpit
          </span>

          <h1>{courseTitle}</h1>

          <p>
            {report.code} ·{" "}
            {pretty(
              report.lifecycle_status,
            )}
          </p>
        </div>

        <Link
          href={`/admin/academic-courses/${courseId}`}
          className="admin-secondary-button"
        >
          ← Course
        </Link>
      </header>


      {query.error ? (
        <div className={styles.error}>
          {query.error}
        </div>
      ) : null}


      {query.saved ? (
        <div className={styles.success}>
          Release check updated.
        </div>
      ) : null}

      {query.approved ? (
        <div className={styles.success}>
          Course approved successfully. Publishing remains a separate lifecycle step.
        </div>
      ) : null}

      {query.published ? (
        <div className={styles.success}>
          Course published successfully. It is now eligible for the public MAT course catalogue.
        </div>
      ) : null}


      <section className={styles.hero}>
        <div>
          <span
            className={
              styles.heroLabel
            }
          >
            Release readiness
          </span>

          <strong>
            {readiness}%
          </strong>

          <p>
            {report.ready_to_approve
              ? "All release gates passed."
              : `${passedCount} of ${gates.length} release gates passed.`}
          </p>
        </div>

        <div
          className={
            styles.progressTrack
          }
        >
          <div
            className={
              styles.progressBar
            }
            style={{
              width: `${readiness}%`,
            }}
          />
        </div>
      </section>


      <section className={styles.metrics}>
        <div>
          <span>Modules</span>
          <strong>
            {report.counts.modules}
          </strong>
        </div>

        <div>
          <span>Lessons</span>
          <strong>
            {report.counts.lessons}
          </strong>
        </div>

        <div>
          <span>Sections</span>
          <strong>
            {report.counts.sections}
          </strong>
        </div>

        <div>
          <span>
            Teaching intelligence
          </span>

          <strong>
            {
              report.counts
                .teaching_intelligence
            }
          </strong>
        </div>

        <div>
          <span>Assessments</span>
          <strong>
            {
              report.counts
                .assessments
            }
          </strong>
        </div>

        <div>
          <span>Questions</span>
          <strong>
            {report.counts.questions}
          </strong>
        </div>
      </section>


      <section className={styles.panel}>
        <div
          className={
            styles.panelHead
          }
        >
          <div>
            <span className="admin-eyebrow">
              Release gates
            </span>

            <h2>
              Course readiness
            </h2>
          </div>

          <span
            className={
              report.ready_to_approve
                ? styles.readyBadge
                : styles.reviewBadge
            }
          >
            {approved
              ? "Approved"
              : report.ready_to_approve
                ? "Ready to approve"
                : "Review required"}
          </span>
        </div>

        <div className={styles.gates}>
          {gates.map((gate) => (
            <article
              className={styles.gate}
              key={gate.title}
            >
              <span
                className={
                  gate.passed
                    ? styles.passIcon
                    : styles.pendingIcon
                }
              >
                {gate.passed
                  ? "✓"
                  : "!"}
              </span>

              <div>
                <strong>
                  {gate.title}
                </strong>

                <p>
                  {gate.detail}
                </p>
              </div>
            </article>
          ))}
        </div>
      </section>


      <section className={styles.panel}>
        <div
          className={
            styles.panelHead
          }
        >
          <div>
            <span className="admin-eyebrow">
              Curriculum
            </span>

            <h2>
              Module readiness
            </h2>
          </div>
        </div>

        <div
          className={
            styles.moduleGrid
          }
        >
          {modules.map(
            (module) => {
              const moduleLessons =
                lessons.filter(
                  (lesson) =>
                    lesson.module_id ===
                    module.id,
                );

              const lessonIds =
                new Set(
                  moduleLessons.map(
                    (lesson) =>
                      lesson.id,
                  ),
                );

              const sectionCount =
                sections.filter(
                  (section) =>
                    lessonIds.has(
                      section.lesson_id,
                    ),
                ).length;

              const tiCount =
                intelligence.filter(
                  (item) =>
                    lessonIds.has(
                      item.lesson_id,
                    ),
                ).length;

              const ready =
                module.lifecycle_status ===
                  "review" &&
                moduleLessons.length >
                  0 &&
                moduleLessons.every(
                  (lesson) =>
                    lesson.lifecycle_status ===
                    "review",
                );

              return (
                <article
                  className={
                    styles.moduleCard
                  }
                  key={module.id}
                >
                  <div
                    className={
                      styles.moduleTop
                    }
                  >
                    <span>
                      {
                        module.module_key
                      }
                    </span>

                    <strong>
                      {ready
                        ? "✓"
                        : "!"}
                    </strong>
                  </div>

                  <h3>
                    {module.title}
                  </h3>

                  <div
                    className={
                      styles.moduleStats
                    }
                  >
                    <span>
                      {
                        moduleLessons.length
                      }{" "}
                      lessons
                    </span>

                    <span>
                      {sectionCount}{" "}
                      sections
                    </span>

                    <span>
                      {tiCount} TI
                    </span>
                  </div>
                </article>
              );
            },
          )}
        </div>
      </section>


      <section className={styles.panel}>
        <div
          className={
            styles.panelHead
          }
        >
          <div>
            <span className="admin-eyebrow">
              Assessment architecture
            </span>

            <h2>
              Course assessments
            </h2>
          </div>

          <Link
            href="/admin/question-bank?lifecycle=review"
            className="admin-secondary-button"
          >
            Question bank →
          </Link>
        </div>

        <div
          className={
            styles.assessments
          }
        >
          {assessments.map(
            (assessment) => {
              const questionCount =
                mappings.filter(
                  (mapping) =>
                    mapping.assessment_id ===
                    assessment.id,
                ).length;

              return (
                <article
                  className={
                    styles.assessment
                  }
                  key={
                    assessment.id
                  }
                >
                  <div>
                    <span
                      className={
                        styles.type
                      }
                    >
                      {pretty(
                        assessment.assessment_type,
                      )}
                    </span>

                    <h3>
                      {
                        assessment.title
                      }
                    </h3>
                  </div>

                  <div
                    className={
                      styles.assessmentMeta
                    }
                  >
                    <span>
                      {questionCount}{" "}
                      questions
                    </span>

                    <span>
                      {assessment.marks ===
                      null
                        ? "Diagnostic"
                        : `${assessment.marks} marks`}
                    </span>

                    <span>
                      {
                        assessment.estimated_minutes
                      }{" "}
                      min
                    </span>

                    <span>
                      {pretty(
                        assessment.lifecycle_status,
                      )}
                    </span>
                  </div>
                </article>
              );
            },
          )}
        </div>
      </section>


      <section className={styles.panel}>
        <div className={styles.panelHead}>
          <div>
            <span className="admin-eyebrow">
              Question review queue
            </span>

            <h2>
              Review assessment questions
            </h2>

            <p>
              Open only questions linked to this course.
              The existing Question Bank remains the canonical
              reviewer: quality readiness, lifecycle actions,
              solutions, rubrics and audit history stay in one place.
            </p>
          </div>

          <div className={styles.actions}>
            <Link
              href={`/admin/question-bank?courseId=${encodeURIComponent(
                courseId,
              )}&lifecycle=review`}
              className="admin-primary-button"
            >
              Open question review queue
            </Link>

            <Link
              href={`/admin/question-bank?courseId=${encodeURIComponent(
                courseId,
              )}&lifecycle=review&quality=ready`}
              className="admin-secondary-button"
            >
              Quality ready
            </Link>

            <Link
              href={`/admin/question-bank?courseId=${encodeURIComponent(
                courseId,
              )}&lifecycle=review&quality=blocked`}
              className="admin-secondary-button"
            >
              Blocked questions
            </Link>
          </div>
        </div>
      </section>

      <section className={styles.panel}>
        <div
          className={
            styles.panelHead
          }
        >
          <div>
            <span className="admin-eyebrow">
              Human verification
            </span>

            <h2>
              Manual release checks
            </h2>

            <p>
              These checks require a
              real reviewer rather than
              an automatic database
              count.
            </p>
          </div>
        </div>

        <div
          className={
            styles.manualGrid
          }
        >
          {[
            {
              key: "academic_qa",
              label: "Academic QA",
              description:
                "Check representative lessons, mathematical correctness, progression, teaching usability and assessment alignment.",
            },
            {
              key:
                "mobile_rendering",
              label:
                "Mobile rendering",
              description:
                "Check dense lessons, equations, diagrams, tables, code and assessment previews on narrow screens.",
            },
          ].map(
            (definition) => {
              const check =
                manualChecks.find(
                  (item) =>
                    item.check_key ===
                    definition.key,
                );

              const passed =
                check?.status ===
                "passed";

              return (
                <article
                  className={
                    styles.manualCard
                  }
                  key={
                    definition.key
                  }
                >
                  <div
                    className={
                      styles.manualHead
                    }
                  >
                    <div>
                      <h3>
                        {
                          definition.label
                        }
                      </h3>

                      <p>
                        {
                          definition.description
                        }
                      </p>
                    </div>

                    <span
                      className={
                        passed
                          ? styles.readyBadge
                          : styles.reviewBadge
                      }
                    >
                      {passed
                        ? "Passed"
                        : "Pending"}
                    </span>
                  </div>

                  {check
                    ?.reviewed_by_email ? (
                    <small>
                      Signed by{" "}
                      {
                        check.reviewed_by_email
                      }
                    </small>
                  ) : null}

                  {approved ? (
                    <div className={styles.manualForm}>
                      <small>
                        Locked after course approval.
                      </small>
                    </div>
                  ) : (
                  <form
                    action={
                      updateAcademicCourseReleaseCheck
                    }
                    className={
                      styles.manualForm
                    }
                  >
                    <input
                      type="hidden"
                      name="courseId"
                      value={courseId}
                    />

                    <input
                      type="hidden"
                      name="checkKey"
                      value={
                        definition.key
                      }
                    />

                    <textarea
                      name="note"
                      rows={3}
                      defaultValue={
                        check?.note ||
                        ""
                      }
                      placeholder="Optional review note"
                    />

                    <div
                      className={
                        styles.actions
                      }
                    >
                      <button
                        type="submit"
                        name="status"
                        value="passed"
                        className="admin-primary-button"
                      >
                        Mark passed
                      </button>

                      {passed ? (
                        <button
                          type="submit"
                          name="status"
                          value="pending"
                          className="admin-secondary-button"
                        >
                          Reset
                        </button>
                      ) : null}
                    </div>
                  </form>
                  )}
                </article>
              );
            },
          )}
        </div>
      </section>


      <section
        className={
          styles.approval
        }
      >
        <div>
          <span className="admin-eyebrow">
            Final lifecycle gate
          </span>

          <h2>
            Approve course
          </h2>

          <p>
            Approval remains locked
            until every automatic and
            manual release gate passes.
          </p>
        </div>

        <div
          className={
            styles.approvalAction
          }
        >
          {approved ? (
            <>
              <span
                className={
                  styles.readyBadge
                }
              >
                {published
                  ? "✓ Course published"
                  : "✓ Course approved"}
              </span>

              {published ? (
                <>
                  <small>
                    This course is live in the MAT public course catalogue.
                  </small>

                  <Link
                    href="/courses"
                    className="admin-secondary-button"
                  >
                    Open public course catalogue →
                  </Link>
                </>
              ) : (
                <>
                  <small>
                    Academic approval is complete. Publishing remains a separate lifecycle step.
                  </small>

                  <form
                    action={
                      publishAcademicCourse
                    }
                  >
                    <input
                      type="hidden"
                      name="courseId"
                      value={courseId}
                    />

                    <button
                      type="submit"
                      className="admin-primary-button"
                    >
                      Publish course
                    </button>

                    <small>
                      The server re-checks the academic release gates,
                      public metadata, learning outcomes, minimum lesson
                      capacity and the approved module and lesson hierarchy
                      before publication.
                    </small>
                  </form>
                </>
              )}
            </>
          ) : (
            <form
              action={
                approveAcademicCourse
              }
            >
              <input
                type="hidden"
                name="courseId"
                value={courseId}
              />

              <button
                type="submit"
                className="admin-primary-button"
                disabled={
                  !report.ready_to_approve
                }
              >
                {report.ready_to_approve
                  ? "Approve course"
                  : "Approval locked"}
              </button>

              <small>
                The server re-checks every release gate before approval.
              </small>
            </form>
          )}
        </div>
      </section>

    </div>
  );
}
