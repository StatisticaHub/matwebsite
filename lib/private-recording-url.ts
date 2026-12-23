/** Only redirect to the HTTPS Zoom cloud used by MAT. Never append a passcode to an untrusted URL. */
export function safeZoomRecordingUrl(value: unknown): URL | null {
  if (typeof value !== "string" || !value.trim()) return null;
  try {
    const url = new URL(value);
    const host = url.hostname.toLowerCase();
    if (
      url.protocol !== "https:" || url.username || url.password || url.port ||
      !(host === "zoom.us" || host.endsWith(".zoom.us") ||
        host === "zoom.com" || host.endsWith(".zoom.com"))
    ) return null;
    return url;
  } catch {
    return null;
  }
}
