import "server-only";
import type { createAdminClient } from "@/lib/supabase/admin";
import { isTutorEligible } from "@/lib/tutor-matching";

type AdminClient = ReturnType<typeof createAdminClient>;

/** Fail closed on missing records or failed eligibility reads. Caller must authenticate an admin. */
export async function requireEligibleTutor(db: AdminClient, tutorId: string): Promise<void> {
  const { data, error } = await db.from("tutors")
    .select("id,status,verified,onboarding_status").eq("id", tutorId).maybeSingle();
  if (error || !data || data.id !== tutorId || !isTutorEligible(data)) {
    throw new Error("Tutor assignment requires an active, verified tutor with approved onboarding. Review the tutor profile or choose another tutor.");
  }
}
