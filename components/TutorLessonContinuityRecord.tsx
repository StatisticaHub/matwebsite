import { createAdminClient } from "@/lib/supabase/admin";
import { getTutorSession } from "@/lib/tutor-auth";
import { uuidPattern } from "@/lib/learning-materials";
import { completeLessonRows, formatLessonDueDate, mayReadLesson } from "@/lib/tutor-lesson-continuity";
import TutorSessionRecordings from "@/components/TutorSessionRecordings";

type HomeworkRow = {
  id: string;
  title: string;
  description: string | null;
  due_date: string | null;
  status: string;
};

function statusLabel(value: string) {
  return String(value || "")
    .replaceAll("_", " ")
    .replace(/\b\w/g, (letter) => letter.toUpperCase());
}

export default async function TutorLessonContinuityRecord({
  sessionId,
}: {
  sessionId: string;
}) {
  const auth = await getTutorSession();
  if (!auth || !uuidPattern.test(sessionId)) return null;
  const supabase = createAdminClient();
  const { data: session, error: sessionError } = await supabase.from("tutoring_sessions")
    .select("id,tutor_id,engagement_id,tutoring_engagements(tutor_id)")
    .eq("id", sessionId).maybeSingle();
  const engagement = session?.tutoring_engagements as unknown as { tutor_id: string | null } | null;
  if (sessionError || !session || !session.engagement_id || !mayReadLesson(auth.tutor.id, session.tutor_id, engagement?.tutor_id)) return null;
  const result = await supabase.from("homework")
    .select("id,title,description,due_date,status", { count: "exact" })
    .eq("engagement_id", session.engagement_id).eq("source_session_id", sessionId)
    .order("created_at", { ascending: true }).order("id");
  const linkedHomework = completeLessonRows(result) as HomeworkRow[] | null;

  return (
    <>
      <section id="lesson-assignments" className="tutor-panel mat-lesson-linked mat-tutor-anchor">
        <h2>Linked assignments</h2>
        {!linkedHomework ? <p role="status" className="tutor-help">Assignments could not be verified. Reload or contact support.</p> : linkedHomework.length ? (
          <div className="tutor-continuity-homework-list">
            {linkedHomework.map(item => <article key={item.id}>
              <div><strong>{item.title}</strong>{item.description && <p>{item.description}</p>}{item.due_date && <small>{formatLessonDueDate(item.due_date) ? `Due ${formatLessonDueDate(item.due_date)}` : "Due date needs review"}</small>}</div>
              <span className={`tutor-status ${item.status}`}>{statusLabel(item.status)}</span>
            </article>)}
          </div>
        ) : <p className="tutor-help">No assignments linked to this lesson.</p>}
      </section>
      <TutorSessionRecordings sessionId={sessionId} />
    </>
  );
}
