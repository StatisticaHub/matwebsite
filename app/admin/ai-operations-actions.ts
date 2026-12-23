"use server";

import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";

// Keep the old action exports so stale forms cannot trigger retired workflows.
async function rejectArchivedAction() {
  if (!(await getAdminSession())) redirect("/admin/login");
  redirect("/admin/ai-operations?error=" + encodeURIComponent("AI operations are paused. Historical records are read-only."));
}

export async function submitMatAiCommand(_formData: FormData) {
  await rejectArchivedAction();
}

export async function decideMatAiPreparationApproval(_formData: FormData) {
  await rejectArchivedAction();
}

export async function runApprovedMatAiPreparation(_formData: FormData) {
  await rejectArchivedAction();
}
