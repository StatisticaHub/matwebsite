import { NextRequest, NextResponse } from 'next/server';
import { createAdminClient } from '@/lib/supabase/admin';
import { hasServerSupabaseConfig } from '@/lib/supabase/config';
import { verifyTurnstileToken } from '@/lib/turnstile';
import { isJsonObject, readBoundedBody, RequestTooLargeError } from '@/lib/bounded-request';
import { parseParentInterest } from '@/lib/parent-interest';
import { parentInterestEnabled } from '@/lib/parent-interest-config';

export const runtime = 'nodejs';
function respond(body: object, status = 200) {
  return NextResponse.json(body, { status, headers: { 'Cache-Control': 'private, no-store', 'X-Robots-Tag': 'noindex, nofollow' } });
}
export async function POST(request: NextRequest) {
  if (!parentInterestEnabled()) return respond({ error: 'Parent interest registration is not yet open.' }, 503);
  try {
    if (request.headers.get('origin') !== request.nextUrl.origin) return respond({ error: 'Invalid origin.' }, 403);
    if (request.headers.get('content-type')?.split(';', 1)[0].trim().toLowerCase() !== 'application/json') return respond({ error: 'Invalid request.' }, 400);
    let raw: Record<string, unknown>;
    try {
      const parsed: unknown = JSON.parse(new TextDecoder('utf-8', { fatal: true }).decode(await readBoundedBody(request, 8192)));
      if (!isJsonObject(parsed)) throw new Error('Expected an object');
      raw = parsed;
    } catch (error) {
      return respond({ error: 'Invalid request.' }, error instanceof RequestTooLargeError ? 413 : 400);
    }
    if (typeof raw.companyWebsite === 'string' && raw.companyWebsite.trim()) return respond({ ok: true });
    const fields = parseParentInterest(raw);
    if (!fields) return respond({ error: 'Please complete the parent or guardian declaration and required fields.' }, 400);
    const verified = await verifyTurnstileToken({ token: raw.turnstileToken, expectedAction: 'parent_interest', expectedHostname: request.nextUrl.hostname });
    if (!verified.ok) return respond({ error: verified.error }, verified.status);
    if (!hasServerSupabaseConfig()) return respond({ error: 'Interest registration is temporarily unavailable.' }, 503);
    const { error } = await createAdminClient().from('mat_parent_interest').insert(fields);
    if (error) return respond({ error: 'Interest registration is temporarily unavailable.' }, 503);
    return respond({ ok: true });
  } catch {
    return respond({ error: 'Interest registration is temporarily unavailable.' }, 503);
  }
}
