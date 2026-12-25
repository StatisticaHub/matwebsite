import Link from "next/link";
import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { formatDateTimeInTimeZone } from "@/lib/time-zone";
import { exactCount, preview, displayCount, rollingWeek } from "@/lib/admin-dashboard-overview";

type SessionRow = { id: string; scheduled_for: string; duration_minutes: number | null; topic: string | null; session_tutor: { name: string } | null; tutoring_engagements: { subject: string; students: { name: string } | null } | null };
type ApplicationRow = { id: string; name: string; subjects: string[] | null };
type OnboardingRow = { id: string; name: string; onboarding_status: string | null };

export default async function AdminCommandCentre() {
  if (!(await getAdminSession())) redirect("/admin/login");
  const supabase = createAdminClient();
  const timeZone = await getAdminTimeZone();
  const now = new Date();
  const { start, end } = rollingWeek(now);
  const [leadsResult, studentsResult, sessionsResult, supportResult, applicationsResult, onboardingResult] = await Promise.all([
    supabase.from("tutoring_leads").select("id", { count: "exact", head: true }).eq("status", "new"),
    supabase.from("students").select("id", { count: "exact", head: true }).eq("status", "active"),
    supabase.from("tutoring_sessions").select("id,scheduled_for,duration_minutes,topic,status,session_tutor:tutors(name),tutoring_engagements(subject,students(name))", { count: "exact" }).eq("status", "planned").gte("scheduled_for", start).lte("scheduled_for", end).order("scheduled_for", { ascending: true }).order("id", { ascending: true }).limit(5),
    supabase.from("student_support_requests").select("id", { count: "exact", head: true }).in("status", ["new", "in_progress"]),
    supabase.from("tutor_applications").select("id,name,subjects", { count: "exact" }).in("status", ["new", "reviewing"]).order("created_at", { ascending: false }).order("id", { ascending: true }).limit(3),
    supabase.from("tutors").select("id,name,onboarding_status", { count: "exact" }).eq("status", "pending").eq("onboarding_status", "submitted").order("onboarding_submitted_at", { ascending: false, nullsFirst: false }).order("id", { ascending: true }).limit(3),
  ]);
  const leads = exactCount(leadsResult);
  const students = exactCount(studentsResult);
  const support = exactCount(supportResult);
  const sessions = preview({ ...sessionsResult, data: sessionsResult.data as unknown as SessionRow[] | null }, 5);
  const applications = preview({ ...applicationsResult, data: applicationsResult.data as unknown as ApplicationRow[] | null }, 3);
  const onboarding = preview({ ...onboardingResult, data: onboardingResult.data as unknown as OnboardingRow[] | null }, 3);
  const incomplete = [leads, students, support].some(value => value === null) || [sessions, applications, onboarding].some(value => !value.complete);
  const metrics = [
    { label: "New enquiries", value: leads, description: "Awaiting review · includes test records", href: "/admin/leads?status=new", attention: true },
    { label: "Active students", value: students, description: "Recorded active status", href: "/admin/students", attention: false },
    { label: "Planned sessions", value: sessions.count, description: "Next rolling 7 days", href: "/admin/sessions", attention: false },
    { label: "Open support requests", value: support, description: "New or in progress · includes scheduling", href: "/admin/requests", attention: true },
  ];
  return (
    <section className="admin-command-centre mat-admin-executive" aria-label="Operational overview">
      <p className="mat-admin-timezone">Snapshot: {formatDateTimeInTimeZone(now.toISOString(), timeZone)} · {timeZone}. Counts are independently retrieved.</p>
      {incomplete && <p role="status" className="mat-admin-data-warning">Some counts or previews are unavailable or incomplete. Check the relevant workspace before making decisions.</p>}
      <div className="admin-command-metrics admin-command-metrics-primary">
        {metrics.map(metric => <Link key={metric.href} href={metric.href} className={`admin-command-metric${metric.attention && metric.value !== null && metric.value > 0 ? " is-attention" : ""}`}><span>{metric.label}</span><strong className={metric.value === null ? "mat-admin-unknown-count" : undefined}>{displayCount(metric.value)}</strong><small>{metric.description}</small></Link>)}
      </div>
      <section className="mat-admin-action-queue" aria-label="Recruitment queue">
        <h2>Recruitment queue</h2>
        <div className="mat-admin-attention-links">
          <Link href="/admin/tutor-applications">Tutor applications <strong>{displayCount(applications.count)}</strong></Link>
          <Link href="/admin/tutors">Tutor onboarding <strong>{displayCount(onboarding.count)}</strong></Link>
        </div>
      </section>
      <div className="admin-command-grid">
        <section className="admin-panel admin-command-panel">
          <div className="admin-card-head"><div><span className="admin-eyebrow">Teaching</span><h2>Next sessions</h2></div><Link href="/admin/sessions">View all →</Link></div>
          {!sessions.complete ? <p className="admin-command-empty">Session preview unavailable.</p> : sessions.count === 0 ? <p className="admin-command-empty">No planned sessions in the next 7 days.</p> : <>
            <p className="mat-admin-timezone">Showing {sessions.rows.length} of {sessions.count} planned sessions.</p>
            <div className="admin-command-list">{sessions.rows.map(session => <Link key={session.id} href={`/admin/sessions/${session.id}`} className="admin-command-row">
              <div className="admin-command-date"><strong>{formatDateTimeInTimeZone(session.scheduled_for, timeZone)}</strong><span>{session.duration_minutes == null ? "Duration not recorded" : `${session.duration_minutes} min`}</span></div>
              <div className="admin-command-copy"><strong>{session.topic || "Tutoring session"}</strong><span>{session.tutoring_engagements?.students?.name || "Student"} · {session.tutoring_engagements?.subject || "Tutoring"}</span><small>{session.session_tutor?.name || "Tutor not assigned"}</small></div><b aria-hidden="true">→</b>
            </Link>)}</div>
          </>}
        </section>
        <section className="admin-panel admin-command-panel">
          <div className="admin-card-head"><div><span className="admin-eyebrow">Tutors</span><h2>Recruitment</h2></div><Link href="/admin/tutor-applications">Review →</Link></div>
          <div className="admin-command-subsection"><div className="admin-command-subhead"><strong>Applications</strong><span>{displayCount(applications.count)}</span></div>
            {!applications.complete ? <p className="admin-command-empty">Application preview unavailable.</p> : applications.count === 0 ? <p className="admin-command-empty">No applications awaiting review.</p> : <div className="admin-command-list compact">{applications.rows.map(item => <Link key={item.id} href={`/admin/tutor-applications?application=${item.id}`} className="admin-command-row"><div className="admin-command-copy"><strong>{item.name || "Applicant"}</strong><span>{(Array.isArray(item.subjects) ? item.subjects.slice(0,3).join(" · ") : "") || "Subjects not recorded"}</span></div><b aria-hidden="true">→</b></Link>)}</div>}
          </div>
          <div className="admin-command-subsection"><div className="admin-command-subhead"><strong>Onboarding</strong><span>{displayCount(onboarding.count)}</span></div>
            {!onboarding.complete ? <p className="admin-command-empty">Onboarding preview unavailable.</p> : onboarding.count === 0 ? <p className="admin-command-empty">No submitted onboarding records awaiting review.</p> : <div className="admin-command-list compact">{onboarding.rows.map(tutor => <Link key={tutor.id} href={`/admin/tutors/${tutor.id}`} className="admin-command-row"><div className="admin-command-copy"><strong>{tutor.name || "Tutor"}</strong><span>Onboarding submitted</span></div><b aria-hidden="true">→</b></Link>)}</div>}
          </div>
        </section>
      </div>
    </section>
  );
}
