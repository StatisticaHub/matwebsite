import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  assertMatAiToolPermission,
} from "@/lib/ai-operations/permissions";

import {
  loadMatWorkBacklog,
  transitionMatWorkItem,
  type MatWorkDomain,
  type MatWorkItem,
} from "@/lib/ai-operations/work-engine";

type AgentRow = {
  id: string;
  slug: string;
  name: string;
  department: string;
};

type PlanningResult = {
  considered:
    number;

  planned:
    number;

  assigned:
    number;

  skipped:
    number;

  errors:
    string[];

  assignments:
    Array<{
      workItemId:
        string;

      title:
        string;

      agentSlug:
        string;
    }>;
};

const DOMAIN_OWNER:
  Record<
    MatWorkDomain,
    string
  > = {
  operations:
    "chief-operations",

  student_success:
    "student-success",

  teaching:
    "class-operations",

  academics:
    "course-architect",

  growth:
    "growth-seo",

  finance:
    "finance-bi",

  engineering:
    "engineering",

  platform:
    "database",

  reliability:
    "security-reliability",

  communications:
    "communications",

  cross_functional:
    "chief-operations",
};

const CLASS_OPERATIONS_HINT =
  /\b(session|lesson|class|zoom|meeting|attendance|schedule|scheduled|booking|completion|close[- ]?out|notes?)\b/i;

function selectOwnerSlug(
  workItem:
    MatWorkItem,
) {
  if (
    workItem.domain ===
      "operations" &&
    CLASS_OPERATIONS_HINT.test(
      [
        workItem.title,
        workItem.description,
        workItem.dedupe_key ||
          "",
      ].join(" "),
    )
  ) {
    return "class-operations";
  }

  return DOMAIN_OWNER[
    workItem.domain
  ];
}

async function loadActiveAgents(
  slugs:
    string[],
) {
  const supabase =
    createAdminClient();

  const uniqueSlugs =
    Array.from(
      new Set(slugs),
    );

  const {
    data,
    error,
  } = await supabase
    .from(
      "mat_ai_agents",
    )
    .select(
      "id,slug,name,department",
    )
    .eq(
      "status",
      "active",
    )
    .in(
      "slug",
      uniqueSlugs,
    );

  if (error) {
    throw new Error(
      `Could not load MAT agents for planning: ${error.message}`,
    );
  }

  return new Map(
    (
      data ||
      []
    ).map(
      (agent) => [
        agent.slug,
        agent as AgentRow,
      ],
    ),
  );
}

export function routeMatWorkItem(
  workItem:
    Pick<
      MatWorkItem,
      | "domain"
      | "title"
      | "description"
      | "dedupe_key"
    >,
) {
  return selectOwnerSlug(
    workItem as
      MatWorkItem,
  );
}

export async function planAndAssignMatBacklog(
  limit = 50,
): Promise<PlanningResult> {
  await assertMatAiToolPermission({
    agentSlug:
      "chief-operations",

    toolKey:
      "control.task.delegate",

    requiredAccess:
      "execute",
  });

  const backlog =
    await loadMatWorkBacklog(
      limit,
    );

  const candidates =
    backlog
      .filter(
        (
          item,
        ) =>
          item.status ===
            "discovered" ||
          item.status ===
            "planned",
      )
      .map(
        (item) =>
          item as
            MatWorkItem,
      );

  if (
    candidates.length ===
    0
  ) {
    return {
      considered:
        0,

      planned:
        0,

      assigned:
        0,

      skipped:
        0,

      errors:
        [],

      assignments:
        [],
    };
  }

  const ownerSlugs =
    candidates.map(
      selectOwnerSlug,
    );

  const agents =
    await loadActiveAgents(
      ownerSlugs,
    );

  const result:
    PlanningResult = {
    considered:
      candidates.length,

    planned:
      0,

    assigned:
      0,

    skipped:
      0,

    errors:
      [],

    assignments:
      [],
  };

  for (
    const workItem
    of candidates
  ) {
    const ownerSlug =
      selectOwnerSlug(
        workItem,
      );

    const agent =
      agents.get(
        ownerSlug,
      );

    if (!agent) {
      result.skipped +=
        1;

      result.errors.push(
        `No active MAT agent available for ${workItem.id}: ${ownerSlug}`,
      );

      continue;
    }

    try {
      if (
        workItem.status ===
        "discovered"
      ) {
        await transitionMatWorkItem({
          workItemId:
            workItem.id,

          toStatus:
            "planned",

          actorType:
            "agent",

          actorKey:
            "chief-operations",

          note:
            `Chief Operations planned this work item for ${agent.name}.`,

          data: {
            planning_mode:
              "deterministic-routing-v1",

            selected_agent_slug:
              agent.slug,

            selected_agent_name:
              agent.name,

            external_action_executed:
              false,
          },
        });

        result.planned +=
          1;
      }

      await transitionMatWorkItem({
        workItemId:
          workItem.id,

        toStatus:
          "assigned",

        assignedAgentId:
          agent.id,

        actorType:
          "agent",

        actorKey:
          "chief-operations",

        note:
          `Chief Operations assigned this work item to ${agent.name}.`,

        data: {
          assignment_mode:
            "deterministic-routing-v1",

          selected_agent_slug:
            agent.slug,

          selected_agent_name:
            agent.name,

          selected_agent_department:
            agent.department,

          execution_authorised:
            false,

          external_action_executed:
            false,
        },
      });

      result.assigned +=
        1;

      result.assignments.push({
        workItemId:
          workItem.id,

        title:
          workItem.title,

        agentSlug:
          agent.slug,
      });
    } catch (error) {
      result.errors.push(
        error instanceof Error
          ? `${workItem.id}: ${error.message}`
          : `${workItem.id}: unknown planning error`,
      );
    }
  }

  return result;
}
