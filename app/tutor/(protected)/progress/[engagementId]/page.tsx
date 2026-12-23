import Link from "next/link";
import { notFound } from "next/navigation";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { currentMonthRange, masteryLabel, progressDeliverySummary, reportPeriodLabel, topicMastery, type ProgressPlanItem, type ProgressReport } from "@/lib/progress";
import { progressStatusLabels, progressStatuses } from "@/lib/delivery-data";
import { generateTutorProgressReport, updateTutorTopicProgress } from "@/app/tutor/progress-actions";
export const dynamic = "force-dynamic";
type Params = Promise<{ engagementId: string }>;
export default async function TutorStudentProgressPage({ params }: { params: Params }) {
  const auth = await getTutorSession(); if (!auth) return null;
  const { engagementId } = await params; const supabase = createAdminClient();
  const [{ data: engagement, error }, { data: plan }, { data: reports }] = await Promise.all([
    supabase.from("tutoring_engagements").select("id,student_id,tutor_id,subject,title,current_focus,students(name,academic_level)").eq("id", engagementId).eq("tutor_id", auth.tutor.id).maybeSingle(),
    supabase.from("learning_plan_items").select("id,engagement_id,topic,objective,priority,progress_status,mastery_percent,last_assessed_at,strength_note,next_step").eq("engagement_id", engagementId).order("sort_order").order("created_at"),
    supabase.from("progress_reports").select("*").eq("engagement_id", engagementId).eq("tutor_id", auth.tutor.id).order("period_end", { ascending: false }),
  ]);
  if (error || !engagement) notFound();
  const topics = (plan || []) as ProgressPlanItem[]; const history = (reports || []) as ProgressReport[]; const month = currentMonthRange(); const student = (engagement as any).students;
  return <div className="tutor-page mat-progress-desk">
    <div className="tutor-breadcrumb"><Link href="/tutor/progress">← Progress</Link></div>
    <header className="tutor-page-head mat-progress-head"><div><h1>{student?.name || "Student"}</h1><p>{engagement.subject} · {engagement.title || engagement.current_focus}</p></div><Link className="tutor-secondary-button" href={`/tutor/students/${engagementId}`}>Student workspace</Link></header>
    <details className="mat-progress-disclosure" id="new-report">
      <summary>Create progress report <span>Choose a reporting period</span></summary>
      <form action={generateTutorProgressReport} className="tutor-form mat-progress-form">
        <input type="hidden" name="engagementId" value={engagementId}/>
        <div className="tutor-form-grid"><label><span>Period start</span><input name="periodStart" type="date" defaultValue={month.start} required/></label><label><span>Period end</span><input name="periodEnd" type="date" defaultValue={month.end} required/></label></div>
        <p className="mat-progress-note">Saving a report for an existing reporting period updates that report.</p>
        <label><span>Title</span><input name="title" defaultValue={`${engagement.subject} progress report`}/></label>
        <label><span>Learning summary</span><textarea name="summary" rows={4} placeholder="What has the student learned during this period?"/></label>
        <div className="tutor-form-grid"><label><span>Strengths</span><textarea name="strengths" rows={3}/></label><label><span>Areas to develop</span><textarea name="areasForImprovement" rows={3}/></label></div>
        <label><span>Next learning focus</span><textarea name="nextFocus" rows={2} defaultValue={engagement.current_focus || ""}/><small>Also updates the student's current learning focus when saved.</small></label>
        <details className="mat-progress-extra"><summary>Additional tutor comment (optional)</summary><label><span>Tutor comment</span><textarea name="tutorComment" rows={3}/></label></details>
        <div className="mat-progress-publish"><label className="tutor-check-single"><input type="checkbox" name="studentVisible" defaultChecked/><span>Publish to student portal</span></label><label className="tutor-check-single"><input type="checkbox" name="emailStudent"/><span>Email student when published</span></label></div>
        <button className="tutor-primary-button" type="submit">Save report</button>
      </form>
    </details>
    <section className="mat-progress-section"><h2>Report history <small>{history.length}</small></h2>
      <div className="mat-progress-history">{history.map(report => <article key={report.id}>
        <div><strong>{report.title}</strong><small>{reportPeriodLabel(report.period_start, report.period_end)}</small><small>{progressDeliverySummary(report)}</small></div>
        {report.overall_score != null && <span className="mat-progress-score">{Math.round(report.overall_score)}%</span>}
        <Link href={`/tutor/progress/report/${report.id}`}>View report →</Link>
      </article>)}</div>
      {!history.length && <p className="mat-progress-empty">No progress reports yet.</p>}
    </section>
    <details className="mat-progress-disclosure"><summary>Topic assessments <span>{topics.length} learning-plan topics</span></summary>
      <div className="mat-progress-topics">
        {topics.map(topic => {
          const mastery = topicMastery(topic);
          return <details className="mat-progress-topic" key={topic.id}><summary><span><strong>{topic.topic}</strong><small>{topic.last_assessed_at ? `${mastery}% · ${masteryLabel(mastery)}` : "Not yet assessed"}</small></span></summary>
            <form action={updateTutorTopicProgress} className="tutor-form mat-progress-form">
              <input type="hidden" name="itemId" value={topic.id}/><input type="hidden" name="engagementId" value={engagementId}/>
              {topic.objective && <p className="mat-progress-note">{topic.objective}</p>}
              <div className="tutor-form-grid"><label><span>Status</span><select name="progressStatus" defaultValue={topic.progress_status}>{progressStatuses.map(status => <option key={status} value={status}>{progressStatusLabels[status]}</option>)}</select></label><label><span>Mastery %</span><input name="masteryPercent" type="number" min="0" max="100" defaultValue={topic.mastery_percent ?? mastery}/></label></div>
              <label><span>Evidence of understanding</span><textarea name="strengthNote" rows={3} defaultValue={topic.strength_note || ""}/></label>
              <label><span>Next step</span><textarea name="nextStep" rows={3} defaultValue={topic.next_step || ""}/></label>
              <button className="tutor-secondary-button" type="submit">Save assessment</button>
            </form>
          </details>;
        })}
        {!topics.length && <p className="mat-progress-note">No learning-plan topics have been added. You can still create a progress report.</p>}
      </div>
    </details>
  </div>;
}
