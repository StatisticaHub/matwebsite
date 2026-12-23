import { assertMatAiExecutionEnabled } from "./disabled";

import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  runManagedMatTask,
} from "@/lib/ai-operations/control-plane";

import {
  syncDailyWorkCandidates,
} from "@/lib/ai-operations/work-discovery";

import {
  planAndAssignMatBacklog,
} from "@/lib/ai-operations/work-planning";

import {
  evaluateAssignedMatBacklogReadiness,
} from "@/lib/ai-operations/execution-readiness";

import {
  buildMatPreparationQueueFromReadiness,
} from "@/lib/ai-operations/preparation-queue";

import {
  persistMatPreparationQueuePreview,
} from "@/lib/ai-operations/preparation-queue-persistence";

const SCHEDULE_NAME =
  "Daily MAT Operations Cycle";

const TASK_TYPE =
  "scheduled_daily_operations";

const TIMEZONE =
  "Europe/London";

const CRON_EXPRESSION =
  "30 7 * * *";

const DAILY_DESCRIPTION = `
Run the scheduled daily MAT operational review.

This run was initiated automatically by the MAT operations
scheduler. No administrator manually requested this review.

Use live MAT tools and coordinate the appropriate specialists.

PRIORITY ORDER

1. MAT Security & Reliability
   - inspect current system health;
   - prioritise failed checks and attention items;
   - distinguish current runtime configuration from database-backed state.

2. MAT Class Operations
   - inspect all past sessions still marked planned;
   - identify sessions needing manual close-out review;
   - inspect upcoming sessions;
   - inspect meeting readiness;
   - inspect unresolved session/cancellation/reschedule requests.

3. MAT Student Success
   - inspect active students and engagements;
   - identify engagement, attendance, progress or support concerns;
   - distinguish missing evidence from confirmed negative outcomes;
   - when live evidence demonstrates a genuine follow-up need,
     delegate to MAT Student Success to create a governed internal
     proposal using prepare_mat_student_followup;
   - prepare only proportionate, evidence-backed interventions;
   - do not prepare an intervention solely because evidence is absent,
     sparse or ambiguous;
   - skip records that are clearly test, demo or sample students;
   - prepare no more than 3 Student Success follow-up proposals
     during one daily cycle.

4. MAT Finance & Business Intelligence
   - inspect current finance/business intelligence;
   - preserve lead-cohort semantics;
   - identify payment-state or reconciliation concerns;
   - distinguish expected values from actual cash.

5. MAT academic operations
   - only consult Course Architect / Academic QA / Assessment
     if there is a material academic issue requiring attention.

OUTPUT

Produce a concise daily operating report containing:

- overall operational status;
- critical failures;
- urgent work for today;
- student-success issues;
- class/session issues;
- finance issues;
- system-health issues;
- items requiring human review;
- internal Student Success proposals actually prepared,
  including returned task IDs where available;
- an explicit statement when no Student Success prepare
  action was warranted;
- recommended next actions ranked by urgency.

PERSISTENT WORK DISCOVERY

At the very end of the report, always emit exactly one
machine-readable work-candidate block using these literal markers:

MAT_WORK_CANDIDATES_JSON_START
[
  {
    "dedupe_key": "stable-lowercase-key",
    "title": "Short durable work-item title",
    "description": "What is unresolved and why it matters.",
    "domain": "operations",
    "priority": "normal",
    "priority_score": 50,
    "risk_level": "low",
    "evidence": [
      "Observed fact from a MAT production read tool."
    ],
    "recommended_next_step": "Specific next review or action.",
    "requires_human_review": true
  }
]
MAT_WORK_CANDIDATES_JSON_END

Rules for this block:

- include only unresolved, evidence-backed work that should survive
  beyond this single daily report;
- do not turn ordinary healthy observations into work items;
- do not create speculative problems;
- use a stable dedupe_key for the same underlying issue across days;
- dedupe_key must use only lowercase letters, numbers, colon,
  full-stop, underscore, slash or hyphen;
- use at most 8 candidates;
- priority_score must be 0-100;
- domain must be one of:
  operations, student_success, teaching, academics, growth,
  finance, engineering, platform, reliability, communications,
  cross_functional;
- priority must be low, normal, high or urgent;
- risk_level must be low, medium, high or critical;
- if there is no durable unresolved work, emit an empty array
  between the markers;
- this block describes internal backlog candidates only;
- it does not authorise execution of any action.

IMPORTANT SAFETY BOUNDARY

This scheduled cycle operates in autonomous PREPARE MODE.

It MAY:
- use explicitly granted read-only MAT production tools;
- use student.followup.prepare through MAT Student Success;
- persist evidence-backed Student Success proposals inside
  the MAT AI control plane.

A prepared proposal is an INTERNAL AI CONTROL-PLANE RECORD.
It is NOT student contact and is NOT an executed external action.

This scheduled cycle MUST NOT use any other prepare or execute
capability.

Do not:
- send communications;
- message students;
- modify, schedule, reschedule or cancel sessions;
- change homework or progress records;
- change finance records;
- publish academic content;
- alter security configuration;
- deploy code;
- run migrations;
- perform automatic remediation;
- claim that a prepared proposal was externally executed.

Never claim an action occurred unless a tool proves it occurred.
`.trim();

type ScheduleRow = {
  id: string;
  active: boolean;
  last_run_at: string | null;
};

function londonDateKey(
  date = new Date(),
) {
  const parts =
    new Intl.DateTimeFormat(
      "en-GB",
      {
        timeZone:
          TIMEZONE,
        year:
          "numeric",
        month:
          "2-digit",
        day:
          "2-digit",
      },
    ).formatToParts(date);

  const map =
    Object.fromEntries(
      parts.map(
        (part) => [
          part.type,
          part.value,
        ],
      ),
    );

  return `${map.year}-${map.month}-${map.day}`;
}

async function loadChiefAgentId() {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_agents",
    )
    .select("id")
    .eq(
      "slug",
      "chief-operations",
    )
    .eq(
      "status",
      "active",
    )
    .single();

  if (error) {
    throw new Error(
      `Could not load MAT Chief Operations: ${error.message}`,
    );
  }

  return data.id as string;
}

async function ensureSchedule():
  Promise<ScheduleRow> {
  const supabase =
    createAdminClient();

  const chiefId =
    await loadChiefAgentId();

  const {
    data: existingRows,
    error: existingError,
  } = await supabase
    .from(
      "mat_ai_schedules",
    )
    .select(
      "id,active,last_run_at",
    )
    .eq(
      "agent_id",
      chiefId,
    )
    .eq(
      "name",
      SCHEDULE_NAME,
    )
    .order(
      "created_at",
      {
        ascending: true,
      },
    )
    .limit(1);

  if (existingError) {
    throw new Error(
      `Could not inspect MAT AI schedule: ${existingError.message}`,
    );
  }

  const existing =
    existingRows?.[0] as
      | ScheduleRow
      | undefined;

  const taskTemplate = {
    task_type:
      TASK_TYPE,

    title:
      SCHEDULE_NAME,

    description:
      DAILY_DESCRIPTION,

    schedule_authority:
      "vercel_schedules",

    schedule_timezone:
      TIMEZONE,
  };

  if (existing) {
    const {
      error: updateError,
    } = await supabase
      .from(
        "mat_ai_schedules",
      )
      .update({
        description:
          "Autonomous daily Chief Operations review with governed internal Student Success preparation.",

        cron_expression:
          CRON_EXPRESSION,

        timezone:
          TIMEZONE,

        task_template:
          taskTemplate,

        risk_level:
          "low",

        approval_policy:
          "automatic",

        updated_at:
          new Date()
            .toISOString(),
      })
      .eq(
        "id",
        existing.id,
      );

    if (updateError) {
      throw new Error(
        `Could not update MAT AI schedule metadata: ${updateError.message}`,
      );
    }

    return existing;
  }

  const {
    data: created,
    error: createError,
  } = await supabase
    .from(
      "mat_ai_schedules",
    )
    .insert({
      agent_id:
        chiefId,

      name:
        SCHEDULE_NAME,

      description:
        "Autonomous daily Chief Operations review with governed internal Student Success preparation.",

      cron_expression:
        CRON_EXPRESSION,

      timezone:
        TIMEZONE,

      task_template:
        taskTemplate,

      risk_level:
        "low",

      approval_policy:
        "automatic",

      active:
        true,
    })
    .select(
      "id,active,last_run_at",
    )
    .single();

  if (createError) {
    throw new Error(
      `Could not create MAT AI schedule: ${createError.message}`,
    );
  }

  return created as ScheduleRow;
}

async function existingDailyTask(
  title: string,
) {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_tasks",
    )
    .select(
      "id,status,created_at",
    )
    .eq(
      "task_type",
      TASK_TYPE,
    )
    .eq(
      "title",
      title,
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
        ascending: false,
      },
    )
    .limit(1);

  if (error) {
    throw new Error(
      `Could not check existing MAT daily task: ${error.message}`,
    );
  }

  return data?.[0] || null;
}

export async function runDailyMatOperationsCycle() {
  assertMatAiExecutionEnabled();

  const schedule =
    await ensureSchedule();

  if (!schedule.active) {
    return {
      ok:
        true,

      status:
        "disabled",

      scheduleId:
        schedule.id,
    };
  }

  const dateKey =
    londonDateKey();

  const title =
    `Daily MAT Operations — ${dateKey}`;

  const existing =
    await existingDailyTask(
      title,
    );

  if (existing) {
    const discovery =
      await syncDailyWorkCandidates({
        taskId:
          existing.id,

        dateKey,

        scheduleId:
          schedule.id,
      });

    const planning =
      await planAndAssignMatBacklog();

    const readiness =
      await evaluateAssignedMatBacklogReadiness();

    const preparationQueue =
      buildMatPreparationQueueFromReadiness(
        readiness,
      );

    const preparationPersistence =
      await persistMatPreparationQueuePreview({
        ...preparationQueue,

        items:
          preparationQueue.items.filter(
            (item) =>
              item.queueState ===
              "awaiting_human_review",
          ),
      });

    return {
      ok:
        true,

      status:
        "already_processed",

      taskId:
        existing.id,

      taskStatus:
        existing.status,

      scheduleId:
        schedule.id,

      dateKey,

      discovery,

      planning,

      readiness,

      preparationQueue,

      preparationPersistence,
    };
  }

  const result =
    await runManagedMatTask({
      title,

      description:
        DAILY_DESCRIPTION,

      taskType:
        TASK_TYPE,

      requestedByEmail:
        null,

      source:
        "schedule",

      mode:
        "prepare",

      context: {
        schedule_id:
          schedule.id,

        schedule_name:
          SCHEDULE_NAME,

        schedule_date_key:
          dateKey,

        schedule_timezone:
          TIMEZONE,
      },
    });

  const discovery =
    await syncDailyWorkCandidates({
      taskId:
        result.taskId,

      dateKey,

      scheduleId:
        schedule.id,
    });

  const planning =
    await planAndAssignMatBacklog();

  const readiness =
    await evaluateAssignedMatBacklogReadiness();

  const preparationQueue =
    buildMatPreparationQueueFromReadiness(
      readiness,
    );

  const preparationPersistence =
    await persistMatPreparationQueuePreview({
      ...preparationQueue,

      items:
        preparationQueue.items.filter(
          (item) =>
            item.queueState ===
            "awaiting_human_review",
        ),
    });

  const completedAt =
    new Date()
      .toISOString();

  const supabase =
    createAdminClient();

  const {
    error:
      scheduleUpdateError,
  } = await supabase
    .from(
      "mat_ai_schedules",
    )
    .update({
      last_run_at:
        completedAt,

      updated_at:
        completedAt,
    })
    .eq(
      "id",
      schedule.id,
    );

  if (scheduleUpdateError) {
    throw new Error(
      `Daily MAT task completed but schedule state could not be updated: ${scheduleUpdateError.message}`,
    );
  }

  return {
    ok:
      true,

    status:
      "completed",

    taskId:
      result.taskId,

    scheduleId:
      schedule.id,

    dateKey,

    discovery,

    planning,

    readiness,

    preparationQueue,

    preparationPersistence,
  };
}
