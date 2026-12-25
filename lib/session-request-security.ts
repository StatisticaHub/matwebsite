/** Browser logout must be an intentional same-origin POST. */
export function isSameOriginLogout(request: Pick<Request, "method" | "headers" | "url">): boolean {
  if (request.method !== "POST") return false;
  const site = request.headers.get("sec-fetch-site");
  if (site && site !== "same-origin") return false;
  const raw = request.headers.get("origin");
  // no-referrer can produce a null Origin on native form navigation.
  // Only the browser's same-origin Fetch Metadata permits that case.
  if (!raw || raw === "null") return site === "same-origin";
  try {
    const origin = new URL(raw);
    if (origin.origin !== raw || !["https:", "http:"].includes(origin.protocol)) return false;
    return origin.origin === new URL(request.url).origin ||
      (site === "same-origin" && origin.host === request.headers.get("host"));
  } catch { return false; }
}
