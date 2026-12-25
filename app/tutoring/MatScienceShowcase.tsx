"use client";

import { useId, useState } from "react";
import styles from "./tutoring-release.module.css";

const subjects = ["Statistics", "Mathematics", "Data Science", "Biostatistics", "Bioinformatics", "Biotechnology"] as const;
const lessons = [
  { title: "How spread changes a distribution", control: "Standard deviation", values: ["0.7", "1.0", "1.6"], explain: ["Observations are concentrated close to the mean.", "The standard normal has mean zero and standard deviation one.", "Greater spread produces a wider, lower density curve."] },
  { title: "Explore the shape of a quadratic", control: "Coefficient a", values: ["−1", "0.5", "1"], explain: ["A negative coefficient opens the parabola downwards.", "A smaller positive coefficient gives a wider parabola.", "A positive coefficient opens the parabola upwards."] },
  { title: "How clustering assigns observations", control: "Number of groups (k)", values: ["1", "2", "3"], explain: ["All observations belong to one group.", "The toy data separate into two groups.", "Three groups reveal finer structure in these synthetic points."] },
  { title: "Compare survival probabilities", control: "Hazard per time unit", values: ["0.1", "0.2", "0.3"], explain: ["A lower constant hazard gives higher survival over time.", "With constant hazard 0.2, survival at time five is exp(−1).", "A higher hazard gives a faster decline in survival."] },
  { title: "Read a gene expression heatmap", control: "Expression view", values: ["All genes", "Gene 1", "Gene 3"], explain: ["Compare expression patterns across four simulated samples.", "Gene 1 has higher relative expression in the second sample group.", "Gene 3 shows the opposite pattern. This alone does not establish significance."] },
  { title: "Connect DNA pairing with structure", control: "DNA view", values: ["Double strand", "A–T pairs", "G–C pairs"], explain: ["Complementary bases connect the two strands in antiparallel orientation.", "Adenine pairs with thymine through two hydrogen bonds.", "Guanine pairs with cytosine through three hydrogen bonds."] },
] as const;

function Plot({ subject, level }: { subject: number; level: number }) {
  const points = Array.from({length: 81}, (_,i) => i);
  const path = (f: (i:number)=>[number,number]) => points.map((i)=>{const [x,y]=f(i);return `${i===0?"M":"L"}${x.toFixed(2)},${y.toFixed(2)}`;}).join(" ");
  const sigma = [0.7,1,1.6][level];
  const a = [-1,0.5,1][level];
  const hazard = [.1,.2,.3][level];
  const clusters = [[88,124],[103,147],[112,112],[128,134],[188,60],[208,81],[221,54],[231,83],[284,145],[304,127],[314,158],[332,139]];
  const groupColors=["#226b5a","#986427","#545c93"];
  const heat = [[-2,-1,2,1],[-1,0,1,2],[2,1,-1,-2],[0,1,0,-1]];
  return <svg className={styles.labPlot} viewBox="0 0 400 235" fill="none" role="img" aria-label={`${lessons[subject].title}: ${lessons[subject].values[level]}. ${lessons[subject].explain[level]}`}>
    <rect x="0" y="0" width="400" height="235" rx="14" fill="#f7f9f5"/>
    {[0,2,3].includes(subject) && <g fill="none" stroke="#ccd9d0" strokeWidth="1">{[54,94,134,174].map(y=><path key={y} d={`M48 ${y}H364`} fill="none"/>)}<path d="M48 28V194H364" stroke="#82988f" fill="none"/></g>}
    {subject===0 && <g><path d={path(i=>{const x=-4+i/10;return [48+i*3.95,194-250*Math.exp(-x*x/(2*sigma*sigma))/(sigma*Math.sqrt(2*Math.PI))];})+" L364 194 L48 194 Z"} fill="#c9e2d5"/><path d={path(i=>{const x=-4+i/10;return [48+i*3.95,194-250*Math.exp(-x*x/(2*sigma*sigma))/(sigma*Math.sqrt(2*Math.PI))];})} fill="none" stroke="#226b5a" strokeWidth="3"/><path d="M206 28V194" stroke="#82988f" strokeDasharray="4 4" fill="none"/><text x="48" y="213">−4</text><text x="206" y="213" textAnchor="middle">0</text><text x="364" y="213" textAnchor="end">4</text><text x="18" y="20">Density</text></g>}
    {subject===1 && <g fill="none">
      {[-4,-2,0,2,4].map(y=><g key={y}><line x1="48" x2="364" y1={111-18*y} y2={111-18*y} stroke={y===0?"#68887b":"#d6e1d8"}/><text x="40" y={115-18*y} textAnchor="end">{y}</text></g>)}
      {[-2,-1,0,1,2].map(x=><g key={x}><line x1={206+79*x} x2={206+79*x} y1="39" y2="183" stroke={x===0?"#68887b":"#d6e1d8"}/><text x={206+79*x} y="201" textAnchor="middle">{x}</text></g>)}
      <path d={path(i=>{const x=-2+i/20;return [48+i*3.95,111-18*a*x*x];})} fill="none" stroke="#986427" strokeWidth="3" strokeLinecap="round"/>
      <circle cx="206" cy="111" r="3" fill="#986427"/>
      <text x="18" y="20">y = {a === 1 ? "" : a === -1 ? "−" : "0.5"}x²</text><text x="206" y="224" textAnchor="middle">x</text><text x="18" y="110" textAnchor="middle">y</text>
    </g>}
    {subject===2 && <g>{clusters.map(([x,y],i)=>{const group=level===0?0:level===1?(i<4?0:1):Math.floor(i/4);return <circle key={i} cx={x} cy={y} r="7" fill={groupColors[group]} stroke="#fff" strokeWidth="1.5"/>;})}<text x="205" y="213" textAnchor="middle">Feature 1</text><text x="18" y="20">Feature 2</text><text x="358" y="20" textAnchor="end">Illustrative grouping</text></g>}
    {subject===3 && <g><path d={path(i=>[48+i*3.95,194-160*Math.exp(-.1*i/8)])} fill="none" stroke="#82988f" strokeWidth="2" strokeDasharray="5 5"/><path d={path(i=>[48+i*3.95,194-160*Math.exp(-hazard*i/8)])} fill="none" stroke="#875364" strokeWidth="3"/><text x="18" y="36">1.0</text><text x="20" y="194">0</text><text x="48" y="213">0</text><text x="364" y="213" textAnchor="end">10</text><text x="204" y="228" textAnchor="middle">Time</text><text x="48" y="20">Survival probability</text></g>}
    {subject===4 && <g>{heat.map((row,r)=><g key={r} opacity={level===0||r===(level===1?0:2)?1:.23}><text x="25" y={60+r*38}>Gene {r+1}</text>{row.map((v,c)=><rect key={c} x={105+c*59} y={35+r*38} width="54" height="33" rx="4" fill={["#356b9a","#9abbd5","#e7ece7","#d8ad83","#9b5734"][v+2]}/>)}</g>)}{["A1","A2","B1","B2"].map((s,i)=><text key={s} x={132+i*59} y="25" textAnchor="middle">{s}</text>)}<text x="105" y="210">Low</text>{[-2,-1,0,1,2].map((v,i)=><rect key={v} x={146+i*22} y="198" width="20" height="14" fill={["#356b9a","#9abbd5","#e7ece7","#d8ad83","#9b5734"][i]}/>)}<text x="266" y="210">High</text></g>}
    {subject===5 && <g><path d="M90 32V194M310 32V194" stroke="#226b5a" strokeWidth="4" fill="none"/><text x="90" y="23" textAnchor="middle">5′</text><text x="310" y="23" textAnchor="middle">3′</text><text x="90" y="215" textAnchor="middle">3′</text><text x="310" y="215" textAnchor="middle">5′</text>{[["A","T"],["G","C"],["T","A"],["C","G"]].map(([l,r],i)=>{const at=i%2===0,y=55+i*42;return <g key={i} opacity={level===0||(level===1&&at)||(level===2&&!at)?1:.22}><rect x="105" y={y-12} width="48" height="24" rx="6" fill={at?"#c9e2d5":"#e5d9b9"}/><rect x="247" y={y-12} width="48" height="24" rx="6" fill={at?"#c9e2d5":"#e5d9b9"}/><text x="129" y={y+4} textAnchor="middle">{l}</text><text x="271" y={y+4} textAnchor="middle">{r}</text>{Array.from({length:at?2:3},(_,j)=><path key={j} d={`M157 ${y-4+j*4}H243`} stroke="#647d70" strokeDasharray="3 3" fill="none"/>)}</g>;})}</g>}
  </svg>;
}

export default function MatScienceShowcase() {
  const [subject,setSubject]=useState(0);
  const [level,setLevel]=useState(1);
  const uid=useId();
  const lesson=lessons[subject];
  return <div className={styles.lab}>
    <div className={styles.labControls}>
      <label htmlFor={`${uid}-subject`}>Choose a discipline</label>
      <select id={`${uid}-subject`} value={subject} onChange={e=>{setSubject(Number(e.target.value));setLevel(1);}}>{subjects.map((s,i)=><option key={s} value={i}>{s}</option>)}</select>
      <h3>{lesson.title}</h3>
      <fieldset><legend>{lesson.control}</legend><div className={styles.labChoices}>{lesson.values.map((v,i)=><label key={v} className={styles.labChoice}><input type="radio" name={`${uid}-level`} checked={i===level} onChange={()=>setLevel(i)}/><span>{v}</span></label>)}</div></fieldset>
      <p className={styles.labExplanation} aria-live="polite">{lesson.explain[level]}</p>
    </div>
    <div className={styles.labStage}><Plot subject={subject} level={level}/><p>{subject===3?"Model S(t) = exp(−λt); dashed reference λ = 0.1.":subject===2?"Synthetic points with illustrative group assignments; not a fitted clustering algorithm.":subject===4?"Simulated relative expression values; not experimental data.":subject===5?"Simplified DNA ladder; dashed lines represent hydrogen bonds.":"Illustrative mathematical model."}</p></div>
  </div>;
}
