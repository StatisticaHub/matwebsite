import "server-only";

import {
  tool,
} from "@openai/agents";

import {
  z,
} from "zod";

import {
  assertMatAiToolPermission,
} from "@/lib/ai-operations/permissions";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

const COURSE_READ_TOOL_KEY =
  "course.read";

const UUID_PATTERN =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

function cleanText(
  value: string | null,
  max = 3500,
) {
  if (!value) {
    return null;
  }

  const text =
    value.trim();

  if (
    text.length <= max
  ) {
    return text;
  }

  return `${text.slice(
    0,
    max,
  )}\n[truncated]`;
}

function throwQueryError(
  label: string,
  error: {
    message?: string;
  } | null,
) {
  if (!error) {
    return;
  }

  throw new Error(
    `${label}: ${
      error.message ||
      "unknown database error"
    }`,
  );
}

async function findCourse(
  identifier: string,
) {
  const supabase =
    createAdminClient();

  const fields = "id,subject_id,slug,code,title,description,academic_level,minimum_lessons,target_min_lessons,target_max_lessons,prerequisites_note,audience_note,benchmark_note,authoring_standard,lifecycle_status,sort_order,reviewed_at,review_notes,version_number,supersedes_course_id,created_at,updated_at";

  const normalized =
    identifier.trim();

  const byCode =
    await supabase
      .from(
        "academic_courses",
      )
      .select(fields)
      .eq(
        "code",
        normalized,
      )
      .maybeSingle();

  throwQueryError(
    "Could not inspect course by code",
    byCode.error,
  );

  if (byCode.data) {
    return byCode.data;
  }

  const bySlug =
    await supabase
      .from(
        "academic_courses",
      )
      .select(fields)
      .eq(
        "slug",
        normalized,
      )
      .maybeSingle();

  throwQueryError(
    "Could not inspect course by slug",
    bySlug.error,
  );

  if (bySlug.data) {
    return bySlug.data;
  }

  if (
    UUID_PATTERN.test(
      normalized,
    )
  ) {
    const byId =
      await supabase
        .from(
          "academic_courses",
        )
        .select(fields)
        .eq(
          "id",
          normalized,
        )
        .maybeSingle();

    throwQueryError(
      "Could not inspect course by id",
      byId.error,
    );

    if (byId.data) {
      return byId.data;
    }
  }

  return null;
}

function createListCoursesTool(
  agentSlug: string,
) {
  return tool({
    name:
      "list_mat_academic_courses",

    description:
      "Read MAT's live academic course catalog. Use this whenever the task depends on which courses currently exist, their lifecycle state, titles, codes, audience, academic level or review metadata. This tool is read-only.",

    parameters:
      z.object({
        lifecycleStatus:
          z
            .string()
            .max(40)
            .nullable(),

        limit:
          z
            .number()
            .int()
            .min(1)
            .max(100),
      }),

    async execute({
      lifecycleStatus,
      limit,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          COURSE_READ_TOOL_KEY,
        requiredAccess:
          "read",
      });

      const supabase =
        createAdminClient();

      let query =
        supabase
          .from(
            "academic_courses",
          )
          .select(
            "id,subject_id,code,slug,title,description,academic_level,audience_note,minimum_lessons,target_min_lessons,target_max_lessons,authoring_standard,lifecycle_status,reviewed_at,review_notes,version_number,updated_at",
            {
              count:
                "exact",
            },
          )
          .order(
            "code",
            {
              ascending:
                true,
            },
          )
          .limit(limit);

      if (
        lifecycleStatus
      ) {
        query =
          query.eq(
            "lifecycle_status",
            lifecycleStatus,
          );
      }

      const {
        data,
        error,
        count,
      } =
        await query;

      throwQueryError(
        "Could not list MAT courses",
        error,
      );

      const courses =
        data || [];

      const subjectIds =
        Array.from(
          new Set(
            courses
              .map(
                (
                  course,
                ) =>
                  course.subject_id,
              )
              .filter(
                Boolean,
              ),
          ),
        ) as string[];

      let subjects:
        Array<{
          id: string;
          name: string;
          slug: string;
        }> = [];

      if (
        subjectIds.length
      ) {
        const response =
          await supabase
            .from(
              "academic_subjects",
            )
            .select(
              "id,name,slug",
            )
            .in(
              "id",
              subjectIds,
            );

        throwQueryError(
          "Could not load course subjects",
          response.error,
        );

        subjects =
          (response.data ||
            []) as typeof subjects;
      }

      const subjectMap =
        new Map(
          subjects.map(
            (subject) => [
              subject.id,
              subject,
            ],
          ),
        );

      return {
        source:
          "MAT production academic catalog",

        readOnly: true,

        matchedCourses:
          count || 0,

        returnedCourses:
          courses.length,

        lifecycleFilter:
          lifecycleStatus,

        courses:
          courses.map(
            (course) => ({
              ...course,

              subject:
                subjectMap.get(
                  course.subject_id,
                ) || null,

              description:
                cleanText(
                  course.description,
                  1200,
                ),

              audience_note:
                cleanText(
                  course.audience_note,
                  1200,
                ),

              review_notes:
                cleanText(
                  course.review_notes,
                  1000,
                ),
            }),
          ),
      };
    },
  });
}

function createInspectCourseTool(
  agentSlug: string,
) {
  return tool({
    name:
      "inspect_mat_academic_course",

    description:
      "Inspect one live MAT academic course by course code, slug or UUID. Returns course metadata, subject, modules, learning outcomes, lesson map, course assessments, release checks and academic content counts. Use this for evidence-based curriculum or QA review. Read-only.",

    parameters:
      z.object({
        identifier:
          z
            .string()
            .min(1)
            .max(160),
      }),

    async execute({
      identifier,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          COURSE_READ_TOOL_KEY,
        requiredAccess:
          "read",
      });

      const course =
        await findCourse(
          identifier,
        );

      if (!course) {
        return {
          source:
            "MAT production academic catalog",

          readOnly: true,

          found: false,

          identifier,
        };
      }

      const supabase =
        createAdminClient();

      const [
        subjectResponse,
        modulesResponse,
        outcomesResponse,
        assessmentsResponse,
        checksResponse,
        courseTiResponse,
      ] =
        await Promise.all([
          supabase
            .from(
              "academic_subjects",
            )
            .select(
              "id,slug,name,description,lifecycle_status",
            )
            .eq(
              "id",
              course.subject_id,
            )
            .maybeSingle(),

          supabase
            .from(
              "academic_course_modules",
            )
            .select(
              "id,course_id,module_key,title,description,learning_purpose,prerequisites_note,lifecycle_status,sort_order,reviewed_at,review_notes",
            )
            .eq(
              "course_id",
              course.id,
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            ),

          supabase
            .from(
              "academic_course_learning_outcomes",
            )
            .select(
              "id,outcome,outcome_type,sort_order",
            )
            .eq(
              "course_id",
              course.id,
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            ),

          supabase
            .from(
              "academic_course_assessments",
            )
            .select(
              "id,course_id,module_id,slug,title,assessment_type,description,marks,estimated_minutes,lifecycle_status,sort_order,reviewed_at,review_notes",
            )
            .eq(
              "course_id",
              course.id,
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            ),

          supabase
            .from(
              "academic_course_release_checks",
            )
            .select(
              "id,check_key,check_label,status,note,reviewed_at",
            )
            .eq(
              "course_id",
              course.id,
            )
            .order(
              "check_key",
              {
                ascending:
                  true,
              },
            ),

          supabase
            .from(
              "academic_teaching_intelligence",
            )
            .select(
              "id,intelligence_type,title,body,intended_for,learner_level,trigger_note,response_note,rigor_level,lifecycle_status,sort_order,reviewed_at",
            )
            .eq(
              "course_id",
              course.id,
            )
            .is(
              "module_id",
              null,
            )
            .is(
              "lesson_id",
              null,
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            )
            .limit(50),
        ]);

      throwQueryError(
        "Could not load course subject",
        subjectResponse.error,
      );

      throwQueryError(
        "Could not load course modules",
        modulesResponse.error,
      );

      throwQueryError(
        "Could not load course learning outcomes",
        outcomesResponse.error,
      );

      throwQueryError(
        "Could not load course assessments",
        assessmentsResponse.error,
      );

      throwQueryError(
        "Could not load course release checks",
        checksResponse.error,
      );

      throwQueryError(
        "Could not load course teaching intelligence",
        courseTiResponse.error,
      );

      const modules =
        modulesResponse.data ||
        [];

      const moduleIds =
        modules.map(
          (module) =>
            module.id,
        );

      let lessons:
        Array<Record<
          string,
          unknown
        >> = [];

      if (
        moduleIds.length
      ) {
        const response =
          await supabase
            .from(
              "academic_lessons",
            )
            .select(
              "id,module_id,slug,lesson_number,title,summary,lesson_role,rigor_level,estimated_minutes,prerequisites_note,tutor_focus,student_focus,ai_teaching_note,lifecycle_status,sort_order,reviewed_at,review_notes",
            )
            .in(
              "module_id",
              moduleIds,
            )
            .order(
              "lesson_number",
              {
                ascending:
                  true,
              },
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            );

        throwQueryError(
          "Could not load course lessons",
          response.error,
        );

        lessons =
          (response.data ||
            []) as Array<
            Record<
              string,
              unknown
            >
          >;
      }

      const lessonIds =
        lessons
          .map(
            (lesson) =>
              lesson.id,
          )
          .filter(
            (
              value,
            ): value is string =>
              typeof value ===
              "string",
          );

      let sectionCount = 0;
      let teachingIntelligenceCount =
        courseTiResponse.data
          ?.length || 0;

      if (
        lessonIds.length
      ) {
        const [
          sectionsResponse,
          lessonTiResponse,
        ] =
          await Promise.all([
            supabase
              .from(
                "academic_lesson_sections",
              )
              .select(
                "id",
                {
                  count:
                    "exact",
                  head:
                    true,
                },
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
                "id",
                {
                  count:
                    "exact",
                  head:
                    true,
                },
              )
              .in(
                "lesson_id",
                lessonIds,
              ),
          ]);

        throwQueryError(
          "Could not count lesson sections",
          sectionsResponse.error,
        );

        throwQueryError(
          "Could not count teaching intelligence",
          lessonTiResponse.error,
        );

        sectionCount =
          sectionsResponse.count ||
          0;

        teachingIntelligenceCount +=
          lessonTiResponse.count ||
          0;
      }

      return {
        source:
          "MAT production academic catalog",

        readOnly: true,

        found: true,

        course: {
          ...course,

          description:
            cleanText(
              course.description,
              2500,
            ),

          prerequisites_note:
            cleanText(
              course.prerequisites_note,
              1600,
            ),

          audience_note:
            cleanText(
              course.audience_note,
              1800,
            ),

          benchmark_note:
            cleanText(
              course.benchmark_note,
              1800,
            ),

          review_notes:
            cleanText(
              course.review_notes,
              1500,
            ),
        },

        subject:
          subjectResponse.data,

        modules:
          modules.map(
            (module) => ({
              ...module,

              description:
                cleanText(
                  module.description,
                  1400,
                ),

              learning_purpose:
                cleanText(
                  module.learning_purpose,
                  1400,
                ),
            }),
          ),

        learningOutcomes:
          outcomesResponse.data ||
          [],

        lessons:
          lessons.map(
            (lesson) => ({
              ...lesson,

              summary:
                typeof lesson.summary ===
                "string"
                  ? cleanText(
                      lesson.summary,
                      1200,
                    )
                  : lesson.summary,

              ai_teaching_note:
                typeof lesson.ai_teaching_note ===
                "string"
                  ? cleanText(
                      lesson.ai_teaching_note,
                      1000,
                    )
                  : lesson.ai_teaching_note,
            }),
          ),

        assessments:
          (
            assessmentsResponse.data ||
            []
          ).map(
            (
              assessment,
            ) => ({
              ...assessment,

              description:
                cleanText(
                  assessment.description,
                  1600,
                ),

              review_notes:
                cleanText(
                  assessment.review_notes,
                  1200,
                ),
            }),
          ),

        releaseChecks:
          checksResponse.data ||
          [],

        courseTeachingIntelligence:
          (
            courseTiResponse.data ||
            []
          ).map(
            (item) => ({
              ...item,

              body:
                cleanText(
                  item.body,
                  2500,
                ),

              trigger_note:
                cleanText(
                  item.trigger_note,
                  1200,
                ),

              response_note:
                cleanText(
                  item.response_note,
                  1200,
                ),
            }),
          ),

        counts: {
          modules:
            modules.length,

          lessons:
            lessons.length,

          lessonSections:
            sectionCount,

          teachingIntelligence:
            teachingIntelligenceCount,

          learningOutcomes:
            outcomesResponse.data
              ?.length || 0,

          courseAssessments:
            assessmentsResponse.data
              ?.length || 0,

          releaseChecks:
            checksResponse.data
              ?.length || 0,
        },
      };
    },
  });
}

function createInspectLessonTool(
  agentSlug: string,
) {
  return tool({
    name:
      "inspect_mat_academic_lesson",

    description:
      "Inspect one MAT academic lesson by UUID, including its full ordered teaching sections and lesson teaching-intelligence records. Use only when deeper lesson-level evidence is needed after identifying a lesson from a course inspection. Read-only.",

    parameters:
      z.object({
        lessonId:
          z
            .string()
            .uuid(),
      }),

    async execute({
      lessonId,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          COURSE_READ_TOOL_KEY,
        requiredAccess:
          "read",
      });

      const supabase =
        createAdminClient();

      const lessonResponse =
        await supabase
          .from(
            "academic_lessons",
          )
          .select(
            "id,module_id,slug,lesson_number,title,summary,lesson_role,rigor_level,estimated_minutes,prerequisites_note,tutor_focus,student_focus,ai_teaching_note,lifecycle_status,sort_order,reviewed_at,review_notes",
          )
          .eq(
            "id",
            lessonId,
          )
          .maybeSingle();

      throwQueryError(
        "Could not load MAT lesson",
        lessonResponse.error,
      );

      const lesson =
        lessonResponse.data;

      if (!lesson) {
        return {
          source:
            "MAT production academic catalog",

          readOnly: true,

          found: false,

          lessonId,
        };
      }

      const moduleResponse =
        await supabase
          .from(
            "academic_course_modules",
          )
          .select(
            "id,course_id,module_key,title,lifecycle_status,sort_order",
          )
          .eq(
            "id",
            lesson.module_id,
          )
          .maybeSingle();

      throwQueryError(
        "Could not load MAT lesson module",
        moduleResponse.error,
      );

      const module =
        moduleResponse.data;

      let course = null;

      if (module) {
        const courseResponse =
          await supabase
            .from(
              "academic_courses",
            )
            .select(
              "id,code,slug,title,lifecycle_status",
            )
            .eq(
              "id",
              module.course_id,
            )
            .maybeSingle();

        throwQueryError(
          "Could not load MAT lesson course",
          courseResponse.error,
        );

        course =
          courseResponse.data;
      }

      const [
        sectionCountResponse,
        sectionsResponse,
        tiCountResponse,
        tiResponse,
      ] =
        await Promise.all([
          supabase
            .from(
              "academic_lesson_sections",
            )
            .select(
              "id",
              {
                count:
                  "exact",
                head: true,
              },
            )
            .eq(
              "lesson_id",
              lessonId,
            ),

          supabase
            .from(
              "academic_lesson_sections",
            )
            .select(
              "id,section_key,section_type,title,body,sort_order,lifecycle_status",
            )
            .eq(
              "lesson_id",
              lessonId,
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            )
            .limit(50),

          supabase
            .from(
              "academic_teaching_intelligence",
            )
            .select(
              "id",
              {
                count:
                  "exact",
                head: true,
              },
            )
            .eq(
              "lesson_id",
              lessonId,
            ),

          supabase
            .from(
              "academic_teaching_intelligence",
            )
            .select(
              "id,intelligence_type,title,body,intended_for,learner_level,trigger_note,response_note,rigor_level,lifecycle_status,sort_order,reviewed_at",
            )
            .eq(
              "lesson_id",
              lessonId,
            )
            .order(
              "sort_order",
              {
                ascending:
                  true,
              },
            )
            .limit(40),
        ]);

      throwQueryError(
        "Could not count MAT lesson sections",
        sectionCountResponse.error,
      );

      throwQueryError(
        "Could not load MAT lesson sections",
        sectionsResponse.error,
      );

      throwQueryError(
        "Could not count MAT lesson teaching intelligence",
        tiCountResponse.error,
      );

      throwQueryError(
        "Could not load MAT lesson teaching intelligence",
        tiResponse.error,
      );

      return {
        source:
          "MAT production academic catalog",

        readOnly: true,

        found: true,

        course,

        module,

        lesson: {
          ...lesson,

          summary:
            cleanText(
              lesson.summary,
              2200,
            ),

          prerequisites_note:
            cleanText(
              lesson.prerequisites_note,
              1500,
            ),

          tutor_focus:
            cleanText(
              lesson.tutor_focus,
              1600,
            ),

          student_focus:
            cleanText(
              lesson.student_focus,
              1600,
            ),

          ai_teaching_note:
            cleanText(
              lesson.ai_teaching_note,
              1800,
            ),

          review_notes:
            cleanText(
              lesson.review_notes,
              1200,
            ),
        },

        sections:
          (
            sectionsResponse.data ||
            []
          ).map(
            (section) => ({
              ...section,

              body:
                cleanText(
                  section.body,
                  4500,
                ),
            }),
          ),

        teachingIntelligence:
          (
            tiResponse.data ||
            []
          ).map(
            (item) => ({
              ...item,

              body:
                cleanText(
                  item.body,
                  3500,
                ),

              trigger_note:
                cleanText(
                  item.trigger_note,
                  1600,
                ),

              response_note:
                cleanText(
                  item.response_note,
                  1600,
                ),
            }),
          ),

        counts: {
          sections:
            sectionCountResponse.count ||
            0,

          teachingIntelligence:
            tiCountResponse.count ||
            0,

          returnedSections:
            sectionsResponse.data
              ?.length || 0,

          returnedTeachingIntelligence:
            tiResponse.data
              ?.length || 0,
        },
      };
    },
  });
}

export function createAcademicCourseReadTools(
  agentSlug: string,
) {
  return [
    createListCoursesTool(
      agentSlug,
    ),

    createInspectCourseTool(
      agentSlug,
    ),

    createInspectLessonTool(
      agentSlug,
    ),
  ];
}
