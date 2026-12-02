"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";

import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";

const checkKeys = [
  "academic_qa",
  "mobile_rendering",
] as const;

type CheckKey = (typeof checkKeys)[number];

function clean(
  formData: FormData,
  key: string,
  max = 5000,
) {
  return String(formData.get(key) || "")
    .trim()
    .slice(0, max);
}

async function requireAdmin() {
  const session = await getAdminSession();

  if (!session) {
    redirect("/admin/login");
  }

  return session;
}

function reviewUrl(courseId: string) {
  return `/admin/academic-courses/${courseId}/review`;
}

export async function updateAcademicCourseReleaseCheck(
  formData: FormData,
) {
  const session = await requireAdmin();

  const courseId = clean(
    formData,
    "courseId",
    100,
  );

  const checkKey = clean(
    formData,
    "checkKey",
    100,
  ) as CheckKey;

  const status = clean(
    formData,
    "status",
    30,
  );

  const note = clean(
    formData,
    "note",
    5000,
  );

  if (
    !courseId ||
    !checkKeys.includes(checkKey) ||
    !["pending", "passed", "failed"].includes(status)
  ) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        "Invalid course release check.",
      )}`,
    );
  }

  const reviewerEmail =
    session.user.email?.trim() || "";

  if (!reviewerEmail) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        "Admin reviewer identity is unavailable.",
      )}`,
    );
  }

  const labels: Record<CheckKey, string> = {
    academic_qa: "Academic QA",
    mobile_rendering: "Mobile rendering",
  };

  const passed = status === "passed";

  const supabase = createAdminClient();

  const {
    data: course,
    error: courseError,
  } = await supabase
    .from("academic_courses")
    .select("lifecycle_status")
    .eq("id", courseId)
    .maybeSingle();

  if (courseError || !course) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        courseError?.message || "Academic course not found.",
      )}`,
    );
  }

  if (course.lifecycle_status !== "review") {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        "Release checks can only be changed while the course is in review.",
      )}`,
    );
  }

  const { error } = await supabase
    .from("academic_course_release_checks")
    .upsert(
      {
        course_id: courseId,
        check_key: checkKey,
        check_label: labels[checkKey],
        status,
        note: note || null,

        reviewed_by_user_id:
          passed
            ? session.user.id || null
            : null,

        reviewed_by_email:
          passed
            ? reviewerEmail
            : null,

        reviewed_at:
          passed
            ? new Date().toISOString()
            : null,

        updated_at:
          new Date().toISOString(),
      },
      {
        onConflict: "course_id,check_key",
      },
    );

  if (error) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        error.message,
      )}`,
    );
  }

  revalidatePath(reviewUrl(courseId));

  redirect(
    `${reviewUrl(courseId)}?saved=1`,
  );
}


export async function approveAcademicCourse(
  formData: FormData,
) {
  const session = await requireAdmin();

  const courseId = clean(
    formData,
    "courseId",
    100,
  );

  if (!courseId) {
    redirect("/admin/academic-courses");
  }

  const reviewerEmail =
    session.user.email?.trim() || "";

  if (!reviewerEmail) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        "Admin reviewer identity is unavailable.",
      )}`,
    );
  }

  const supabase = createAdminClient();

  const { error } = await supabase.rpc(
    "mat_approve_academic_course",
    {
      p_course_id: courseId,
      p_reviewer_user_id:
        session.user.id || null,
      p_reviewer_email:
        reviewerEmail,
    },
  );

  if (error) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        error.message,
      )}`,
    );
  }

  revalidatePath(
    reviewUrl(courseId),
  );

  revalidatePath(
    `/admin/academic-courses/${courseId}`,
  );

  revalidatePath(
    "/admin/academic-courses",
  );

  revalidatePath(
    "/admin/question-bank",
  );

  redirect(
    `${reviewUrl(courseId)}?approved=1`,
  );
}

export async function publishAcademicCourse(
  formData: FormData,
) {
  const session =
    await getAdminSession();

  if (!session) {
    redirect("/admin/login");
  }

  const courseId =
    clean(
      formData,
      "courseId",
      100,
    );

  if (!courseId) {
    redirect(
      "/admin/academic-courses?error=" +
        encodeURIComponent(
          "Course ID is required.",
        ),
    );
  }

  const reviewerEmail =
    session.user.email?.trim() || "";

  if (!reviewerEmail) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        "Admin reviewer identity is unavailable.",
      )}`,
    );
  }

  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } =
    await supabase.rpc(
      "mat_publish_academic_course",
      {
        p_course_id:
          courseId,

        p_reviewer_user_id:
          session.user.id || null,

        p_reviewer_email:
          reviewerEmail,
      },
    );

  if (error) {
    redirect(
      `${reviewUrl(courseId)}?error=${encodeURIComponent(
        error.message,
      )}`,
    );
  }

  const published =
    data &&
    typeof data === "object" &&
    !Array.isArray(data)
      ? (data as {
          slug?: string;
        })
      : null;

  revalidatePath(
    `/admin/academic-courses/${courseId}`,
  );

  revalidatePath(
    reviewUrl(courseId),
  );

  revalidatePath(
    "/admin/academic-courses",
  );

  revalidatePath(
    "/admin/academic-publishing",
  );

  revalidatePath(
    "/courses",
  );

  if (published?.slug) {
    revalidatePath(
      `/courses/${published.slug}`,
    );
  }

  redirect(
    `${reviewUrl(courseId)}?published=1`,
  );
}

