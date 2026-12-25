"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";

import { requireVerifiedAdult } from "@/lib/safeguarding-access";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";

async function adminContext() {
  const session = await getAdminSession();

  if (!session) {
    redirect("/admin/login");
  }

  return {
    session,
    supabase: createAdminClient(),
  };
}

function value(formData: FormData, key: string) {
  const values = formData.getAll(key);
  const raw = values[0];
  if (values.length !== 1 || typeof raw !== "string" || !/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(raw)) throw new Error("Invalid course assignment request.");
  return raw;
}

async function getOrCreateLearnerProfile(
  supabase: ReturnType<typeof createAdminClient>,
  studentId: string,
) {
  const { data: existing, error: existingError } = await supabase
    .from("learner_profiles")
    .select("id")
    .eq("student_id", studentId)
    .maybeSingle();

  if (existingError) {
    throw new Error("Could not verify learner profile.");
  }

  if (existing) {
    return existing;
  }

  const { data: student, error: studentError } = await supabase
    .from("students")
    .select("id,name,email")
    .eq("id", studentId)
    .maybeSingle();

  if (studentError) {
    throw new Error("Could not verify student.");
  }

  if (!student) {
    throw new Error("Student not found.");
  }

  const { data: created, error: createError } = await supabase
    .from("learner_profiles")
    .insert({
      student_id: student.id,
      email: student.email,
      display_name: student.name,
      status: "active",
      origin: "tutoring",
    })
    .select("id")
    .single();

  if (createError || !created) {
    throw new Error(
      "Could not create learner profile. Refresh and try again.",
    );
  }

  return created;
}

const assignedStatuses = ["assigned", "active", "paused", "completed"];

function refreshCourseViews(studentId: string) {
  revalidatePath(`/admin/students/${studentId}`);
  revalidatePath("/portal/[token]", "layout");
  revalidatePath("/tutor", "layout");
}

export async function assignLearnerAcademicCourse(formData: FormData) {
  const { session, supabase } = await adminContext();
  const studentId = value(formData, "studentId");
  const courseId = value(formData, "courseId");
  const { data: course, error: courseError } = await supabase
    .from("academic_courses").select("id").eq("id", courseId)
    .eq("lifecycle_status", "published").maybeSingle();
  if (courseError || course?.id !== courseId) throw new Error("Only published academic courses may be assigned.");
  await requireVerifiedAdult(supabase, studentId);
  const learner = await getOrCreateLearnerProfile(supabase, studentId);
  const { data: existing, error: existingError } = await supabase
    .from("learner_course_enrollments")
    .select("id,learner_id,course_id,status,started_at,completed_at,updated_at")
    .eq("learner_id", learner.id).eq("course_id", courseId).maybeSingle();
  if (existingError) throw new Error("Could not verify course enrollment. Refresh and try again.");
  if (existing) {
    if (existing.learner_id !== learner.id || existing.course_id !== courseId) throw new Error("Course enrollment ownership could not be verified.");
    if (existing.status === "withdrawn") {
      // Reuse the original enrollment and all its dependent learning records.
      const status = existing.completed_at ? "completed" : existing.started_at ? "active" : "assigned";
      const { data, error } = await supabase.from("learner_course_enrollments")
        .update({ status, updated_at: new Date().toISOString() })
        .eq("id", existing.id).eq("learner_id", learner.id).eq("course_id", courseId)
        .eq("status", "withdrawn").eq("updated_at", existing.updated_at).select("id").maybeSingle();
      if (error || data?.id !== existing.id) throw new Error("Enrollment changed or could not be restored. Refresh and try again.");
    } else if (!assignedStatuses.includes(existing.status)) {
      throw new Error("This enrollment requires review before assignment.");
    }
  } else {
    const { error } = await supabase.from("learner_course_enrollments").insert({
      learner_id: learner.id, course_id: courseId, status: "assigned",
      source_kind: "admin", assigned_by_user_id: session.user.id,
    });
    if (error) throw new Error("Course assignment could not be confirmed. Refresh before trying again.");
  }
  refreshCourseViews(studentId);
}

export async function unassignLearnerAcademicCourse(formData: FormData) {
  const { supabase } = await adminContext();
  const studentId = value(formData, "studentId");
  const enrollmentId = value(formData, "enrollmentId");
  const { data: learner, error: learnerError } = await supabase.from("learner_profiles")
    .select("id,student_id").eq("student_id", studentId).maybeSingle();
  if (learnerError || learner?.student_id !== studentId) throw new Error("Learner profile could not be verified.");
  const { data: enrollment, error: enrollmentError } = await supabase.from("learner_course_enrollments")
    .select("id,learner_id,course_id,status,updated_at").eq("id", enrollmentId)
    .eq("learner_id", learner.id).maybeSingle();
  if (enrollmentError || enrollment?.id !== enrollmentId || enrollment.learner_id !== learner.id) throw new Error("Course enrollment could not be verified.");
  if (enrollment.status !== "withdrawn") {
    if (!assignedStatuses.includes(enrollment.status)) throw new Error("This enrollment requires review before withdrawal.");
    const { data, error } = await supabase.from("learner_course_enrollments")
      .update({ status: "withdrawn", updated_at: new Date().toISOString() })
      .eq("id", enrollment.id).eq("learner_id", learner.id).eq("course_id", enrollment.course_id)
      .eq("status", enrollment.status).eq("updated_at", enrollment.updated_at).select("id").maybeSingle();
    if (error || data?.id !== enrollment.id) throw new Error("Enrollment changed or could not be withdrawn. Refresh and try again.");
  }
  refreshCourseViews(studentId);
}
