// MAT 2.0: public AI is intentionally paused. No request parsing or model calls.
export const runtime = "nodejs";

export async function POST() {
  return Response.json(
    { error: "MAT Study Assistant is currently unavailable. Explore the Learning Hub or contact a tutor.", status: "disabled" },
    { status: 503, headers: { "Cache-Control": "no-store" } },
  );
}
