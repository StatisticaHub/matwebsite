import { redirect } from "next/navigation";
import MatTutorPayoutReconciliation from "@/components/MatTutorPayoutReconciliation";
import MatFinanceLedger from "@/components/MatFinanceLedger";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { FINANCE_PAGE_SIZE, financePage, financeStatus, type FinanceLine, type FinanceSearch } from "@/lib/session-finance";
export const metadata = {title:"My earnings", robots:{index:false,follow:false}};
export const dynamic = "force-dynamic";
export default async function EarningsPage({searchParams}: {searchParams: Promise<FinanceSearch>}) {
  const auth = await getTutorSession();
  if (!auth) redirect("/tutor/login?unauthorized=1");
  const params = await searchParams, page = financePage(params.page), status = financeStatus(params.status,"tutor");
  let query = createAdminClient().from("tutoring_sessions").select("id,topic,scheduled_for,completed_at,duration_minutes,currency,tutor_rate,tutor_payout_status,tutor_payout_amount,tutoring_engagements(subject,students(name))",{count:"exact"}).eq("tutor_id",auth.tutor.id).eq("status","completed");
  if (status !== "all") query = query.eq("tutor_payout_status",status);
  const {data,error,count} = await query.order("completed_at",{ascending:false,nullsFirst:false}).order("id",{ascending:false}).range((page-1)*FINANCE_PAGE_SIZE,page*FINANCE_PAGE_SIZE-1);
  const rows = (data ?? []) as unknown as FinanceLine[];
  return <><MatFinanceLedger rows={rows} count={count} error={Boolean(error)} page={page} status={status} role="tutor" side="tutor" path="/tutor/earnings" timeZone={auth.tutor.timezone}/>{!error && <MatTutorPayoutReconciliation rows={rows}/>}</>;
}
