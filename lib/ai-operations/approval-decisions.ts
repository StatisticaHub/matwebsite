import { assertMatAiExecutionEnabled } from "./disabled";

import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

export type MatPreparationApprovalDecision =
  "approved"
  | "rejected";

type ApprovalRow = {
  id:
    string;

  task_id:
    string;

  action_key:
    string;

  status:
    string;

  proposed_action:
    Record<
      string,
      unknown
    >;

  decided_by_email:
    string | null;

  decision_note:
    string | null;

  decided_at:
    string | null;
};

type TaskRow = {
  id:
    string;

  task_type:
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
};

type WorkRow = {
  id:
    string;

  status:
    string;

  execution_task_id:
    string | null;
};

export type MatPreparationApprovalDecisionResult = {
  approvalId:
    string;

  taskId:
    string;

  workItemId:
    string;

  decision:
    MatPreparationApprovalDecision;

  decidedByEmail:
    string;

  decisionNote:
    string;

  decidedAt:
    string;

  duplicate:
    boolean;

  taskStatusChanged:
    false;

  assignmentStatusChanged:
    false;

  workItemStatusChanged:
    false;

  executionTaskCreated:
    false;

  aiRunCreated:
    false;

  externalActionExecuted:
    false;

  businessMutationExecuted:
    false;

  phaseLock:
    "phase_6e";
};

function cleanRequired(
  value:
    string,
  label:
    string,
  max:
    number,
) {
  const cleaned =
    value
      .trim()
      .slice(
        0,
        max,
      );

  if (!cleaned) {
    throw new Error(
      `${label} is required.`,
    );
  }

  return cleaned;
}

function asObject(
  value:
    unknown,
) {
  if (
    value &&
    typeof value ===
      "object" &&
    !Array.isArray(
      value,
    )
  ) {
    return value as Record<
      string,
      unknown
    >;
  }

  return {};
}

function validateDecision(
  value:
    string,
): MatPreparationApprovalDecision {
  if (
    value !==
      "approved" &&
    value !==
      "rejected"
  ) {
    throw new Error(
      "Approval decision must be approved or rejected.",
    );
  }

  return value;
}

async function loadApproval(
  approvalId:
    string,
): Promise<ApprovalRow> {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_approvals",
    )
    .select(
      [
        "id",
        "task_id",
        "action_key",
        "status",
        "proposed_action",
        "decided_by_email",
        "decision_note",
        "decided_at",
      ].join(","),
    )
    .eq(
      "id",
      approvalId,
    )
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not load MAT approval: ${error.message}`,
    );
  }

  if (!data) {
    throw new Error(
      "MAT approval not found.",
    );
  }

  return data as unknown as ApprovalRow;
}

async function loadQueueTask(
  taskId:
    string,
): Promise<TaskRow> {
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
      [
        "id",
        "task_type",
        "status",
        "approval_required",
        "context",
      ].join(","),
    )
    .eq(
      "id",
      taskId,
    )
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not load approval task: ${error.message}`,
    );
  }

  if (!data) {
    throw new Error(
      "Approval task not found.",
    );
  }

  return data as unknown as TaskRow;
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
        "execution_task_id",
      ].join(","),
    )
    .eq(
      "id",
      workItemId,
    )
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not load approval work item: ${error.message}`,
    );
  }

  if (!data) {
    throw new Error(
      "Approval work item not found.",
    );
  }

  return data as unknown as WorkRow;
}

function validatePreparationApproval({
  approval,
  task,
}: {
  approval:
    ApprovalRow;

  task:
    TaskRow;
}) {
  if (
    approval.action_key !==
    "work.prepare"
  ) {
    throw new Error(
      "Approval is not a MAT work.prepare approval.",
    );
  }

  if (
    task.task_type !==
    "work_preparation_queue"
  ) {
    throw new Error(
      "Approval task is not a Phase 6D preparation queue task.",
    );
  }

  if (
    task.status !==
    "waiting_approval"
  ) {
    throw new Error(
      `Preparation task is ${task.status}; expected waiting_approval.`,
    );
  }

  if (
    task.approval_required !==
    true
  ) {
    throw new Error(
      "Preparation task is no longer approval-gated.",
    );
  }

  const context =
    asObject(
      task.context,
    );

  if (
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
      "Preparation task failed its Phase 6D safety contract.",
    );
  }

  const proposedAction =
    asObject(
      approval.proposed_action,
    );

  const safety =
    asObject(
      proposedAction.safety,
    );

  if (
    proposedAction.action_type !==
      "internal_work_preparation" ||
    safety.phase_lock !==
      "phase_6d" ||
    safety.preparation_only !==
      true ||
    safety.execution_allowed !==
      false ||
    safety.ai_run_created !==
      false ||
    safety.execution_task_created !==
      false ||
    safety.external_action_allowed !==
      false ||
    safety.business_mutation_allowed !==
      false ||
    safety.work_item_transitioned !==
      false
  ) {
    throw new Error(
      "Approval proposed action failed its preparation-only safety contract.",
    );
  }

  const workItemId =
    String(
      context.work_item_id ||
      proposedAction.work_item_id ||
      "",
    ).trim();

  if (!workItemId) {
    throw new Error(
      "Approval does not identify its MAT work item.",
    );
  }

  return {
    workItemId,
  };
}

function existingDecisionResult({
  approval,
  task,
  workItemId,
  decision,
  decidedByEmail,
  decisionNote,
}: {
  approval:
    ApprovalRow;

  task:
    TaskRow;

  workItemId:
    string;

  decision:
    MatPreparationApprovalDecision;

  decidedByEmail:
    string;

  decisionNote:
    string;
}): MatPreparationApprovalDecisionResult {
  if (
    approval.status !==
    decision
  ) {
    throw new Error(
      `Approval has already been decided as ${approval.status}.`,
    );
  }

  if (
    !approval.decided_at
  ) {
    throw new Error(
      "Existing approval decision is missing decided_at.",
    );
  }

  return {
    approvalId:
      approval.id,

    taskId:
      task.id,

    workItemId,

    decision,

    decidedByEmail:
      approval.decided_by_email ||
      decidedByEmail,

    decisionNote:
      approval.decision_note ||
      decisionNote,

    decidedAt:
      approval.decided_at,

    duplicate:
      true,

    taskStatusChanged:
      false,

    assignmentStatusChanged:
      false,

    workItemStatusChanged:
      false,

    executionTaskCreated:
      false,

    aiRunCreated:
      false,

    externalActionExecuted:
      false,

    businessMutationExecuted:
      false,

    phaseLock:
      "phase_6e",
  };
}

export async function decideMatWorkPreparationApproval(
  input: {
    approvalId:
      string;

    decision:
      MatPreparationApprovalDecision;

    decidedByEmail:
      string;

    decisionNote:
      string;
  },
): Promise<
  MatPreparationApprovalDecisionResult
> {
  assertMatAiExecutionEnabled();

  const approvalId =
    cleanRequired(
      input.approvalId,
      "Approval ID",
      100,
    );

  const decision =
    validateDecision(
      input.decision,
    );

  const decidedByEmail =
    cleanRequired(
      input.decidedByEmail,
      "Admin email",
      320,
    );

  const decisionNote =
    cleanRequired(
      input.decisionNote,
      "Decision note",
      2_000,
    );

  const approval =
    await loadApproval(
      approvalId,
    );

  const task =
    await loadQueueTask(
      approval.task_id,
    );

  const {
    workItemId,
  } = validatePreparationApproval({
    approval,
    task,
  });

  const work =
    await loadWorkItem(
      workItemId,
    );

  if (
    work.status !==
    "assigned"
  ) {
    throw new Error(
      `Work item ${work.id} is ${work.status}; approval decisions require assigned.`,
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
    approval.status !==
    "pending"
  ) {
    return existingDecisionResult({
      approval,
      task,
      workItemId,
      decision,
      decidedByEmail,
      decisionNote,
    });
  }

  const decidedAt =
    new Date()
      .toISOString();

  const supabase =
    createAdminClient();

  const {
    data:
      updated,
    error:
      updateError,
  } = await supabase
    .from(
      "mat_ai_approvals",
    )
    .update({
      status:
        decision,

      decided_by_email:
        decidedByEmail,

      decision_note:
        decisionNote,

      decided_at:
        decidedAt,
    })
    .eq(
      "id",
      approval.id,
    )
    .eq(
      "status",
      "pending",
    )
    .select(
      [
        "id",
        "task_id",
        "action_key",
        "status",
        "proposed_action",
        "decided_by_email",
        "decision_note",
        "decided_at",
      ].join(","),
    )
    .maybeSingle();

  if (updateError) {
    throw new Error(
      `Could not record MAT approval decision: ${updateError.message}`,
    );
  }

  if (!updated) {
    const raced =
      await loadApproval(
        approval.id,
      );

    return existingDecisionResult({
      approval:
        raced,

      task,

      workItemId,

      decision,

      decidedByEmail,

      decisionNote,
    });
  }

  const decided =
    updated as unknown as ApprovalRow;

  if (
    decided.status !==
      decision ||
    !decided.decided_at
  ) {
    throw new Error(
      "MAT approval decision did not persist as expected.",
    );
  }

  return {
    approvalId:
      decided.id,

    taskId:
      task.id,

    workItemId,

    decision,

    decidedByEmail:
      decided.decided_by_email ||
      decidedByEmail,

    decisionNote:
      decided.decision_note ||
      decisionNote,

    decidedAt:
      decided.decided_at,

    duplicate:
      false,

    taskStatusChanged:
      false,

    assignmentStatusChanged:
      false,

    workItemStatusChanged:
      false,

    executionTaskCreated:
      false,

    aiRunCreated:
      false,

    externalActionExecuted:
      false,

    businessMutationExecuted:
      false,

    phaseLock:
      "phase_6e",
  };
}
