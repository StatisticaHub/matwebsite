import { enquiryRows, enquiryDate, enquiryTime, followUpBucket, trialBucket } from "@/lib/admin-enquiry-overview";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect } from "next/navigation";
import Link from "next/link";
import { createAdminClient } from "@/lib/supabase/admin";
import { leadStatusLabels, type LeadStatus } from "@/lib/admin-data";

export const metadata = { title: "Follow-ups" };
export const dynamic = "force-dynamic";

type QueueLead = {
  id: string;
  reference: string;
  name: string;
  email: string;
  subject: string;
  level: string;
  status: LeadStatus;
  assigned_tutor_id: string | null;
  next_follow_up_at: string | null;
  follow_up_note: string | null;
  trial_status: string | null;
  trial_scheduled_for: string | null;
  trial_duration_minutes: number | null;
  trial_outcome: string | null;
};

function QueueSection({ title, description, leads, tutorMap, tone = "default", trial = false, total = leads.length }: {
  title: string;
  description: string;
  leads: QueueLead[];
  tutorMap: Map<string, string>;
  tone?: "default" | "danger" | "trial";
  trial?: boolean;
  total?: number;
}) {
  return (
    <section className={`admin-panel admin-queue-section queue-${tone}`}>
      <div className="admin-card-head">
        <div><span className="admin-eyebrow">Action queue</span><h2>{title}</h2><p>{description}</p></div>
        <strong>{leads.length === total ? total : `${leads.length} of ${total}`}</strong>
      </div>
      <div className="admin-queue-list">
        {leads.map((lead) => {
          const date = trial ? lead.trial_scheduled_for : lead.next_follow_up_at;
          return (
            <article key={`${title}-${lead.id}`}>
              <div className="admin-queue-person">
                <strong>{lead.name}</strong>
                <span>{lead.subject} · {lead.level}</span>
                <small>{lead.reference} · {leadStatusLabels[lead.status]}</small>
              </div>
              <div className="admin-queue-when">
                <strong>{enquiryDate(date)}</strong>
                {lead.follow_up_note && !trial && <span>{lead.follow_up_note}</span>}
                {trial && <span>{lead.trial_duration_minutes || 30} min trial{lead.assigned_tutor_id && tutorMap.get(lead.assigned_tutor_id) ? ` · ${tutorMap.get(lead.assigned_tutor_id)}` : ""}</span>}
              </div>
              <Link className="admin-row-link" href={`/admin/leads/${lead.id}`}>Open →</Link>
            </article>
          );
        })}
        {!leads.length && <div className="admin-empty">Nothing in this queue.</div>}
      </div>
    </section>
  );
}

export default async function FollowUpsPage() {
  if (!(await getAdminSession())) redirect("/admin/login");
  const supabase = createAdminClient();
  const [leadsResult, tutorsResult] = await Promise.all([
    supabase.from("tutoring_leads")
      .select("id,reference,name,email,subject,level,status,assigned_tutor_id,next_follow_up_at,follow_up_note,trial_status,trial_scheduled_for,trial_duration_minutes,trial_outcome", { count: "exact" })
      .not("status", "in", "(closed,lost)")
      .order("created_at", { ascending: false }),
    supabase.from("tutors").select("id,name", { count: "exact" }),
  ]);
  const leads = enquiryRows(leadsResult) as QueueLead[];
  const tutorMap = new Map(enquiryRows(tutorsResult).map(tutor => [tutor.id as string, tutor.name as string]));
  const now = Date.now();
  const byFollow = (a: QueueLead,b: QueueLead) => (enquiryTime(a.next_follow_up_at) ?? 0) - (enquiryTime(b.next_follow_up_at) ?? 0);
  const byTrial = (a: QueueLead,b: QueueLead) => (enquiryTime(a.trial_scheduled_for) ?? 0) - (enquiryTime(b.trial_scheduled_for) ?? 0);
  const overdue = leads.filter(lead => followUpBucket(lead.next_follow_up_at, now) === "overdue").sort(byFollow);
  const dueToday = leads.filter(lead => followUpBucket(lead.next_follow_up_at, now) === "today").sort(byFollow);
  const upcoming = leads.filter(lead => followUpBucket(lead.next_follow_up_at, now) === "upcoming").sort(byFollow);
  const trials = leads.filter(lead => trialBucket(lead.trial_status, lead.trial_scheduled_for, now) === "upcoming").sort(byTrial);
  const pastTrials = leads.filter(lead => trialBucket(lead.trial_status, lead.trial_scheduled_for, now) === "past").sort(byTrial);
  const invalidFollowUps = leads.filter(lead => followUpBucket(lead.next_follow_up_at, now) === "invalid");
  const invalidTrials = leads.filter(lead => trialBucket(lead.trial_status, lead.trial_scheduled_for, now) === "invalid");

  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Daily operations</span>
          <h1>Follow-ups & trials</h1>
          <p>Work through student follow-ups and upcoming trial sessions without losing track of an enquiry.</p>
        </div>
        <Link className="admin-primary-button" href="/admin/leads">Lead inbox</Link>
      </header>

      <section className="admin-queue-metrics">
        <article className={overdue.length ? "urgent" : ""}><span>Overdue</span><strong>{overdue.length}</strong><small>Follow-ups needing attention</small></article>
        <article><span>Due today</span><strong>{dueToday.length}</strong><small>Student follow-ups today</small></article>
        <article><span>Upcoming</span><strong>{upcoming.length}</strong><small>Future follow-up reminders</small></article>
        <article><span>Trials scheduled</span><strong>{trials.length}</strong><small>Upcoming trial sessions</small></article>
      </section>

      <div className="admin-queue-grid">
        <QueueSection title="Overdue follow-ups" description="Contact these students first." leads={overdue} tutorMap={tutorMap} tone="danger" />
        <QueueSection title="Due today" description="Follow-ups scheduled for today in UK time." leads={dueToday} tutorMap={tutorMap} />
        <QueueSection title="Upcoming trial sessions" description="Trials currently scheduled from now onwards." leads={trials.slice(0,30)} total={trials.length} tutorMap={tutorMap} tone="trial" trial />
        <QueueSection title="Past scheduled trials" description="Review trials whose scheduled time has passed and outcome is not recorded." leads={pastTrials} tutorMap={tutorMap} tone="trial" trial />
        {invalidFollowUps.length > 0 && <QueueSection title="Invalid follow-up dates" description="Correct these dates in the enquiry record." leads={invalidFollowUps} tutorMap={tutorMap} tone="danger" />}
        {invalidTrials.length > 0 && <QueueSection title="Missing or invalid trial dates" description="Review the trial schedule." leads={invalidTrials} tutorMap={tutorMap} tone="danger" trial />}
        <QueueSection title="Upcoming follow-ups" description="The next scheduled follow-ups after today." leads={upcoming.slice(0,30)} total={upcoming.length} tutorMap={tutorMap} />
      </div>
    </div>
  );
}
