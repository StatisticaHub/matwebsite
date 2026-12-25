/** Validate the destination of a private storage URL returned by the configured SDK. */
export function privateStorageUrl(value: unknown, projectUrl: unknown): URL | null {
  if (typeof value !== "string" || typeof projectUrl !== "string") return null;
  try {
    const url = new URL(value);
    const project = new URL(projectUrl);
    const local = project.protocol === "http:" && ["localhost", "127.0.0.1", "[::1]"].includes(project.hostname);
    if ((!local && project.protocol !== "https:") || url.origin !== project.origin ||
        project.username || project.password || url.username || url.password || url.hash ||
        !url.pathname.startsWith("/storage/v1/object/sign/") ||
        url.searchParams.getAll("token").length !== 1 || !url.searchParams.get("token")) return null;
    return url;
  } catch { return null; }
}

export const PRIVATE_DOWNLOAD_HEADERS = {
  "Cache-Control": "private, no-store, max-age=0",
  "Referrer-Policy": "no-referrer",
  "X-Content-Type-Options": "nosniff",
};
