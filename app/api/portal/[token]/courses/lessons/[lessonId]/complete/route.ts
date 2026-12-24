import { NextRequest, NextResponse } from "next/server";
import { isLessonCompletionOrigin } from "@/lib/mat-lesson-completion-origin";
import { resolvePortalLink } from "@/lib/student-portal";
import { createAdminClient } from "@/lib/supabase/admin";

const uuidPattern = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

// MAT_A02: the RPC owns the entire completion transaction. The authenticated
// portal resolver, not the request body, supplies the student and link IDs.
export async function POST(request: NextRequest, { params }: {
  params: Promise<{ token: string; lessonId: string }>;
}) {
  if (!isLessonCompletionOrigin(request)) {
    return NextResponse.json({ error: "Invalid origin." }, { status: 403 });
  }
  const { token, lessonId } = await params;
  if (!uuidPattern.test(lessonId)) {
    return NextResponse.json({ error: "Invalid lesson." }, { status: 400 });
  }
  const link = await resolvePortalLink(token);
  if (!link) {
    return NextResponse.json({ error: "Portal link is invalid or expired." }, { status: 404 });
  }
  const { data, error } = await createAdminClient().rpc("mat_complete_published_lesson_v1", {
    p_student_id: link.student_id,
    p_portal_link_id: link.id,
    p_lesson_id: lessonId,
  });
  if (error) {
    if (error.code === "P0002") {
      return NextResponse.json({ error: "Lesson is not available in your assigned courses." }, { status: 404 });
    }
    if (error.code === "42501") {
      return NextResponse.json({ error: "Lesson completion is not permitted for this enrollment." }, { status: 403 });
    }
    console.error("MAT completion failed", error.code);
    return NextResponse.json({ error: "Could not save lesson progress. Please retry." }, { status: 500 });
  }
  if (!data || data.success !== true) {
    return NextResponse.json({ error: "Could not confirm lesson completion." }, { status: 500 });
  }
  return NextResponse.json(data);
}
