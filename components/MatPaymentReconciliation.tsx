import { money, reconcileStudentReceipt, type FinanceLine } from "@/lib/session-finance";

export default function MatPaymentReconciliation({ rows }: { rows: FinanceLine[] }) {
  const entries = rows.map(row => ({ row, result: reconcileStudentReceipt(row) }))
    .filter(({result}) => ["partial", "excess", "review"].includes(result.kind));
  return <section aria-label="Session fee reconciliation" className="admin-panel">
    <h2>Session fee reconciliation</h2>
    <p>Figures apply to the sessions on this page only. A recorded receipt does not necessarily mean the fee is settled. Amounts in different currencies are not combined. Estimated balances are not invoices.</p>
    {entries.length === 0 ? <p>No reconciliation exceptions on this page.</p> :
      <ul>{entries.map(({row, result}) => <li key={row.id}>
        <strong>{row.topic}: </strong>
        {result.kind === "partial" ? `Estimated remaining fee ${money(result.balance, result.currency)}` :
         result.kind === "excess" ? `Recorded amount exceeds expected fee by ${money(result.excess, result.currency)}` :
         "Fee or receipt details need review."}
      </li>)}</ul>}
  </section>;
}
