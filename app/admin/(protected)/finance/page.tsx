import { redirect } from "next/navigation";
import MatFinanceLedger from "@/components/MatFinanceLedger";
import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { FINANCE_PAGE_SIZE, financePage, financeStatus, type FinanceLine, type FinanceSearch } from "@/lib/session-finance";
export const metadata = { title: "Finance", robots: { index: false, follow: false } };
export const dynamic = "force-dynamic";
export default async function FinancePage({searchParams}: {searchParams: Promise<FinanceSearch>}) {
  if (!await getAdminSession()) redirect("/admin/login");
  const params = await searchParams;
  const side = params.side === "tutor" ? "tutor" : "student";
  const page = financePage(params.page), status = financeStatus(params.status,side);
  const fields = side === "student" ? "student_rate,payment_status,amount_paid" : "tutor_rate,tutor_payout_status,tutor_payout_amount,session_tutor:tutors(name)";
  let query = createAdminClient().from("tutoring_sessions").select(`id,topic,scheduled_for,completed_at,duration_minutes,currency,${fields},tutoring_engagements(subject,students(name))`, { count: "exact" }).eq("status","completed");
  if (status !== "all") query = query.eq(side === "student" ? "payment_status" : "tutor_payout_status",status);
  const {data,error,count} = await query.order("completed_at",{ascending:false,nullsFirst:false}).order("id",{ascending:false}).range((page-1)*FINANCE_PAGE_SIZE,page*FINANCE_PAGE_SIZE-1);
  return <MatFinanceLedger rows={(data ?? []) as unknown as FinanceLine[]} count={count} error={Boolean(error)} page={page} status={status} role="admin" side={side} path="/admin/finance" timeZone={await getAdminTimeZone()}/>;
}
