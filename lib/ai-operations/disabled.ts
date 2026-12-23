// Deliberately not environment-configurable. Re-enabling AI requires a reviewed code change.
export function assertMatAiExecutionEnabled(): void {
  throw new Error("MAT AI operations are paused; execution is disabled.");
}
