import { redirect } from "next/navigation";
import MatFinanceLedger from "@/components/MatFinanceLedger";
import MatPaymentReconciliation from "@/components/MatPaymentReconciliation";
import { getStudentSession } from "@/lib/student-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { FINANCE_PAGE_SIZE, financePage, financeStatus, type FinanceLine, type FinanceSearch } from "@/lib/session-finance";
export const metadata = {title:"My payments", robots:{index:false,follow:false,nocache:true}, referrer:"no-referrer" as const};
export const dynamic = "force-dynamic";
export default async function StudentPayments({searchParams}: {searchParams: Promise<FinanceSearch>}) {
  // Financial information requires the student's signed-in account, not only an old portal link.
  const auth = await getStudentSession();
  if (!auth) redirect("/portal/login");
  const params = await searchParams, page = financePage(params.page), status = financeStatus(params.status,"student");
  let query = createAdminClient().from("tutoring_sessions").select("id,topic,scheduled_for,completed_at,duration_minutes,currency,student_rate,payment_status,amount_paid,tutoring_engagements!inner(subject,student_id)",{count:"exact"}).eq("tutoring_engagements.student_id",auth.student.id).eq("status","completed");
  if (status !== "all") query = query.eq("payment_status",status);
  const {data,error,count} = await query.order("completed_at",{ascending:false,nullsFirst:false}).order("id",{ascending:false}).range((page-1)*FINANCE_PAGE_SIZE,page*FINANCE_PAGE_SIZE-1);
  const rows = (data ?? []) as unknown as FinanceLine[];
  return <main className="mat-finance-student"><MatFinanceLedger rows={rows} count={count} error={Boolean(error)} page={page} status={status} role="student" side="student" path="/portal/payments" timeZone="Europe/London"/>
    {!error && <MatPaymentReconciliation rows={rows}/>}
  </main>;
}
