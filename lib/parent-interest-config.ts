import 'server-only';
// Explicit opt-in only after privacy, retention and operational approval.
export function parentInterestEnabled() {
  return process.env.MAT_PARENT_INTEREST_ENABLED === 'true';
}
