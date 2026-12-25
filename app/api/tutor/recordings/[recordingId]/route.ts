import { NextResponse } from "next/server";
import { hasRecordingRelease } from "@/lib/recording-release";
import { isVerifiedAdult } from "@/lib/safeguarding-access";
import { safeZoomRecordingUrl } from "@/lib/private-recording-url";
import { uuidPattern } from "@/lib/learning-materials";

import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

type Params = Promise<{
  recordingId: string;
}>;

const allowedFileTypes = new Set([
  "MP4",
  "M4A",
  "VTT",
  "TRANSCRIPT",
]);

const privateHeaders = { "Cache-Control": "private, no-store, max-age=0", "Referrer-Policy": "no-referrer" };

export async function GET(
  _request: Request,
  { params }: { params: Params }
) {
  const auth = await getTutorSession();

  if (!auth) {
    return NextResponse.json(
      { error: "Unauthorized." },
      { status: 401, headers: privateHeaders }
    );
  }

  const { recordingId } = await params;
  if (!uuidPattern.test(recordingId)) {
    return NextResponse.json({ error: "Recording not found." }, { status: 404, headers: privateHeaders });
  }
  const supabase = createAdminClient();

  const { data: recording, error: recordingError } = await supabase
    .from("session_recordings")
    .select(
      "id,session_id,file_type,status,tutor_visible,play_url,download_url,play_passcode,release_tutor_id,release_reviewed_by,release_reviewed_at"
    )
    .eq("id", recordingId)
    .eq("tutor_visible", true)
    .eq("status", "completed")
    .maybeSingle();

  if (recordingError || !recording || recording.id !== recordingId ||
      recording.status !== "completed" || recording.tutor_visible !== true) {
    return NextResponse.json(
      { error: "Recording not found." },
      { status: 404, headers: privateHeaders }
    );
  }

  const fileType = String(recording.file_type || "").toUpperCase();

  if (!allowedFileTypes.has(fileType)) {
    return NextResponse.json(
      { error: "Recording not available." },
      { status: 404, headers: privateHeaders }
    );
  }

  const { data: sessionRow, error: sessionError } = await supabase
    .from("tutoring_sessions")
    .select("id,tutor_id,status,tutoring_engagements(tutor_id,student_id)")
    .eq("id", recording.session_id)
    .eq("status", "completed")
    .maybeSingle();

  if (sessionError || !sessionRow || sessionRow.id !== recording.session_id || sessionRow.status !== "completed") {
    return NextResponse.json(
      { error: "Recording not found." },
      { status: 404, headers: privateHeaders }
    );
  }

  const relation =
    sessionRow.tutoring_engagements as unknown as
      | { tutor_id: string | null; student_id: string }
      | null;

  const ownsSession =
    sessionRow.tutor_id === auth.tutor.id;

  if (!ownsSession) {
    return NextResponse.json(
      { error: "Recording not found." },
      { status: 404, headers: privateHeaders }
    );
  }

  if (!hasRecordingRelease(recording, "tutor", auth.tutor.id) || !await isVerifiedAdult(supabase, relation?.student_id)) {
    return NextResponse.json({ error: "Recording unavailable pending safeguarding review." }, { status: 404, headers: privateHeaders });
  }

  const playTarget = safeZoomRecordingUrl(recording.play_url);

  if (
    playTarget &&
    recording.play_passcode
  ) {
    playTarget.searchParams.set(
      "pwd",
      recording.play_passcode
    );
  }

  const target =
    playTarget ||
    safeZoomRecordingUrl(recording.download_url);

  if (!target) {
    return NextResponse.json(
      { error: "Recording link is unavailable." },
      { status: 404, headers: privateHeaders }
    );
  }

  const response = NextResponse.redirect(target, 302);

  response.headers.set(
    "Cache-Control",
    "private, no-store, max-age=0"
  );
  response.headers.set(
    "Referrer-Policy",
    "no-referrer"
  );

  return response;
}
