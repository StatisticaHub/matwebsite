import Link from "next/link";
import { getAdminSession } from "@/lib/admin-auth";
import { completeTutorRows, tutorPageNumber, tutorPageHref } from "@/lib/admin-tutor-overview";
import { redirect } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import type { Tutor } from "@/lib/admin-data";
import { createTutor, toggleTutorStatus } from "@/app/admin/actions";

export const metadata = { title: "Tutors" };
export const dynamic = "force-dynamic";

type SearchParams = Promise<{ deleted?: string; q?: string | string[]; status?: string | string[]; page?: string | string[] }>;

export default async function TutorsAdminPage({ searchParams }: { searchParams: SearchParams }) {
  const params = await searchParams;
  if (!await getAdminSession()) redirect("/admin/login");
  const supabase = createAdminClient();
  const result = await supabase.from("tutors").select("id,name,email,headline,subjects,specialisms,status,verified,onboarding_status,hourly_rate,currency,timezone,weekly_capacity_hours,max_active_students,portal_enabled,auth_user_id", { count: "exact" }).order("name").order("id");
  const tutors = completeTutorRows(result) as Pick<Tutor, "id" | "name" | "email" | "headline" | "subjects" | "specialisms" | "status" | "verified" | "onboarding_status" | "hourly_rate" | "currency" | "timezone" | "weekly_capacity_hours" | "max_active_students" | "portal_enabled" | "auth_user_id">[];
  const search = typeof params.q === "string" ? params.q.trim().slice(0, 120) : "";
  const status = params.status === "active" || params.status === "pending" || params.status === "inactive" ? params.status : "all";
  const matching = tutors.filter(tutor =>
    (status === "all" || tutor.status === status) &&
    (!search || [tutor.name, tutor.email, tutor.headline, ...(tutor.subjects || []), ...(tutor.specialisms || [])].filter(Boolean).join(" ").toLowerCase().includes(search.toLowerCase()))
  );

  const lastPage = Math.max(1, Math.ceil(matching.length / 50));
  const page = Math.min(tutorPageNumber(params.page), lastPage);
  const visible = matching.slice((page - 1) * 50, page * 50);
  return (
    <div className="admin-page mat-admin-directory mat-admin-tutors">
      <header className="admin-page-head">
        <div>
          <h1>Tutors</h1>
          <p>Manage teaching profiles, assignments and portal access.</p>
        </div>
      </header>

      <div className="mat-admin-head-actions"><Link className="admin-secondary-button" href="/admin/tutor-applications">Tutor applications</Link><Link className="admin-secondary-button" href="/admin/tutor-academy">Tutor academy</Link></div>
      <div className="mat-admin-course-facts">{([ ["Active", "active"], ["Pending", "pending"], ["Inactive", "inactive"] ] as const).map(([label, state]) => <div key={state}><span>{label}</span><strong>{tutors.filter(t => t.status === state).length}</strong></div>)}</div>
      {params.deleted === "1" && (
        <div className="admin-inline-message success">Tutor profile deleted.</div>
      )}

        <details className="admin-panel admin-action-card mat-admin-add mat-admin-add-tutor">
          <summary><span>+ Add tutor</span><small>New teaching profile</small></summary>
          <form action={createTutor}>
            <label><span>Name</span><input name="name" required /></label>
            <label><span>Email</span><input name="email" type="email" required /></label>
            <label><span>Professional headline</span><input name="headline" placeholder="Medical Statistician · MSc Statistics" /></label>
            <label><span>Subjects</span><input name="subjects" placeholder="Statistics, Biostatistics, Bioinformatics" /><small>Comma-separated</small></label>
            <label><span>Levels</span><input name="levels" placeholder="Undergraduate, Master's" /><small>Comma-separated</small></label>

            <label>
              <span>Specialist topics / methods</span>
              <input
                name="specialisms"
                placeholder="Regression, Econometrics, R, Survival Analysis"
              />
              <small>Comma-separated</small>
            </label>

            <label>
              <span>Qualifications</span>
              <textarea
                name="qualifications"
                placeholder="MSc Statistics, PhD candidate, professional qualifications…"
              />
            </label>

            <label>
              <span>Teaching / tutoring experience</span>
              <textarea
                name="teachingExperience"
                placeholder="University tutoring, classroom teaching, research supervision, industry experience…"
              />
            </label>

            <label>
              <span>Teaching languages</span>
              <input
                name="languages"
                placeholder="English, Hindi"
              />
              <small>Comma-separated</small>
            </label>

            <label><span>Timezone</span><input name="timezone" placeholder="Europe/London" /></label>
            <label><span>Availability notes</span><textarea name="availability" placeholder="Tue/Thu evenings; weekends" /></label>
            <fieldset className="admin-match-fieldset"><legend>Available days</legend><div className="admin-check-grid">{["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"].map((day) => <label className="admin-check" key={day}><input type="checkbox" name="availabilityDays" value={day.toLowerCase()} /><span>{day}</span></label>)}</div></fieldset>
            <fieldset className="admin-match-fieldset"><legend>Teaching periods</legend><div className="admin-check-grid compact">{["Morning","Afternoon","Evening"].map((period) => <label className="admin-check" key={period}><input type="checkbox" name="availabilityPeriods" value={period.toLowerCase()} /><span>{period}</span></label>)}</div></fieldset>
            <div className="admin-form-grid-2"><label><span>Weekly capacity (hours)</span><input name="weeklyCapacityHours" type="number" min="0" max="80" step="0.5" placeholder="10" /></label><label><span>Max active students</span><input name="maxActiveStudents" type="number" min="0" max="100" placeholder="8" /></label></div>
            <label className="admin-check"><input type="checkbox" name="acceptsTrials" value="yes" defaultChecked /><span>Accepting trial sessions</span></label>
            <label><span>Internal hourly rate</span><div className="admin-rate-row"><select name="currency" defaultValue="GBP"><option>GBP</option><option>USD</option><option>CAD</option><option>EUR</option><option>INR</option></select><input name="hourlyRate" type="number" min="0" step="0.01" /></div></label>
            <p className="admin-help">
              New tutor records start as <strong>Pending</strong>. Review the tutor profile,
              record verification and activate them from their tutor record.
            </p>
            <button className="admin-primary-button" type="submit">Add tutor</button>
          </form>
        </details>
        <section className="admin-panel admin-detail-card">
          <div className="admin-card-head"><h2>Teaching team</h2><span>{matching.length} matching · {tutors.length} total</span></div>
          <form className="mat-admin-tutor-filter" action="/admin/tutors">
            <label><span>Search tutors</span><input name="q" defaultValue={search} maxLength={120} placeholder="Name, subject or email" /></label>
            <label><span>Status</span><select name="status" defaultValue={status}><option value="all">All statuses</option><option value="active">Active</option><option value="pending">Pending</option><option value="inactive">Inactive</option></select></label>
            <button className="admin-primary-button" type="submit">Filter</button>
            {(search || status !== "all") && <Link className="admin-row-link" href="/admin/tutors">Clear</Link>}
          </form>
          <div className="admin-tutor-list">
            {visible.map((tutor) => (
              <article key={tutor.id}>
                <div className="admin-tutor-main">
                  <div>
                    <strong><Link href={`/admin/tutors/${tutor.id}`}>{tutor.name}</Link></strong>
                    {tutor.verified && <span className="verified-badge">Verified</span>}
                  </div>
                  <span>{tutor.headline || tutor.email}</span>
                  <small>{(tutor.subjects || []).join(" · ") || "Subjects not set"}</small>
                  {(tutor.specialisms || []).length > 0 && (
                    <small>
                      Specialist: {tutor.specialisms.slice(0, 4).join(" · ")}
                    </small>
                  )}
                </div>

                <div className="admin-tutor-meta">
                  <span>{tutor.hourly_rate != null ? `${tutor.currency} ${tutor.hourly_rate}/hr` : "Rate not set"}</span>
                  <span>{tutor.timezone || "Timezone not set"}</span>
                  <span>Capacity: {tutor.weekly_capacity_hours ?? "Not set"} {tutor.weekly_capacity_hours != null ? "hrs/week" : ""}</span>
                  <span>{tutor.portal_enabled && tutor.auth_user_id ? "Login linked · enabled" : "Login not ready"}</span>
                  <span className="mat-admin-state" data-state={tutor.status}>{tutor.status}</span>
                  {tutor.status === "pending" && (
                    <span>
                      Onboarding: {(tutor.onboarding_status || "unknown").replaceAll("_", " ")}
                    </span>
                  )}
                </div>

                <div className="admin-tutor-actions">
                  <Link className="admin-secondary-button" href={`/admin/tutors/${tutor.id}`}>Open tutor →</Link>
                  {(tutor.status === "active" || (tutor.status === "inactive" && tutor.verified && tutor.onboarding_status === "approved")) && (
                    <form action={toggleTutorStatus}>
                      <input type="hidden" name="tutorId" value={tutor.id} />
                      <input
                        type="hidden"
                        name="nextStatus"
                        value={tutor.status === "active" ? "inactive" : "active"}
                      />
                      <button type="submit" className="admin-link-button">
                        {tutor.status === "active" ? "Pause" : "Activate"}
                      </button>
                    </form>
                  )}
                </div>
              </article>
            ))}
            {!visible.length && <div className="admin-empty">{tutors.length ? "No tutors match your filters." : "No tutor records yet."}</div>}
          </div>
          <nav className="mat-admin-head-actions" aria-label="Tutor directory pages">
            {page > 1 && <Link className="admin-secondary-button" href={tutorPageHref(search, status, page - 1)}>Previous</Link>}
            <span>Page {page} of {lastPage}</span>
            {page < lastPage && <Link className="admin-secondary-button" href={tutorPageHref(search, status, page + 1)}>Next</Link>}
          </nav>
        </section>
    </div>
  );
}
