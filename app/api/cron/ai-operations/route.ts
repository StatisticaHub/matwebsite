import {
  NextRequest,
  NextResponse,
} from "next/server";

import {
  runDailyMatOperationsCycle,
} from "@/lib/ai-operations/daily-cycle";

export const runtime =
  "nodejs";

export const dynamic =
  "force-dynamic";

export const maxDuration =
  300;

export async function GET(
  request: NextRequest,
) {
  const authorization =
    request.headers.get(
      "authorization",
    );

  const secret =
    process.env.CRON_SECRET;

  if (
    !secret ||
    authorization !==
      `Bearer ${secret}`
  ) {
    return NextResponse.json(
      {
        error:
          "Unauthorized",
      },
      {
        status: 401,
      },
    );
  }

  try {
    const result =
      await runDailyMatOperationsCycle();

    return NextResponse.json(
      result,
    );
  } catch (error) {
    console.error(
      "MAT AI Operations schedule failed",
      error,
    );

    return NextResponse.json(
      {
        ok:
          false,

        error:
          error instanceof Error
            ? error.message
            : "Scheduled MAT AI Operations failed.",
      },
      {
        status: 500,
      },
    );
  }
}
