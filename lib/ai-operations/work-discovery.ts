import "server-only";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  discoverMatWorkItem,
  MAT_WORK_DOMAINS,
  MAT_WORK_PRIORITIES,
  type MatWorkDomain,
  type MatWorkPriority,
  type MatWorkRisk,
} from "@/lib/ai-operations/work-engine";

const BLOCK_START =
  "MAT_WORK_CANDIDATES_JSON_START";

const BLOCK_END =
  "MAT_WORK_CANDIDATES_JSON_END";

const MAX_CANDIDATES =
  8;

const ALLOWED_RISKS =
  new Set<MatWorkRisk>([
    "low",
    "medium",
    "high",
    "critical",
  ]);

type RawCandidate = {
  dedupe_key?:
    unknown;

  title?:
    unknown;

  description?:
    unknown;

  domain?:
    unknown;

  priority?:
    unknown;

  priority_score?:
    unknown;

  risk_level?:
    unknown;

  evidence?:
    unknown;

  recommended_next_step?:
    unknown;

  requires_human_review?:
    unknown;
};

type ValidCandidate = {
  dedupeKey:
    string;

  title:
    string;

  description:
    string;

  domain:
    MatWorkDomain;

  priority:
    MatWorkPriority;

  priorityScore:
    number;

  riskLevel:
    MatWorkRisk;

  evidence:
    string[];

  recommendedNextStep:
    string | null;

  requiresHumanReview:
    boolean;
};

type SyncInput = {
  taskId:
    string;

  dateKey:
    string;

  scheduleId:
    string;
};

function textValue(
  value: unknown,
  max: number,
) {
  if (
    typeof value !==
    "string"
  ) {
    return null;
  }

  const cleaned =
    value
      .replace(
        /\s+/g,
        " ",
      )
      .trim();

  if (!cleaned) {
    return null;
  }

  return cleaned.slice(
    0,
    max,
  );
}

function priorityScore(
  value: unknown,
) {
  if (
    typeof value !==
      "number" ||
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

function validDomain(
  value: unknown,
): MatWorkDomain {
  if (
    typeof value ===
      "string" &&
    (
      MAT_WORK_DOMAINS as
        readonly string[]
    ).includes(value)
  ) {
    return value as MatWorkDomain;
  }

  return "operations";
}

function validPriority(
  value: unknown,
): MatWorkPriority {
  if (
    typeof value ===
      "string" &&
    (
      MAT_WORK_PRIORITIES as
        readonly string[]
    ).includes(value)
  ) {
    return value as MatWorkPriority;
  }

  return "normal";
}

function validRisk(
  value: unknown,
): MatWorkRisk {
  if (
    typeof value ===
      "string" &&
    ALLOWED_RISKS.has(
      value as MatWorkRisk,
    )
  ) {
    return value as MatWorkRisk;
  }

  return "low";
}

function normaliseEvidence(
  value: unknown,
) {
  if (
    !Array.isArray(value)
  ) {
    return [];
  }

  return value
    .map(
      (item) =>
        textValue(
          item,
          500,
        ),
    )
    .filter(
      (
        item,
      ): item is string =>
        Boolean(item),
    )
    .slice(
      0,
      10,
    );
}

function normaliseCandidate(
  raw: RawCandidate,
): ValidCandidate | null {
  const dedupeKey =
    textValue(
      raw.dedupe_key,
      160,
    )
      ?.toLowerCase() ||
    null;

  const title =
    textValue(
      raw.title,
      180,
    );

  const description =
    textValue(
      raw.description,
      2000,
    );

  if (
    !dedupeKey ||
    !title ||
    !description
  ) {
    return null;
  }

  if (
    !/^[a-z0-9][a-z0-9:._/-]{2,159}$/.test(
      dedupeKey,
    )
  ) {
    return null;
  }

  return {
    dedupeKey,

    title,

    description,

    domain:
      validDomain(
        raw.domain,
      ),

    priority:
      validPriority(
        raw.priority,
      ),

    priorityScore:
      priorityScore(
        raw.priority_score,
      ),

    riskLevel:
      validRisk(
        raw.risk_level,
      ),

    evidence:
      normaliseEvidence(
        raw.evidence,
      ),

    recommendedNextStep:
      textValue(
        raw.recommended_next_step,
        1000,
      ),

    requiresHumanReview:
      raw.requires_human_review ===
      true,
  };
}

export function extractMatWorkCandidates(
  output: string,
) {
  const start =
    output.indexOf(
      BLOCK_START,
    );

  const end =
    output.indexOf(
      BLOCK_END,
    );

  if (
    start < 0 ||
    end < 0 ||
    end <= start
  ) {
    return {
      found:
        false,

      candidates:
        [] as ValidCandidate[],

      error:
        null as string | null,
    };
  }

  const rawJson =
    output
      .slice(
        start +
          BLOCK_START.length,
        end,
      )
      .trim()
      .replace(
        /^```json\s*/i,
        "",
      )
      .replace(
        /```$/i,
        "",
      )
      .trim();

  try {
    const parsed:
      unknown =
        JSON.parse(
          rawJson,
        );

    if (
      !Array.isArray(
        parsed,
      )
    ) {
      return {
        found:
          true,

        candidates:
          [] as ValidCandidate[],

        error:
          "Work candidate payload was not an array.",
      };
    }

    const candidates =
      parsed
        .slice(
          0,
          MAX_CANDIDATES,
        )
        .map(
          (item) =>
            item &&
            typeof item ===
              "object"
              ? normaliseCandidate(
                  item as
                    RawCandidate,
                )
              : null,
        )
        .filter(
          (
            item,
          ): item is ValidCandidate =>
            Boolean(item),
        );

    return {
      found:
        true,

      candidates,

      error:
        null as string | null,
    };
  } catch (error) {
    return {
      found:
        true,

      candidates:
        [] as ValidCandidate[],

      error:
        error instanceof Error
          ? error.message
          : "Could not parse work candidates.",
    };
  }
}

export async function syncDailyWorkCandidates(
  input: SyncInput,
) {
  const supabase =
    createAdminClient();

  const {
    data: task,
    error: taskError,
  } = await supabase
    .from(
      "mat_ai_tasks",
    )
    .select(
      "id,result",
    )
    .eq(
      "id",
      input.taskId,
    )
    .maybeSingle();

  if (taskError) {
    throw new Error(
      `Could not load daily MAT task for backlog discovery: ${taskError.message}`,
    );
  }

  if (!task) {
    return {
      found:
        false,

      candidateCount:
        0,

      createdCount:
        0,

      existingCount:
        0,

      invalidCount:
        0,

      error:
        "Daily task was not found.",
    };
  }

  const result =
    task.result &&
    typeof task.result ===
      "object"
      ? task.result as
          Record<
            string,
            unknown
          >
      : {};

  const output =
    typeof result.output ===
      "string"
      ? result.output
      : null;

  if (!output) {
    return {
      found:
        false,

      candidateCount:
        0,

      createdCount:
        0,

      existingCount:
        0,

      invalidCount:
        0,

      error:
        null as string | null,
    };
  }

  const extraction =
    extractMatWorkCandidates(
      output,
    );

  if (
    !extraction.found
  ) {
    return {
      found:
        false,

      candidateCount:
        0,

      createdCount:
        0,

      existingCount:
        0,

      invalidCount:
        0,

      error:
        null as string | null,
    };
  }

  if (
    extraction.error
  ) {
    console.error(
      "MAT daily work discovery parse error:",
      extraction.error,
    );

    return {
      found:
        true,

      candidateCount:
        0,

      createdCount:
        0,

      existingCount:
        0,

      invalidCount:
        0,

      error:
        extraction.error,
    };
  }

  let createdCount =
    0;

  let existingCount =
    0;

  const errors:
    string[] = [];

  for (
    const candidate
    of extraction.candidates
  ) {
    try {
      const discovered =
        await discoverMatWorkItem({
          title:
            candidate.title,

          description:
            candidate.description,

          domain:
            candidate.domain,

          priority:
            candidate.priority,

          priorityScore:
            candidate.priorityScore,

          riskLevel:
            candidate.riskLevel,

          approvalRequired:
            candidate.requiresHumanReview ||
            candidate.riskLevel ===
              "high" ||
            candidate.riskLevel ===
              "critical",

          source:
            "schedule",

          sourceKey:
            "daily-mat-operations",

          dedupeKey:
            candidate.dedupeKey,

          originatingTaskId:
            input.taskId,

          evidence: {
            facts:
              candidate.evidence,

            recommended_next_step:
              candidate.recommendedNextStep,

            daily_task_id:
              input.taskId,

            daily_date_key:
              input.dateKey,
          },

          context: {
            discovered_by:
              "daily_mat_operations",

            schedule_id:
              input.scheduleId,

            requires_human_review:
              candidate.requiresHumanReview,

            external_action_executed:
              false,
          },
        });

      if (
        discovered.created
      ) {
        createdCount +=
          1;
      } else {
        existingCount +=
          1;
      }
    } catch (error) {
      errors.push(
        error instanceof Error
          ? error.message
          : "Unknown backlog discovery error.",
      );
    }
  }

  if (
    errors.length
  ) {
    console.error(
      "MAT daily work discovery persistence errors:",
      errors,
    );
  }

  return {
    found:
      true,

    candidateCount:
      extraction
        .candidates
        .length,

    createdCount,

    existingCount,

    invalidCount:
      Math.max(
        0,
        MAX_CANDIDATES -
          extraction
            .candidates
            .length,
      ) === MAX_CANDIDATES
        ? 0
        : 0,

    error:
      errors.length
        ? errors.join(
            " | ",
          )
        : null,
  };
}
