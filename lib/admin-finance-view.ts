import { currencyCode, financePage, financeStatus, type FinanceSearch } from "./session-finance";

export type AdminFinanceSearch = FinanceSearch & { currency?: string; engagement?: string; tutor?: string };
export function financeScopeId(value: unknown) {
  return typeof value === "string" && /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(value) ? value : null;
}
export function adminFinanceView(params: AdminFinanceSearch) {
  const side = params.side === "tutor" ? "tutor" : "student";
  const currency = typeof params.currency === "string" ? currencyCode(params.currency.trim().toUpperCase()) : null;
  const engagement = side === "student" ? financeScopeId(params.engagement) : null;
  const tutor = side === "tutor" ? financeScopeId(params.tutor) : null;
  const invalid = (Boolean(params.currency) && !currency) || (side === "student" && Boolean(params.engagement) && !engagement) || (side === "tutor" && Boolean(params.tutor) && !tutor);
  return { side, currency, engagement, tutor, invalid, page: financePage(params.page), status: financeStatus(params.status, side) } as const;
}
export type AdminFinanceView = ReturnType<typeof adminFinanceView>;
export function adminFinanceHref(view: AdminFinanceView, page = view.page, status = view.status, side = view.side) {
  const p = new URLSearchParams({ side, page: String(page), status });
  if (view.currency) p.set("currency", view.currency);
  if (side === "student" && view.engagement) p.set("engagement", view.engagement);
  if (side === "tutor" && view.tutor) p.set("tutor", view.tutor);
  return `/admin/finance?${p}`;
}
