import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { notFound } from "next/navigation";

import AcademicMarkdown from "@/components/AcademicMarkdown";
import { createAdminClient } from "@/lib/supabase/admin";

import styles from "./assessment.module.css";

export const dynamic = "force-dynamic";

type Assessment = {
  id: string;
  course_id: string;
  slug: string;
  title: string;
  description: string | null;
  assessment_type: string;
  marks: number | null;
  estimated_minutes: number | null;
  lifecycle_status: string;
};

type Mapping = {
  question_id: string;
  section_label: string | null;
  required: boolean;
  marks_override: number | null;
  sort_order: number;
};

type Question = {
  id: string;
  slug: string;
  title: string | null;
  prompt: string;
  question_type: string;
  difficulty: number;
  cognitive_level: string;
  academic_level: string;
  estimated_minutes: number | null;
  marks: number | null;
  lifecycle_status: string;
};

function label(value: string) {
  return value
    .replaceAll("_", " ")
    .replace(/\b\w/g, (char) =>
      char.toUpperCase(),
    );
}

export default async function AssessmentReviewPage({
  params,
}: {
  params: Promise<{
    courseId: string;
    assessmentId: string;
  }>;
}) {
  const {
    courseId,
    assessmentId,
  } = await params;

  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase =
    createAdminClient();

  const [
    courseResult,
    assessmentResult,
    mappingResult,
  ] = await Promise.all([
    supabase
      .from("academic_courses")
      .select("id,code,title,lifecycle_status")
      .eq("id", courseId)
      .maybeSingle(),

    supabase
      .from("academic_course_assessments")
      .select(
        "id,course_id,slug,title,description,assessment_type,marks,estimated_minutes,lifecycle_status",
      )
      .eq("id", assessmentId)
      .eq("course_id", courseId)
      .maybeSingle(),

    supabase
      .from(
        "academic_course_assessment_questions",
      )
      .select(
        "question_id,section_label,required,marks_override,sort_order",
      )
      .eq(
        "assessment_id",
        assessmentId,
      )
      .order("sort_order"),
  ]);

  if (
    courseResult.error ||
    assessmentResult.error ||
    mappingResult.error
  ) {
    throw new Error(
      courseResult.error?.message ||
        assessmentResult.error?.message ||
        mappingResult.error?.message ||
        "Assessment could not be loaded.",
    );
  }

  if (
    !courseResult.data ||
    !assessmentResult.data
  ) {
    notFound();
  }

  const course =
    courseResult.data;

  const assessment =
    assessmentResult.data as Assessment;

  const mappings =
    (mappingResult.data ||
      []) as Mapping[];

  const questionIds =
    mappings.map(
      (mapping) =>
        mapping.question_id,
    );

  let questions: Question[] = [];

  if (questionIds.length) {
    const result = await supabase
      .from("academic_questions")
      .select(
        "id,slug,title,prompt,question_type,difficulty,cognitive_level,academic_level,estimated_minutes,marks,lifecycle_status",
      )
      .in("id", questionIds);

    if (result.error) {
      throw new Error(
        result.error.message,
      );
    }

    questions =
      (result.data ||
        []) as Question[];
  }

  const questionById =
    new Map(
      questions.map(
        (question) => [
          question.id,
          question,
        ],
      ),
    );

  const orderedItems =
    mappings
      .map((mapping) => ({
        mapping,
        question:
          questionById.get(
            mapping.question_id,
          ),
      }))
      .filter(
        (
          item,
        ): item is {
          mapping: Mapping;
          question: Question;
        } =>
          Boolean(item.question),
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
          {course.code}
        </Link>

        <span>›</span>

        <span>
          {assessment.title}
        </span>
      </div>


      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            Assessment architecture
          </span>

          <h1>
            {assessment.title}
          </h1>

          <p>
            {label(
              assessment.assessment_type,
            )}
            {" · "}

            {assessment.marks === null
              ? "Diagnostic"
              : `${assessment.marks} marks`}

            {assessment.estimated_minutes
              ? ` · ${assessment.estimated_minutes} min`
              : ""}

            {" · "}
            {label(
              assessment.lifecycle_status,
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


      {assessment.description ? (
        <section className="admin-panel admin-detail-card">
          <div className="admin-card-head">
            <div>
              <span className="admin-eyebrow">
                Assessment brief
              </span>

              <h2>
                Overview
              </h2>
            </div>
          </div>

          <AcademicMarkdown
            content={
              assessment.description
            }
          />
        </section>
      ) : null}


      <section className="admin-panel admin-detail-card">

        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Question set
            </span>

            <h2>
              Assessment questions
            </h2>

            <p>
              Every question below uses
              the scholarly mathematical
              renderer.
            </p>
          </div>

          <span>
            {orderedItems.length}
          </span>
        </div>


        <div
          className={
            styles.questionList
          }
        >
          {orderedItems.map(
            ({
              mapping,
              question,
            }, index) => (
              <article
                key={question.id}
                className={
                  styles.questionCard
                }
              >
                <div
                  className={
                    styles.questionHead
                  }
                >
                  <div>
                    <span
                      className={
                        styles.questionNumber
                      }
                    >
                      Question{" "}
                      {index + 1}
                    </span>

                    {mapping.section_label ? (
                      <span
                        className={
                          styles.sectionLabel
                        }
                      >
                        {
                          mapping.section_label
                        }
                      </span>
                    ) : null}

                    <h3>
                      {question.title ||
                        question.slug}
                    </h3>
                  </div>

                  <Link
                    href={`/admin/question-bank/${question.id}`}
                    className="admin-secondary-button"
                  >
                    Open question →
                  </Link>
                </div>


                <div
                  className={
                    styles.metadata
                  }
                >
                  <span>
                    {label(
                      question.question_type,
                    )}
                  </span>

                  <span>
                    Difficulty{" "}
                    {
                      question.difficulty
                    }/5
                  </span>

                  <span>
                    {label(
                      question.cognitive_level,
                    )}
                  </span>

                  <span>
                    {mapping.marks_override ??
                      question.marks ??
                      "—"}{" "}
                    marks
                  </span>

                  <span>
                    {label(
                      question.lifecycle_status,
                    )}
                  </span>
                </div>


                <div
                  className={
                    styles.prompt
                  }
                >
                  <AcademicMarkdown
                    content={
                      question.prompt
                    }
                  />
                </div>
              </article>
            ),
          )}
        </div>

      </section>

    </div>
  );
}
