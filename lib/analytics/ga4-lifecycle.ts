export const ga4LifecycleEvents = [
  "working_lead",
  "qualify_lead",
  "disqualify_lead",
  "close_convert_lead",
  "close_unconvert_lead",
] as const;

export type Ga4LifecycleEvent = (typeof ga4LifecycleEvents)[number];

type SendArgs = {
  leadId: string;
  eventName: Ga4LifecycleEvent;
  sourceAction: string;
  leadStatus?: string | null;
  reason?: string | null;
};

type SendResult = {
  ok: boolean;
  skipped?: boolean;
  error?: string;
};

/** Deliberately paused; configured environment keys do not enable transmission. */
export function ga4LifecycleConfigStatus() {
  return { measurementId: "", secretConfigured: false, enabled: false as const };
}

export async function sendGa4LeadLifecycleEvent(_args: SendArgs): Promise<SendResult> {
  return { ok: false, skipped: true, error: "GA4 lifecycle transmission is disabled." };
}
