import { createAdminClient } from "@/lib/supabase/admin";
import TutorSessionRecordings from "@/components/TutorSessionRecordings";

type HomeworkRow = {
  id: string;
  title: string;
  description: string | null;
  due_date: string | null;
  status: string;
};

function formatDate(value: string | null) {
  if (!value) return null;

  return new Intl.DateTimeFormat("en-GB", {
    dateStyle: "medium",
  }).format(new Date(value));
}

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
  const supabase = createAdminClient();

  const { data, error } = await supabase
    .from("homework")
    .select("id,title,description,due_date,status")
    .eq("source_session_id", sessionId)
    .order("created_at", { ascending: true });

  if (error) {
    console.error("Could not load session-linked homework:", error);
  }

  const linkedHomework = (data || []) as HomeworkRow[];

  return (
    <>
      <section className="tutor-panel mat-lesson-linked">
        <h2>Linked assignments</h2>
        {error ? <p role="status" className="tutor-help">Assignments could not be loaded.</p> : linkedHomework.length ? (
          <div className="tutor-continuity-homework-list">
            {linkedHomework.map(item => <article key={item.id}>
              <div><strong>{item.title}</strong>{item.description && <p>{item.description}</p>}{item.due_date && <small>Due {formatDate(item.due_date)}</small>}</div>
              <span className={`tutor-status ${item.status}`}>{statusLabel(item.status)}</span>
            </article>)}
          </div>
        ) : <p className="tutor-help">No assignments linked to this lesson.</p>}
      </section>
      <TutorSessionRecordings sessionId={sessionId} />
    </>
  );
}
