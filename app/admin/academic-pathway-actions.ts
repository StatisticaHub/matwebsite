"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";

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
  const raw = formData.get(key);
  return typeof raw === "string" ? raw.trim() : "";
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
    throw new Error(existingError.message);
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
    throw new Error(studentError.message);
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
      createError?.message || "Could not create learner profile.",
    );
  }

  return created;
}

export async function assignLearnerAcademicCourse(
  formData: FormData,
) {
  const { session, supabase } = await adminContext();

  const studentId = value(formData, "studentId");
  const courseId = value(formData, "courseId");

  if (!studentId || !courseId) {
    return;
  }

  const { data: course, error: courseError } = await supabase
    .from("academic_courses")
    .select("id")
    .eq("id", courseId)
    .eq("lifecycle_status", "published")
    .maybeSingle();

  if (courseError) {
    throw new Error(courseError.message);
  }

  if (!course) {
    throw new Error("Only published academic courses may be assigned.");
  }

  const learner = await getOrCreateLearnerProfile(
    supabase,
    studentId,
  );

  const { data: existing, error: existingError } = await supabase
    .from("learner_course_enrollments")
    .select("id,status")
    .eq("learner_id", learner.id)
    .eq("course_id", course.id)
    .maybeSingle();

  if (existingError) {
    throw new Error(existingError.message);
  }

  if (!existing) {
    const { error: insertError } = await supabase
      .from("learner_course_enrollments")
      .insert({
        learner_id: learner.id,
        course_id: course.id,
        status: "assigned",
        source_kind: "admin",
        assigned_by_user_id: session.user.id,
      });

    if (insertError) {
      throw new Error(insertError.message);
    }
  }

  revalidatePath(`/admin/students/${studentId}`);
}

export async function setLearnerAcademicLesson(
  formData: FormData,
) {
  const { supabase } = await adminContext();

  const studentId = value(formData, "studentId");
  const enrollmentId = value(formData, "enrollmentId");
  const lessonId = value(formData, "lessonId");

  if (!studentId || !enrollmentId || !lessonId) {
    return;
  }

  const { data: learner, error: learnerError } = await supabase
    .from("learner_profiles")
    .select("id")
    .eq("student_id", studentId)
    .maybeSingle();

  if (learnerError) {
    throw new Error(learnerError.message);
  }

  if (!learner) {
    throw new Error("Learner profile not found.");
  }

  const { data: enrollment, error: enrollmentError } =
    await supabase
      .from("learner_course_enrollments")
      .select(
        "id,learner_id,course_id,status,started_at",
      )
      .eq("id", enrollmentId)
      .eq("learner_id", learner.id)
      .maybeSingle();

  if (enrollmentError) {
    throw new Error(enrollmentError.message);
  }

  if (!enrollment) {
    throw new Error("Course enrollment not found.");
  }

  const { data: lesson, error: lessonError } = await supabase
    .from("academic_lessons")
    .select("id,module_id")
    .eq("id", lessonId)
    .eq("lifecycle_status", "published")
    .maybeSingle();

  if (lessonError) {
    throw new Error(lessonError.message);
  }

  if (!lesson) {
    throw new Error("Academic lesson not found.");
  }

  const { data: module, error: moduleError } = await supabase
    .from("academic_course_modules")
    .select("id,course_id")
    .eq("id", lesson.module_id)
    .eq("lifecycle_status", "published")
    .maybeSingle();

  if (moduleError) {
    throw new Error(moduleError.message);
  }

  if (!module || module.course_id !== enrollment.course_id) {
    throw new Error(
      "The selected lesson does not belong to this MAT course.",
    );
  }

  const { data: publishedCourse, error: publicationError } = await supabase
    .from("academic_courses")
    .select("id")
    .eq("id", enrollment.course_id)
    .eq("lifecycle_status", "published")
    .maybeSingle();
  if (publicationError || !publishedCourse) {
    throw new Error("Only published courses can receive lesson assignments.");
  }
  if (!["assigned", "active", "paused"].includes(enrollment.status)) {
    throw new Error("This enrollment cannot receive a new lesson position.");
  }

  const now = new Date().toISOString();

  const { error: updateError } = await supabase
    .from("learner_course_enrollments")
    .update({
      current_lesson_id: lesson.id,
      status:
        enrollment.status === "assigned"
          ? "active"
          : enrollment.status,
      started_at: enrollment.started_at || now,
      updated_at: now,
    })
    .eq("id", enrollment.id)
    .eq("learner_id", learner.id)
    .eq("status", enrollment.status);

  if (updateError) {
    throw new Error(updateError.message);
  }

  revalidatePath(`/admin/students/${studentId}`);
}
