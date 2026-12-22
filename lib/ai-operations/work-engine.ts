import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

export const MAT_WORK_STATUSES = [
  "discovered",
  "planned",
  "assigned",
  "executing",
  "validating",
  "completed",
  "monitoring",
  "blocked",
  "cancelled",
] as const;

export type MatWorkStatus =
  (typeof MAT_WORK_STATUSES)[number];

export const MAT_WORK_PRIORITIES = [
  "low",
  "normal",
  "high",
  "urgent",
] as const;

export type MatWorkPriority =
  (typeof MAT_WORK_PRIORITIES)[number];

export const MAT_WORK_DOMAINS = [
  "operations",
  "student_success",
  "teaching",
  "academics",
  "growth",
  "finance",
  "engineering",
  "platform",
  "reliability",
  "communications",
  "cross_functional",
] as const;

export type MatWorkDomain =
  (typeof MAT_WORK_DOMAINS)[number];

export type MatWorkRisk =
  | "low"
  | "medium"
  | "high"
  | "critical";

export type MatWorkSource =
  | "manual"
  | "schedule"
  | "agent"
  | "system"
  | "signal";

export type MatWorkActorType =
  | "human"
  | "agent"
  | "schedule"
  | "system";

export type MatWorkItem = {
  id: string;

  parent_work_item_id:
    | string
    | null;

  originating_task_id:
    | string
    | null;

  execution_task_id:
    | string
    | null;

  assigned_agent_id:
    | string
    | null;

  source:
    MatWorkSource;

  source_key:
    | string
    | null;

  dedupe_key:
    | string
    | null;

  title:
    string;

  description:
    string;

  domain:
    MatWorkDomain;

  status:
    MatWorkStatus;

  priority:
    MatWorkPriority;

  priority_score:
    number;

  risk_level:
    MatWorkRisk;

  approval_required:
    boolean;

  blocked_reason:
    | string
    | null;

  evidence:
    Record<
      string,
      unknown
    >;

  context:
    Record<
      string,
      unknown
    >;

  result:
    Record<
      string,
      unknown
    >;

  discovered_at:
    string;

  planned_at:
    | string
    | null;

  assigned_at:
    | string
    | null;

  started_at:
    | string
    | null;

  validation_started_at:
    | string
    | null;

  completed_at:
    | string
    | null;

  monitoring_started_at:
    | string
    | null;

  next_review_at:
    | string
    | null;

  last_checked_at:
    | string
    | null;

  created_at:
    string;

  updated_at:
    string;
};

const ACTIVE_STATUSES:
  MatWorkStatus[] = [
    "discovered",
    "planned",
    "assigned",
    "executing",
    "validating",
    "monitoring",
    "blocked",
  ];

export const MAT_WORK_TRANSITIONS:
  Record<
    MatWorkStatus,
    readonly MatWorkStatus[]
  > = {
  discovered: [
    "planned",
    "blocked",
    "cancelled",
  ],

  planned: [
    "assigned",
    "blocked",
    "cancelled",
  ],

  assigned: [
    "executing",
    "blocked",
    "cancelled",
  ],

  executing: [
    "validating",
    "blocked",
    "cancelled",
  ],

  validating: [
    "completed",
    "monitoring",
    "executing",
    "blocked",
  ],

  completed: [
    "monitoring",
  ],

  monitoring: [
    "completed",
    "planned",
    "blocked",
    "cancelled",
  ],

  blocked: [
    "planned",
    "assigned",
    "cancelled",
  ],

  cancelled: [],
};

type DiscoverInput = {
  title:
    string;

  description:
    string;

  domain?:
    MatWorkDomain;

  priority?:
    MatWorkPriority;

  priorityScore?:
    number;

  riskLevel?:
    MatWorkRisk;

  approvalRequired?:
    boolean;

  source?:
    MatWorkSource;

  sourceKey?:
    | string
    | null;

  dedupeKey?:
    | string
    | null;

  originatingTaskId?:
    | string
    | null;

  parentWorkItemId?:
    | string
    | null;

  evidence?:
    Record<
      string,
      unknown
    >;

  context?:
    Record<
      string,
      unknown
    >;
};

type TransitionInput = {
  workItemId:
    string;

  toStatus:
    MatWorkStatus;

  actorType:
    MatWorkActorType;

  actorKey?:
    | string
    | null;

  note?:
    | string
    | null;

  data?:
    Record<
      string,
      unknown
    >;

  assignedAgentId?:
    | string
    | null;

  executionTaskId?:
    | string
    | null;

  nextReviewAt?:
    | string
    | null;

  blockedReason?:
    | string
    | null;

  result?:
    Record<
      string,
      unknown
    >;
};

function nowIso() {
  return new Date()
    .toISOString();
}

function cleanRequired(
  value: string,
  label: string,
) {
  const cleaned =
    value.trim();

  if (!cleaned) {
    throw new Error(
      `${label} is required.`,
    );
  }

  return cleaned;
}

function clampPriorityScore(
  value:
    | number
    | undefined,
) {
  if (
    value === undefined ||
    !Number.isFinite(value)
  ) {
    return 50;
  }

  return Math.max(
    0,
    Math.min(
      100,
      Math.round(value),
    ),
  );
}

function actorTypeForSource(
  source:
    MatWorkSource,
): MatWorkActorType {
  if (
    source ===
    "manual"
  ) {
    return "human";
  }

  if (
    source ===
    "agent"
  ) {
    return "agent";
  }

  if (
    source ===
    "schedule"
  ) {
    return "schedule";
  }

  return "system";
}

function transitionTimestamps(
  status:
    MatWorkStatus,
  at: string,
) {
  switch (status) {
    case "planned":
      return {
        planned_at:
          at,
      };

    case "assigned":
      return {
        assigned_at:
          at,
      };

    case "executing":
      return {
        started_at:
          at,
      };

    case "validating":
      return {
        validation_started_at:
          at,
      };

    case "completed":
      return {
        completed_at:
          at,
      };

    case "monitoring":
      return {
        monitoring_started_at:
          at,
      };

    default:
      return {};
  }
}

async function findActiveByDedupeKey(
  dedupeKey:
    string,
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
    .select("*")
    .eq(
      "dedupe_key",
      dedupeKey,
    )
    .in(
      "status",
      ACTIVE_STATUSES,
    )
    .limit(1)
    .maybeSingle();

  if (error) {
    throw new Error(
      `Could not check MAT work-item deduplication: ${error.message}`,
    );
  }

  return data
    ? data as MatWorkItem
    : null;
}

export async function discoverMatWorkItem(
  input:
    DiscoverInput,
) {
  const supabase =
    createAdminClient();

  const title =
    cleanRequired(
      input.title,
      "Work item title",
    );

  const description =
    cleanRequired(
      input.description,
      "Work item description",
    );

  const source =
    input.source ||
    "system";

  const dedupeKey =
    input.dedupeKey
      ?.trim() ||
    null;

  if (dedupeKey) {
    const existing =
      await findActiveByDedupeKey(
        dedupeKey,
      );

    if (existing) {
      return {
        created:
          false,

        workItem:
          existing,
      };
    }
  }

  const now =
    nowIso();

  const {
    data: created,
    error: createError,
  } = await supabase
    .from(
      "mat_ai_work_items",
    )
    .insert({
      parent_work_item_id:
        input.parentWorkItemId ||
        null,

      originating_task_id:
        input.originatingTaskId ||
        null,

      source,

      source_key:
        input.sourceKey
          ?.trim() ||
        null,

      dedupe_key:
        dedupeKey,

      title,

      description,

      domain:
        input.domain ||
        "operations",

      status:
        "discovered",

      priority:
        input.priority ||
        "normal",

      priority_score:
        clampPriorityScore(
          input.priorityScore,
        ),

      risk_level:
        input.riskLevel ||
        "low",

      approval_required:
        input.approvalRequired ||
        false,

      evidence:
        input.evidence ||
        {},

      context:
        input.context ||
        {},

      discovered_at:
        now,

      created_at:
        now,

      updated_at:
        now,
    })
    .select("*")
    .single();

  if (
    createError ||
    !created
  ) {
    if (
      dedupeKey &&
      createError?.code ===
        "23505"
    ) {
      const concurrent =
        await findActiveByDedupeKey(
          dedupeKey,
        );

      if (concurrent) {
        return {
          created:
            false,

          workItem:
            concurrent,
        };
      }
    }

    throw new Error(
      `Could not create MAT work item: ${
        createError?.message ||
        "unknown error"
      }`,
    );
  }

  const {
    error: eventError,
  } = await supabase
    .from(
      "mat_ai_work_item_events",
    )
    .insert({
      work_item_id:
        created.id,

      event_type:
        "discovered",

      from_status:
        null,

      to_status:
        "discovered",

      actor_type:
        actorTypeForSource(
          source,
        ),

      actor_key:
        input.sourceKey ||
        null,

      note:
        "Work item discovered.",

      data: {
        source,
      },
    });

  if (eventError) {
    await supabase
      .from(
        "mat_ai_work_items",
      )
      .delete()
      .eq(
        "id",
        created.id,
      );

    throw new Error(
      `MAT work-item discovery could not be fully recorded: ${eventError.message}`,
    );
  }

  return {
    created:
      true,

    workItem:
      created as MatWorkItem,
  };
}

export async function transitionMatWorkItem(
  input:
    TransitionInput,
) {
  const supabase =
    createAdminClient();

  const {
    data: current,
    error: currentError,
  } = await supabase
    .from(
      "mat_ai_work_items",
    )
    .select("*")
    .eq(
      "id",
      input.workItemId,
    )
    .maybeSingle();

  if (currentError) {
    throw new Error(
      `Could not load MAT work item: ${currentError.message}`,
    );
  }

  if (!current) {
    throw new Error(
      `MAT work item not found: ${input.workItemId}`,
    );
  }

  const workItem =
    current as MatWorkItem;

  const allowed =
    MAT_WORK_TRANSITIONS[
      workItem.status
    ];

  if (
    !allowed.includes(
      input.toStatus,
    )
  ) {
    throw new Error(
      `Invalid MAT work transition: ${workItem.status} → ${input.toStatus}`,
    );
  }

  const now =
    nowIso();

  const update = {
    status:
      input.toStatus,

    updated_at:
      now,

    last_checked_at:
      now,

    ...transitionTimestamps(
      input.toStatus,
      now,
    ),

    ...(input.assignedAgentId !==
    undefined
      ? {
          assigned_agent_id:
            input.assignedAgentId,
        }
      : {}),

    ...(input.executionTaskId !==
    undefined
      ? {
          execution_task_id:
            input.executionTaskId,
        }
      : {}),

    ...(input.nextReviewAt !==
    undefined
      ? {
          next_review_at:
            input.nextReviewAt,
        }
      : {}),

    ...(input.blockedReason !==
    undefined
      ? {
          blocked_reason:
            input.blockedReason,
        }
      : {}),

    ...(input.result !==
    undefined
      ? {
          result:
            input.result,
        }
      : {}),
  };

  const {
    data: transitioned,
    error: transitionError,
  } = await supabase
    .from(
      "mat_ai_work_items",
    )
    .update(update)
    .eq(
      "id",
      input.workItemId,
    )
    .eq(
      "status",
      workItem.status,
    )
    .select("*")
    .maybeSingle();

  if (transitionError) {
    throw new Error(
      `Could not transition MAT work item: ${transitionError.message}`,
    );
  }

  if (!transitioned) {
    throw new Error(
      "MAT work item changed concurrently; reload before retrying.",
    );
  }

  const {
    error: eventError,
  } = await supabase
    .from(
      "mat_ai_work_item_events",
    )
    .insert({
      work_item_id:
        workItem.id,

      event_type:
        "status_transition",

      from_status:
        workItem.status,

      to_status:
        input.toStatus,

      actor_type:
        input.actorType,

      actor_key:
        input.actorKey ||
        null,

      note:
        input.note ||
        null,

      data:
        input.data ||
        {},
    });

  if (eventError) {
    throw new Error(
      `Work item transitioned but its lifecycle event could not be recorded: ${eventError.message}`,
    );
  }

  return transitioned as MatWorkItem;
}

export async function loadMatWorkBacklog(
  limit = 100,
) {
  const supabase =
    createAdminClient();

  const safeLimit =
    Math.max(
      1,
      Math.min(
        500,
        Math.round(
          limit,
        ),
      ),
    );

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_work_items",
    )
    .select(
      "*,assigned_agent:mat_ai_agents(id,slug,name,department)",
    )
    .in(
      "status",
      ACTIVE_STATUSES,
    )
    .order(
      "priority_score",
      {
        ascending:
          false,
      },
    )
    .order(
      "created_at",
      {
        ascending:
          true,
      },
    )
    .limit(
      safeLimit,
    );

  if (error) {
    throw new Error(
      `Could not load MAT work backlog: ${error.message}`,
    );
  }

  return data || [];
}

export async function loadMatWorkItemEvents(
  workItemId:
    string,
) {
  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_work_item_events",
    )
    .select("*")
    .eq(
      "work_item_id",
      workItemId,
    )
    .order(
      "created_at",
      {
        ascending:
          true,
      },
    );

  if (error) {
    throw new Error(
      `Could not load MAT work-item history: ${error.message}`,
    );
  }

  return data || [];
}
