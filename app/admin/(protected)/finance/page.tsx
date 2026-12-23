import { redirect } from "next/navigation";
import MatAdminFinance from "@/components/MatAdminFinance";
import { getAdminTimeZone } from "@/lib/admin-time-zone";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { FINANCE_PAGE_SIZE, type FinanceLine } from "@/lib/session-finance";
import { adminFinanceView, type AdminFinanceSearch } from "@/lib/admin-finance-view";
export const metadata = { title: "Finance", robots: { index: false, follow: false } };
export const dynamic = "force-dynamic";
export default async function FinancePage({searchParams}: {searchParams: Promise<AdminFinanceSearch>}) {
  if (!await getAdminSession()) redirect("/admin/login");
  const view = adminFinanceView(await searchParams);
  const { side, page, status, currency, engagement, tutor, invalid } = view;
  const timeZone = await getAdminTimeZone();
  if (invalid) return <MatAdminFinance rows={[]} count={null} error={false} view={view} timeZone={timeZone}/>;
  const fields = side === "student" ? "student_rate,payment_status,amount_paid" : "tutor_rate,tutor_payout_status,tutor_payout_amount,session_tutor:tutors(name)";
  let query = createAdminClient().from("tutoring_sessions").select(`id,topic,scheduled_for,completed_at,duration_minutes,currency,${fields},tutoring_engagements(subject,students(name))`, { count: "exact" }).eq("status","completed");
  if (status !== "all") query = query.eq(side === "student" ? "payment_status" : "tutor_payout_status",status);
  if (currency) query = query.eq("currency", currency);
  if (engagement) query = query.eq("engagement_id", engagement);
  if (tutor) query = query.eq("tutor_id", tutor);
  const {data,error,count} = await query.order("completed_at",{ascending:false,nullsFirst:false}).order("id",{ascending:false}).range((page-1)*FINANCE_PAGE_SIZE,page*FINANCE_PAGE_SIZE-1);
  return <MatAdminFinance rows={(data ?? []) as unknown as FinanceLine[]} count={count} error={Boolean(error)} view={view} timeZone={timeZone}/>;
}
