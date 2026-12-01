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

function value(
  formData: FormData,
  key: string,
) {
  const raw = formData.get(key);

  return typeof raw === "string"
    ? raw.trim()
    : "";
}

function trainingPath(tutorId: string) {
  return `/admin/tutors/${tutorId}/training`;
}

export async function assignTutorTrainingCourse(
  formData: FormData,
) {
  const { supabase } = await adminContext();

  const tutorId = value(formData, "tutorId");
  const courseId = value(formData, "courseId");

  if (!tutorId || !courseId) {
    return;
  }

  const [
    { data: tutor, error: tutorError },
    { data: course, error: courseError },
  ] = await Promise.all([
    supabase
      .from("tutors")
      .select("id")
      .eq("id", tutorId)
      .maybeSingle(),

    supabase
      .from("academic_courses")
      .select("id")
      .eq("id", courseId)
      .maybeSingle(),
  ]);

  if (tutorError) {
    throw new Error(tutorError.message);
  }

  if (courseError) {
    throw new Error(courseError.message);
  }

  if (!tutor) {
    throw new Error("Tutor not found.");
  }

  if (!course) {
    throw new Error(
      "Academic course not found.",
    );
  }

  const now = new Date().toISOString();

  const { error } = await supabase
    .from("tutor_course_enrollments")
    .upsert(
      {
        tutor_id: tutorId,
        course_id: courseId,
        status: "assigned",
        source_kind: "admin",
        assigned_at: now,
        updated_at: now,
      },
      {
        onConflict: "tutor_id,course_id",
      },
    );

  if (error) {
    throw new Error(error.message);
  }

  revalidatePath(trainingPath(tutorId));
  revalidatePath("/tutor/training");

  redirect(
    `${trainingPath(tutorId)}?assigned=1`,
  );
}

export async function updateTutorTrainingStatus(
  formData: FormData,
) {
  const { supabase } = await adminContext();

  const tutorId = value(formData, "tutorId");
  const enrollmentId = value(
    formData,
    "enrollmentId",
  );

  const status = value(
    formData,
    "status",
  );

  const validStatuses = [
    "assigned",
    "active",
    "paused",
    "completed",
    "withdrawn",
  ];

  if (
    !tutorId ||
    !enrollmentId ||
    !validStatuses.includes(status)
  ) {
    return;
  }

  const now = new Date().toISOString();

  const update: {
    status: string;
    updated_at: string;
    started_at?: string;
    completed_at?: string | null;
  } = {
    status,
    updated_at: now,
  };

  if (status === "active") {
    update.started_at = now;
    update.completed_at = null;
  }

  if (status === "completed") {
    update.completed_at = now;
  }

  if (
    status === "assigned" ||
    status === "paused"
  ) {
    update.completed_at = null;
  }

  const { error } = await supabase
    .from("tutor_course_enrollments")
    .update(update)
    .eq("id", enrollmentId)
    .eq("tutor_id", tutorId);

  if (error) {
    throw new Error(error.message);
  }

  revalidatePath(trainingPath(tutorId));
  revalidatePath("/tutor/training");

  redirect(
    `${trainingPath(tutorId)}?updated=1`,
  );
}

export async function removeTutorTrainingCourse(
  formData: FormData,
) {
  const { supabase } = await adminContext();

  const tutorId = value(formData, "tutorId");
  const enrollmentId = value(
    formData,
    "enrollmentId",
  );

  if (!tutorId || !enrollmentId) {
    return;
  }

  const { error } = await supabase
    .from("tutor_course_enrollments")
    .delete()
    .eq("id", enrollmentId)
    .eq("tutor_id", tutorId);

  if (error) {
    throw new Error(error.message);
  }

  revalidatePath(trainingPath(tutorId));
  revalidatePath("/tutor/training");

  redirect(
    `${trainingPath(tutorId)}?removed=1`,
  );
}
