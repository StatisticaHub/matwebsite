"use client";
import { useState } from "react";
import { financialReportCsv, reportMoney, type FinancialReport } from "@/lib/financial-reporting";

export default function MatFinancialReporting({report}:{report:FinancialReport|null}) {
  const [basis,setBasis]=useState<"teaching"|"cash">("teaching");
  const [selected,setSelected]=useState("");
  const months=[...new Set((report?.[basis]??[]).map(g=>g.month))];
  const month=months.includes(selected)?selected:months[0]??"";
  const show=(n:number|null)=>reportMoney(n)||"Unknown";
  function download(){
    if(!report)return;
    const url=URL.createObjectURL(new Blob(["\uFEFF",financialReportCsv(report)],{type:"text/csv;charset=utf-8"}));
    const a=document.createElement("a");a.href=url;a.download="mat-financial-report.csv";document.body.appendChild(a);a.click();a.remove();window.setTimeout(()=>URL.revokeObjectURL(url),1000);
  }
  return <section className="mat-finance-table-card" aria-labelledby="mat-financial-reporting">
    <div className="mat-finance-table-head"><h2 id="mat-financial-reporting">Financial reporting</h2><span>All completed sessions</span></div>
    {!report?<p>Reporting unavailable. The complete financial history could not be verified. No export is available.</p>:<>
      <p>{report.sessions} verified completed sessions, all courses and tutors, independent of ledger filters. Known amounts only; unknown counts identify incomplete subtotals. Not an accounting statement or bank reconciliation.</p>
      <div style={{display:"flex",gap:"1rem",flexWrap:"wrap",alignItems:"end"}}><label>Reporting basis <select value={basis} onChange={e=>{setBasis(e.target.value==="cash"?"cash":"teaching");setSelected("");}}><option value="teaching">Teaching completion month</option><option value="cash">Recorded payment month</option></select></label><label>Month (UK) <select value={month} onChange={e=>setSelected(e.target.value)} disabled={!months.length}>{months.map(m=><option key={m} value={m}>{m==="undated"?"Undated / invalid":m}</option>)}</select></label><button type="button" onClick={download}>Download all months CSV</button></div>
      <p>{basis==="teaching"?"Amounts relate to when teaching was completed, regardless of receipt dates. Student waivers count as zero only when no receipt evidence exists.":"Recorded payments and payouts are grouped by their own dates. Unknown or missing dates are separated. Candidate records include ambiguous payment evidence; amounts are not independently bank-verified."}</p>
      {!months.length?<p>No records in this reporting view.</p>:<div style={{overflowX:"auto"}}><table className="mat-finance-table"><thead>{basis==="teaching"?<tr><th>Currency</th><th>Side</th><th>Sessions</th><th>Expected</th><th>Recorded</th><th>Outstanding</th><th>Excess</th><th>Unknown expected / recorded / balance</th><th>Review</th></tr>:<tr><th>Currency</th><th>Side</th><th>Candidates</th><th>Recorded</th><th>Unknown amounts</th><th>Review</th></tr>}</thead><tbody>{basis==="teaching"?report.teaching.filter(g=>g.month===month).flatMap(g=>(["student","tutor"] as const).map(side=>{const t=g[side];return <tr key={`${g.currency}/${side}`}><td>{g.currency}</td><td>{side}</td><td>{g.sessions}</td><td>{show(t.expected)}</td><td>{show(t.recorded)}</td><td>{show(t.outstanding)}</td><td>{show(t.excess)}</td><td>{t.unknownExpected} / {t.unknownRecorded} / {t.unknownBalance}</td><td>{t.review}</td></tr>;})):report.cash.filter(g=>g.month===month).map(g=><tr key={`${g.currency}/${g.side}`}><td>{g.currency}</td><td>{g.side}</td><td>{g.entries}</td><td>{show(g.recorded)}</td><td>{g.unknown}</td><td>{g.review}</td></tr>)}</tbody></table></div>}
      <p>CSV includes both reporting bases, all currencies and all loaded months. Do not add the two reporting bases together. No names, contact details, transfer references or notes are included. Blank amounts mean unknown or not applicable to that reporting basis; use the unknown counts.</p>
    </>}
  </section>;
}
