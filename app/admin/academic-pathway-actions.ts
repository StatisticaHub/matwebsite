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

export async function assignAcademicCourse(formData: FormData) {
  const { supabase } = await adminContext();

  const engagementId = value(formData, "engagementId");
  const studentId = value(formData, "studentId");
  const courseId = value(formData, "courseId");

  if (!engagementId || !studentId) {
    return;
  }

  let academicCourseId: string | null = null;

  if (courseId) {
    const { data: course, error: courseError } = await supabase
      .from("academic_courses")
      .select("id")
      .eq("id", courseId)
      .maybeSingle();

    if (courseError) {
      throw new Error(courseError.message);
    }

    if (!course) {
      throw new Error("The selected academic course could not be found.");
    }

    academicCourseId = course.id;
  }

  const { error } = await supabase
    .from("tutoring_engagements")
    .update({
      academic_course_id: academicCourseId,
      updated_at: new Date().toISOString(),
    })
    .eq("id", engagementId)
    .eq("student_id", studentId);

  if (error) {
    throw new Error(error.message);
  }

  revalidatePath(`/admin/students/${studentId}`);
}

export async function setCurrentAcademicLesson(formData: FormData) {
  const { supabase } = await adminContext();

  const engagementId = value(formData, "engagementId");
  const studentId = value(formData, "studentId");
  const lessonId = value(formData, "lessonId");

  if (!engagementId || !studentId || !lessonId) {
    return;
  }

  const { data: engagement, error: engagementError } = await supabase
    .from("tutoring_engagements")
    .select("id,student_id,academic_course_id")
    .eq("id", engagementId)
    .eq("student_id", studentId)
    .maybeSingle();

  if (engagementError) {
    throw new Error(engagementError.message);
  }

  if (!engagement) {
    throw new Error("Tutoring engagement not found.");
  }

  if (!engagement.academic_course_id) {
    throw new Error("Assign an academic course before choosing a lesson.");
  }

  const { data: lesson, error: lessonError } = await supabase
    .from("academic_lessons")
    .select(
      "id,module_id,lesson_number,title,summary,lifecycle_status",
    )
    .eq("id", lessonId)
    .maybeSingle();

  if (lessonError) {
    throw new Error(lessonError.message);
  }

  if (!lesson) {
    throw new Error("The selected academic lesson could not be found.");
  }

  const { data: module, error: moduleError } = await supabase
    .from("academic_course_modules")
    .select("id,course_id,module_key,title")
    .eq("id", lesson.module_id)
    .maybeSingle();

  if (moduleError) {
    throw new Error(moduleError.message);
  }

  if (!module || module.course_id !== engagement.academic_course_id) {
    throw new Error(
      "The selected lesson does not belong to this student's academic course.",
    );
  }

  const { data: existing, error: existingError } = await supabase
    .from("learning_plan_items")
    .select("id")
    .eq("engagement_id", engagementId)
    .eq("academic_lesson_id", lesson.id)
    .maybeSingle();

  if (existingError) {
    throw new Error(existingError.message);
  }

  if (!existing) {
    const { data: lastItem, error: lastItemError } = await supabase
      .from("learning_plan_items")
      .select("sort_order")
      .eq("engagement_id", engagementId)
      .order("sort_order", { ascending: false })
      .limit(1)
      .maybeSingle();

    if (lastItemError) {
      throw new Error(lastItemError.message);
    }

    const nextSortOrder =
      typeof lastItem?.sort_order === "number"
        ? lastItem.sort_order + 10
        : 10;

    const { error: insertError } = await supabase
      .from("learning_plan_items")
      .insert({
        engagement_id: engagementId,
        academic_lesson_id: lesson.id,
        topic: lesson.title,
        objective:
          lesson.summary ||
          `Complete ${module.module_key} · Lesson ${lesson.lesson_number}`,
        priority: "medium",
        progress_status: "needs_work",
        mastery_percent: 0,
        sort_order: nextSortOrder,
        next_step: `Continue with ${lesson.title}`,
      });

    if (insertError) {
      throw new Error(insertError.message);
    }
  }

  const { error: engagementUpdateError } = await supabase
    .from("tutoring_engagements")
    .update({
      module: `${module.module_key} · ${module.title}`,
      current_focus: lesson.title,
      updated_at: new Date().toISOString(),
    })
    .eq("id", engagementId);

  if (engagementUpdateError) {
    throw new Error(engagementUpdateError.message);
  }

  revalidatePath(`/admin/students/${studentId}`);
}
