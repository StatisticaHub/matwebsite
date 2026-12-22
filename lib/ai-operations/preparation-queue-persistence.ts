import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import type {
  MatPreparationQueueItem,
  MatPreparationQueuePreview,
} from "@/lib/ai-operations/preparation-queue";

const TASK_TYPE =
  "work_preparation_queue";

const APPROVAL_ACTION_KEY =
  "work.prepare";

type WorkRow = {
  id:
    string;

  status:
    string;

  priority:
    "low"
    | "normal"
    | "high"
    | "urgent";

  risk_level:
    "low"
    | "medium"
    | "high"
    | "critical";

  approval_required:
    boolean;

  assigned_agent_id:
    string | null;

  execution_task_id:
    string | null;
};

type AgentRow = {
  id:
    string;

  slug:
    string;

  status:
    string;
};

type QueueTaskRow = {
  id:
    string;

  status:
    string;

  approval_required:
    boolean;

  context:
    Record<
      string,
      unknown
    >;

  created_at:
    string;
};

type AssignmentRow = {
  id:
    string;

  status:
    string;
};

type ApprovalRow = {
  id:
    string;

  status:
    string;
};

export type PersistedMatPreparationQueueItem = {
  queueKey:
    string;

  workItemId:
    string;

  taskId:
    string;

  assignmentId:
    string;

  approvalId:
    string;

  taskStatus:
    string;

  approvalStatus:
    string;

  duplicate:
    boolean;

  persisted:
    true;

  executionTaskCreated:
    false;

  aiRunCreated:
    false;

  workItemTransitioned:
    false;

  externalActionExecuted:
    false;

  businessMutationExecuted:
    false;

  executionAllowed:
    false;

  phaseLock:
    "phase_6d";
};

function isUniqueViolation(
  error:
    unknown,
) {
  if (
    !error ||
    typeof error !==
      "object"
  ) {
    return false;
  }

  return (
    "code" in error &&
    (
      error as {
        code?: string;
      }
    ).code ===
      "23505"
  );
}

function assertQueueSafety(
  item:
    MatPreparationQueueItem,
) {
  if (
    item.phaseLock !==
    "phase_6d"
  ) {
    throw new Error(
      "Preparation queue item is missing the Phase 6D lock.",
    );
  }

  if (
    item.queueState !==
    "awaiting_human_review"
  ) {
    throw new Error(
      `Phase 6D durable persistence requires awaiting_human_review, received ${item.queueState}.`,
    );
  }

  if (
    item.externalActionAllowed !==
      false ||
    item.businessMutationAllowed !==
      false ||
    item.executionAllowed !==
      false
  ) {
    throw new Error(
      "Unsafe preparation queue authority detected.",
    );
  }

  if (
    item.workApprovalRequired !==
    true
  ) {
    throw new Error(
      "Phase 6D durable preparation requires explicit human review.",
    );
  }
}

async function loadWorkItem(
  workItemId:
    string,
): Promise<WorkRow> {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_work_items",
    )
    .select(
      [
        "id",
        "status",
        "priority",
        "risk_level",
        "approval_required",
        "assigned_agent_id",
        "execution_task_id",
      ].join(","),
    )
    .eq(
      "id",
      workItemId,
    )
    .single();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load MAT work item ${workItemId}: ${
        error?.message ||
        "not found"
      }`,
    );
  }

  return data as unknown as WorkRow;
}

async function loadAgent(
  slug:
    string,
): Promise<AgentRow> {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_agents",
    )
    .select(
      "id,slug,status",
    )
    .eq(
      "slug",
      slug,
    )
    .eq(
      "status",
      "active",
    )
    .single();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load active MAT agent ${slug}: ${
        error?.message ||
        "not found"
      }`,
    );
  }

  return data as AgentRow;
}

async function loadExistingQueueTask(
  queueKey:
    string,
): Promise<
  QueueTaskRow | null
> {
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
      "id,status,approval_required,context,created_at",
    )
    .eq(
      "task_type",
      TASK_TYPE,
    )
    .contains(
      "context",
      {
        queue_key:
          queueKey,
      },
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

  if (error) {
    throw new Error(
      `Could not inspect existing preparation queue task: ${error.message}`,
    );
  }

  return data
    ? data as QueueTaskRow
    : null;
}

function validateExistingTask(
  task:
    QueueTaskRow,
  item:
    MatPreparationQueueItem,
) {
  const context =
    task.context ||
    {};

  if (
    task.approval_required !==
    true
  ) {
    throw new Error(
      `Existing preparation task ${task.id} is not approval-gated.`,
    );
  }

  if (
    context.queue_key !==
      item.queueKey ||
    context.work_item_id !==
      item.workItemId ||
    context.phase_lock !==
      "phase_6d" ||
    context.execution_allowed !==
      false ||
    context.external_action_allowed !==
      false ||
    context.business_mutation_allowed !==
      false
  ) {
    throw new Error(
      `Existing preparation task ${task.id} failed its Phase 6D safety contract.`,
    );
  }
}

async function createQueueTask(
  item:
    MatPreparationQueueItem,
  work:
    WorkRow,
): Promise<{
  task:
    QueueTaskRow;

  created:
    boolean;
}> {
  const existing =
    await loadExistingQueueTask(
      item.queueKey,
    );

  if (existing) {
    validateExistingTask(
      existing,
      item,
    );

    return {
      task:
        existing,

      created:
        false,
    };
  }

  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_tasks",
    )
    .insert({
      parent_task_id:
        null,

      source:
        "system",

      task_type:
        TASK_TYPE,

      title:
        `Preparation review — ${item.title}`,

      description:
        item.preparationIntent,

      status:
        "waiting_approval",

      priority:
        work.priority,

      risk_level:
        work.risk_level,

      approval_required:
        true,

      requested_by_email:
        null,

      context: {
        phase:
          "6d",

        phase_lock:
          "phase_6d",

        queue_key:
          item.queueKey,

        work_item_id:
          item.workItemId,

        work_dedupe_key:
          item.workDedupeKey,

        assigned_agent_slug:
          item.assignedAgentSlug,

        required_tool:
          item.requiredTool,

        required_access:
          item.requiredAccess,

        preparation_kind:
          item.preparationKind,

        queue_state:
          item.queueState,

        external_action_allowed:
          false,

        business_mutation_allowed:
          false,

        execution_allowed:
          false,

        durable_queue:
          true,
      },

      result:
        null,

      started_at:
        null,

      completed_at:
        null,
    })
    .select(
      "id,status,approval_required,context,created_at",
    )
    .single();

  if (
    error ||
    !data
  ) {
    if (
      isUniqueViolation(
        error,
      )
    ) {
      const raced =
        await loadExistingQueueTask(
          item.queueKey,
        );

      if (!raced) {
        throw new Error(
          "Preparation queue dedupe conflict occurred but the existing task could not be loaded.",
        );
      }

      validateExistingTask(
        raced,
        item,
      );

      return {
        task:
          raced,

        created:
          false,
      };
    }

    throw new Error(
      `Could not create preparation queue task: ${
        error?.message ||
        "unknown error"
      }`,
    );
  }

  return {
    task:
      data as QueueTaskRow,

    created:
      true,
  };
}

async function ensureAssignment({
  taskId,
  agentId,
  instructions,
}: {
  taskId:
    string;

  agentId:
    string;

  instructions:
    string;
}): Promise<AssignmentRow> {
  const supabase =
    createAdminClient();

  const {
    data: existing,
    error: existingError,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .select(
      "id,status",
    )
    .eq(
      "task_id",
      taskId,
    )
    .eq(
      "agent_id",
      agentId,
    )
    .eq(
      "assignment_role",
      "primary",
    )
    .maybeSingle();

  if (existingError) {
    throw new Error(
      `Could not inspect preparation assignment: ${existingError.message}`,
    );
  }

  if (existing) {
    return existing as AssignmentRow;
  }

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .insert({
      task_id:
        taskId,

      agent_id:
        agentId,

      assignment_role:
        "primary",

      status:
        "waiting",

      instructions,
    })
    .select(
      "id,status",
    )
    .single();

  if (
    error ||
    !data
  ) {
    if (
      isUniqueViolation(
        error,
      )
    ) {
      const {
        data: raced,
        error: racedError,
      } = await supabase
        .from(
          "mat_ai_task_assignments",
        )
        .select(
          "id,status",
        )
        .eq(
          "task_id",
          taskId,
        )
        .eq(
          "agent_id",
          agentId,
        )
        .eq(
          "assignment_role",
          "primary",
        )
        .single();

      if (
        racedError ||
        !raced
      ) {
        throw new Error(
          "Preparation assignment dedupe conflict could not be recovered.",
        );
      }

      return raced as AssignmentRow;
    }

    throw new Error(
      `Could not create preparation assignment: ${
        error?.message ||
        "unknown error"
      }`,
    );
  }

  return data as AssignmentRow;
}

async function ensureApproval({
  taskId,
  item,
  work,
}: {
  taskId:
    string;

  item:
    MatPreparationQueueItem;

  work:
    WorkRow;
}): Promise<ApprovalRow> {
  const supabase =
    createAdminClient();

  const {
    data: existing,
    error: existingError,
  } = await supabase
    .from(
      "mat_ai_approvals",
    )
    .select(
      "id,status",
    )
    .eq(
      "task_id",
      taskId,
    )
    .eq(
      "action_key",
      APPROVAL_ACTION_KEY,
    )
    .maybeSingle();

  if (existingError) {
    throw new Error(
      `Could not inspect preparation approval: ${existingError.message}`,
    );
  }

  if (existing) {
    return existing as ApprovalRow;
  }

  const proposedAction = {
    action_type:
      "internal_work_preparation",

    queue_key:
      item.queueKey,

    work_item_id:
      item.workItemId,

    work_dedupe_key:
      item.workDedupeKey,

    assigned_agent_slug:
      item.assignedAgentSlug,

    required_tool:
      item.requiredTool,

    required_access:
      item.requiredAccess,

    preparation_kind:
      item.preparationKind,

    intent:
      item.preparationIntent,

    safety: {
      preparation_only:
        true,

      external_action_allowed:
        false,

      business_mutation_allowed:
        false,

      execution_allowed:
        false,

      ai_run_created:
        false,

      execution_task_created:
        false,

      work_item_transitioned:
        false,

      phase_lock:
        "phase_6d",
    },
  };

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_approvals",
    )
    .insert({
      task_id:
        taskId,

      run_id:
        null,

      requested_by_agent_id:
        null,

      action_key:
        APPROVAL_ACTION_KEY,

      summary:
        `Approve internal ${item.preparationKind} preparation for: ${item.title}`,

      risk_level:
        work.risk_level,

      proposed_action:
        proposedAction,

      status:
        "pending",

      requested_by:
        "phase6d:system",

      decided_by_email:
        null,

      decision_note:
        null,

      decided_at:
        null,

      expires_at:
        null,
    })
    .select(
      "id,status",
    )
    .single();

  if (
    error ||
    !data
  ) {
    if (
      isUniqueViolation(
        error,
      )
    ) {
      const {
        data: raced,
        error: racedError,
      } = await supabase
        .from(
          "mat_ai_approvals",
        )
        .select(
          "id,status",
        )
        .eq(
          "task_id",
          taskId,
        )
        .eq(
          "action_key",
          APPROVAL_ACTION_KEY,
        )
        .single();

      if (
        racedError ||
        !raced
      ) {
        throw new Error(
          "Preparation approval dedupe conflict could not be recovered.",
        );
      }

      return raced as ApprovalRow;
    }

    throw new Error(
      `Could not create preparation approval: ${
        error?.message ||
        "unknown error"
      }`,
    );
  }

  return data as ApprovalRow;
}

async function removeNewQueueTask(
  taskId:
    string,
) {
  const supabase =
    createAdminClient();

  const {
    error,
  } = await supabase
    .from(
      "mat_ai_tasks",
    )
    .delete()
    .eq(
      "id",
      taskId,
    );

  if (error) {
    throw new Error(
      `Preparation queue rollback failed for ${taskId}: ${error.message}`,
    );
  }
}

export async function persistMatPreparationQueueItem(
  item:
    MatPreparationQueueItem,
): Promise<
  PersistedMatPreparationQueueItem
> {
  assertQueueSafety(
    item,
  );

  const work =
    await loadWorkItem(
      item.workItemId,
    );

  if (
    work.status !==
    "assigned"
  ) {
    throw new Error(
      `Work item ${work.id} is ${work.status}; Phase 6D persistence requires assigned.`,
    );
  }

  if (
    work.approval_required !==
    true
  ) {
    throw new Error(
      `Work item ${work.id} no longer requires approval.`,
    );
  }

  if (
    work.execution_task_id !==
    null
  ) {
    throw new Error(
      `Work item ${work.id} already has an execution task.`,
    );
  }

  if (
    work.risk_level !==
    item.riskLevel
  ) {
    throw new Error(
      `Work item ${work.id} risk changed after readiness evaluation.`,
    );
  }

  const agent =
    await loadAgent(
      item.assignedAgentSlug,
    );

  if (
    !work.assigned_agent_id ||
    work.assigned_agent_id !==
      agent.id
  ) {
    throw new Error(
      `Assigned agent changed for work item ${work.id}.`,
    );
  }

  const {
    task,
    created,
  } = await createQueueTask(
    item,
    work,
  );

  try {
    const assignment =
      await ensureAssignment({
        taskId:
          task.id,

        agentId:
          agent.id,

        instructions:
          item.preparationIntent,
      });

    const approval =
      await ensureApproval({
        taskId:
          task.id,

        item,
        work,
      });

    return {
      queueKey:
        item.queueKey,

      workItemId:
        item.workItemId,

      taskId:
        task.id,

      assignmentId:
        assignment.id,

      approvalId:
        approval.id,

      taskStatus:
        task.status,

      approvalStatus:
        approval.status,

      duplicate:
        !created,

      persisted:
        true,

      executionTaskCreated:
        false,

      aiRunCreated:
        false,

      workItemTransitioned:
        false,

      externalActionExecuted:
        false,

      businessMutationExecuted:
        false,

      executionAllowed:
        false,

      phaseLock:
        "phase_6d",
    };
  } catch (
    error
  ) {
    if (created) {
      try {
        await removeNewQueueTask(
          task.id,
        );
      } catch (
        rollbackError
      ) {
        throw new AggregateError(
          [
            error,
            rollbackError,
          ],
          "Preparation queue persistence failed and rollback also failed.",
        );
      }
    }

    throw error;
  }
}

export async function persistMatPreparationQueuePreview(
  preview:
    MatPreparationQueuePreview,
) {
  if (
    preview.phaseLock !==
      "phase_6d" ||
    preview.executionAllowed !==
      0
  ) {
    throw new Error(
      "Unsafe Phase 6D preparation preview.",
    );
  }

  const results:
    PersistedMatPreparationQueueItem[] =
      [];

  for (
    const item
    of preview.items
  ) {
    results.push(
      await persistMatPreparationQueueItem(
        item,
      ),
    );
  }

  return {
    considered:
      preview.items.length,

    persisted:
      results.filter(
        (
          item,
        ) =>
          !item.duplicate,
      ).length,

    duplicates:
      results.filter(
        (
          item,
        ) =>
          item.duplicate,
      ).length,

    approvals:
      results.length,

    aiRunsCreated:
      0,

    executionTasksCreated:
      0,

    workItemsTransitioned:
      0,

    externalActionsExecuted:
      0,

    businessMutationsExecuted:
      0,

    executionAllowed:
      0,

    phaseLock:
      "phase_6d" as const,

    items:
      results,
  };
}
