type NurtureEmailInput = {
  to: string;
  subject: string;
  heading: string;
  greetingName: string;
  intro: string;
  body: string[];
  buttonLabel?: string;
  buttonUrl?: string;
  preferenceUrl: string;
  idempotencyKey: string;
};

export type NurtureEmailResult = {
  ok: boolean;
  id?: string;
  skipped?: boolean;
  error?: string;
};

// Fail closed even if an old caller invokes the delivery helper directly.
export async function sendLeadNurtureEmail(_input: NurtureEmailInput): Promise<NurtureEmailResult> {
  return { ok: false, skipped: true, error: "Automated lead nurture is disabled." };
}
