import { redirect } from "next/navigation";
import { getStudentSession } from "@/lib/student-auth";
import MatStudentAccount from "@/components/MatStudentAccount";

export const metadata = { title: "My account", robots: { index: false, follow: false, nocache: true }, referrer: "no-referrer" as const };
export const dynamic = "force-dynamic";
export default async function StudentAccountPage() {
  const session = await getStudentSession();
  if (!session) redirect("/portal/login?unauthorized=1");
  return <MatStudentAccount student={session.student}/>;
}
