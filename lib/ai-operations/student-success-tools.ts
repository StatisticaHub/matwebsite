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
  recordPreparedMatAction,
} from "@/lib/ai-operations/control-plane";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

const STUDENT_FOLLOWUP_PREPARE_TOOL_KEY =
  "student.followup.prepare";

const TRIGGER_TYPES = [
  "support_request",
  "attendance",
  "homework",
  "progress",
  "scheduling_gap",
  "retention_risk",
  "portal_access",
  "other",
] as const;

function londonDateKey() {
  const parts =
    new Intl.DateTimeFormat(
      "en-CA",
      {
        timeZone:
          "Europe/London",

        year:
          "numeric",

        month:
          "2-digit",

        day:
          "2-digit",
      },
    ).formatToParts(
      new Date(),
    );

  const values =
    Object.fromEntries(
      parts.map(
        (part) => [
          part.type,
          part.value,
        ],
      ),
    );

  return `${values.year}-${values.month}-${values.day}`;
}

function cleanText(
  value: string,
  max: number,
) {
  const text =
    value.trim();

  return text.length <= max
    ? text
    : `${text.slice(
        0,
        max,
      )}\n[truncated]`;
}

function createPrepareStudentFollowupTool(
  agentSlug: string,
) {
  return tool({
    name:
      "prepare_mat_student_followup",

    description:
      "Prepare and persist an internal MAT Student Success follow-up proposal for a real student. This is a PREPARE action only. It may write an internal AI control-plane proposal, but it MUST NOT send email, message the student, change sessions, change finance, change academic records or claim that any external action occurred.",

    parameters:
      z.object({
        studentId:
          z
            .string()
            .uuid(),

        engagementId:
          z
            .string()
            .uuid()
            .nullable(),

        triggerType:
          z.enum(
            TRIGGER_TYPES,
          ),

        urgency:
          z.enum([
            "low",
            "normal",
            "high",
          ]),

        evidence:
          z
            .array(
              z
                .string()
                .min(1)
                .max(700),
            )
            .min(1)
            .max(8),

        objective:
          z
            .string()
            .min(1)
            .max(1200),

        recommendedAction:
          z
            .string()
            .min(1)
            .max(1500),

        suggestedTiming:
          z
            .string()
            .max(300)
            .nullable(),

        communicationBrief:
          z
            .string()
            .max(1500)
            .nullable(),
      }),

    async execute({
      studentId,
      engagementId,
      triggerType,
      urgency,
      evidence,
      objective,
      recommendedAction,
      suggestedTiming,
      communicationBrief,
    }) {
      await assertMatAiToolPermission({
        agentSlug,

        toolKey:
          STUDENT_FOLLOWUP_PREPARE_TOOL_KEY,

        requiredAccess:
          "prepare",
      });

      const supabase =
        createAdminClient();

      const {
        data: student,
        error: studentError,
      } = await supabase
        .from(
          "students",
        )
        .select(
          "id,name",
        )
        .eq(
          "id",
          studentId,
        )
        .maybeSingle();

      if (
        studentError ||
        !student
      ) {
        throw new Error(
          `Could not prepare student follow-up: ${
            studentError?.message ||
            "student not found"
          }`,
        );
      }

      let engagement:
        | {
            id: string;
            student_id: string;
            subject: string | null;
            title: string | null;
            status: string | null;
          }
        | null = null;

      if (
        engagementId
      ) {
        const response =
          await supabase
            .from(
              "tutoring_engagements",
            )
            .select(
              "id,student_id,subject,title,status",
            )
            .eq(
              "id",
              engagementId,
            )
            .maybeSingle();

        if (
          response.error ||
          !response.data
        ) {
          throw new Error(
            `Could not prepare student follow-up: ${
              response.error
                ?.message ||
              "engagement not found"
            }`,
          );
        }

        if (
          response.data
            .student_id !==
          studentId
        ) {
          throw new Error(
            "Could not prepare student follow-up: engagement does not belong to the selected student.",
          );
        }

        engagement =
          response.data;
      }

      const dateKey =
        londonDateKey();

      const dedupeKey =
        [
          "student-followup",
          dateKey,
          studentId,
          triggerType,
        ].join(":");

      const {
        data: existing,
        error:
          existingError,
      } = await supabase
        .from(
          "mat_ai_tasks",
        )
        .select(
          "id,status,result,created_at",
        )
        .eq(
          "task_type",
          "student_followup_prepare",
        )
        .contains(
          "context",
          {
            dedupe_key:
              dedupeKey,
          },
        )
        .in(
          "status",
          [
            "in_progress",
            "completed",
          ],
        )
        .order(
          "created_at",
          {
            ascending:
              false,
          },
        )
        .limit(1)
        .maybeSingle();

      if (
        existingError
      ) {
        throw new Error(
          `Could not check existing follow-up proposal: ${existingError.message}`,
        );
      }

      if (
        existing
      ) {
        return {
          prepared:
            true,

          duplicate:
            true,

          taskId:
            existing.id,

          status:
            existing.status,

          student: {
            id:
              student.id,

            name:
              student.name,
          },

          triggerType,

          dedupeKey,

          externalActionExecuted:
            false,

          communicationSent:
            false,

          note:
            "An equivalent Student Success follow-up proposal already exists for this student, trigger and London date.",
        };
      }

      const safeEvidence =
        evidence.map(
          (item) =>
            cleanText(
              item,
              700,
            ),
        );

      const safeObjective =
        cleanText(
          objective,
          1200,
        );

      const safeAction =
        cleanText(
          recommendedAction,
          1500,
        );

      const safeTiming =
        suggestedTiming
          ? cleanText(
              suggestedTiming,
              300,
            )
          : null;

      const safeCommunicationBrief =
        communicationBrief
          ? cleanText(
              communicationBrief,
              1500,
            )
          : null;

      const prepared =
        await recordPreparedMatAction({
          agentSlug,

          taskType:
            "student_followup_prepare",

          title:
            `Prepared student follow-up — ${student.name}`,

          description:
            safeAction,

          priority:
            urgency ===
            "high"
              ? "high"
              : urgency ===
                  "low"
                ? "low"
                : "normal",

          riskLevel:
            urgency ===
            "high"
              ? "medium"
              : "low",

          context: {
            action_type:
              "student_followup",

            student_id:
              student.id,

            engagement_id:
              engagement?.id ||
              null,

            trigger_type:
              triggerType,

            urgency,

            london_date_key:
              dateKey,

            dedupe_key:
              dedupeKey,

            external_action_allowed:
              false,

            communication_allowed:
              false,
          },

          result: {
            proposal: {
              student: {
                id:
                  student.id,

                name:
                  student.name,
              },

              engagement:
                engagement
                  ? {
                      id:
                        engagement.id,

                      subject:
                        engagement.subject,

                      title:
                        engagement.title,

                      status:
                        engagement.status,
                    }
                  : null,

              triggerType,

              urgency,

              evidence:
                safeEvidence,

              objective:
                safeObjective,

              recommendedAction:
                safeAction,

              suggestedTiming:
                safeTiming,

              communicationBrief:
                safeCommunicationBrief,
            },

            safety: {
              preparedOnly:
                true,

              communicationSent:
                false,

              sessionChanged:
                false,

              financeChanged:
                false,

              academicRecordChanged:
                false,

              externalActionExecuted:
                false,
            },
          },
        });

      const duplicateDuringInsert =
        "duplicate" in
          prepared &&
        prepared.duplicate ===
          true;

      return {
        prepared:
          true,

        duplicate:
          duplicateDuringInsert,

        taskId:
          prepared.taskId,

        runId:
          prepared.runId,

        assignmentId:
          prepared.assignmentId,

        student: {
          id:
            student.id,

          name:
            student.name,
        },

        triggerType,

        dedupeKey,

        externalActionExecuted:
          false,

        communicationSent:
          false,

        note:
          duplicateDuringInsert
            ? "A concurrent equivalent Student Success follow-up proposal already won the database dedupe race. The existing internal proposal was returned and no duplicate was created."
            : "Internal Student Success follow-up proposal prepared in the MAT AI control plane. Nothing was sent or changed outside the AI control plane.",
      };
    },
  });
}

export function createStudentSuccessPrepareTools(
  agentSlug: string,
) {
  return [
    createPrepareStudentFollowupTool(
      agentSlug,
    ),
  ];
}
