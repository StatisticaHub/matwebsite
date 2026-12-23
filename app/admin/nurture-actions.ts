"use server";

import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";

async function rejectArchivedAction() {
  if (!(await getAdminSession())) redirect("/admin/login");
  redirect("/admin/nurture?disabled=1");
}

// Preserve legacy action exports; none may mutate archived settings or send mail.
export async function updateNurtureSettings(_formData: FormData) {
  await rejectArchivedAction();
}

export async function runNurtureNow() {
  await rejectArchivedAction();
}

export async function toggleLeadNurture(_formData: FormData) {
  await rejectArchivedAction();
}
