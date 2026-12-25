import { ENQUIRY_PAGE_SIZE, enquiryPage, enquirySearch, enquiryFilter, enquiryHref, enquiryCount, enquiryRows, enquiryDate } from "@/lib/admin-enquiry-overview";
import { getAdminSession } from "@/lib/admin-auth";
import { redirect } from "next/navigation";
import Link from "next/link";
import AdminStudentHealth from "@/components/AdminStudentHealth";
import AdminTutorHealth from "@/components/AdminTutorHealth";
import { createAdminClient } from "@/lib/supabase/admin";
import {
  leadStatusLabels,
  leadStatuses,
  type LeadStatus,
  type TutoringLead,
} from "@/lib/admin-data";

export const metadata = {
  title: "Enquiries · MAT Admin",
};

export const dynamic = "force-dynamic";

type SearchParams = Promise<{
  status?: string;
  q?: string;
  page?: string;
}>;

export default async function AdminDashboard({
  searchParams,
}: {
  searchParams: SearchParams;
}) {
  const params = await searchParams;
  if (!(await getAdminSession())) redirect("/admin/login");

  const requestedStatus = leadStatuses.includes(
    params.status as LeadStatus
  )
    ? (params.status as LeadStatus)
    : null;

  const { text: search, valid } = enquirySearch(params.q);
  const page = enquiryPage(params.page);
  const offset = (page - 1) * ENQUIRY_PAGE_SIZE;
  if (!valid) return <div className="admin-page"><h1>Enquiries</h1><p role="alert">Search is too long or contains unsupported characters.</p><Link href="/admin/leads">Clear search</Link></div>;

  const supabase = createAdminClient();

  let query = supabase
    .from("tutoring_leads")
    .select("id,reference,name,email,subject,level,topic,support_type,urgency,created_at,country,status", { count: "exact" })
    .order(
      "created_at",
      {
        ascending: false,
      }
    )
    .order("id", { ascending: false })
    .range(offset, offset + ENQUIRY_PAGE_SIZE - 1);

  if (requestedStatus) {
    query =
      query.eq(
        "status",
        requestedStatus
      );
  }

  if (search) query = query.or(enquiryFilter(search));
  const result = await query;
  const count = enquiryCount(result);
  const leads = enquiryRows(result, offset, ENQUIRY_PAGE_SIZE) as Pick<TutoringLead, "id"|"reference"|"name"|"email"|"subject"|"level"|"topic"|"support_type"|"urgency"|"created_at"|"country"|"status">[];
  const lastPage = Math.max(1, Math.ceil(count / ENQUIRY_PAGE_SIZE));
  if (page > lastPage) redirect(enquiryHref(search, requestedStatus, Math.min(lastPage, 10000)));

  return (
    <div className="admin-page mat-admin-enquiries">
      <header className="admin-page-head">
        <div><h1>Enquiries</h1><p>Review new requests, contact students and arrange tutoring.</p></div>
        <div><Link className="admin-secondary-button" href="/admin/parent-enquiries">Parent interest</Link> <Link className="admin-secondary-button" href="/admin/onboarding">Student onboarding →</Link></div>
      </header>
      <section className="admin-panel admin-detail-card">
        <form className="mat-admin-tutor-filter" action="/admin/leads">
          <label><span>Search enquiries</span><input name="q" defaultValue={search} placeholder="Name, email, subject or reference" /></label>
          <label><span>Status</span><select name="status" defaultValue={requestedStatus || ""}><option value="">All statuses</option>{leadStatuses.map(status => <option key={status} value={status}>{leadStatusLabels[status]}</option>)}</select></label>
          <button className="admin-primary-button" type="submit">Filter</button>
          {(search || requestedStatus) && <Link href="/admin/leads" className="admin-row-link">Clear filters</Link>}
        </form>
        <div className="admin-card-head"><h2>Enquiry inbox</h2><span>{count} matching · {leads.length} displayed (includes test records)</span></div>
        <div className="mat-admin-enquiry-list">
          {leads.map(lead => (
            <article key={lead.id}>
              <div className="mat-admin-enquiry-name">
                <Link href={`/admin/leads/${lead.id}`}><strong>{lead.name}</strong></Link>
                <small>{lead.email}</small>
                <small>{lead.reference}</small>
              </div>
              <div className="mat-admin-enquiry-request">
                <strong>{lead.subject} · {lead.level}</strong>
                <span>{lead.topic || lead.support_type}</span>
                {lead.urgency && <small>{lead.urgency}</small>}
                <small>{enquiryDate(lead.created_at)} (UK){lead.country ? ` · ${lead.country}` : ""}</small>
              </div>
              <div className="mat-admin-enquiry-actions">
                <span className={`admin-status status-${lead.status}`}>{leadStatusLabels[lead.status]}</span>
                <Link className="admin-row-link" href={`/admin/leads/${lead.id}`}>Open enquiry →</Link>
              </div>
            </article>
          ))}
          {!leads.length && <div className="admin-empty">No enquiries match this view.</div>}
        </div>
        <nav className="mat-admin-student-pagination" aria-label="Enquiry pages">
          {page > 1 && <Link className="admin-secondary-button" href={enquiryHref(search, requestedStatus, page - 1)}>Previous</Link>}
          <span>Page {page} of {lastPage}</span>
          {page < lastPage && page < 10000 && <Link className="admin-secondary-button" href={enquiryHref(search, requestedStatus, page + 1)}>Next</Link>}
        </nav>
      </section>
      <details className="admin-panel admin-detail-card mat-admin-enquiry-disclosure">
        <summary>Student and tutor health</summary>
        <AdminStudentHealth />
        <AdminTutorHealth />
      </details>
    </div>
  );
}
