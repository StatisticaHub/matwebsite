import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

export type MatAiAccessLevel =
  | "read"
  | "prepare"
  | "execute";

const ACCESS_RANK: Record<
  MatAiAccessLevel,
  number
> = {
  read: 1,
  prepare: 2,
  execute: 3,
};

type PermissionRow = {
  tool_key: string;
  access_level: string;
  requires_approval: boolean;
  scope: unknown;
};

function isEmptyScope(
  scope: unknown,
) {
  if (
    scope === null ||
    scope === undefined
  ) {
    return true;
  }

  if (
    typeof scope !==
      "object" ||
    Array.isArray(scope)
  ) {
    return false;
  }

  return (
    Object.keys(
      scope as Record<
        string,
        unknown
      >,
    ).length === 0
  );
}

export async function assertMatAiToolPermission({
  agentSlug,
  toolKey,
  requiredAccess = "read",
}: {
  agentSlug: string;
  toolKey: string;
  requiredAccess?: MatAiAccessLevel;
}) {
  const supabase =
    createAdminClient();

  const {
    data: agent,
    error: agentError,
  } = await supabase
    .from("mat_ai_agents")
    .select(
      "id,slug,name,status",
    )
    .eq(
      "slug",
      agentSlug,
    )
    .maybeSingle();

  if (
    agentError ||
    !agent
  ) {
    throw new Error(
      `MAT AI permission denied: agent "${agentSlug}" is unavailable.`,
    );
  }

  if (
    agent.status !==
    "active"
  ) {
    throw new Error(
      `MAT AI permission denied: agent "${agentSlug}" is not active.`,
    );
  }

  const {
    data: permission,
    error: permissionError,
  } = await supabase
    .from(
      "mat_ai_tool_permissions",
    )
    .select(
      "tool_key,access_level,requires_approval,scope",
    )
    .eq(
      "agent_id",
      agent.id,
    )
    .eq(
      "tool_key",
      toolKey,
    )
    .maybeSingle();

  if (
    permissionError ||
    !permission
  ) {
    throw new Error(
      `MAT AI permission denied: "${agentSlug}" does not have "${toolKey}".`,
    );
  }

  const row =
    permission as PermissionRow;

  const granted =
    ACCESS_RANK[
      row.access_level as
        MatAiAccessLevel
    ];

  const required =
    ACCESS_RANK[
      requiredAccess
    ];

  if (
    !granted ||
    granted < required
  ) {
    throw new Error(
      `MAT AI permission denied: "${toolKey}" requires ${requiredAccess} access.`,
    );
  }

  if (
    row.requires_approval
  ) {
    throw new Error(
      `MAT AI permission denied: "${toolKey}" requires human approval and cannot execute automatically.`,
    );
  }

  /*
   * Phase 4A starts with unscoped read permissions.
   *
   * Fail closed if a future permission introduces
   * resource scoping before scope enforcement is
   * deliberately implemented here.
   */
  if (
    !isEmptyScope(
      row.scope,
    )
  ) {
    throw new Error(
      `MAT AI permission denied: scoped permission "${toolKey}" requires explicit scope enforcement.`,
    );
  }

  return {
    agentId:
      agent.id as string,

    agentSlug:
      agent.slug as string,

    agentName:
      agent.name as string,

    toolKey:
      row.tool_key,

    accessLevel:
      row.access_level as
        MatAiAccessLevel,
  };
}
