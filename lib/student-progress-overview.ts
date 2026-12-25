// Read-only summary of learner-scoped published lessons.
export function progressSummary(ids: readonly string[], completed: ReadonlySet<string>) {
  const unique = [...new Set(ids)];
  const done = unique.filter(id => completed.has(id)).length;
  const total = unique.length;
  return { done, total, remaining: total - done, percent: total ? Math.round(100 * done / total) : null };
}
export function completeResult(result: { data: readonly unknown[] | null; count: number | null; error: unknown }) {
  return !result.error && Array.isArray(result.data) && result.count === result.data.length;
}
export function ratingChange(first: number, last: number) {
  if (![first, last].every(x => Number.isFinite(x) && x >= 1 && x <= 5)) return "Not enough rated sessions";
  return last > first ? "Latest rating higher" : last < first ? "Latest rating lower" : "Same first and latest rating";
}
