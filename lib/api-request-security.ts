import { isJsonObject, readBoundedBody, RequestTooLargeError } from "./bounded-request";

/** Same-origin browser mutations; never trust a forwarded host by itself. */
export function sameOriginMutation(request: Pick<Request, "method" | "headers" | "url">): boolean {
  if (!["POST", "PUT", "PATCH", "DELETE"].includes(request.method)) return false;
  const site = request.headers.get("sec-fetch-site");
  if (site && site !== "same-origin") return false;
  const raw = request.headers.get("origin");
  if (!raw || raw === "null") return site === "same-origin";
  try {
    const origin = new URL(raw);
    if (origin.origin !== raw || !["http:", "https:"].includes(origin.protocol)) return false;
    return origin.origin === new URL(request.url).origin ||
      (site === "same-origin" && origin.protocol === "https:" && origin.host === request.headers.get("host"));
  } catch { return false; }
}

/** Actual streamed byte limit, valid UTF-8 and object-only JSON. Field validation remains in each handler. */
export async function readApiJson<T extends object = Record<string, unknown>>(request: Request, maxBytes: number): Promise<T> {
  const contentType = request.headers.get("content-type")?.split(";", 1)[0].trim().toLowerCase();
  if (contentType !== "application/json") throw new Error("JSON required");
  const bytes = await readBoundedBody(request, maxBytes);
  const parsed: unknown = JSON.parse(new TextDecoder("utf-8", { fatal: true }).decode(bytes));
  if (!isJsonObject(parsed)) throw new Error("Object required");
  return parsed as T;
}

export function invalidApiJson(error: unknown): Response {
  const tooLarge = error instanceof RequestTooLargeError;
  return Response.json({ error: tooLarge ? "Request is too large." : "Invalid request." }, {
    status: tooLarge ? 413 : 400, headers: { "Cache-Control": "no-store" },
  });
}
