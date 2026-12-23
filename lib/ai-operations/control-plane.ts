import { assertMatAiExecutionEnabled } from "./disabled";

import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  runMatOperationsTask,
  type MatSpecialistConsultation,
} from "@/lib/ai-operations/orchestrator";

const TOOL_AGENT_MAP:
  Record<
    string,
    string
  > = {
  consult_engineering:
    "engineering",

  consult_database_platform:
    "database",

  consult_course_architect:
    "course-architect",

  consult_assessment:
    "assessment",

  consult_academic_qa:
    "academic-qa",

  consult_class_operations:
    "class-operations",

  consult_communications:
    "communications",

  consult_student_success:
    "student-success",

  consult_growth_seo:
    "growth-seo",

  consult_finance_bi:
    "finance-bi",

  consult_security_reliability:
    "security-reliability",
};

type ManagedTaskSource =
  | "manual"
  | "schedule"
  | "webhook"
  | "agent"
  | "system";

type ManagedTaskMode =
  | "advisory"
  | "prepare"
  | "execute";

type ManagedTaskInput = {
  title: string;
  description: string;
  taskType?: string;
  requestedByEmail?: string | null;
  source?: ManagedTaskSource;
  mode?: ManagedTaskMode;
  context?: Record<string, unknown>;
};

type AgentRow = {
  id: string;
  slug: string;
  name: string;
};

function isoNow() {
  return new Date()
    .toISOString();
}

function trimSummary(
  value: string | null,
  max = 10_000,
) {
  if (!value) {
    return null;
  }

  return value.length <= max
    ? value
    : `${value.slice(
        0,
        max,
      )}\n[truncated]`;
}

async function getAgentBySlug(
  slug: string,
): Promise<AgentRow> {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from("mat_ai_agents")
    .select(
      "id,slug,name",
    )
    .eq(
      "slug",
      slug,
    )
    .eq(
      "status",
      "active",
    )
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not load MAT agent ${slug}: ${error.message}`,
    );
  }

  if (!data) {
    throw new Error(
      `Active MAT agent not found: ${slug}`,
    );
  }

  return data as AgentRow;
}

async function recordEvent(args: {
  runId: string;
  taskId: string;
  agentId?: string | null;
  eventType: string;
  level?: string;
  message: string;
  data?: Record<
    string,
    unknown
  >;
}) {
  const supabase =
    createAdminClient();

  const {
    error,
  } = await supabase
    .from(
      "mat_ai_run_events",
    )
    .insert({
      run_id:
        args.runId,

      task_id:
        args.taskId,

      agent_id:
        args.agentId ||
        null,

      event_type:
        args.eventType,

      level:
        args.level ||
        "info",

      message:
        args.message,

      data:
        args.data ||
        {},
    });

  if (error) {
    throw new Error(
      `Could not record MAT AI event: ${error.message}`,
    );
  }
}

async function persistConsultation(
  args: {
    taskId: string;
    consultation:
      MatSpecialistConsultation;
  },
) {
  const slug =
    TOOL_AGENT_MAP[
      args.consultation.toolName
    ];

  if (!slug) {
    return null;
  }

  const supabase =
    createAdminClient();

  const agent =
    await getAgentBySlug(
      slug,
    );

  const now =
    isoNow();

  const {
    data: assignment,
    error: assignmentError,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .upsert(
      {
        task_id:
          args.taskId,

        agent_id:
          agent.id,

        assignment_role:
          "contributor",

        status:
          "completed",

        instructions:
          trimSummary(
            args.consultation.input,
          ),

        result: {
          output:
            trimSummary(
              args.consultation.output,
            ),

          tool_name:
            args.consultation.toolName,

          call_id:
            args.consultation.callId,
        },

        updated_at:
          now,
      },
      {
        onConflict:
          "task_id,agent_id,assignment_role",
      },
    )
    .select("id")
    .single();

  if (assignmentError) {
    throw new Error(
      `Could not record ${slug} assignment: ${assignmentError.message}`,
    );
  }

  const {
    data: specialistRun,
    error: runError,
  } = await supabase
    .from(
      "mat_ai_runs",
    )
    .insert({
      task_id:
        args.taskId,

      assignment_id:
        assignment.id,

      agent_id:
        agent.id,

      status:
        "completed",

      attempt:
        1,

      model:
        process.env
          .OPENAI_MAT_OPERATIONS_MODEL ||
        process.env
          .OPENAI_MAT_MODEL ||
        null,

      input_summary:
        trimSummary(
          args.consultation.input,
        ),

      output_summary:
        trimSummary(
          args.consultation.output,
        ),

      metadata: {
        orchestration_mode:
          "agent_as_tool",

        tool_name:
          args.consultation.toolName,

        tool_call_id:
          args.consultation.callId,
      },

      started_at:
        now,

      finished_at:
        now,
    })
    .select("id")
    .single();

  if (runError) {
    throw new Error(
      `Could not record ${slug} run: ${runError.message}`,
    );
  }

  await recordEvent({
    runId:
      specialistRun.id,

    taskId:
      args.taskId,

    agentId:
      agent.id,

    eventType:
      "specialist_consultation_completed",

    message:
      `${agent.name} completed a delegated consultation.`,

    data: {
      tool_name:
        args.consultation.toolName,

      tool_call_id:
        args.consultation.callId,
    },
  });

  return {
    slug,
    name:
      agent.name,
    runId:
      specialistRun.id,
  };
}

type PreparedMatActionInput = {
  agentSlug: string;
  taskType: string;
  title: string;
  description: string;

  priority?:
    | "low"
    | "normal"
    | "high"
    | "urgent";

  riskLevel?:
    | "low"
    | "medium"
    | "high"
    | "critical";

  parentTaskId?:
    | string
    | null;

  context?:
    Record<
      string,
      unknown
    >;

  result:
    Record<
      string,
      unknown
    >;
};

export async function recordPreparedMatAction(
  input: PreparedMatActionInput,
) {
  const title =
    input.title.trim();

  const description =
    input.description.trim();

  if (!title) {
    throw new Error(
      "Prepared MAT action title is required.",
    );
  }

  if (!description) {
    throw new Error(
      "Prepared MAT action description is required.",
    );
  }

  const supabase =
    createAdminClient();

  const agent =
    await getAgentBySlug(
      input.agentSlug,
    );

  const now =
    isoNow();

  const {
    data: task,
    error: taskError,
  } = await supabase
    .from(
      "mat_ai_tasks",
    )
    .insert({
      parent_task_id:
        input.parentTaskId ||
        null,

      source:
        "agent",

      task_type:
        input.taskType,

      title,

      description,

      status:
        "completed",

      priority:
        input.priority ||
        "normal",

      risk_level:
        input.riskLevel ||
        "low",

      approval_required:
        false,

      requested_by_email:
        null,

      context: {
        ...(input.context ||
          {}),

        mode:
          "prepare",

        source:
          "agent",

        prepared_by_agent:
          input.agentSlug,

        external_action_executed:
          false,
      },

      result:
        input.result,

      started_at:
        now,

      completed_at:
        now,
    })
    .select(
      "id",
    )
    .single();

  if (
    taskError ||
    !task
  ) {
    const dedupeKey =
      typeof input.context
        ?.dedupe_key ===
      "string"
        ? input.context
            .dedupe_key
            .trim()
        : "";

    /*
     * PostgreSQL unique_violation.
     *
     * The database unique index is the final concurrency
     * guard. If another worker won the race, recover the
     * existing active prepared action rather than creating
     * or reporting a second proposal.
     */
    if (
      taskError?.code ===
        "23505" &&
      dedupeKey
    ) {
      const {
        data: existing,
        error:
          existingError,
      } = await supabase
        .from(
          "mat_ai_tasks",
        )
        .select(
          "id,status,created_at",
        )
        .eq(
          "task_type",
          input.taskType,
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

      if (existingError) {
        throw new Error(
          `Prepared MAT action dedupe conflict occurred, but the existing action could not be loaded: ${existingError.message}`,
        );
      }

      if (existing) {
        return {
          taskId:
            existing.id,

          assignmentId:
            null,

          runId:
            null,

          agentId:
            agent.id,

          agentSlug:
            agent.slug,

          duplicate:
            true,

          status:
            existing.status,
        };
      }
    }

    throw new Error(
      `Could not create prepared MAT action: ${
        taskError?.message ||
        "unknown task error"
      }`,
    );
  }

  const {
    data: assignment,
    error:
      assignmentError,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .insert({
      task_id:
        task.id,

      agent_id:
        agent.id,

      assignment_role:
        "primary",

      status:
        "completed",

      instructions:
        trimSummary(
          description,
        ),

      result:
        input.result,
    })
    .select(
      "id",
    )
    .single();

  if (
    assignmentError ||
    !assignment
  ) {
    await supabase
      .from(
        "mat_ai_tasks",
      )
      .update({
        status:
          "failed",

        error:
          assignmentError
            ?.message ||
          "Could not create prepared-action assignment.",
      })
      .eq(
        "id",
        task.id,
      );

    throw new Error(
      `Could not assign prepared MAT action: ${
        assignmentError
          ?.message ||
        "unknown assignment error"
      }`,
    );
  }

  const outputSummary =
    trimSummary(
      JSON.stringify(
        input.result,
      ),
    );

  const {
    data: run,
    error: runError,
  } = await supabase
    .from(
      "mat_ai_runs",
    )
    .insert({
      task_id:
        task.id,

      assignment_id:
        assignment.id,

      agent_id:
        agent.id,

      status:
        "completed",

      attempt:
        1,

      model:
        process.env
          .OPENAI_MAT_OPERATIONS_MODEL ||
        process.env
          .OPENAI_MAT_MODEL ||
        null,

      input_summary:
        trimSummary(
          description,
        ),

      output_summary:
        outputSummary,

      metadata: {
        orchestration_mode:
          "prepared_action",

        advisory_mode:
          false,

        execution_mode:
          "prepare",

        task_source:
          "agent",

        external_action_executed:
          false,
      },

      started_at:
        now,

      finished_at:
        now,
    })
    .select(
      "id",
    )
    .single();

  if (
    runError ||
    !run
  ) {
    await supabase
      .from(
        "mat_ai_tasks",
      )
      .update({
        status:
          "failed",

        error:
          runError?.message ||
          "Could not create prepared-action run.",
      })
      .eq(
        "id",
        task.id,
      );

    throw new Error(
      `Could not record prepared MAT action run: ${
        runError?.message ||
        "unknown run error"
      }`,
    );
  }

  await recordEvent({
    runId:
      run.id,

    taskId:
      task.id,

    agentId:
      agent.id,

    eventType:
      "prepared_action_created",

    message:
      `${agent.name} created an internal prepared action.`,

    data: {
      task_type:
        input.taskType,

      execution_mode:
        "prepare",

      external_action_executed:
        false,
    },
  });

  return {
    taskId:
      task.id,

    assignmentId:
      assignment.id,

    runId:
      run.id,

    agentId:
      agent.id,

    agentSlug:
      agent.slug,

    duplicate:
      false,

    status:
      "completed",
  };
}

export async function runManagedMatTask(
  input: ManagedTaskInput,
) {
  assertMatAiExecutionEnabled();

  const title =
    input.title.trim();

  const description =
    input.description.trim();

  const source =
    input.source ||
    "manual";

  const mode =
    input.mode ||
    "advisory";

  if (!title) {
    throw new Error(
      "MAT task title is required.",
    );
  }

  if (!description) {
    throw new Error(
      "MAT task description is required.",
    );
  }

  const supabase =
    createAdminClient();

  const chief =
    await getAgentBySlug(
      "chief-operations",
    );

  const createdAt =
    isoNow();

  const {
    data: task,
    error: taskError,
  } = await supabase
    .from("mat_ai_tasks")
    .insert({
      source,

      task_type:
        input.taskType ||
        "operations_request",

      title,

      description,

      status:
        "in_progress",

      priority:
        "normal",

      risk_level:
        "low",

      approval_required:
        false,

      requested_by_email:
        input.requestedByEmail ||
        null,

      context: {
        ...(input.context || {}),

        mode,

        source,
      },

      started_at:
        createdAt,
    })
    .select("id")
    .single();

  if (taskError) {
    throw new Error(
      `Could not create MAT AI task: ${taskError.message}`,
    );
  }

  const {
    data: assignment,
    error:
      assignmentError,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .insert({
      task_id:
        task.id,

      agent_id:
        chief.id,

      assignment_role:
        "primary",

      status:
        "in_progress",

      instructions:
        trimSummary(
          description,
        ),
    })
    .select("id")
    .single();

  if (assignmentError) {
    throw new Error(
      `Could not assign MAT Chief Operations: ${assignmentError.message}`,
    );
  }

  const {
    data: run,
    error: runError,
  } = await supabase
    .from("mat_ai_runs")
    .insert({
      task_id:
        task.id,

      assignment_id:
        assignment.id,

      agent_id:
        chief.id,

      status:
        "running",

      attempt:
        1,

      model:
        process.env
          .OPENAI_MAT_OPERATIONS_MODEL ||
        process.env
          .OPENAI_MAT_MODEL ||
        null,

      input_summary:
        trimSummary(
          description,
        ),

      metadata: {
        orchestration_mode:
          "manager_agents_as_tools",

        advisory_mode:
          mode ===
          "advisory",

        execution_mode:
          mode,

        task_source:
          source,
      },

      started_at:
        createdAt,
    })
    .select("id")
    .single();

  if (runError) {
    throw new Error(
      `Could not create MAT Chief Operations run: ${runError.message}`,
    );
  }

  await recordEvent({
    runId:
      run.id,

    taskId:
      task.id,

    agentId:
      chief.id,

    eventType:
      "task_started",

    message:
      "MAT Chief Operations started the task.",

    data: {
      title,
      mode,
      source,
    },
  });

  try {
    const operationsResult =
      await runMatOperationsTask(
        description,
        {
          mode,
          source,
        },
      );

    const specialists = [];

    for (
      const consultation
      of operationsResult.consultations
    ) {
      const persisted =
        await persistConsultation({
          taskId:
            task.id,
          consultation,
        });

      if (persisted) {
        specialists.push(
          persisted,
        );
      }
    }

    const completedAt =
      isoNow();

    const {
      error:
        chiefRunUpdateError,
    } = await supabase
      .from("mat_ai_runs")
      .update({
        status:
          "completed",

        openai_response_id:
          operationsResult.responseId,

        output_summary:
          trimSummary(
            operationsResult.output,
          ),

        finished_at:
          completedAt,

        metadata: {
          orchestration_mode:
            "manager_agents_as_tools",

          advisory_mode:
            mode ===
            "advisory",

          execution_mode:
            mode,

          task_source:
            source,

          specialist_count:
            specialists.length,

          specialists:
            specialists.map(
              (item) =>
                item.slug,
            ),
        },
      })
      .eq(
        "id",
        run.id,
      );

    if (
      chiefRunUpdateError
    ) {
      throw new Error(
        `Could not complete MAT Chief Operations run: ${chiefRunUpdateError.message}`,
      );
    }

    const {
      error:
        assignmentUpdateError,
    } = await supabase
      .from(
        "mat_ai_task_assignments",
      )
      .update({
        status:
          "completed",

        result: {
          output:
            trimSummary(
              operationsResult.output,
            ),

          specialists:
            specialists.map(
              (item) =>
                item.slug,
            ),
        },

        updated_at:
          completedAt,
      })
      .eq(
        "id",
        assignment.id,
      );

    if (
      assignmentUpdateError
    ) {
      throw new Error(
        `Could not complete chief assignment: ${assignmentUpdateError.message}`,
      );
    }

    const {
      error:
        taskUpdateError,
    } = await supabase
      .from("mat_ai_tasks")
      .update({
        status:
          "completed",

        result: {
          output:
            trimSummary(
              operationsResult.output,
            ),

          specialists:
            specialists.map(
              (item) => ({
                slug:
                  item.slug,
                name:
                  item.name,
                run_id:
                  item.runId,
              }),
            ),
        },

        completed_at:
          completedAt,

        updated_at:
          completedAt,
      })
      .eq(
        "id",
        task.id,
      );

    if (taskUpdateError) {
      throw new Error(
        `Could not complete MAT AI task: ${taskUpdateError.message}`,
      );
    }

    await recordEvent({
      runId:
        run.id,

      taskId:
        task.id,

      agentId:
        chief.id,

      eventType:
        "task_completed",

      message:
        "MAT Chief Operations completed the task.",

      data: {
        specialist_count:
          specialists.length,

        specialists:
          specialists.map(
            (item) =>
              item.slug,
          ),
      },
    });

    return {
      taskId:
        task.id,

      runId:
        run.id,

      output:
        operationsResult.output,

      specialists,
    };
  } catch (error) {
    const message =
      error instanceof Error
        ? error.message
        : String(error);

    const failedAt =
      isoNow();

    await supabase
      .from("mat_ai_runs")
      .update({
        status:
          "failed",

        error:
          message,

        finished_at:
          failedAt,
      })
      .eq(
        "id",
        run.id,
      );

    await supabase
      .from(
        "mat_ai_task_assignments",
      )
      .update({
        status:
          "failed",

        result: {
          error:
            message,
        },

        updated_at:
          failedAt,
      })
      .eq(
        "id",
        assignment.id,
      );

    await supabase
      .from("mat_ai_tasks")
      .update({
        status:
          "failed",

        error:
          message,

        completed_at:
          failedAt,

        updated_at:
          failedAt,
      })
      .eq(
        "id",
        task.id,
      );

    try {
      await recordEvent({
        runId:
          run.id,

        taskId:
          task.id,

        agentId:
          chief.id,

        eventType:
          "task_failed",

        level:
          "error",

        message:
          "MAT Chief Operations task failed.",

        data: {
          error:
            message,
        },
      });
    } catch (
      eventError
    ) {
      console.error(
        "Could not record MAT AI failure event:",
        eventError,
      );
    }

    throw error;
  }
}
