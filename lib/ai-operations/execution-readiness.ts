import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  loadMatWorkBacklog,
  type MatWorkDomain,
  type MatWorkItem,
  type MatWorkRisk,
} from "@/lib/ai-operations/work-engine";

export type MatExecutionPreparationAccess =
  | "read"
  | "prepare";

export type MatExecutionReadinessState =
  | "preparation_ready"
  | "human_review_required"
  | "not_assigned"
  | "assigned_agent_unavailable"
  | "permission_missing"
  | "permission_insufficient"
  | "permission_requires_approval"
  | "risk_exceeds_agent_ceiling"
  | "unsupported";

type CapabilityRequirement = {
  toolKey:
    string;

  requiredAccess:
    MatExecutionPreparationAccess;

  intent:
    string;
};

type AgentRow = {
  id:
    string;

  slug:
    string;

  name:
    string;

  department:
    string;

  risk_ceiling:
    MatWorkRisk;

  status:
    string;
};

type PermissionRow = {
  tool_key:
    string;

  access_level:
    string;

  requires_approval:
    boolean;

  scope:
    unknown;
};

export type MatExecutionReadiness = {
  workItemId:
    string;

  dedupeKey:
    string | null;

  title:
    string;

  status:
    string;

  domain:
    MatWorkDomain;

  assignedAgentId:
    string | null;

  assignedAgentSlug:
    string | null;

  requiredTool:
    string | null;

  requiredAccess:
    MatExecutionPreparationAccess | null;

  preparationIntent:
    string | null;

  workRisk:
    MatWorkRisk;

  agentRiskCeiling:
    MatWorkRisk | null;

  workApprovalRequired:
    boolean;

  toolApprovalRequired:
    boolean;

  state:
    MatExecutionReadinessState;

  preparationAllowed:
    boolean;

  executionAllowed:
    false;

  executionLock:
    "phase_6d";

  reasons:
    string[];
};

const ACCESS_RANK:
  Record<
    string,
    number
  > = {
  read:
    1,

  prepare:
    2,

  execute:
    3,
};

const RISK_RANK:
  Record<
    MatWorkRisk,
    number
  > = {
  low:
    1,

  medium:
    2,

  high:
    3,

  critical:
    4,
};

const SESSION_HINT =
  /\b(session|lesson|class|zoom|meeting|attendance|schedule|scheduled|booking|completion|close[- ]?out|notes?)\b/i;

const PROGRESS_HINT =
  /\b(progress|report|monthly|engagement report|learning report)\b/i;

const STUDENT_RECORD_HINT =
  /\b(student|learner|engagement|classification|active learner)\b/i;

function textForWorkItem(
  workItem:
    MatWorkItem,
) {
  return [
    workItem.title,
    workItem.description,
    workItem.dedupe_key ||
      "",
  ].join(" ");
}

export function requiredCapabilityForWorkItem(
  workItem:
    Pick<
      MatWorkItem,
      | "domain"
      | "title"
      | "description"
      | "dedupe_key"
    >,
): CapabilityRequirement | null {
  const text =
    [
      workItem.title,
      workItem.description,
      workItem.dedupe_key ||
        "",
    ].join(" ");

  if (
    workItem.domain ===
      "operations" &&
    SESSION_HINT.test(
      text,
    )
  ) {
    return {
      toolKey:
        "session.read",

      requiredAccess:
        "read",

      intent:
        "Inspect the affected session records and establish the correct next action.",
    };
  }

  if (
    workItem.domain ===
    "teaching"
  ) {
    return {
      toolKey:
        "session.read",

      requiredAccess:
        "read",

      intent:
        "Inspect teaching/session evidence before any record change is considered.",
    };
  }

  if (
    workItem.domain ===
      "student_success" &&
    PROGRESS_HINT.test(
      text,
    )
  ) {
    return {
      toolKey:
        "progress.read",

      requiredAccess:
        "read",

      intent:
        "Inspect progress-report evidence and determine what remains unresolved.",
    };
  }

  if (
    workItem.domain ===
      "student_success" &&
    STUDENT_RECORD_HINT.test(
      text,
    )
  ) {
    return {
      toolKey:
        "student.read",

      requiredAccess:
        "read",

      intent:
        "Inspect the student and engagement state before proposing any follow-up.",
    };
  }

  switch (
    workItem.domain
  ) {
    case "student_success":
      return {
        toolKey:
          "student.followup.prepare",

        requiredAccess:
          "prepare",

        intent:
          "Prepare an internal Student Success proposal without contacting the student.",
      };

    case "finance":
      return {
        toolKey:
          "finance.reconcile.prepare",

        requiredAccess:
          "prepare",

        intent:
          "Prepare an internal reconciliation proposal without changing finance records.",
      };

    case "engineering":
      return {
        toolKey:
          "repo.change.prepare",

        requiredAccess:
          "prepare",

        intent:
          "Prepare a repository change proposal without committing or deploying it.",
      };

    case "platform":
      return {
        toolKey:
          "database.change.prepare",

        requiredAccess:
          "prepare",

        intent:
          "Prepare a database/platform change proposal without applying a migration.",
      };

    case "reliability":
      return {
        toolKey:
          "system.health.read",

        requiredAccess:
          "read",

        intent:
          "Inspect production health evidence before proposing remediation.",
      };

    case "growth":
      return {
        toolKey:
          "growth.change.prepare",

        requiredAccess:
          "prepare",

        intent:
          "Prepare a growth change proposal without publishing content.",
      };

    case "communications":
      return {
        toolKey:
          "communication.read",

        requiredAccess:
          "read",

        intent:
          "Inspect communication state before any outbound message is prepared.",
      };

    case "academics":
      return {
        toolKey:
          "course.read",

        requiredAccess:
          "read",

        intent:
          "Inspect academic content before proposing any academic change.",
      };

    case "cross_functional":
      return {
        toolKey:
          "control.task.read",

        requiredAccess:
          "read",

        intent:
          "Inspect the cross-functional work context before further delegation.",
      };

    case "operations":
      return {
        toolKey:
          "session.read",

        requiredAccess:
          "read",

        intent:
          "Inspect operational evidence before any execution is considered.",
      };

    default:
      return null;
  }
}

function scopeIsEmpty(
  scope:
    unknown,
) {
  if (
    scope ===
      null ||
    scope ===
      undefined
  ) {
    return true;
  }

  if (
    typeof scope !==
      "object" ||
    Array.isArray(
      scope,
    )
  ) {
    return false;
  }

  return (
    Object.keys(
      scope as
        Record<
          string,
          unknown
        >,
    ).length ===
    0
  );
}

async function loadAssignedAgent(
  workItem:
    MatWorkItem,
): Promise<AgentRow | null> {
  if (
    !workItem.assigned_agent_id
  ) {
    return null;
  }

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
      "id,slug,name,department,risk_ceiling,status",
    )
    .eq(
      "id",
      workItem.assigned_agent_id,
    )
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not load assigned MAT agent: ${error.message}`,
    );
  }

  return data
    ? data as AgentRow
    : null;
}

async function loadPermission({
  agentId,
  toolKey,
}: {
  agentId:
    string;

  toolKey:
    string;
}): Promise<PermissionRow | null> {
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
      toolKey,
    )
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not load MAT execution permission: ${error.message}`,
    );
  }

  return data
    ? data as PermissionRow
    : null;
}

export async function evaluateMatExecutionReadiness(
  workItem:
    MatWorkItem,
): Promise<MatExecutionReadiness> {
  const requirement =
    requiredCapabilityForWorkItem(
      workItem,
    );

  const base = {
    workItemId:
      workItem.id,

    dedupeKey:
      workItem.dedupe_key,

    title:
      workItem.title,

    status:
      workItem.status,

    domain:
      workItem.domain,

    assignedAgentId:
      workItem.assigned_agent_id,

    requiredTool:
      requirement?.toolKey ||
      null,

    requiredAccess:
      requirement?.requiredAccess ||
      null,

    preparationIntent:
      requirement?.intent ||
      null,

    workRisk:
      workItem.risk_level,

    workApprovalRequired:
      workItem.approval_required,

    executionAllowed:
      false as const,

    executionLock:
      "phase_6d" as const,
  };

  if (
    workItem.status !==
      "assigned" ||
    !workItem.assigned_agent_id
  ) {
    return {
      ...base,

      assignedAgentSlug:
        null,

      agentRiskCeiling:
        null,

      toolApprovalRequired:
        false,

      state:
        "not_assigned",

      preparationAllowed:
        false,

      reasons: [
        "Execution readiness is evaluated only for assigned work items.",
      ],
    };
  }

  if (!requirement) {
    return {
      ...base,

      assignedAgentSlug:
        null,

      agentRiskCeiling:
        null,

      toolApprovalRequired:
        false,

      state:
        "unsupported",

      preparationAllowed:
        false,

      reasons: [
        "No controlled preparation capability is defined for this work item.",
      ],
    };
  }

  const agent =
    await loadAssignedAgent(
      workItem,
    );

  if (
    !agent ||
    agent.status !==
      "active"
  ) {
    return {
      ...base,

      assignedAgentSlug:
        agent?.slug ||
        null,

      agentRiskCeiling:
        agent?.risk_ceiling ||
        null,

      toolApprovalRequired:
        false,

      state:
        "assigned_agent_unavailable",

      preparationAllowed:
        false,

      reasons: [
        "The assigned MAT agent is unavailable or inactive.",
      ],
    };
  }

  if (
    RISK_RANK[
      workItem.risk_level
    ] >
    RISK_RANK[
      agent.risk_ceiling
    ]
  ) {
    return {
      ...base,

      assignedAgentSlug:
        agent.slug,

      agentRiskCeiling:
        agent.risk_ceiling,

      toolApprovalRequired:
        false,

      state:
        "risk_exceeds_agent_ceiling",

      preparationAllowed:
        false,

      reasons: [
        `Work risk ${workItem.risk_level} exceeds ${agent.slug}'s ${agent.risk_ceiling} risk ceiling.`,
      ],
    };
  }

  const permission =
    await loadPermission({
      agentId:
        agent.id,

      toolKey:
        requirement.toolKey,
    });

  if (!permission) {
    return {
      ...base,

      assignedAgentSlug:
        agent.slug,

      agentRiskCeiling:
        agent.risk_ceiling,

      toolApprovalRequired:
        false,

      state:
        "permission_missing",

      preparationAllowed:
        false,

      reasons: [
        `${agent.slug} does not have ${requirement.toolKey}.`,
      ],
    };
  }

  const granted =
    ACCESS_RANK[
      permission.access_level
    ] ||
    0;

  const required =
    ACCESS_RANK[
      requirement.requiredAccess
    ];

  if (
    granted <
    required
  ) {
    return {
      ...base,

      assignedAgentSlug:
        agent.slug,

      agentRiskCeiling:
        agent.risk_ceiling,

      toolApprovalRequired:
        permission.requires_approval,

      state:
        "permission_insufficient",

      preparationAllowed:
        false,

      reasons: [
        `${requirement.toolKey} grants ${permission.access_level}, but ${requirement.requiredAccess} is required.`,
      ],
    };
  }

  if (
    !scopeIsEmpty(
      permission.scope,
    )
  ) {
    return {
      ...base,

      assignedAgentSlug:
        agent.slug,

      agentRiskCeiling:
        agent.risk_ceiling,

      toolApprovalRequired:
        permission.requires_approval,

      state:
        "permission_insufficient",

      preparationAllowed:
        false,

      reasons: [
        "Scoped permissions are fail-closed until explicit scope enforcement is implemented.",
      ],
    };
  }

  if (
    permission.requires_approval
  ) {
    return {
      ...base,

      assignedAgentSlug:
        agent.slug,

      agentRiskCeiling:
        agent.risk_ceiling,

      toolApprovalRequired:
        true,

      state:
        "permission_requires_approval",

      preparationAllowed:
        false,

      reasons: [
        `${requirement.toolKey} itself requires human approval.`,
      ],
    };
  }

  const humanReview =
    workItem.approval_required;

  return {
    ...base,

    assignedAgentSlug:
      agent.slug,

    agentRiskCeiling:
      agent.risk_ceiling,

    toolApprovalRequired:
      false,

    state:
      humanReview
        ? "human_review_required"
        : "preparation_ready",

    preparationAllowed:
      true,

    reasons: [
      requirement.intent,

      humanReview
        ? "The work item is marked for human review before any later execution step."
        : "Controlled preparation is permitted by the assigned agent's existing permission.",

      "Phase 6D explicitly forbids transition to executing.",
    ],
  };
}

export async function evaluateAssignedMatBacklogReadiness(
  limit = 100,
) {
  const backlog =
    await loadMatWorkBacklog(
      limit,
    );

  const assigned =
    backlog
      .filter(
        (
          item,
        ) =>
          item.status ===
          "assigned",
      )
      .map(
        (
          item,
        ) =>
          item as
            MatWorkItem,
      );

  const evaluations =
    [];

  for (
    const workItem
    of assigned
  ) {
    evaluations.push(
      await evaluateMatExecutionReadiness(
        workItem,
      ),
    );
  }

  return {
    considered:
      evaluations.length,

    preparationReady:
      evaluations.filter(
        (
          item,
        ) =>
          item.preparationAllowed,
      ).length,

    humanReviewRequired:
      evaluations.filter(
        (
          item,
        ) =>
          item.state ===
          "human_review_required",
      ).length,

    blocked:
      evaluations.filter(
        (
          item,
        ) =>
          !item.preparationAllowed,
      ).length,

    executionAllowed:
      0,

    phaseLock:
      "phase_6d" as const,

    items:
      evaluations,
  };
}
