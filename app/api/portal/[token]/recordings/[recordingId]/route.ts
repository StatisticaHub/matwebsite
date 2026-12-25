import { NextResponse } from "next/server";
import { hasRecordingRelease } from "@/lib/recording-release";
import { isVerifiedAdult } from "@/lib/safeguarding-access";
import { safeZoomRecordingUrl } from "@/lib/private-recording-url";

import { createAdminClient } from "@/lib/supabase/admin";
import { getAuthenticatedPortalStudent } from "@/lib/student-portal-auth";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

type Params = Promise<{
  token: string;
  recordingId: string;
}>;

const uuidPattern =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

const allowedTypes = new Set([
  "MP4",
  "M4A",
  "VTT",
  "TRANSCRIPT",
]);

function privateHeaders() {
  return {
    "Cache-Control": "private, no-store, max-age=0",
    "Referrer-Policy": "no-referrer",
  };
}

export async function GET(
  _request: Request,
  {
    params,
  }: {
    params: Params;
  }
) {
  const {
    token,
    recordingId,
  } = await params;

  if (!uuidPattern.test(recordingId)) {
    return NextResponse.json(
      { error: "Recording not found." },
      {
        status: 404,
        headers: privateHeaders(),
      }
    );
  }

  const portalAuth =
    await getAuthenticatedPortalStudent(token);

  if (!portalAuth) {
    return NextResponse.json(
      {
        error: "Please sign in to access this recording.",
      },
      {
        status: 401,
        headers: privateHeaders(),
      }
    );
  }

  const admin =
    createAdminClient();

  const {
    data: recording,
    error: recordingError,
  } = await admin
    .from("session_recordings")
    .select(
      "id,session_id,file_type,play_url,play_passcode,status,student_visible,release_student_id,release_reviewed_by,release_reviewed_at"
    )
    .eq("id", recordingId)
    .eq("student_visible", true)
    .eq("status", "completed")
    .maybeSingle();

  if (
    recordingError ||
    !recording || recording.id !== recordingId || recording.status !== "completed" ||
    recording.student_visible !== true ||
    !allowedTypes.has(
      String(recording.file_type || "").toUpperCase()
    ) ||
    !recording.play_url
  ) {
    return NextResponse.json(
      { error: "Recording not found." },
      {
        status: 404,
        headers: privateHeaders(),
      }
    );
  }

  const {
    data: session,
    error: sessionError,
  } = await admin
    .from("tutoring_sessions")
    .select("id,engagement_id,status")
    .eq("id", recording.session_id)
    .eq("status", "completed")
    .maybeSingle();

  if (
    sessionError ||
    !session || session.id !== recording.session_id || session.status !== "completed"
  ) {
    return NextResponse.json(
      { error: "Recording not found." },
      {
        status: 404,
        headers: privateHeaders(),
      }
    );
  }

  const {
    data: engagement,
    error: engagementError,
  } = await admin
    .from("tutoring_engagements")
    .select("id,student_id")
    .eq("id", session.engagement_id)
    .eq("student_id", portalAuth.student.id)
    .maybeSingle();

  if (
    engagementError ||
    !engagement || engagement.id !== session.engagement_id || engagement.student_id !== portalAuth.student.id
  ) {
    return NextResponse.json(
      { error: "Recording not found." },
      {
        status: 404,
        headers: privateHeaders(),
      }
    );
  }

  if (!hasRecordingRelease(recording, "student", portalAuth.student.id) || !await isVerifiedAdult(admin, portalAuth.student.id)) {
    return NextResponse.json({ error: "Recording unavailable pending safeguarding review." }, { status: 404, headers: privateHeaders() });
  }

  const playUrl = safeZoomRecordingUrl(recording.play_url);
  if (!playUrl) {
    return NextResponse.json(
      { error: "Recording link is unavailable." },
      {
        status: 404,
        headers: privateHeaders(),
      }
    );
  }

  if (
    recording.play_passcode &&
    !playUrl.searchParams.has("pwd")
  ) {
    playUrl.searchParams.set(
      "pwd",
      recording.play_passcode
    );
  }

  return NextResponse.redirect(
    playUrl,
    {
      status: 302,
      headers: privateHeaders(),
    }
  );
}
