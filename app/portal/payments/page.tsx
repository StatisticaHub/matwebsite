import { redirect } from "next/navigation";
import MatStudentPayments from "@/components/MatStudentPayments";
import { getStudentSession } from "@/lib/student-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { financePage, type FinanceSearch } from "@/lib/session-finance";
import { completePaymentRead, ownsPayment, paymentFilter, type StudentFee, type StudentPaymentLine } from "@/lib/student-payment-overview";

export const metadata = { title: "My payments", robots: { index: false, follow: false, nocache: true }, referrer: "no-referrer" as const };
export const dynamic = "force-dynamic";
export default async function StudentPayments({ searchParams }: { searchParams: Promise<FinanceSearch> }) {
  // Never authorize finance access by a portal token or client-supplied student ID.
  const auth = await getStudentSession();
  if (!auth) redirect("/portal/login");
  const params = await searchParams;
  const db = createAdminClient();
  const studentId = auth.student.id;
  const [rows, fees] = await Promise.all([
    completePaymentRead<StudentPaymentLine>(async (from, to) => {
      const result = await db.from("tutoring_sessions")
        .select("id,topic,scheduled_for,completed_at,duration_minutes,currency,student_rate,payment_status,amount_paid,tutoring_engagements!inner(subject,student_id)", { count: "exact" })
        .eq("tutoring_engagements.student_id", studentId).eq("status", "completed")
        .order("completed_at", { ascending: false, nullsFirst: false }).order("id", { ascending: false }).range(from, to);
      return { ...result, data: result.data as unknown as StudentPaymentLine[] | null };
    }, row => ownsPayment(row, studentId)),
    completePaymentRead<StudentFee>(async (from, to) => {
      const result = await db.from("tutoring_engagements")
        .select("id,student_id,subject,title,status,currency,student_rate", { count: "exact" })
        .eq("student_id", studentId).order("id", { ascending: true }).range(from, to);
      return { ...result, data: result.data as unknown as StudentFee[] | null };
    }, row => row.student_id === studentId),
  ]);
  return <div className="mat-finance-student"><MatStudentPayments rows={rows} fees={fees} requestedPage={financePage(params.page)} filter={paymentFilter(params.status)}/></div>;
}
