import { NextRequest, NextResponse } from "next/server";
import { getStudentSession } from "@/lib/student-auth";
import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";
import { isSameOriginLogout } from "@/lib/session-request-security";

export const dynamic = "force-dynamic";

// Old links, prefetches and crawlers cannot revoke tokens or sign out.
export function GET() {
  return new NextResponse("Use the Sign out button in your student workspace.", {
    status: 405, headers: { Allow: "POST", "Cache-Control": "private, no-store" },
  });
}

export async function POST(request: NextRequest) {
  if (!isSameOriginLogout(request)) {
    return new NextResponse("Sign-out request rejected.", { status: 403, headers: { "Cache-Control": "private, no-store" } });
  }
  let cleanupPending = false;
  try {
    const session = await getStudentSession();
    if (session) {
      const now = new Date().toISOString();
      const { error } = await createAdminClient().from("student_portal_links")
        .update({ revoked_at: now, updated_at: now })
        .eq("student_id", session.student.id)
        .eq("access_kind", "authenticated_session")
        .is("revoked_at", null);
      cleanupPending = Boolean(error);
    }
  } catch { cleanupPending = true; }
  // Even when token cleanup fails, try to end the Auth session. Portal links
  // still require a verified matching student account and their own expiry.
  try {
    const supabase = await createClient();
    const { error } = await supabase.auth.signOut();
    if (error) throw error;
  } catch {
    return new NextResponse("Sign out could not be confirmed. Return to the workspace and try again. On a shared device, close the browser and clear this site's data.", {
      status: 503, headers: { "Cache-Control": "private, no-store" },
    });
  }
  const target = new URL("/portal/login", request.url);
  if (cleanupPending) target.searchParams.set("cleanup", "pending");
  const response = NextResponse.redirect(target, 303);
  response.headers.set("Cache-Control", "private, no-store");
  return response;
}
