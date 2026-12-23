export const runtime = "nodejs";
export const dynamic = "force-dynamic";

// Keep the cron authentication contract; an authorized invocation is a no-op.
export async function GET(request: Request) {
  const secret = process.env.CRON_SECRET;
  if (!secret || request.headers.get("authorization") !== `Bearer ${secret}`) {
    return Response.json({ error: "Unauthorized" }, { status: 401, headers: { "Cache-Control": "no-store" } });
  }
  return Response.json({ ok: true, status: "disabled" }, { headers: { "Cache-Control": "no-store" } });
}
