import "server-only";

import {
  tool,
} from "@openai/agents";

import {
  z,
} from "zod";

import {
  assertMatAiToolPermission,
} from "@/lib/ai-operations/permissions";

import {
  loadSystemHealthReport,
  type HealthGroup,
  type SystemHealthCheck,
} from "@/lib/system-health";

function compactCheck(
  check: SystemHealthCheck,
) {
  return {
    id:
      check.id,

    group:
      check.group,

    title:
      check.title,

    status:
      check.status,

    count:
      check.count,

    summary:
      check.summary,

    detail:
      check.detail,

    workspace:
      check.href,
  };
}

function groupChecks(
  checks: SystemHealthCheck[],
) {
  const grouped:
    Partial<
      Record<
        HealthGroup,
        ReturnType<
          typeof compactCheck
        >[]
      >
    > = {};

  for (
    const check
    of checks
  ) {
    const list =
      grouped[
        check.group
      ] || [];

    list.push(
      compactCheck(
        check,
      ),
    );

    grouped[
      check.group
    ] = list;
  }

  return grouped;
}

function createSystemHealthTool(
  agentSlug: string,
) {
  return tool({
    name:
      "inspect_mat_system_health",

    description:
      "Read MAT's existing server-side System Health report. Returns infrastructure, automation, CRM/delivery, finance-integrity, and growth/analytics checks with healthy, attention, or failed status. Read-only. Database-backed checks use the configured MAT database; environment-variable checks describe the current server runtime and must not automatically be described as Vercel Production configuration.",

    parameters:
      z.object({
        includeHealthy:
          z.boolean(),
      }),

    async execute({
      includeHealthy,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          "system.health.read",
        requiredAccess:
          "read",
      });

      const report =
        await loadSystemHealthReport();

      const attention =
        report.checks.filter(
          (check) =>
            check.status ===
            "attention",
        );

      const failed =
        report.checks.filter(
          (check) =>
            check.status ===
            "failed",
        );

      const healthy =
        report.checks.filter(
          (check) =>
            check.status ===
            "healthy",
        );

      const returnedChecks =
        includeHealthy
          ? report.checks
          : report.checks.filter(
              (check) =>
                check.status !==
                "healthy",
            );

      return {
        source:
          "MAT server-side System Health report",

        readOnly: true,

        checkedAt:
          report.checkedAt,

        overall:
          report.overall,

        totals:
          report.totals,

        issueSummary: {
          failed:
            failed.length,

          attention:
            attention.length,

          healthy:
            healthy.length,

          returnedChecks:
            returnedChecks.length,
        },

        priorityIssues: [
          ...failed.map(
            compactCheck,
          ),
          ...attention.map(
            compactCheck,
          ),
        ],

        checksByGroup:
          groupChecks(
            returnedChecks,
          ),

        runtimeSemantics: {
          databaseChecks:
            "Database-backed checks reflect the database configured for the current MAT server runtime.",

          environmentChecks:
            "Environment-variable checks report only whether variables are present in the current server runtime. They do not expose secret values.",

          productionCaution:
            "When this tool is run from a local MAT development server connected to production Supabase, database checks can reflect production data while environment-variable checks still reflect the local server environment. Do not label those environment checks as Vercel Production unless the tool itself is running there.",
        },

        evidenceLimits: [
          "This tool reuses MAT's existing System Health logic rather than independently reproducing its checks.",
          "A healthy configuration-presence check confirms presence only, not that the external service itself is operational.",
          "An attention or failed result is an operational signal to investigate; it does not authorize an automatic repair.",
          "No database record, environment variable, deployment setting, session, payment, student record, or communication is modified.",
        ],
      };
    },
  });
}

export function createSystemHealthReadTools(
  agentSlug: string,
) {
  return [
    createSystemHealthTool(
      agentSlug,
    ),
  ];
}
