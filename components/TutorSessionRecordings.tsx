import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { isVerifiedAdult } from "@/lib/safeguarding-access";
import { uuidPattern } from "@/lib/learning-materials";
import { completeLessonRows, ownsRecordingSession, recordingMayBeListed, recordingSizeText, tutorRecordingTypes, type TutorRecordingAccess } from "@/lib/tutor-lesson-continuity";

type RecordingRow = TutorRecordingAccess & {
  id: string;
  file_type: string | null;
  file_extension: string | null;
  recording_type: string | null;
  file_size_bytes: number | null;
  student_visible: boolean;
};

function label(type: string | null) {
  const value = String(type || "").toUpperCase();

  if (value === "MP4") return "Lesson recording";
  if (value === "M4A") return "Audio recording";
  if (value === "VTT" || value === "TRANSCRIPT") return "Transcript";

  return "Lesson file";
}

function action(type: string | null) {
  const value = String(type || "").toUpperCase();

  if (value === "MP4") return "Watch recording ↗";
  if (value === "M4A") return "Listen ↗";
  if (value === "VTT" || value === "TRANSCRIPT") return "Open transcript ↗";

  return "Open ↗";
}

export default async function TutorSessionRecordings({
  sessionId,
  embedded = false,
}: {
  sessionId: string;
  embedded?: boolean;
}) {
  const auth = await getTutorSession();
  if (!auth || !uuidPattern.test(sessionId)) return null;
  const supabase = createAdminClient();
  const { data: session, error: sessionError } = await supabase.from("tutoring_sessions")
    .select("id,tutor_id,tutoring_engagements(student_id)")
    .eq("id", sessionId).eq("tutor_id", auth.tutor.id).maybeSingle();
  if (sessionError || !session || !ownsRecordingSession(auth.tutor.id, session.tutor_id)) return null;
  const engagement = session.tutoring_engagements as unknown as { student_id: string } | null;
  if (!await isVerifiedAdult(supabase, engagement?.student_id)) return null;

  const result = await supabase.from("session_recordings")
    .select("id,file_type,file_extension,recording_type,file_size_bytes,student_visible,tutor_visible,status,release_tutor_id,release_reviewed_by,release_reviewed_at,play_url,download_url", { count: "exact" })
    .eq("session_id", sessionId).eq("tutor_visible", true)
    .eq("release_tutor_id", auth.tutor.id).eq("status", "completed")
    .in("file_type", [...tutorRecordingTypes]).order("created_at", { ascending: true }).order("id");
  const rows = completeLessonRows(result);
  const recordings = ((rows || []) as RecordingRow[]).filter(row => recordingMayBeListed(row, auth.tutor.id));
  if (!rows || !recordings.length) {
    const notice = !rows ? "Recordings could not be verified. Reload or contact support." : "No reviewed recordings are currently available for this lesson.";
    const message = <p className="tutor-help" role="status">{notice}</p>;
    return embedded ? <div className="tutor-continuity-media">{message}</div> : <section id="lesson-recordings" className="tutor-panel tutor-recordings-panel mat-tutor-anchor"><h2>Session recordings</h2>{message}</section>;
  }

  const content = (
    <>
      {!embedded && (
        <div className="tutor-panel-head">
          <div>
            <span className="tutor-eyebrow">Lesson media</span>
            <h2>Session recordings</h2>
          </div>
          <span>{recordings.length} available</span>
        </div>
      )}

      {embedded && (
        <span className="tutor-continuity-label">
          Lesson recordings
        </span>
      )}

      <div className="tutor-recording-list">
        {recordings.map((recording) => {
          const size = recordingSizeText(recording.file_size_bytes);

          return (
            <article
              className="tutor-recording-card"
              key={recording.id}
            >
              <div className="tutor-recording-copy">
                <strong>{label(recording.file_type)}</strong>
                <small>
                  {[recording.file_extension || recording.file_type, size]
                    .filter(Boolean)
                    .join(" · ")}
                </small>
              </div>

              <span
                className={`tutor-recording-visibility ${
                  recording.student_visible ? "shared" : "private"
                }`}
              >
                {recording.student_visible
                  ? "Marked for student sharing"
                  : "Not marked for student sharing"}
              </span>

              <a
                className="tutor-secondary-button tutor-recording-open"
                href={`/api/tutor/recordings/${recording.id}`}
                target="_blank"
                rel="noopener noreferrer"
              >
                {action(recording.file_type)}
              </a>
            </article>
          );
        })}
      </div>
    </>
  );

  if (embedded) {
    return (
      <div className="tutor-continuity-media">
        {content}
      </div>
    );
  }

  return (
    <section id="lesson-recordings" className="tutor-panel tutor-recordings-panel mat-tutor-anchor">
      {content}
    </section>
  );
}
