import Link from "next/link";
import { getAdminSession } from "@/lib/admin-auth";
import { completeTutorRows, exactTutorCount, tutorDate } from "@/lib/admin-tutor-overview";
import { notFound, redirect } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import type { Tutor } from "@/lib/admin-data";
import { deleteTutor, updateTutor } from "@/app/admin/actions";
import { disableTutorPortal, sendTutorPortalInvite } from "@/app/admin/tutor-portal-actions";

export const metadata = { title: "Tutor workspace" };
export const dynamic = "force-dynamic";

type Params = Promise<{ id: string }>;
type SearchParams = Promise<{
  view?: string;
  updated?: string;
  delete?: string;
  portal?: string;
  activation?: string;
  from_application?: string;
}>;

function formatDate(value: string) {
  return tutorDate(value);
}

export default async function TutorDetailPage({
  params,
  searchParams,
}: {
  params: Params;
  searchParams: SearchParams;
}) {
  const { id } = await params;
  const query = await searchParams;
  if (!await getAdminSession()) redirect("/admin/login");
  const supabase = createAdminClient();

  const [
    { data: tutorData, error: tutorError },
    leadsResult,
    engagementsResult,
    sessionsResult,
    trainingResult,
    applicationResult,
  ] = await Promise.all([
    supabase.from("tutors").select("*").eq("id", id).single(),
    supabase.from("tutoring_leads").select("id", { count: "exact", head: true }).eq("assigned_tutor_id", id),
    supabase.from("tutoring_engagements").select("id,student_id,subject,title,module,status,students(name)", { count: "exact" }).eq("tutor_id", id).order("created_at", { ascending: false }).order("id").limit(100),
    supabase.from("tutoring_sessions").select("id", { count: "exact", head: true }).eq("tutor_id", id),
    supabase.from("tutor_course_enrollments").select("id", { count: "exact", head: true }).eq("tutor_id", id),
    supabase.from("tutor_applications").select("id", { count: "exact", head: true }).eq("converted_tutor_id", id),
  ]);

  if (tutorError || !tutorData) notFound();
  if (leadsResult.error) throw new Error(leadsResult.error.message);
  if (engagementsResult.error) throw new Error(engagementsResult.error.message);
  if (sessionsResult.error) throw new Error(sessionsResult.error.message);

  const tutor = tutorData as Tutor;
  const leadCount = exactTutorCount(leadsResult);
  const engagementCount = exactTutorCount(engagementsResult);
  const sessionCount = exactTutorCount(sessionsResult);
  const linkedCount = leadCount + engagementCount + sessionCount + exactTutorCount(trainingResult) + exactTutorCount(applicationResult);
  const deletionBlocked = linkedCount > 0 || Boolean(tutor.auth_user_id) || tutor.portal_enabled === true;

  const assignedCourses = completeTutorRows(engagementsResult, 100) as unknown as {
    id: string; student_id: string; subject: string; title: string; module: string | null; status: string;
    students: { name: string } | { name: string }[] | null;
  }[];
  const portalReady = tutor.portal_enabled === true && Boolean(tutor.auth_user_id);
  const view = query.view === "profile" || query.view === "access" || query.view === "students"
    ? query.view
    : query.activation || query.updated ? "profile" : query.portal || query.delete || tutor.status === "pending" ? "access" : "students";
  const href = `/admin/tutors/${tutor.id}`;

  return (
    <div className="admin-page mat-admin-tutor-workspace">
      <div className="admin-breadcrumb"><Link href="/admin/tutors">← Tutors</Link><span>{tutor.name}</span></div>

      <header className="admin-page-head admin-lead-head">
        <div>
          <h1>{tutor.name}</h1>
          <p>{tutor.email}</p>
        </div>
        <div className="admin-head-actions">
          <Link className="admin-secondary-button" href={`/admin/safeguarding/tutor/${tutor.id}`}>Safeguarding</Link>
          <Link
            className="admin-secondary-button"
            href={`/admin/tutors/${tutor.id}/training`}
          >
            Tutor Training
          </Link>

          <span className="mat-admin-state" data-state={tutor.status}>
            {tutor.status}
          </span>
        </div>
      </header>

      {query.updated === "1" && (
        <div className="admin-inline-message success">Tutor profile updated.</div>
      )}
      {query.delete === "name_mismatch" && (
        <div className="admin-inline-message warning">The confirmation name did not match. Tutor was not deleted.</div>
      )}
      {query.delete === "linked" && (
        <div className="admin-inline-message warning">This tutor has linked records or portal access, so permanent deletion is blocked. Set the tutor to inactive instead.</div>
      )}
      {query.portal === "sent" && <div className="admin-inline-message success">Tutor portal access email sent.</div>}
      {query.portal === "disabled" && <div className="admin-inline-message warning">Tutor portal access disabled.</div>}

      {query.from_application === "1" && (
        <div className="admin-inline-message success">
          Tutor record created. Send portal access to begin onboarding.
        </div>
      )}

      {query.activation === "onboarding" && (
        <div className="admin-inline-message warning">
          This tutor cannot be activated until they submit their onboarding profile.
        </div>
      )}

      {query.activation === "verification" && (
        <div className="admin-inline-message warning">
          Confirm qualifications / identity verification before activating this tutor.
        </div>
      )}

      <div className="mat-admin-course-facts">
        <div><span>Assigned courses</span><strong>{engagementCount}</strong></div>
        <div><span>Recorded sessions · all statuses</span><strong>{sessionCount}</strong></div>
        <div><span>Default tutor hourly rate</span><strong>{tutor.hourly_rate == null ? "Not set" : `${tutor.currency} ${tutor.hourly_rate}/hr`}</strong></div>
      </div>
      <nav className="mat-admin-student-tabs" aria-label="Tutor workspace">
        {([ ["students", "Assigned students"], ["profile", "Teaching profile"], ["access", "Account & access"] ] as const).map(([key, label]) => <Link key={key} href={`${href}?view=${key}`} className={view === key ? "is-active" : ""} aria-current={view === key ? "page" : undefined}>{label}</Link>)}
      </nav>
      {view === "students" && <section className="admin-panel admin-detail-card">
        <div className="admin-card-head"><h2>Assigned courses</h2><span>{assignedCourses.length} of {engagementCount}</span></div>
        <p className="admin-help">One record per tutoring engagement, including past courses.</p>
        {assignedCourses.length < engagementCount && <p className="mat-admin-data-warning">Only the latest 100 assigned courses are displayed.</p>}
        <div className="mat-admin-engagement-list">
          {assignedCourses.map(course => {
            const student = Array.isArray(course.students) ? course.students[0] : course.students;
            return <Link key={course.id} className="mat-admin-engagement-row" href={`/admin/students/${course.student_id}?engagement=${encodeURIComponent(course.id)}`}>
              <div><strong>{student?.name || "Student record"}</strong><small>{course.module || course.title || course.subject}</small></div>
              <span className="mat-admin-state" data-state={course.status}>{course.status}</span><span aria-hidden="true">→</span>
            </Link>;
          })}
          {!assignedCourses.length && <div className="admin-empty">No assigned courses.</div>}
        </div>
        <div className="mat-admin-head-actions mat-admin-tutor-links"><Link className="admin-secondary-button" href="/admin/students">Student directory</Link><Link className="admin-secondary-button" href={`/admin/finance?side=tutor&tutor=${encodeURIComponent(tutor.id)}`}>Tutor payouts</Link></div>
      </section>}
      {view === "profile" && (
        <section
          id="tutor-profile-review"
          className="admin-panel admin-detail-card admin-tutor-edit-card"
        >
          <div className="admin-card-head"><h2>Teaching profile</h2><span>{tutor.verified ? "Verified" : "Not verified"}</span></div>
          <form action={updateTutor} className="admin-tutor-edit-form">
            <input type="hidden" name="tutorId" value={tutor.id} />

            <label><span>Name</span><input name="name" required defaultValue={tutor.name} /></label>
            <label><span>Email</span><input name="email" type="email" required defaultValue={tutor.email} /></label>
            <label><span>Professional headline</span><input name="headline" defaultValue={tutor.headline || ""} placeholder="Medical Statistician · MSc Statistics" /></label>
            <label><span>Subjects</span><input name="subjects" defaultValue={(tutor.subjects || []).join(", ")} placeholder="Statistics, Data Science" /><small>Comma-separated</small></label>
            <label><span>Levels</span><input name="levels" defaultValue={(tutor.levels || []).join(", ")} placeholder="Undergraduate, Master's" /><small>Comma-separated</small></label>

            <label>
              <span>Specialist topics / methods</span>
              <input
                name="specialisms"
                defaultValue={(tutor.specialisms || []).join(", ")}
                placeholder="Regression, Econometrics, R, Survival Analysis"
              />
              <small>Comma-separated</small>
            </label>

            <label>
              <span>Qualifications</span>
              <textarea
                name="qualifications"
                defaultValue={tutor.qualifications || ""}
                placeholder="Degrees, qualifications and relevant professional training"
              />
            </label>

            <label>
              <span>Teaching / tutoring experience</span>
              <textarea
                name="teachingExperience"
                defaultValue={tutor.teaching_experience || ""}
                placeholder="Teaching, tutoring, research or relevant professional experience"
              />
            </label>

            <label>
              <span>Teaching languages</span>
              <input
                name="languages"
                defaultValue={(tutor.languages || []).join(", ")}
                placeholder="English, Hindi"
              />
              <small>Comma-separated</small>
            </label>

            <details className="mat-admin-tutor-preferences">
            <summary>Availability and teaching preferences</summary>
            <label><span>Timezone</span><input name="timezone" defaultValue={tutor.timezone || ""} placeholder="Europe/London" /></label>
            <label><span>Availability notes</span><textarea name="availability" defaultValue={tutor.availability_notes || ""} placeholder="Tue/Thu evenings; weekends" /></label>

            <fieldset className="admin-match-fieldset"><legend>Available days</legend><div className="admin-check-grid">{["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"].map((day) => { const value = day.toLowerCase(); return <label className="admin-check" key={day}><input type="checkbox" name="availabilityDays" value={value} defaultChecked={(tutor.availability_days || []).includes(value)} /><span>{day}</span></label>; })}</div></fieldset>
            <fieldset className="admin-match-fieldset"><legend>Teaching periods</legend><div className="admin-check-grid compact">{["Morning","Afternoon","Evening"].map((period) => { const value = period.toLowerCase(); return <label className="admin-check" key={period}><input type="checkbox" name="availabilityPeriods" value={value} defaultChecked={(tutor.availability_periods || []).includes(value)} /><span>{period}</span></label>; })}</div></fieldset>
            <div className="admin-form-grid-2"><label><span>Weekly capacity (hours)</span><input name="weeklyCapacityHours" type="number" min="0" max="80" step="0.5" defaultValue={tutor.weekly_capacity_hours ?? ""} placeholder="10" /></label><label><span>Max active students</span><input name="maxActiveStudents" type="number" min="0" max="100" defaultValue={tutor.max_active_students ?? ""} placeholder="8" /></label></div>
            <label className="admin-check"><input type="checkbox" name="acceptsTrials" value="yes" defaultChecked={tutor.accepts_trials !== false} /><span>Accepting trial sessions</span></label>

            </details>
            <div className="admin-form-grid-2">
              <label><span>Status</span><select name="status" defaultValue={tutor.status}><option value="active">Active</option><option value="inactive">Inactive</option><option value="pending">Pending</option></select></label>
              <label><span>Internal hourly rate</span><div className="admin-rate-row"><select name="currency" defaultValue={tutor.currency || "GBP"}><option>GBP</option><option>USD</option><option>CAD</option><option>EUR</option><option>INR</option></select><input name="hourlyRate" type="number" min="0" step="0.01" defaultValue={tutor.hourly_rate ?? ""} /></div></label>
            </div>

            <label>
              <span>Verification notes (internal)</span>
              <textarea
                name="verificationNotes"
                defaultValue={tutor.verification_notes || ""}
                placeholder="Qualification checked, identity reviewed, reference notes…"
              />
              <small>Private admin information. Tutors and students do not see this.</small>
            </label>

            <label className="admin-check">
              <input
                type="checkbox"
                name="verified"
                value="yes"
                defaultChecked={tutor.verified}
              />
              <span>Qualifications / identity verified</span>
            </label>

            <button className="admin-primary-button" type="submit">
              Save tutor changes
            </button>
          </form>
        </section>
      )}
      {view === "access" && <div className="mat-admin-tutor-access">
        <section className="admin-panel admin-action-card">
          <div className="admin-card-head"><h2>Account checklist</h2><span>{tutor.status}</span></div>
          <dl className="admin-tutor-record-summary">
            <div><dt>Portal access</dt><dd>{portalReady ? "Ready" : "Not ready"}</dd></div>
            <div><dt>Onboarding</dt><dd>{(tutor.onboarding_status || "unknown").replaceAll("_", " ")}</dd></div>
            <div><dt>Submitted</dt><dd>{tutor.onboarding_submitted_at ? formatDate(tutor.onboarding_submitted_at) : "Not recorded"}</dd></div>
            <div><dt>Last onboarding update</dt><dd>{tutor.onboarding_updated_at ? formatDate(tutor.onboarding_updated_at) : "Not recorded"}</dd></div>
            <div><dt>Qualifications / identity</dt><dd>{tutor.verified ? "Verified" : "Not verified"}</dd></div>
          </dl>
          {tutor.status === "pending" && <p className="admin-help">Review the onboarding profile and confirm verification before activating the tutor. Existing activation checks still apply.</p>}
          <Link className="admin-secondary-button" href={`${href}?view=profile#tutor-profile-review`}>Review profile & status →</Link>
        </section>
          <section className="admin-panel admin-action-card">
            <h2>Tutor portal</h2>
            <p className="admin-help">Give this tutor secure access to only their assigned students, trials, sessions and availability.</p>
            <dl className="admin-tutor-record-summary">
              <div><dt>Portal</dt><dd>{tutor.portal_enabled ? "Enabled" : "Disabled"}</dd></div>
              <div><dt>Auth account</dt><dd>{tutor.auth_user_id ? "Linked" : "Not linked"}</dd></div>
              <div><dt>Last access email</dt><dd>{tutor.portal_invited_at ? formatDate(tutor.portal_invited_at) : "Never"}</dd></div>
            </dl>
            <form action={sendTutorPortalInvite}>
              <input type="hidden" name="tutorId" value={tutor.id} />
              <button className="admin-primary-button" type="submit">{tutor.auth_user_id ? "Send password / access link" : "Enable & send portal invite"}</button>
            </form>
            {tutor.portal_enabled && <form action={disableTutorPortal} style={{ marginTop: 10 }}><input type="hidden" name="tutorId" value={tutor.id} /><button className="admin-secondary-button" type="submit">Disable portal access</button></form>}
          </section>
        <section className="admin-panel admin-action-card">
          <h2>Record details</h2>
          <dl className="admin-tutor-record-summary">
            <div><dt>Created</dt><dd>{formatDate(tutor.created_at)}</dd></div>
            <div><dt>Updated</dt><dd>{formatDate(tutor.updated_at)}</dd></div>
            <div><dt>Assigned enquiries</dt><dd>{leadCount}</dd></div>
          </dl>
        </section>
          <details className="admin-panel admin-action-card admin-danger-zone mat-admin-tutor-delete">
            <summary>Remove tutor profile</summary>
            {deletionBlocked ? (
              <>
                <p>This tutor has linked operational or training records, a converted application, or linked portal access. Permanent deletion is disabled to preserve your history.</p>
                <p className="admin-help">To remove the tutor from active matching, set their status to <strong>Inactive</strong> in <Link href={`${href}?view=profile`}>Teaching profile</Link>.</p>
              </>
            ) : (
              <>
                <p>No linked leads, engagements, sessions, training, converted applications or portal accounts were found. Other database dependencies may still prevent deletion.</p>
                <form action={deleteTutor} className="admin-delete-tutor-form">
                  <input type="hidden" name="tutorId" value={tutor.id} />
                  <label>
                    <span>Type <strong>{tutor.name}</strong> to confirm</span>
                    <input name="confirmName" required autoComplete="off" />
                  </label>
                  <button className="admin-danger-button" type="submit">Permanently delete tutor</button>
                </form>
              </>
            )}
          </details>
      </div>}
    </div>
  );
}
