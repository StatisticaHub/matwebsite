"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";

function text(formData: FormData, key: string, max = 5000) {
  return String(formData.get(key) || "").trim().slice(0, max);
}

async function tutorContext() {
  const session = await getTutorSession();
  if (!session) redirect("/tutor/login?unauthorized=1");
  return { session, supabase: createAdminClient() };
}

// A stored case is a snapshot, not proof of current course ownership.
async function ownedRetentionCase(supabase: ReturnType<typeof createAdminClient>, tutorId: string, caseId: string) {
  const { data: row, error } = await supabase
    .from("retention_cases")
    .select("id,tutor_id,engagement_id,student_id")
    .eq("id", caseId)
    .eq("tutor_id", tutorId)
    .maybeSingle();
  if (error || !row || row.tutor_id !== tutorId || !row.engagement_id || !row.student_id) {
    throw new Error("You do not have access to this retention case.");
  }
  const { data: engagement, error: engagementError } = await supabase
    .from("tutoring_engagements")
    .select("id,tutor_id,student_id")
    .eq("id", row.engagement_id)
    .eq("tutor_id", tutorId)
    .eq("student_id", row.student_id)
    .maybeSingle();
  if (engagementError || !engagement || engagement.tutor_id !== tutorId || engagement.id !== row.engagement_id || engagement.student_id !== row.student_id) {
    throw new Error("You do not have access to this retention case.");
  }
  return row;
}

export async function reviewTutorRetentionCase(formData: FormData) {
  const { session, supabase } = await tutorContext();
  const caseId = text(formData, "caseId", 100);
  if (!caseId) return;
  await ownedRetentionCase(supabase, session.tutor.id, caseId);

  const { error } = await supabase.from("retention_cases").update({
    tutor_note: text(formData, "tutorNote", 5000) || null,
    tutor_reviewed_at: new Date().toISOString(),
    updated_at: new Date().toISOString(),
  })
    .eq("id", caseId)
    .eq("tutor_id", session.tutor.id);

  if (error) throw new Error(error.message);
  revalidatePath("/tutor/retention");
}

export async function logTutorRetentionOutreach(formData: FormData) {
  const { session, supabase } = await tutorContext();
  const caseId = text(formData, "caseId", 100);
  const channel = text(formData, "channel", 30);
  const outcome = text(formData, "outcome", 30);

  if (!caseId) return;
  if (!["email", "phone", "whatsapp", "portal", "other"].includes(channel)) return;
  if (!["contacted", "rebooked", "paused", "completed", "no_response", "declined", "other"].includes(outcome)) return;

  /*
   * Never trust student/engagement IDs submitted by the browser.
   * Derive them from the retention case after verifying ownership.
   */
  const row = await ownedRetentionCase(supabase, session.tutor.id, caseId);

  const now = new Date().toISOString();

  const { error: logError } = await supabase
    .from("retention_outreach_log")
    .insert({
      engagement_id: row.engagement_id,
      student_id: row.student_id,
      tutor_id: session.tutor.id,
      channel,
      outcome,
      note: text(formData, "note", 5000) || null,
      actor_kind: "tutor",
      actor_email: session.user.email || null,
    });

  if (logError) {
    throw new Error(logError.message);
  }

  const update: Record<string, unknown> = {
    last_outreach_at: now,
    last_outcome: outcome,
    tutor_reviewed_at: now,
    updated_at: now,
  };

  if (outcome === "rebooked") {
    update.status = "monitoring";
  }

  const { error: caseError } = await supabase
    .from("retention_cases")
    .update(update)
    .eq("id", caseId)
    .eq("tutor_id", session.tutor.id);

  if (caseError) {
    throw new Error(caseError.message);
  }

  revalidatePath("/tutor/retention");
}
