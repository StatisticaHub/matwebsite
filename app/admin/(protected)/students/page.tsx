import Link from "next/link";
import { createAdminClient } from "@/lib/supabase/admin";
import type { Student, TutoringEngagement } from "@/lib/delivery-data";
import type { Tutor } from "@/lib/admin-data";
import { createStudentEngagement } from "@/app/admin/delivery-actions";

export const metadata = { title: "Students" };
export const dynamic = "force-dynamic";

type SearchParams = Promise<{ q?: string }>;

export default async function StudentsPage({ searchParams }: { searchParams: SearchParams }) {
  const params = await searchParams;
  const search = (params.q || "").trim();
  const supabase = createAdminClient();

  let studentQuery = supabase.from("students").select("*").order("updated_at", { ascending: false }).limit(150);
  if (search) {
    const escaped = search.replaceAll(",", " ");
    studentQuery = studentQuery.or(`name.ilike.%${escaped}%,email.ilike.%${escaped}%,institution.ilike.%${escaped}%,programme.ilike.%${escaped}%`);
  }

  const [{ data: studentData, error }, { data: engagementData, error: engagementError }, { data: tutorData, error: tutorError }] = await Promise.all([
    studentQuery,
    supabase.from("tutoring_engagements").select("*").order("created_at", { ascending: false }),
    supabase.from("tutors").select("*").eq("status", "active").order("name"),
  ]);
  if (error) throw new Error(error.message);

  const students = (studentData || []) as Student[];
  const engagements = (engagementData || []) as TutoringEngagement[];
  const tutors = (tutorData || []) as Tutor[];
  const engagementsByStudent = new Map<string, TutoringEngagement[]>();
  for (const engagement of engagements) {
    const items = engagementsByStudent.get(engagement.student_id) || [];
    items.push(engagement);
    engagementsByStudent.set(engagement.student_id, items);
  }
  const tutorMap = new Map(tutors.map(tutor => [tutor.id, tutor]));
  const activeCount = students.filter(student => student.status === "active").length;

  return (
    <div className="admin-page mat-admin-directory">
      <header className="admin-page-head">
        <div><h1>Students</h1><p>Manage student records, courses and tutor assignments.</p></div>
        <Link className="admin-secondary-button" href="/admin/leads">Enquiries</Link>
      </header>
      <details className="admin-panel admin-action-card mat-admin-add">
        <summary><span>+ Add student</span><small>Manual enrolment</small></summary>
        <p className="admin-help">For students who have not enquired through the website.</p>
        <form action={createStudentEngagement}>
            <label><span>Name</span><input name="name" required /></label>
            <label><span>Email</span><input name="email" type="email" required /></label>
            <label><span>Phone</span><input name="phone" /></label>
            <label><span>Country</span><input name="country" /></label>
            <label><span>Academic level</span><input name="academicLevel" placeholder="Master's" /></label>
            <label><span>Institution</span><input name="institution" placeholder="University of Sussex" /></label>
            <label><span>Programme</span><input name="programme" placeholder="MSc Data Science" /></label>
            <label><span>Subject</span><input name="subject" required placeholder="Statistics" /></label>
            <label><span>Module / course</span><input name="module" placeholder="Linear Statistical Models" /></label>
            <label><span>Goal</span><textarea name="goal" placeholder="What is the student trying to achieve?" /></label>
            <label><span>Weak topics</span><input name="weakTopics" placeholder="Probability, regression, hypothesis testing" /></label>
            <div className="admin-form-grid-2"><label><span>Confidence (1–5)</span><input name="confidence" type="number" min="1" max="5" /></label><label><span>Next deadline</span><input name="upcomingDeadline" type="date" /></label></div>
            <label><span>Learning preference</span><input name="learningStyle" placeholder="Worked examples, theory first, exam practice…" /></label>
            <label><span>Initial assessment</span><textarea name="assessmentSummary" placeholder="Gaps, strengths and recommended teaching approach" /></label>
            <p className="admin-help">New students start unassigned. Verify the learner’s age in Safeguarding before assigning a tutor.</p>
            <div className="admin-form-grid-2">
              <label><span>Frequency</span><input name="frequency" placeholder="Weekly" /></label>
              <label><span>Session minutes</span><input name="sessionDuration" type="number" min="15" max="480" defaultValue="60" /></label>
            </div>
            <button className="admin-primary-button" type="submit">Create student</button>
          </form>
      </details>
      {(engagementError || tutorError) && <p className="mat-admin-data-warning" role="status">Some course or tutor information could not be loaded. Open the student record before making changes.</p>}
      <section className="admin-panel mat-admin-student-list" aria-label="Student directory">
        <div className="admin-toolbar">
          <form className="admin-search" action="/admin/students">
            <input aria-label="Search students" name="q" defaultValue={search} placeholder="Search name, email, institution or programme" />
            <button type="submit">Search</button>
            {search && <Link className="admin-secondary-button" href="/admin/students">Clear</Link>}
          </form>
          <p className="mat-admin-list-scope">{students.length} displayed · {activeCount} active{students.length === 150 ? " · Refine search for more results" : ""}</p>
        </div>
        {students.map(student => {
          const items = engagementsByStudent.get(student.id) || [];
          const academic = Array.from(new Set([student.academic_level, student.programme, student.institution].filter(value => value && value.trim() && value.trim().toLowerCase() !== "n/a")));
          return <article className="mat-admin-student-row" key={student.id}>
            <div className="mat-admin-student-head">
              <div className="mat-admin-student-identity">
                <span className="mat-admin-initials" aria-hidden="true">{student.name.trim().split(/\s+/).slice(0,2).map(word => word[0]?.toUpperCase()).join("")}</span>
                <div><h2><Link href={`/admin/students/${student.id}`}>{student.name}</Link></h2><p>{student.email}</p>{academic.length > 0 && <p>{academic.join(" · ")}</p>}</div>
              </div>
              <div className="mat-admin-student-actions"><span className="mat-admin-state" data-state={student.status}>{student.status}</span><Link className="admin-primary-button" href={`/admin/students/${student.id}`}>Open student</Link><Link className="admin-row-link" href={`/admin/students/${student.id}/edit`}>Edit</Link></div>
            </div>
            <div className="mat-admin-engagement-list">
              {items.map(engagement => {
                const tutor = engagement.tutor_id ? tutorMap.get(engagement.tutor_id) : null;
                const title = engagement.module || engagement.title || engagement.subject;
                return <Link className="mat-admin-engagement-row" key={engagement.id} href={`/admin/students/${student.id}?engagement=${encodeURIComponent(engagement.id)}`}>
                  <div><strong>{title}</strong><small>{[engagement.subject !== title ? engagement.subject : null, tutor?.name || (engagement.tutor_id ? "Assigned tutor · details in record" : "Unassigned tutor")].filter(Boolean).join(" · ")}</small></div>
                  <span className="mat-admin-state" data-state={engagement.status}>{engagement.status}</span><span aria-hidden="true">→</span>
                </Link>;
              })}
              {!items.length && <p className="mat-admin-list-scope">No tutoring courses returned.</p>}
            </div>
          </article>;
        })}
        {!students.length && <div className="admin-empty">{search ? "No students match your search." : "No student records yet."}</div>}
      </section>
    </div>
  );
}
