import { NextRequest, NextResponse } from "next/server";

import { runNotificationEngine } from "@/lib/notification-engine";
import { runRetentionEngine } from "@/lib/retention-engine";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function GET(request: NextRequest) {
  const authorization = request.headers.get("authorization");
  const secret = process.env.CRON_SECRET;

  if (!secret || authorization !== `Bearer ${secret}`) {
    return NextResponse.json(
      { error: "Unauthorized" },
      { status: 401 },
    );
  }

  // Wait for both independent engines to settle. Do not repeat either side here:
  // a failed engine may have already sent mail or written records.
  const [notifications, retention] = await Promise.allSettled([
    Promise.resolve().then(() => runNotificationEngine("cron")),
    Promise.resolve().then(() => runRetentionEngine("cron")),
  ]);
  if (notifications.status !== "fulfilled" || retention.status !== "fulfilled") {
    console.error("MAT scheduled operations incomplete", {
      notifications: notifications.status,
      retention: retention.status,
    });
    return NextResponse.json({
      ok: false,
      error: "Scheduled operations did not fully complete. Review existing records before a manual rerun.",
      notifications: notifications.status === "fulfilled" ? "completed" : "incomplete",
      retention: retention.status === "fulfilled" ? "completed" : "incomplete",
    }, { status: 500, headers: { "Cache-Control": "no-store" } });
  }
  return NextResponse.json({
    ok: true,
    notifications: notifications.value,
    nurture: { sent: 0, failed: 0, skipped: 0, checked: 0, disabled: true },
    retention: retention.value,
  }, { headers: { "Cache-Control": "no-store" } });
}
