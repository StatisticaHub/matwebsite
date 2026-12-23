import { assertMatAiExecutionEnabled } from "./disabled";

import "server-only";

import {
  Runner,
} from "@openai/agents";

import {
  matClassOperationsAgent,
} from "@/lib/ai-operations/agents";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

const PHASE_LOCK =
  "phase_6f";

const SOURCE_PHASE_LOCK =
  "phase_6d";

const TASK_TYPE =
  "work_preparation_queue";

const APPROVAL_ACTION_KEY =
  "work.prepare";

const SUPPORTED_AGENT =
  "class-operations";

const SUPPORTED_TOOL_KEY =
  "session.read";

const SUPPORTED_ACCESS =
  "read";

const SUPPORTED_KIND =
  "investigation";

const EXPECTED_AGENT_TOOL =
  "inspect_mat_session_operations";

type JsonObject =
  Record<
    string,
    unknown
  >;

type ApprovalRow = {
  id: string;
  task_id: string;
  action_key: string;
  summary: string;
  risk_level: string;
  proposed_action:
    unknown;
  status: string;
  decided_by_email:
    string | null;
  decision_note:
    string | null;
  decided_at:
    string | null;
};

type TaskRow = {
  id: string;
  task_type: string;
  title: string;
  description: string;
  status: string;
  risk_level: string;
  approval_required:
    boolean;
  context:
    unknown;
};

type AssignmentRow = {
  id: string;
  task_id: string;
  agent_id: string;
  assignment_role:
    string;
  status: string;
};

type AgentRow = {
  id: string;
  slug: string;
  name: string;
  status: string;
  risk_ceiling: string;
};

type WorkRow = {
  id: string;
  dedupe_key: string;
  status: string;
  risk_level: string;
  assigned_agent_id:
    string | null;
  execution_task_id:
    string | null;
};

type PermissionRow = {
  tool_key: string;
  access_level: string;
  requires_approval:
    boolean;
  scope:
    unknown;
};

type RunRow = {
  id: string;
  status: string;
  attempt: number;
  output_summary:
    string | null;
  metadata:
    unknown;
  created_at: string;
};

export type ApprovedPreparationExecutionResult = {
  approvalId: string;
  taskId: string;
  assignmentId: string;
  workItemId: string;
  runId: string;
  agentSlug:
    typeof SUPPORTED_AGENT;
  toolKey:
    typeof SUPPORTED_TOOL_KEY;
  status:
    "completed";
  duplicate: boolean;

  output: string;

  parentWorkStatusChanged:
    false;

  executionTaskCreated:
    false;

  externalActionExecuted:
    false;

  businessMutationExecuted:
    false;

  phaseLock:
    typeof PHASE_LOCK;
};

const RISK_RANK:
  Record<
    string,
    number
  > = {
    low: 1,
    medium: 2,
    high: 3,
    critical: 4,
  };

function isoNow() {
  return new Date()
    .toISOString();
}

function asObject(
  value: unknown,
): JsonObject {
  if (
    !value ||
    typeof value !==
      "object" ||
    Array.isArray(
      value,
    )
  ) {
    return {};
  }

  return value as JsonObject;
}

function requiredString(
  value: unknown,
  label: string,
) {
  if (
    typeof value !==
      "string" ||
    !value.trim()
  ) {
    throw new Error(
      `${label} is required.`,
    );
  }

  return value.trim();
}

function trimText(
  value: unknown,
  max = 8_000,
) {
  const text =
    typeof value ===
    "string"
      ? value
      : value ===
          null ||
        value ===
          undefined
      ? ""
      : JSON.stringify(
          value,
        );

  return text
    .trim()
    .slice(
      0,
      max,
    );
}

function normaliseOutput(
  value: unknown,
) {
  if (
    typeof value ===
    "string"
  ) {
    return value.trim();
  }

  if (
    value === null ||
    value === undefined
  ) {
    return "";
  }

  try {
    return JSON.stringify(
      value,
      null,
      2,
    );
  } catch {
    return String(
      value,
    );
  }
}

function scopeIsEmpty(
  value: unknown,
) {
  if (
    value === null ||
    value === undefined
  ) {
    return true;
  }

  if (
    typeof value !==
      "object" ||
    Array.isArray(
      value,
    )
  ) {
    return false;
  }

  return (
    Object.keys(
      value as JsonObject,
    ).length === 0
  );
}

function extractToolNames(
  items:
    readonly unknown[],
) {
  const names:
    string[] = [];

  for (
    const unknownItem
    of items
  ) {
    const item =
      unknownItem as {
        type?: string;
        toolName?: string;

        rawItem?: {
          name?: string;
        };
      };

    if (
      item.type !==
      "tool_call_item"
    ) {
      continue;
    }

    const name =
      item.toolName ||
      item.rawItem?.name;

    if (name) {
      names.push(
        name,
      );
    }
  }

  return names;
}

function metadataMatchesApproval(
  row: RunRow,
  approvalId: string,
) {
  const metadata =
    asObject(
      row.metadata,
    );

  return (
    metadata.approval_id ===
      approvalId &&
    metadata.phase_lock ===
      PHASE_LOCK
  );
}

function assertFalse(
  object: JsonObject,
  key: string,
) {
  if (
    object[key] !==
    false
  ) {
    throw new Error(
      `Approved preparation safety contract requires ${key}=false.`,
    );
  }
}

async function loadApproval(
  approvalId: string,
) {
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
        "summary",
        "risk_level",
        "proposed_action",
        "status",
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

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load approved MAT preparation approval: ${
        error?.message ||
        "approval not found"
      }`,
    );
  }

  return data as
    unknown as ApprovalRow;
}

async function loadTask(
  taskId: string,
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
      "id,task_type,title,description,status,risk_level,approval_required,context",
    )
    .eq(
      "id",
      taskId,
    )
    .maybeSingle();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load preparation queue task: ${
        error?.message ||
        "task not found"
      }`,
    );
  }

  return data as
    TaskRow;
}

async function loadAssignment(
  taskId: string,
) {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .select(
      "id,task_id,agent_id,assignment_role,status",
    )
    .eq(
      "task_id",
      taskId,
    )
    .eq(
      "assignment_role",
      "primary",
    )
    .maybeSingle();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load preparation specialist assignment: ${
        error?.message ||
        "assignment not found"
      }`,
    );
  }

  return data as
    AssignmentRow;
}

async function loadAgent(
  agentId: string,
) {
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
      "id,slug,name,status,risk_ceiling",
    )
    .eq(
      "id",
      agentId,
    )
    .maybeSingle();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load assigned MAT specialist: ${
        error?.message ||
        "agent not found"
      }`,
    );
  }

  return data as
    AgentRow;
}

async function loadWorkItem(
  workItemId: string,
) {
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
      "id,dedupe_key,status,risk_level,assigned_agent_id,execution_task_id",
    )
    .eq(
      "id",
      workItemId,
    )
    .maybeSingle();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not load parent MAT work item: ${
        error?.message ||
        "work item not found"
      }`,
    );
  }

  return data as
    WorkRow;
}

async function loadPermission(
  agentId: string,
) {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_tool_permissions",
    )
    .select(
      "tool_key,access_level,requires_approval,scope",
    )
    .eq(
      "agent_id",
      agentId,
    )
    .eq(
      "tool_key",
      SUPPORTED_TOOL_KEY,
    )
    .maybeSingle();

  if (
    error ||
    !data
  ) {
    throw new Error(
      `Could not verify ${SUPPORTED_TOOL_KEY} permission: ${
        error?.message ||
        "permission not found"
      }`,
    );
  }

  return data as
    PermissionRow;
}

async function loadPreparationRuns(
  taskId: string,
) {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_runs",
    )
    .select(
      "id,status,attempt,output_summary,metadata,created_at",
    )
    .eq(
      "task_id",
      taskId,
    )
    .order(
      "created_at",
      {
        ascending:
          false,
      },
    );

  if (error) {
    throw new Error(
      `Could not inspect existing preparation runs: ${error.message}`,
    );
  }

  return (
    data || []
  ) as RunRow[];
}

function validateApprovalContract(
  approval:
    ApprovalRow,
  task:
    TaskRow,
) {
  if (
    approval.action_key !==
    APPROVAL_ACTION_KEY
  ) {
    throw new Error(
      "Only work.prepare approvals can release Phase 6F preparation.",
    );
  }

  if (
    approval.status !==
    "approved"
  ) {
    throw new Error(
      "MAT preparation approval must be approved before execution.",
    );
  }

  if (
    !approval.decided_by_email ||
    !approval.decided_at
  ) {
    throw new Error(
      "Approved MAT preparation is missing its human decision audit trail.",
    );
  }

  if (
    task.task_type !==
    TASK_TYPE
  ) {
    throw new Error(
      "Approval does not reference a work preparation queue task.",
    );
  }

  if (
    task.status !==
      "waiting_approval" &&
    task.status !==
      "completed"
  ) {
    throw new Error(
      `Preparation queue task is in unsupported status "${task.status}".`,
    );
  }

  if (
    task.approval_required !==
    true
  ) {
    throw new Error(
      "Preparation queue task must remain approval-gated.",
    );
  }

  if (
    task.risk_level !==
    approval.risk_level
  ) {
    throw new Error(
      "Approval and queue task risk levels no longer match.",
    );
  }

  const context =
    asObject(
      task.context,
    );

  if (
    context.phase_lock !==
    SOURCE_PHASE_LOCK
  ) {
    throw new Error(
      "Preparation queue task is not a validated Phase 6D queue item.",
    );
  }

  if (
    context.assigned_agent_slug !==
    SUPPORTED_AGENT
  ) {
    throw new Error(
      `Phase 6F-C only supports ${SUPPORTED_AGENT}.`,
    );
  }

  if (
    context.required_tool !==
    SUPPORTED_TOOL_KEY
  ) {
    throw new Error(
      `Phase 6F-C only supports approved ${SUPPORTED_TOOL_KEY}.`,
    );
  }

  if (
    context.required_access !==
    SUPPORTED_ACCESS
  ) {
    throw new Error(
      "Phase 6F-C supports read access only.",
    );
  }

  if (
    context.preparation_kind !==
    SUPPORTED_KIND
  ) {
    throw new Error(
      "Phase 6F-C supports investigation preparation only.",
    );
  }

  assertFalse(
    context,
    "external_action_allowed",
  );

  assertFalse(
    context,
    "business_mutation_allowed",
  );

  assertFalse(
    context,
    "execution_allowed",
  );

  const proposed =
    asObject(
      approval.proposed_action,
    );

  if (
    proposed.action_type !==
    "internal_work_preparation"
  ) {
    throw new Error(
      "Approval does not authorise internal work preparation.",
    );
  }

  if (
    proposed.assigned_agent_slug !==
    SUPPORTED_AGENT ||
    proposed.required_tool !==
      SUPPORTED_TOOL_KEY ||
    proposed.required_access !==
      SUPPORTED_ACCESS ||
    proposed.preparation_kind !==
      SUPPORTED_KIND
  ) {
    throw new Error(
      "Approved preparation capability no longer matches the queue task.",
    );
  }

  const safety =
    asObject(
      proposed.safety,
    );

  if (
    safety.phase_lock !==
    SOURCE_PHASE_LOCK ||
    safety.preparation_only !==
    true
  ) {
    throw new Error(
      "Approval is missing the Phase 6D preparation-only safety contract.",
    );
  }

  assertFalse(
    safety,
    "external_action_allowed",
  );

  assertFalse(
    safety,
    "business_mutation_allowed",
  );

  assertFalse(
    safety,
    "execution_allowed",
  );

  assertFalse(
    safety,
    "execution_task_created",
  );

  assertFalse(
    safety,
    "work_item_transitioned",
  );

  return {
    context,
    proposed,
  };
}

function validateRuntimeAuthority(
  approval:
    ApprovalRow,
  assignment:
    AssignmentRow,
  agent:
    AgentRow,
  work:
    WorkRow,
  permission:
    PermissionRow,
  context:
    JsonObject,
  proposed:
    JsonObject,
) {
  if (
    assignment.assignment_role !==
    "primary"
  ) {
    throw new Error(
      "Preparation specialist must be the primary assignment.",
    );
  }

  if (
    assignment.status !==
      "waiting" &&
    assignment.status !==
      "completed"
  ) {
    throw new Error(
      `Preparation specialist assignment is in unsupported status "${assignment.status}".`,
    );
  }

  if (
    agent.slug !==
    SUPPORTED_AGENT
  ) {
    throw new Error(
      "Assigned specialist no longer matches the approved specialist.",
    );
  }

  if (
    agent.status !==
    "active"
  ) {
    throw new Error(
      "Assigned MAT specialist is not active.",
    );
  }

  const approvalRisk =
    RISK_RANK[
      approval.risk_level
    ];

  const ceiling =
    RISK_RANK[
      agent.risk_ceiling
    ];

  if (
    !approvalRisk ||
    !ceiling ||
    approvalRisk >
      ceiling
  ) {
    throw new Error(
      "Approved preparation exceeds the assigned specialist risk ceiling.",
    );
  }

  if (
    permission.tool_key !==
      SUPPORTED_TOOL_KEY ||
    permission.access_level !==
      SUPPORTED_ACCESS
  ) {
    throw new Error(
      "Live specialist permission no longer matches the approved capability.",
    );
  }

  if (
    permission.requires_approval !==
    false
  ) {
    throw new Error(
      "The runtime session.read permission unexpectedly requires another approval.",
    );
  }

  if (
    !scopeIsEmpty(
      permission.scope,
    )
  ) {
    throw new Error(
      "Scoped session.read permissions are not supported by Phase 6F-C.",
    );
  }

  const workItemId =
    requiredString(
      context.work_item_id,
      "Queue work item ID",
    );

  if (
    work.id !==
    workItemId ||
    proposed.work_item_id !==
      workItemId
  ) {
    throw new Error(
      "Approval, queue task and parent work item no longer agree.",
    );
  }

  if (
    work.dedupe_key !==
      context.work_dedupe_key ||
    work.dedupe_key !==
      proposed.work_dedupe_key
  ) {
    throw new Error(
      "Parent work dedupe key no longer matches the approved preparation.",
    );
  }

  if (
    work.status !==
    "assigned"
  ) {
    throw new Error(
      "Parent work item must remain assigned during internal preparation.",
    );
  }

  if (
    work.execution_task_id !==
    null
  ) {
    throw new Error(
      "Parent work item already has an execution task.",
    );
  }

  if (
    work.assigned_agent_id !==
    agent.id
  ) {
    throw new Error(
      "Parent work item specialist no longer matches the approved assignment.",
    );
  }

  if (
    work.risk_level !==
    approval.risk_level
  ) {
    throw new Error(
      "Parent work item risk level no longer matches the approval.",
    );
  }

  return workItemId;
}

async function recordRunEvent({
  runId,
  taskId,
  agentId,
  eventType,
  message,
  level =
    "info",
  data = {},
}: {
  runId: string;
  taskId: string;
  agentId: string;
  eventType: string;
  message: string;
  level?:
    | "debug"
    | "info"
    | "warning"
    | "error"
    | "critical";
  data?:
    JsonObject;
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
        runId,

      task_id:
        taskId,

      agent_id:
        agentId,

      event_type:
        eventType,

      level,

      message,

      data,
    });

  if (error) {
    throw new Error(
      `Could not record Phase 6F run event: ${error.message}`,
    );
  }
}

async function runRestrictedSessionInvestigation({
  task,
  approval,
  work,
}: {
  task: TaskRow;
  approval: ApprovalRow;
  work: WorkRow;
}) {
  const prompt = `
MAT PHASE 6F · APPROVED INTERNAL PREPARATION

You are performing exactly one human-approved internal
read-only investigation.

APPROVED SPECIALIST
MAT Class Operations

APPROVED CAPABILITY
session.read

MANDATORY TOOL
Use inspect_mat_session_operations exactly once.

AUTHORITY BOUNDARY

You MAY:
- inspect the live MAT session-operations snapshot;
- analyse the evidence relevant to this work item;
- identify unresolved facts;
- recommend the next internal or human-reviewed step.

You MUST NOT:
- create, update, complete, cancel or reschedule a session;
- send email or messages;
- change student, finance, academic or operational records;
- create another task;
- invoke another specialist;
- claim a business action occurred;
- claim the parent work item entered execution.

WORK ITEM

Title:
${task.title}

Description:
${task.description}

Dedupe key:
${work.dedupe_key}

Approved intent:
${trimText(
  asObject(
    approval.proposed_action,
  ).intent,
  1_000,
)}

RETURN

1. Observed evidence.
2. What remains unresolved.
3. Recommended next internal/human step.
4. Explicit confirmation that no MAT business record was changed.
`.trim();

  const runner =
    new Runner();

  const result =
    await runner.run(
      matClassOperationsAgent,
      prompt,
      {
        maxTurns:
          4,
      },
    );

  const output =
    normaliseOutput(
      result.finalOutput,
    );

  if (!output) {
    throw new Error(
      "MAT Class Operations returned no preparation output.",
    );
  }

  const toolNames =
    extractToolNames(
      result.newItems,
    );

  if (
    toolNames.length !==
      1 ||
    toolNames[0] !==
      EXPECTED_AGENT_TOOL
  ) {
    throw new Error(
      `Phase 6F-C requires exactly one ${EXPECTED_AGENT_TOOL} call; observed ${
        toolNames.length
          ? toolNames.join(
              ", ",
            )
          : "none"
      }.`,
    );
  }

  return {
    output,

    responseId:
      result.lastResponseId ||
      null,

    toolNames,
  };
}

export async function executeApprovedSessionReadPreparation({
  approvalId,
  executedByEmail,
}: {
  approvalId: string;
  executedByEmail: string;
}): Promise<
  ApprovedPreparationExecutionResult
> {
  assertMatAiExecutionEnabled();

  const cleanApprovalId =
    requiredString(
      approvalId,
      "Approval ID",
    );

  const cleanExecutedByEmail =
    requiredString(
      executedByEmail,
      "Execution administrator email",
    );

  const supabase =
    createAdminClient();

  const approval =
    await loadApproval(
      cleanApprovalId,
    );

  const task =
    await loadTask(
      approval.task_id,
    );

  const {
    context,
    proposed,
  } =
    validateApprovalContract(
      approval,
      task,
    );

  const assignment =
    await loadAssignment(
      task.id,
    );

  const agent =
    await loadAgent(
      assignment.agent_id,
    );

  const workItemId =
    requiredString(
      context.work_item_id,
      "Queue work item ID",
    );

  const work =
    await loadWorkItem(
      workItemId,
    );

  const permission =
    await loadPermission(
      agent.id,
    );

  validateRuntimeAuthority(
    approval,
    assignment,
    agent,
    work,
    permission,
    context,
    proposed,
  );

  const existingRuns =
    await loadPreparationRuns(
      task.id,
    );

  const approvalRuns =
    existingRuns.filter(
      (run) =>
        metadataMatchesApproval(
          run,
          approval.id,
        ),
    );

  const completedRun =
    approvalRuns.find(
      (run) =>
        run.status ===
        "completed",
    );

  if (completedRun) {
    return {
      approvalId:
        approval.id,

      taskId:
        task.id,

      assignmentId:
        assignment.id,

      workItemId:
        work.id,

      runId:
        completedRun.id,

      agentSlug:
        SUPPORTED_AGENT,

      toolKey:
        SUPPORTED_TOOL_KEY,

      status:
        "completed",

      duplicate:
        true,

      output:
        completedRun.output_summary ||
        "",

      parentWorkStatusChanged:
        false,

      executionTaskCreated:
        false,

      externalActionExecuted:
        false,

      businessMutationExecuted:
        false,

      phaseLock:
        PHASE_LOCK,
    };
  }

  const activeRun =
    approvalRuns.find(
      (run) =>
        run.status ===
          "running" ||
        run.status ===
          "waiting_tool",
    );

  if (activeRun) {
    throw new Error(
      "This approved MAT preparation already has an active run.",
    );
  }

  if (
    task.status !==
      "waiting_approval" ||
    assignment.status !==
      "waiting"
  ) {
    throw new Error(
      "Approved preparation is not in a claimable waiting state.",
    );
  }

  const startedAt =
    isoNow();

  const {
    data:
      claimedTask,
    error:
      taskClaimError,
  } = await supabase
    .from(
      "mat_ai_tasks",
    )
    .update({
      status:
        "in_progress",

      started_at:
        startedAt,

      completed_at:
        null,

      error:
        null,

      updated_at:
        startedAt,
    })
    .eq(
      "id",
      task.id,
    )
    .eq(
      "status",
      "waiting_approval",
    )
    .select(
      "id",
    )
    .maybeSingle();

  if (
    taskClaimError ||
    !claimedTask
  ) {
    throw new Error(
      `Could not claim approved preparation task: ${
        taskClaimError?.message ||
        "task is no longer waiting"
      }`,
    );
  }

  const {
    data:
      claimedAssignment,
    error:
      assignmentClaimError,
  } = await supabase
    .from(
      "mat_ai_task_assignments",
    )
    .update({
      status:
        "in_progress",

      result:
        null,

      updated_at:
        startedAt,
    })
    .eq(
      "id",
      assignment.id,
    )
    .eq(
      "status",
      "waiting",
    )
    .select(
      "id",
    )
    .maybeSingle();

  if (
    assignmentClaimError ||
    !claimedAssignment
  ) {
    await supabase
      .from(
        "mat_ai_tasks",
      )
      .update({
        status:
          "waiting_approval",

        started_at:
          null,

        updated_at:
          isoNow(),
      })
      .eq(
        "id",
        task.id,
      )
      .eq(
        "status",
        "in_progress",
      );

    throw new Error(
      `Could not claim approved preparation assignment: ${
        assignmentClaimError?.message ||
        "assignment is no longer waiting"
      }`,
    );
  }

  const attempt =
    approvalRuns.length +
    1;

  let runId:
    string | null =
    null;

  try {
    const {
      data:
        createdRun,
      error:
        runCreateError,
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
          "running",

        attempt,

        model:
          process.env
            .OPENAI_MAT_OPERATIONS_MODEL ||
          process.env
            .OPENAI_MAT_MODEL ||
          null,

        input_summary:
          trimText(
            `${task.title}: ${task.description}`,
            4_000,
          ),

        metadata: {
          phase_lock:
            PHASE_LOCK,

          approval_id:
            approval.id,

          approved_by_email:
            approval.decided_by_email,

          executed_by_email:
            cleanExecutedByEmail,

          assigned_agent_slug:
            SUPPORTED_AGENT,

          required_tool:
            SUPPORTED_TOOL_KEY,

          required_access:
            SUPPORTED_ACCESS,

          preparation_kind:
            SUPPORTED_KIND,

          preparation_only:
            true,

          parent_work_item_id:
            work.id,

          parent_work_item_status_changed:
            false,

          execution_task_created:
            false,

          external_action_executed:
            false,

          business_mutation_executed:
            false,
        },

        started_at:
          startedAt,
      })
      .select(
        "id",
      )
      .single();

    if (
      runCreateError ||
      !createdRun
    ) {
      throw new Error(
        `Could not create approved preparation run: ${
          runCreateError?.message ||
          "unknown run creation error"
        }`,
      );
    }

    const createdRunId =
      requiredString(
        createdRun.id,
        "Approved preparation run ID",
      );

    runId =
      createdRunId;

    await recordRunEvent({
      runId:
        createdRunId,

      taskId:
        task.id,

      agentId:
        agent.id,

      eventType:
        "approved_preparation_started",

      message:
        "MAT Class Operations started an approved read-only preparation investigation.",

      data: {
        phase_lock:
          PHASE_LOCK,

        approval_id:
          approval.id,

        tool_key:
          SUPPORTED_TOOL_KEY,

        parent_work_item_status_changed:
          false,

        external_action_executed:
          false,

        business_mutation_executed:
          false,
      },
    });

    const execution =
      await runRestrictedSessionInvestigation({
        task,
        approval,
        work,
      });

    const completedAt =
      isoNow();

    const outputSummary =
      trimText(
        execution.output,
        8_000,
      );

    const {
      error:
        assignmentCompleteError,
    } = await supabase
      .from(
        "mat_ai_task_assignments",
      )
      .update({
        status:
          "completed",

        result: {
          phase_lock:
            PHASE_LOCK,

          approval_id:
            approval.id,

          output:
            outputSummary,

          tool_name:
            EXPECTED_AGENT_TOOL,

          required_tool:
            SUPPORTED_TOOL_KEY,

          parent_work_item_status_changed:
            false,

          external_action_executed:
            false,

          business_mutation_executed:
            false,
        },

        updated_at:
          completedAt,
      })
      .eq(
        "id",
        assignment.id,
      )
      .eq(
        "status",
        "in_progress",
      );

    if (
      assignmentCompleteError
    ) {
      throw new Error(
        `Could not complete preparation assignment: ${assignmentCompleteError.message}`,
      );
    }

    const {
      error:
        taskCompleteError,
    } = await supabase
      .from(
        "mat_ai_tasks",
      )
      .update({
        status:
          "completed",

        result: {
          phase_lock:
            PHASE_LOCK,

          approval_id:
            approval.id,

          output:
            outputSummary,

          specialist:
            SUPPORTED_AGENT,

          required_tool:
            SUPPORTED_TOOL_KEY,

          preparation_kind:
            SUPPORTED_KIND,

          parent_work_item_id:
            work.id,

          parent_work_item_status_changed:
            false,

          execution_task_created:
            false,

          external_action_executed:
            false,

          business_mutation_executed:
            false,
        },

        error:
          null,

        completed_at:
          completedAt,

        updated_at:
          completedAt,
      })
      .eq(
        "id",
        task.id,
      )
      .eq(
        "status",
        "in_progress",
      );

    if (
      taskCompleteError
    ) {
      throw new Error(
        `Could not complete preparation queue task: ${taskCompleteError.message}`,
      );
    }

    const {
      error:
        runCompleteError,
    } = await supabase
      .from(
        "mat_ai_runs",
      )
      .update({
        status:
          "completed",

        openai_response_id:
          execution.responseId,

        output_summary:
          outputSummary,

        finished_at:
          completedAt,

        metadata: {
          phase_lock:
            PHASE_LOCK,

          approval_id:
            approval.id,

          approved_by_email:
            approval.decided_by_email,

          executed_by_email:
            cleanExecutedByEmail,

          assigned_agent_slug:
            SUPPORTED_AGENT,

          required_tool:
            SUPPORTED_TOOL_KEY,

          required_access:
            SUPPORTED_ACCESS,

          preparation_kind:
            SUPPORTED_KIND,

          preparation_only:
            true,

          tool_name:
            EXPECTED_AGENT_TOOL,

          tool_call_count:
            execution.toolNames.length,

          parent_work_item_id:
            work.id,

          parent_work_item_status_changed:
            false,

          execution_task_created:
            false,

          external_action_executed:
            false,

          business_mutation_executed:
            false,
        },
      })
      .eq(
        "id",
        runId,
      )
      .eq(
        "status",
        "running",
      );

    if (
      runCompleteError
    ) {
      throw new Error(
        `Could not complete approved preparation run: ${runCompleteError.message}`,
      );
    }

    await recordRunEvent({
      runId:
        createdRunId,

      taskId:
        task.id,

      agentId:
        agent.id,

      eventType:
        "approved_preparation_completed",

      message:
        "MAT Class Operations completed the approved read-only preparation investigation.",

      data: {
        phase_lock:
          PHASE_LOCK,

        approval_id:
          approval.id,

        tool_key:
          SUPPORTED_TOOL_KEY,

        tool_name:
          EXPECTED_AGENT_TOOL,

        tool_call_count:
          execution.toolNames.length,

        parent_work_item_status_changed:
          false,

        execution_task_created:
          false,

        external_action_executed:
          false,

        business_mutation_executed:
          false,
      },
    });

    return {
      approvalId:
        approval.id,

      taskId:
        task.id,

      assignmentId:
        assignment.id,

      workItemId:
        work.id,

      runId:
        createdRunId,

      agentSlug:
        SUPPORTED_AGENT,

      toolKey:
        SUPPORTED_TOOL_KEY,

      status:
        "completed",

      duplicate:
        false,

      output:
        execution.output,

      parentWorkStatusChanged:
        false,

      executionTaskCreated:
        false,

      externalActionExecuted:
        false,

      businessMutationExecuted:
        false,

      phaseLock:
        PHASE_LOCK,
    };
  } catch (error) {
    const message =
      error instanceof Error
        ? error.message
        : String(
            error,
          );

    const failedAt =
      isoNow();

    if (runId) {
      await supabase
        .from(
          "mat_ai_runs",
        )
        .update({
          status:
            "failed",

          error:
            trimText(
              message,
              4_000,
            ),

          finished_at:
            failedAt,
        })
        .eq(
          "id",
          runId,
        );

      try {
        await recordRunEvent({
          runId,

          taskId:
            task.id,

          agentId:
            agent.id,

          eventType:
            "approved_preparation_failed",

          level:
            "error",

          message:
            "Approved MAT read-only preparation failed.",

          data: {
            phase_lock:
              PHASE_LOCK,

            approval_id:
              approval.id,

            error:
              trimText(
                message,
                2_000,
              ),

            parent_work_item_status_changed:
              false,

            execution_task_created:
              false,

            external_action_executed:
              false,

            business_mutation_executed:
              false,
          },
        });
      } catch {
        // Preserve the original failure.
      }
    }

    await supabase
      .from(
        "mat_ai_task_assignments",
      )
      .update({
        status:
          "waiting",

        result: {
          phase_lock:
            PHASE_LOCK,

          approval_id:
            approval.id,

          last_error:
            trimText(
              message,
              2_000,
            ),

          retryable:
            true,
        },

        updated_at:
          failedAt,
      })
      .eq(
        "id",
        assignment.id,
      )
      .in(
        "status",
        [
          "in_progress",
          "completed",
        ],
      );

    await supabase
      .from(
        "mat_ai_tasks",
      )
      .update({
        status:
          "waiting_approval",

        result:
          null,

        error:
          trimText(
            message,
            4_000,
          ),

        started_at:
          null,

        completed_at:
          null,

        updated_at:
          failedAt,
      })
      .eq(
        "id",
        task.id,
      )
      .in(
        "status",
        [
          "in_progress",
          "completed",
        ],
      );

    throw error;
  }
}
