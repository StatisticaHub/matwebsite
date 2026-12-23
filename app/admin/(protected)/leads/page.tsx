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
}>;

function formatDate(value: string) {
  return new Intl.DateTimeFormat("en-GB", {
    dateStyle: "medium",
    timeStyle: "short",
    timeZone: "Europe/London",
  }).format(new Date(value));
}

export default async function AdminDashboard({
  searchParams,
}: {
  searchParams: SearchParams;
}) {
  const params = await searchParams;

  const requestedStatus = leadStatuses.includes(
    params.status as LeadStatus
  )
    ? (params.status as LeadStatus)
    : null;

  const search = (params.q || "").trim();

  const supabase = createAdminClient();

  let query = supabase
    .from("tutoring_leads")
    .select("*")
    .order(
      "created_at",
      {
        ascending: false,
      }
    )
    .limit(100);

  if (requestedStatus) {
    query =
      query.eq(
        "status",
        requestedStatus
      );
  }

  if (search) {
    const escaped =
      search.replaceAll(
        ",",
        " "
      );

    query =
      query.or(
        `name.ilike.%${escaped}%,email.ilike.%${escaped}%,subject.ilike.%${escaped}%,reference.ilike.%${escaped}%`
      );
  }

  const {
    data,
    error,
  } = await query;

  if (error) {
    throw new Error(
      error.message
    );
  }

  const leads =
    (data ||
      []) as TutoringLead[];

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
        <div className="admin-card-head"><h2>Enquiry inbox</h2><span>{leads.length} loaded · up to 100</span></div>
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
                <small>{formatDate(lead.created_at)} (UK){lead.country ? ` · ${lead.country}` : ""}</small>
              </div>
              <div className="mat-admin-enquiry-actions">
                <span className={`admin-status status-${lead.status}`}>{leadStatusLabels[lead.status]}</span>
                <Link className="admin-row-link" href={`/admin/leads/${lead.id}`}>Open enquiry →</Link>
              </div>
            </article>
          ))}
          {!leads.length && <div className="admin-empty">No enquiries match this view.</div>}
        </div>
      </section>
      <details className="admin-panel admin-detail-card mat-admin-enquiry-disclosure">
        <summary>Student and tutor health</summary>
        <AdminStudentHealth />
        <AdminTutorHealth />
      </details>
    </div>
  );
}
