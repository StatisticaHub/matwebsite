import "server-only";

import {
  Runner,
} from "@openai/agents";

import {
  matChiefOperationsAgent,
} from "@/lib/ai-operations/agents";

export type MatSpecialistConsultation = {
  toolName: string;
  callId: string | null;
  input: string | null;
  output: string | null;
};

export type MatOperationsResult = {
  output: string;
  responseId: string | null;
  consultations: MatSpecialistConsultation[];
};

function normaliseOutput(
  value: unknown,
) {
  if (typeof value === "string") {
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
    return String(value);
  }
}

function parseToolInput(
  value: unknown,
) {
  if (typeof value !== "string") {
    return null;
  }

  try {
    const parsed =
      JSON.parse(value) as {
        input?: unknown;
      };

    return typeof parsed.input ===
      "string"
      ? parsed.input
      : value;
  } catch {
    return value;
  }
}

function extractConsultations(
  items: readonly unknown[],
): MatSpecialistConsultation[] {
  const toolCalls = new Map<
    string,
    {
      toolName: string;
      callId: string | null;
      input: string | null;
    }
  >();

  const outputs = new Map<
    string,
    string
  >();

  for (const unknownItem of items) {
    const item =
      unknownItem as {
        type?: string;
        toolName?: string;
        callId?: string;
        output?: unknown;
        rawItem?: {
          type?: string;
          name?: string;
          arguments?: string;
          callId?: string;
        };
      };

    if (
      item.type ===
        "tool_call_item"
    ) {
      const toolName =
        item.toolName ||
        item.rawItem?.name;

      if (
        !toolName?.startsWith(
          "consult_",
        )
      ) {
        continue;
      }

      const callId =
        item.callId ||
        item.rawItem?.callId ||
        null;

      const key =
        callId ||
        `${toolName}:${toolCalls.size}`;

      toolCalls.set(
        key,
        {
          toolName,
          callId,
          input:
            parseToolInput(
              item.rawItem?.arguments,
            ),
        },
      );
    }

    if (
      item.type ===
        "tool_call_output_item"
    ) {
      const callId =
        item.callId ||
        item.rawItem?.callId;

      if (!callId) {
        continue;
      }

      outputs.set(
        callId,
        normaliseOutput(
          item.output,
        ),
      );
    }
  }

  return Array.from(
    toolCalls.entries(),
  ).map(
    ([key, call]) => ({
      ...call,
      output:
        call.callId
          ? outputs.get(
              call.callId,
            ) || null
          : outputs.get(key) ||
            null,
    }),
  );
}

export async function runMatOperationsTask(
  task: string,
): Promise<MatOperationsResult> {
  const input =
    task.trim();

  if (!input) {
    throw new Error(
      "MAT AI Operations task cannot be empty.",
    );
  }

  if (input.length > 20_000) {
    throw new Error(
      "MAT AI Operations task is too large.",
    );
  }

  const runner =
    new Runner();

  const result =
    await runner.run(
      matChiefOperationsAgent,
      input,
      {
        maxTurns: 12,
      },
    );

  const output =
    normaliseOutput(
      result.finalOutput,
    );

  if (!output) {
    throw new Error(
      "MAT Chief Operations returned no output.",
    );
  }

  return {
    output,
    responseId:
      result.lastResponseId ||
      null,
    consultations:
      extractConsultations(
        result.newItems,
      ),
  };
}
