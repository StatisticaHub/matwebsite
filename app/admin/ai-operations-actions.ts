"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";

import { getAdminSession } from "@/lib/admin-auth";
import { runManagedMatTask } from "@/lib/ai-operations/control-plane";
import {
  decideMatWorkPreparationApproval,
  type MatPreparationApprovalDecision,
} from "@/lib/ai-operations/approval-decisions";

import {
  executeApprovedSessionReadPreparation,
} from "@/lib/ai-operations/approved-preparation-execution";

function clean(
  formData: FormData,
  key: string,
  max: number,
) {
  return String(formData.get(key) || "")
    .trim()
    .slice(0, max);
}

async function requireAdmin() {
  const session =
    await getAdminSession();

  if (!session) {
    redirect("/admin/login");
  }

  return session;
}

export async function submitMatAiCommand(
  formData: FormData,
) {
  const session =
    await requireAdmin();

  const command =
    clean(
      formData,
      "command",
      20_000,
    );

  const suppliedTitle =
    clean(
      formData,
      "title",
      180,
    );

  if (!command) {
    redirect(
      "/admin/ai-operations?error=" +
        encodeURIComponent(
          "Enter a task for MAT Chief Operations.",
        ),
    );
  }

  const title =
    suppliedTitle ||
    command
      .replace(/\s+/g, " ")
      .slice(0, 120);

  try {
    const result =
      await runManagedMatTask({
        title,
        description:
          command,
        taskType:
          "admin_command",
        requestedByEmail:
          session.user.email?.trim() ||
          null,
      });

    revalidatePath(
      "/admin/ai-operations",
    );

    redirect(
      `/admin/ai-operations?submitted=${encodeURIComponent(
        result.taskId,
      )}`,
    );
  } catch (error) {
    const message =
      error instanceof Error
        ? error.message
        : "MAT AI Operations task failed.";

    revalidatePath(
      "/admin/ai-operations",
    );

    redirect(
      "/admin/ai-operations?error=" +
        encodeURIComponent(
          message.slice(
            0,
            500,
          ),
        ),
    );
  }
}


export async function decideMatAiPreparationApproval(
  formData: FormData,
) {
  const session =
    await requireAdmin();

  const approvalId =
    clean(
      formData,
      "approvalId",
      100,
    );

  const decisionRaw =
    clean(
      formData,
      "decision",
      20,
    );

  const decisionNote =
    clean(
      formData,
      "decisionNote",
      2_000,
    );

  const adminEmail =
    session.user.email?.trim() ||
    "";

  if (!approvalId) {
    redirect(
      "/admin/ai-operations?approval_error=" +
        encodeURIComponent(
          "Missing approval ID.",
        ),
    );
  }

  if (
    decisionRaw !== "approved" &&
    decisionRaw !== "rejected"
  ) {
    redirect(
      "/admin/ai-operations?approval_error=" +
        encodeURIComponent(
          "Choose Approve or Reject.",
        ),
    );
  }

  if (!decisionNote) {
    redirect(
      "/admin/ai-operations?approval_error=" +
        encodeURIComponent(
          "Add a decision note before continuing.",
        ),
    );
  }

  if (!adminEmail) {
    redirect(
      "/admin/ai-operations?approval_error=" +
        encodeURIComponent(
          "Your admin session does not contain an email address.",
        ),
    );
  }

  let result;

  try {
    result =
      await decideMatWorkPreparationApproval({
        approvalId,

        decision:
          decisionRaw as
            MatPreparationApprovalDecision,

        decidedByEmail:
          adminEmail,

        decisionNote,
      });
  } catch (error) {
    const message =
      error instanceof Error
        ? error.message
        : "Could not record MAT approval decision.";

    revalidatePath(
      "/admin/ai-operations",
    );

    redirect(
      "/admin/ai-operations?approval_error=" +
        encodeURIComponent(
          message.slice(
            0,
            500,
          ),
        ),
    );
  }

  revalidatePath(
    "/admin/ai-operations",
  );

  redirect(
    "/admin/ai-operations?approval_decision=" +
      encodeURIComponent(
        result.decision,
      ) +
      "&approval_id=" +
      encodeURIComponent(
        result.approvalId,
      ),
  );
}

export async function runApprovedMatAiPreparation(
  formData: FormData,
) {
  const session =
    await requireAdmin();

  const approvalId =
    clean(
      formData,
      "approvalId",
      100,
    );

  const adminEmail =
    session.user.email?.trim() ||
    "";

  if (!approvalId) {
    redirect(
      "/admin/ai-operations?error=" +
        encodeURIComponent(
          "Missing approved preparation ID.",
        ),
    );
  }

  if (!adminEmail) {
    redirect(
      "/admin/ai-operations?error=" +
        encodeURIComponent(
          "Your admin session does not contain an email address.",
        ),
    );
  }

  let result;

  try {
    result =
      await executeApprovedSessionReadPreparation({
        approvalId,

        executedByEmail:
          adminEmail,
      });
  } catch (error) {
    const message =
      error instanceof Error
        ? error.message
        : "Could not run approved MAT preparation.";

    revalidatePath(
      "/admin/ai-operations",
    );

    redirect(
      "/admin/ai-operations?error=" +
        encodeURIComponent(
          message.slice(
            0,
            500,
          ),
        ),
    );
  }

  revalidatePath(
    "/admin/ai-operations",
  );

  redirect(
    "/admin/ai-operations?preparation_run=" +
      encodeURIComponent(
        result.status,
      ) +
      "&approval_id=" +
      encodeURIComponent(
        result.approvalId,
      ) +
      "&duplicate=" +
      encodeURIComponent(
        String(
          result.duplicate,
        ),
      ),
  );
}
