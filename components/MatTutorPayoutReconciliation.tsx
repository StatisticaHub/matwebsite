import { money, reconcileTutorPayout, type FinanceLine } from "@/lib/session-finance";
export default function MatTutorPayoutReconciliation({rows}: {rows: FinanceLine[]}) {
  const entries = rows.map(row => ({row,result:reconcileTutorPayout(row)})).filter(({result})=>["partial","excess","review"].includes(result.kind));
  return <section className="mat-finance mat-finance-table-card" aria-label="Tutor payout reconciliation">
    <div className="mat-finance-table-head"><h2>Payout reconciliation</h2></div>
    <p>Estimated amounts for completed sessions on this page only. Currencies are kept separate. A recorded transfer is not necessarily full settlement. This is not a bank balance or payslip.</p>
    {entries.length === 0 ? <p>No payout exceptions on this page.</p> : <ul>{entries.map(({row,result})=><li key={row.id}><strong>{row.topic}: </strong>{result.kind === "partial" ? `Estimated remaining payout ${money(result.balance,result.currency)}` : result.kind === "excess" ? `Recorded payout exceeds expected value by ${money(result.excess,result.currency)}` : "Payout details need review."}</li>)}</ul>}
  </section>;
}
