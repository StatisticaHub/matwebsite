"use client";
import { useState } from "react";
import { previewAdjustment, type AdjustmentBaseline, type AdjustmentKind } from "@/lib/financial-adjustment";
import { money } from "@/lib/session-finance";

function AdjustmentSide({baseline,side}: {baseline: AdjustmentBaseline | null; side: "student" | "tutor"}) {
  const [kind,setKind]=useState<AdjustmentKind>("additional");
  const [amount,setAmount]=useState("");
  const id=`mat-adjustment-${side}`;
  if (!baseline) return <div><h3>{side==="student"?"Student receipt":"Tutor payout"}</h3><p>Financial baseline is incomplete or inconsistent. Review the original evidence before calculating an adjustment.</p></div>;
  let result: ReturnType<typeof previewAdjustment> | null=null, error="";
  if(amount.trim()) {try {result=previewAdjustment(baseline,kind,amount);} catch(e) {error=e instanceof Error?e.message:"Invalid adjustment.";}}
  const fmt=(n:number)=>money(n/100,baseline.currency);
  return <div className="admin-compact-form">
    <h3>{side==="student"?"Student receipt":"Tutor payout"}</h3>
    <p>Original obligation: <strong>{fmt(baseline.obligation)}</strong> · Original recorded amount: <strong>{fmt(baseline.recorded)}</strong></p>
    <label htmlFor={`${id}-type`}>Hypothetical adjustment</label>
    <select id={`${id}-type`} value={kind} onChange={e=>{setKind(e.target.value as AdjustmentKind);setAmount("");}}>
      <option value="additional">{side==="student"?"Additional receipt":"Additional payout"}</option>
      <option value="return">{side==="student"?"Refund to student":"Return from tutor"}</option>
      <option value="reduce_obligation">{side==="student"?"Reduce tuition fee":"Reduce remuneration obligation"}</option>
      <option value="correct_recorded">Correct recorded total (not a transfer)</option>
    </select>
    <label htmlFor={`${id}-amount`}>{kind==="correct_recorded"?"Corrected total":"Adjustment amount"} ({baseline.currency})</label>
    <input id={`${id}-amount`} inputMode="decimal" maxLength={12} value={amount} onChange={e=>setAmount(e.target.value)} autoComplete="off"/>
    {error && <p role="alert">{error}</p>}
    {result && <div aria-live="polite"><dl><div><dt>Hypothetical obligation</dt><dd>{fmt(result.obligation)}</dd></div><div><dt>Hypothetical net recorded amount</dt><dd>{fmt(result.recorded)}</dd></div><div><dt>Remaining obligation</dt><dd>{fmt(result.remaining)}</dd></div><div><dt>Excess to review</dt><dd>{fmt(result.excess)}</dd></div></dl></div>}
    <button type="button" className="admin-secondary-button" onClick={()=>setAmount("")}>Clear preview</button>
  </div>;
}
export default function MatAdjustmentPreview({student,tutor}: {student: AdjustmentBaseline | null; tutor: AdjustmentBaseline | null}) {
  return <section className="admin-panel admin-action-card" aria-label="Financial adjustment preview">
    <h2>Financial adjustment preview</h2><p className="admin-help">Calculation only. Nothing is saved, refunded, transferred or corrected. Keep the original evidence; use a separate approved transaction ledger before recording further instalments, refunds or corrections. Do not enter bank details or payment references here.</p>
    <AdjustmentSide baseline={student} side="student"/><AdjustmentSide baseline={tutor} side="tutor"/>
  </section>;
}
