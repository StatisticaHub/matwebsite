// Archived: automated enquiry sequences are intentionally disabled.
// Keep the original entry point so older callers cannot restart delivery.
export type LeadNurtureSummary = {
  sent: number;
  failed: number;
  skipped: number;
  checked: number;
  disabled: true;
};

export async function runLeadNurtureEngine(_trigger: "cron" | "manual" = "cron"): Promise<LeadNurtureSummary> {
  return { sent: 0, failed: 0, skipped: 0, checked: 0, disabled: true };
}
