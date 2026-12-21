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

export async function runManagedMatTask(
  input: ManagedTaskInput,
) {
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
    },
  });

  try {
    const operationsResult =
      await runMatOperationsTask(
        description,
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
            true,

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
