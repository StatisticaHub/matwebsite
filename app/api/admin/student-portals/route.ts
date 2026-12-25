import { readApiJson, invalidApiJson, sameOriginMutation } from "@/lib/api-request-security";
import { NextRequest, NextResponse } from "next/server";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";

const uuidPattern = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

const sameOrigin = sameOriginMutation;

export async function POST(request: NextRequest) {
  if (!sameOrigin(request)) return NextResponse.json({ error: "Invalid origin." }, { status: 403 });
  const session = await getAdminSession();
  if (!session) return NextResponse.json({ error: "Unauthorized." }, { status: 401 });

  return NextResponse.json(
    { error: "Legacy portal links are retired. Use Student access to invite or manage the student account." },
    { status: 410, headers: { "Cache-Control": "no-store" } },
  );
}

export async function DELETE(request: NextRequest) {
  if (!sameOrigin(request)) return NextResponse.json({ error: "Invalid origin." }, { status: 403 });
  const session = await getAdminSession();
  if (!session) return NextResponse.json({ error: "Unauthorized." }, { status: 401 });
  let body: { linkId?: string };
  try { body = await readApiJson(request, 8192);
  } catch (error) {
    return invalidApiJson(error);
  }
  const linkId = typeof body.linkId === "string" ? body.linkId : "";
  if (!uuidPattern.test(linkId)) return NextResponse.json({ error: "Invalid link." }, { status: 400 });
  const supabase = createAdminClient();
  const now = new Date().toISOString();
  const { error } = await supabase.from("student_portal_links").update({ revoked_at: now, updated_at: now }).eq("id", linkId).eq("access_kind", "admin_link").is("revoked_at", null);
  if (error) return NextResponse.json({ error: "Could not revoke portal link." }, { status: 500 });
  return NextResponse.json({ ok: true });
}
