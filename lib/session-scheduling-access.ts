import "server-only";
import type { createAdminClient } from "@/lib/supabase/admin";
import { requireVerifiedAdult } from "@/lib/safeguarding-access";
import { requireEligibleTutor } from "@/lib/tutor-assignment-access";

type Db = ReturnType<typeof createAdminClient>;
export type SessionEngagement = { id: string; student_id: string; tutor_id: string | null; status: string };

export async function getSessionEngagement(db: Db, id: string): Promise<SessionEngagement> {
  const { data, error } = await db.from("tutoring_engagements")
    .select("id,student_id,tutor_id,status").eq("id", id).maybeSingle();
  if (error || !data || data.id !== id || !data.student_id) throw new Error("Session engagement could not be verified.");
  return data;
}

// Application preflight only. Database-level concurrent booking protection is a separate gate.
export async function requirePlannedSessionSlot(db: Db, args: {
  engagementId: string; tutorId: string | null; scheduledFor: string | null;
  durationMinutes: number; excludeSessionId?: string; expectedStudentId?: string;
}): Promise<string> {
  const engagement = await getSessionEngagement(db, args.engagementId);
  if (args.expectedStudentId && args.expectedStudentId !== engagement.student_id) throw new Error("Session student does not match the engagement.");
  if (engagement.status !== "active") throw new Error("Only active engagements can be scheduled.");
  const tutorId = args.tutorId || engagement.tutor_id;
  if (!tutorId) throw new Error("Assign an eligible tutor before scheduling.");
  await requireVerifiedAdult(db, engagement.student_id);
  await requireEligibleTutor(db, tutorId);
  const start = args.scheduledFor ? Date.parse(args.scheduledFor) : NaN;
  const duration = args.durationMinutes;
  if (!Number.isFinite(start) || !Number.isInteger(duration) || duration < 15 || duration > 480) throw new Error("Choose a valid session time and duration (15–480 minutes).");
  const end = start + duration * 60_000;
  // Existing database CHECK limits all durations to 480 minutes. Half-open intervals permit back-to-back sessions.
  const earliest = new Date(start - 480 * 60_000).toISOString();
  const latest = new Date(end).toISOString();
  for (let offset = 0; offset < 10000; offset += 100) {
    const { data, error } = await db.from("tutoring_sessions")
      .select("id,tutor_id,scheduled_for,duration_minutes,tutoring_engagements(student_id,tutor_id)")
      .eq("status", "planned").gte("scheduled_for", earliest).lt("scheduled_for", latest)
      .order("id").range(offset, offset + 99);
    if (error || !data) throw new Error("Could not verify the session calendar. Please retry.");
    for (const row of data) {
      if (row.id === args.excludeSessionId) continue;
      const relation = row.tutoring_engagements as unknown as { student_id: string; tutor_id: string | null } | null;
      if (!relation?.student_id) throw new Error("An existing session has an unresolved engagement. Review the calendar.");
      const existingStart = Date.parse(row.scheduled_for || "");
      const existingDuration = Number(row.duration_minutes);
      if (!Number.isFinite(existingStart) || !Number.isInteger(existingDuration) || existingDuration < 15 || existingDuration > 480) throw new Error("An existing session has an invalid calendar entry. Review the calendar.");
      if (start >= existingStart + existingDuration * 60_000 || existingStart >= end) continue;
      if ((row.tutor_id || relation.tutor_id) === tutorId) throw new Error("The tutor already has a session at this time.");
      if (relation.student_id === engagement.student_id) throw new Error("The student already has a session at this time.");
    }
    if (data.length < 100) return tutorId;
  }
  throw new Error("Calendar verification exceeded its safe limit. Review the calendar.");
}
