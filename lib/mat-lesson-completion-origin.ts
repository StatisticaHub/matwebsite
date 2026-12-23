/**
 * Validate browser requests without relying on an internal
 * reverse-proxy hostname.
 *
 * Production: explicitly configured HTTPS site.
 * Development: matching loopback origins only.
 */
export function isLessonCompletionOrigin(
  request: Pick<Request, "headers" | "url">,
  environment = process.env.NODE_ENV,
  configuredSite = process.env.NEXT_PUBLIC_SITE_URL
): boolean {
  const rawOrigin = request.headers.get("origin");

  if (!rawOrigin || rawOrigin === "null") {
    return false;
  }

  const fetchSite = request.headers.get("sec-fetch-site");

  if (fetchSite && fetchSite !== "same-origin") {
    return false;
  }

  try {
    const origin = new URL(rawOrigin);

    if (origin.origin !== rawOrigin) {
      return false;
    }

    if (environment === "development") {
      const isLoopback = [
        "localhost",
        "127.0.0.1",
        "[::1]",
      ].includes(origin.hostname);

      if (
        isLoopback &&
        origin.protocol === "http:" &&
        (
          origin.host === request.headers.get("host") ||
          origin.origin === new URL(request.url).origin
        )
      ) {
        return true;
      }
    }

    const trustedOrigin = new URL(
      configuredSite || "https://www.myacademictutor.com"
    );

    return (
      trustedOrigin.protocol === "https:" &&
      origin.origin === trustedOrigin.origin
    );
  } catch {
    return false;
  }
}
