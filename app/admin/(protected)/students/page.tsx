import Link from "next/link";
import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import { PAGE_SIZE, MAX_PAGE, parseDirectory, studentSearchFilter, exactHistoryCount, completeRows, chunks, directoryHref } from "@/lib/admin-student-directory";
import { createAdminClient } from "@/lib/supabase/admin";
import type { Student, TutoringEngagement } from "@/lib/delivery-data";
import type { Tutor } from "@/lib/admin-data";
import { createStudentEngagement } from "@/app/admin/delivery-actions";

export const metadata = { title: "Students" };
export const dynamic = "force-dynamic";

type SearchParams = Promise<{ q?: string | string[]; status?: string | string[]; page?: string | string[] }>;

export default async function StudentsPage({ searchParams }: { searchParams: SearchParams }) {
  if (!await getAdminSession()) redirect("/admin/login");
  const params = await searchParams;
  const { search, valid, status, page } = parseDirectory(params.q, params.status, params.page);
  if (!valid) return <div className="admin-page"><h1>Students</h1><p role="alert">Search is too long or contains unsupported wildcard or control characters.</p><Link href="/admin/students">Return to student directory</Link></div>;
  const supabase = createAdminClient();
  const offset = (page - 1) * PAGE_SIZE;
  let studentQuery = supabase.from("students").select("id,name,email,academic_level,institution,programme,status", { count: "exact" }).order("updated_at", { ascending: false }).order("id").range(offset, offset + PAGE_SIZE - 1);
  if (status !== "all") studentQuery = studentQuery.eq("status", status);
  if (search) studentQuery = studentQuery.or(studentSearchFilter(search));
  const studentResult = await studentQuery;
  const matchingCount = exactHistoryCount(studentResult);
  const students = completeRows(studentResult, offset, PAGE_SIZE) as Pick<Student, "id" | "name" | "email" | "academic_level" | "institution" | "programme" | "status">[];
  const lastPage = Math.max(1, Math.ceil(matchingCount / PAGE_SIZE));
  if (page > lastPage) redirect(directoryHref(search, status, lastPage));
  const engagementResults = await Promise.all(chunks(students.map(student => student.id)).map(ids => supabase.from("tutoring_engagements").select("id,student_id,tutor_id,subject,title,module,status", { count: "exact" }).in("student_id", ids).order("created_at", { ascending: false }).order("id")));
  const engagements = engagementResults.flatMap(result => completeRows(result)) as Pick<TutoringEngagement, "id" | "student_id" | "tutor_id" | "subject" | "title" | "module" | "status">[];
  const studentIds = new Set(students.map(student => student.id));
  if (engagements.some(item => !studentIds.has(item.student_id))) throw new Error("Unexpected student engagement returned.");
  const tutorIds = [...new Set(engagements.flatMap(item => item.tutor_id ? [item.tutor_id] : []))];
  const tutorResults = await Promise.all(chunks(tutorIds).map(ids => supabase.from("tutors").select("id,name", { count: "exact" }).in("id", ids)));
  const tutors = tutorResults.flatMap(result => completeRows(result)) as Pick<Tutor, "id" | "name">[];
  const engagementsByStudent = new Map<string, typeof engagements>();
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
            <fieldset><legend>Tuition fees (optional)</legend>
              <p className="admin-help">Enter 0 for free tuition or no tutor remuneration; leave blank when the rate is not agreed. Both rates use the same currency.</p>
              <div className="admin-form-grid-3"><label><span>Currency</span><select name="currency" defaultValue="GBP"><option>GBP</option><option>USD</option><option>CAD</option><option>EUR</option><option>INR</option></select></label><label><span>Student hourly fee</span><input name="studentRate" type="number" min="0" max="99999999.99" step="0.01" /></label><label><span>Tutor hourly remuneration</span><input name="tutorRate" type="number" min="0" max="99999999.99" step="0.01" /></label></div>
            </fieldset>
            <button className="admin-primary-button" type="submit">Create student</button>
          </form>
      </details>
      <section className="admin-panel mat-admin-student-list" aria-label="Student directory">
        <div className="admin-toolbar">
          <form className="admin-search" action="/admin/students">
            <input aria-label="Search students" name="q" defaultValue={search} maxLength={120} placeholder="Search name, email, institution or programme" />
            <select aria-label="Filter student status" name="status" defaultValue={status}><option value="all">All statuses</option><option value="active">Active</option><option value="prospect">Prospect</option><option value="inactive">Inactive / archived</option></select>
            <button type="submit">Search</button>
            {(search || status !== "all") && <Link className="admin-secondary-button" href="/admin/students">Clear</Link>}
          </form>
          <p className="mat-admin-list-scope">{matchingCount} matching · {students.length} on this page · {activeCount} active on this page</p>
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
        {!students.length && <div className="admin-empty">{search || status !== "all" ? "No students match your filters." : "No student records yet."}</div>}
        <nav className="mat-admin-student-pagination" aria-label="Student directory pages">
          {page > 1 && <Link className="admin-secondary-button" href={directoryHref(search, status, page - 1)}>Previous</Link>}
          <span>Page {page} of {lastPage}</span>
          {page < lastPage && page < MAX_PAGE && <Link className="admin-secondary-button" href={directoryHref(search, status, page + 1)}>Next</Link>}
          {page === MAX_PAGE && page < lastPage && <span>Refine your search to view more records.</span>}
        </nav>
      </section>
    </div>
  );
}
