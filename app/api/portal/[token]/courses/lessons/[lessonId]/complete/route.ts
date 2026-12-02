import {
  NextRequest,
  NextResponse,
} from "next/server";

import {
  resolvePortalLink,
} from "@/lib/student-portal";

import {
  createAdminClient,
} from "@/lib/supabase/admin";


type Params = Promise<{
  token: string;
  lessonId: string;
}>;


const uuidPattern =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;


function sameOrigin(
  request: NextRequest,
) {
  const origin =
    request.headers.get("origin");

  if (!origin) {
    return true;
  }

  try {
    return (
      new URL(origin).host ===
      request.headers.get("host")
    );
  } catch {
    return false;
  }
}


export async function POST(
  request: NextRequest,
  {
    params,
  }: {
    params: Params;
  },
) {
  if (!sameOrigin(request)) {
    return NextResponse.json(
      { error: "Invalid origin." },
      { status: 403 },
    );
  }

  const {
    token,
    lessonId,
  } = await params;

  if (!uuidPattern.test(lessonId)) {
    return NextResponse.json(
      { error: "Invalid lesson." },
      { status: 400 },
    );
  }

  const link =
    await resolvePortalLink(token);

  if (!link) {
    return NextResponse.json(
      {
        error:
          "Portal link is invalid or expired.",
      },
      { status: 404 },
    );
  }

  const supabase =
    createAdminClient();

  const {
    data: learner,
    error: learnerError,
  } =
    await supabase
      .from("learner_profiles")
      .select("id")
      .eq(
        "student_id",
        link.student_id,
      )
      .maybeSingle();

  if (
    learnerError ||
    !learner
  ) {
    return NextResponse.json(
      {
        error:
          "Learner profile not found.",
      },
      { status: 404 },
    );
  }

  const {
    data: lesson,
    error: lessonError,
  } =
    await supabase
      .from("academic_lessons")
      .select(
        "id,module_id,sort_order,lesson_number",
      )
      .eq("id", lessonId)
      .maybeSingle();

  if (
    lessonError ||
    !lesson
  ) {
    return NextResponse.json(
      {
        error:
          "Lesson not found.",
      },
      { status: 404 },
    );
  }

  const {
    data: moduleRow,
    error: moduleError,
  } =
    await supabase
      .from(
        "academic_course_modules",
      )
      .select(
        "id,course_id,sort_order",
      )
      .eq(
        "id",
        lesson.module_id,
      )
      .maybeSingle();

  if (
    moduleError ||
    !moduleRow
  ) {
    return NextResponse.json(
      {
        error:
          "Course module not found.",
      },
      { status: 404 },
    );
  }

  const {
    data: enrollment,
    error: enrollmentError,
  } =
    await supabase
      .from(
        "learner_course_enrollments",
      )
      .select(
        "id,learner_id,course_id,status,started_at",
      )
      .eq(
        "learner_id",
        learner.id,
      )
      .eq(
        "course_id",
        moduleRow.course_id,
      )
      .in(
        "status",
        [
          "assigned",
          "active",
          "paused",
          "completed",
        ],
      )
      .maybeSingle();

  if (
    enrollmentError ||
    !enrollment
  ) {
    return NextResponse.json(
      {
        error:
          "This course is not assigned to you.",
      },
      { status: 404 },
    );
  }

  const now =
    new Date()
      .toISOString();

  const {
    error: progressError,
  } =
    await supabase
      .from(
        "learner_lesson_progress",
      )
      .upsert(
        {
          learner_id:
            learner.id,

          course_id:
            enrollment.course_id,

          lesson_id:
            lesson.id,

          completed_at:
            now,

          updated_at:
            now,
        },
        {
          onConflict:
            "learner_id,lesson_id",
        },
      );

  if (progressError) {
    return NextResponse.json(
      {
        error:
          "Could not save lesson progress.",
      },
      { status: 500 },
    );
  }


  const {
    data: modules,
    error: modulesError,
  } =
    await supabase
      .from(
        "academic_course_modules",
      )
      .select(
        "id,sort_order",
      )
      .eq(
        "course_id",
        enrollment.course_id,
      )
      .order(
        "sort_order",
      );

  if (modulesError) {
    return NextResponse.json(
      {
        error:
          "Could not determine the next lesson.",
      },
      { status: 500 },
    );
  }

  const moduleRows =
    modules || [];

  const moduleIds =
    moduleRows.map(
      (item) =>
        item.id,
    );

  let courseLessons:
    Array<{
      id: string;
      module_id: string;
      sort_order: number;
      lesson_number: number;
    }> = [];

  if (moduleIds.length) {
    const {
      data: lessonRows,
      error: lessonsError,
    } =
      await supabase
        .from(
          "academic_lessons",
        )
        .select(
          "id,module_id,sort_order,lesson_number",
        )
        .in(
          "module_id",
          moduleIds,
        );

    if (lessonsError) {
      return NextResponse.json(
        {
          error:
            "Could not determine the next lesson.",
        },
        { status: 500 },
      );
    }

    const moduleOrder =
      new Map(
        moduleRows.map(
          (
            item,
            index,
          ) => [
            item.id,
            index,
          ],
        ),
      );

    courseLessons =
      (lessonRows || [])
        .map(
          (item) => ({
            id:
              item.id,

            module_id:
              item.module_id,

            sort_order:
              Number(
                item.sort_order ||
                0,
              ),

            lesson_number:
              Number(
                item.lesson_number ||
                0,
              ),
          }),
        )
        .sort(
          (
            a,
            b,
          ) =>
            (
              moduleOrder.get(
                a.module_id,
              ) ?? 0
            ) -
              (
                moduleOrder.get(
                  b.module_id,
                ) ?? 0
              ) ||
            a.sort_order -
              b.sort_order ||
            a.lesson_number -
              b.lesson_number,
        );
  }

  const currentIndex =
    courseLessons.findIndex(
      (item) =>
        item.id ===
        lesson.id,
    );

  const nextLesson =
    currentIndex >= 0
      ? courseLessons[
          currentIndex + 1
        ] || null
      : null;

  const {
    error: updateError,
  } =
    await supabase
      .from(
        "learner_course_enrollments",
      )
      .update(
        nextLesson
          ? {
              current_lesson_id:
                nextLesson.id,

              status:
                "active",

              started_at:
                enrollment.started_at ||
                now,

              completed_at:
                null,

              updated_at:
                now,
            }
          : {
              current_lesson_id:
                lesson.id,

              status:
                "completed",

              started_at:
                enrollment.started_at ||
                now,

              completed_at:
                now,

              updated_at:
                now,
            },
      )
      .eq(
        "id",
        enrollment.id,
      );

  if (updateError) {
    return NextResponse.json(
      {
        error:
          "Lesson completed but course position could not be updated.",
      },
      { status: 500 },
    );
  }

  const destination =
    nextLesson
      ? `/portal/${encodeURIComponent(
          token,
        )}?view=courses&lesson=${encodeURIComponent(
          nextLesson.id,
        )}`
      : `/portal/${encodeURIComponent(
          token,
        )}?view=courses`;

  return NextResponse.redirect(
    new URL(
      destination,
      request.url,
    ),
    303,
  );
}
