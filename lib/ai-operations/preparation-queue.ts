import "server-only";

import {
  evaluateAssignedMatBacklogReadiness,
  type MatExecutionReadiness,
} from "@/lib/ai-operations/execution-readiness";

export type MatPreparationKind =
  | "investigation"
  | "proposal";

export type MatPreparationQueueState =
  | "awaiting_human_review"
  | "ready_for_internal_preparation";

export type MatPreparationQueueItem = {
  queueKey:
    string;

  workItemId:
    string;

  workDedupeKey:
    string | null;

  title:
    string;

  domain:
    string;

  riskLevel:
    "low"
    | "medium"
    | "high"
    | "critical";

  assignedAgentSlug:
    string;

  requiredTool:
    string;

  requiredAccess:
    "read" | "prepare";

  preparationKind:
    MatPreparationKind;

  preparationIntent:
    string;

  queueState:
    MatPreparationQueueState;

  workApprovalRequired:
    boolean;

  toolApprovalRequired:
    boolean;

  externalActionAllowed:
    false;

  businessMutationAllowed:
    false;

  executionAllowed:
    false;

  phaseLock:
    "phase_6d";
};

export type MatPreparationQueuePreview = {
  considered:
    number;

  queued:
    number;

  awaitingHumanReview:
    number;

  readyForInternalPreparation:
    number;

  executionAllowed:
    0;

  persisted:
    false;

  phaseLock:
    "phase_6d";

  items:
    MatPreparationQueueItem[];
};

function queueKeyFor(
  item:
    MatExecutionReadiness,
) {
  const tool =
    item.requiredTool ||
    "unknown";

  return [
    "phase6d",
    "prepare",
    item.workItemId,
    tool,
  ].join(":");
}

function preparationKindFor(
  item:
    MatExecutionReadiness,
): MatPreparationKind {
  return item.requiredAccess ===
    "prepare"
    ? "proposal"
    : "investigation";
}

function queueStateFor(
  item:
    MatExecutionReadiness,
): MatPreparationQueueState {
  return (
    item.workApprovalRequired ||
    item.toolApprovalRequired
  )
    ? "awaiting_human_review"
    : "ready_for_internal_preparation";
}

export function buildMatPreparationQueueFromReadiness(
  readiness: {
    items:
      MatExecutionReadiness[];
  },
): MatPreparationQueuePreview {
  const items:
    MatPreparationQueueItem[] =
      [];

  for (
    const item
    of readiness.items
  ) {
    if (
      !item.preparationAllowed
    ) {
      continue;
    }

    if (
      !item.assignedAgentSlug ||
      !item.requiredTool ||
      !item.requiredAccess ||
      !item.preparationIntent
    ) {
      continue;
    }

    items.push({
      queueKey:
        queueKeyFor(
          item,
        ),

      workItemId:
        item.workItemId,

      workDedupeKey:
        item.dedupeKey,

      title:
        item.title,

      domain:
        item.domain,

      riskLevel:
        item.workRisk,

      assignedAgentSlug:
        item.assignedAgentSlug,

      requiredTool:
        item.requiredTool,

      requiredAccess:
        item.requiredAccess,

      preparationKind:
        preparationKindFor(
          item,
        ),

      preparationIntent:
        item.preparationIntent,

      queueState:
        queueStateFor(
          item,
        ),

      workApprovalRequired:
        item.workApprovalRequired,

      toolApprovalRequired:
        item.toolApprovalRequired,

      externalActionAllowed:
        false,

      businessMutationAllowed:
        false,

      executionAllowed:
        false,

      phaseLock:
        "phase_6d",
    });
  }

  return {
    considered:
      readiness.items.length,

    queued:
      items.length,

    awaitingHumanReview:
      items.filter(
        (
          item,
        ) =>
          item.queueState ===
          "awaiting_human_review",
      ).length,

    readyForInternalPreparation:
      items.filter(
        (
          item,
        ) =>
          item.queueState ===
          "ready_for_internal_preparation",
      ).length,

    executionAllowed:
      0,

    persisted:
      false,

    phaseLock:
      "phase_6d",

    items,
  };
}

export async function buildAssignedMatPreparationQueue(
  limit = 100,
) {
  const readiness =
    await evaluateAssignedMatBacklogReadiness(
      limit,
    );

  return buildMatPreparationQueueFromReadiness(
    readiness,
  );
}
