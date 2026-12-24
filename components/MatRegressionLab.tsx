"use client";

import { useId, useState, useSyncExternalStore } from "react";
import { LABS, REGRESSION_COURSE_ID, type LabSpec } from "@/lib/mat-regression-catalog";
import { evaluate, type Result } from "@/lib/mat-regression-model";
import styles from "./MatRegressionLab.module.css";

// Render a stable server/client placeholder until hydration completes. SVG floating-point
// coordinates are computed only in the browser, avoiding platform-dependent mismatch.
const subscribe = () => () => {};
const clientSnapshot = () => true;
const serverSnapshot = () => false;
const colours = ["#087e74", "#3766ae", "#a95b16", "#7753aa", "#b74368", "#546b82"];
const fmt = (value:number) => Math.abs(value) < 1e-10 ? "0" : Math.abs(value) >= 10000 || Math.abs(value) < .001 ? value.toExponential(3) : Number(value.toFixed(4)).toString();

function Plot({result}: {result:Result}) {
 const labelId=useId(), descId=useId();
 const points=result.series.flatMap(s=>s.points);
 const hasBars=result.series.some(s=>s.kind==="bar");
 const minX=Math.min(...points.map(p=>p.x)),maxX=Math.max(...points.map(p=>p.x));
 const minY=Math.min(...points.map(p=>p.y),...(hasBars?[0]:[])),maxY=Math.max(...points.map(p=>p.y),...(hasBars?[0]:[]));
 const dx=maxX-minX||1,dy=maxY-minY||1;
 const x0=minX-dx*(hasBars?.18:.06),x1=maxX+dx*(hasBars?.18:.06);
 const y0=minY-dy*.12,y1=maxY+dy*.12;
 const px=(v:number)=>68+540*(v-x0)/(x1-x0),py=(v:number)=>267-228*(v-y0)/(y1-y0);
 const barWidth=Math.min(60,460/Math.max(1,new Set(points.map(p=>p.x)).size));
 return <figure className={styles.figure}>
  <svg className={styles.plot} viewBox="0 0 640 320" role="img" aria-labelledby={`${labelId} ${descId}`}>
   <title id={labelId}>{result.yLabel} versus {result.xLabel}</title>
   <desc id={descId}>{result.series.map(s=>s.name).join(", ")}. Numerical values are available in the chart data table below.</desc>
   {Array.from({length:5},(_,i)=>y0+(y1-y0)*i/4).map((v,i)=><g key={i}><line x1="68" x2="608" y1={py(v)} y2={py(v)} className={styles.gridline}/><text x="60" y={py(v)+4} textAnchor="end">{fmt(v)}</text></g>)}
   {Array.from({length:5},(_,i)=>x0+(x1-x0)*i/4).map((v,i)=><g key={i}><line x1={px(v)} x2={px(v)} y1="39" y2="267" className={styles.gridline}/><text x={px(v)} y="285" textAnchor="middle">{fmt(v)}</text></g>)}
   <path d="M68 39V267H608" className={styles.axis} fill="none"/>
   {y0<0&&y1>0&&<line x1="68" x2="608" y1={py(0)} y2={py(0)} className={styles.zero}/>}
   {result.series.map((s,i)=>{const color=colours[i%colours.length];return <g key={s.name}>
    {s.kind==="line"&&s.points.length>1&&<polyline points={s.points.map(p=>`${px(p.x)},${py(p.y)}`).join(" ")} stroke={color} strokeWidth="2.5" strokeDasharray={i%3===1?"7 3":i%3===2?"2 3":undefined} fill="none"/>}
    {s.kind==="bar"?s.points.map((p,j)=><rect key={j} x={px(p.x)-barWidth/2} y={Math.min(py(p.y),py(0))} width={barWidth} height={Math.max(1,Math.abs(py(p.y)-py(0)))} fill={color} rx="3"><title>{s.name}: {fmt(p.y)}</title></rect>):(s.kind==="scatter"||s.points.length===1||s.points.length<=8)?s.points.map((p,j)=><circle key={j} cx={px(p.x)} cy={py(p.y)} r={s.kind==="scatter"?4:3} fill={color} stroke="white" strokeWidth="1"><title>{s.name}: ({fmt(p.x)}, {fmt(p.y)})</title></circle>):null}
   </g>})}
   <text x="338" y="310" textAnchor="middle" className={styles.axisLabel}>{result.xLabel}</text><text transform="translate(16 153) rotate(-90)" textAnchor="middle" className={styles.axisLabel}>{result.yLabel}</text>
  </svg>
  <figcaption className={styles.legend}>{result.series.map((s,i)=><span key={s.name}><i aria-hidden="true" style={{backgroundColor:colours[i%colours.length]}}/>{s.name}</span>)}</figcaption>
 </figure>;
}
function Experiment({spec}: {spec:LabSpec}) {
 const [value,setValue]=useState(spec.initial),[show,setShow]=useState(false),[table,setTable]=useState(false);
 const id=useId(), result=evaluate(spec.lesson,value);
 return <section className={styles.lab} aria-labelledby={`${id}-title`} data-mat-regression-lab={spec.lesson}>
  <header className={styles.header}><span className={styles.kicker}>INTERACTIVE LAB · L{String(spec.lesson).padStart(2,"0")}</span><h2 id={`${id}-title`}>{spec.title}</h2><p>{spec.task}</p></header>
  <div className={styles.body}>
   <div className={styles.controls}>
    <div className={styles.controlLabel}><label htmlFor={`${id}-parameter`}>{spec.label}</label><output htmlFor={`${id}-parameter`}>{fmt(value)}</output></div>
    <input id={`${id}-parameter`} type="range" min={spec.min} max={spec.max} step={spec.step} value={value} onChange={e=>setValue(Number(e.target.value))}/>
    <div className={styles.ends}><span>{fmt(spec.min)}</span><span>{fmt(spec.max)}</span></div>
    <button type="button" className={styles.button} onClick={()=>{setValue(spec.initial);setShow(false);setTable(false)}}>Reset experiment</button>
   </div>
   <Plot result={result}/>
   <dl className={styles.metrics} aria-live="polite" aria-atomic="true">{result.metrics.map(m=><div key={m.label}><dt>{m.label}</dt><dd>{fmt(m.value)}</dd></div>)}</dl>
   {result.note&&<p className={styles.note}>{result.note}</p>}
   <div className={styles.reflection}><h3>Predict, explore, explain</h3><p>Before moving the control, predict which quantity will change and which will stay constant. Compare the numerical result with your prediction.</p><button type="button" className={styles.button} aria-expanded={show} aria-controls={`${id}-interpretation`} onClick={()=>setShow(v=>!v)}>{show?"Hide interpretation":"Reveal interpretation"}</button>{show&&<p id={`${id}-interpretation`} className={styles.answer}>{spec.meaning}</p>}</div>
   <button type="button" className={styles.button} aria-expanded={table} aria-controls={`${id}-data`} onClick={()=>setTable(v=>!v)}>{table?"Hide chart data":"View chart data"}</button>
   {table&&<div className={styles.data} id={`${id}-data`}><table><caption>Computed chart values (rounded for display)</caption><thead><tr><th scope="col">Series</th><th scope="col">{result.xLabel}</th><th scope="col">{result.yLabel}</th></tr></thead><tbody>{result.series.flatMap(s=>s.points.map((p,j)=><tr key={`${s.name}-${j}`}><td>{s.name}</td><td>{fmt(p.x)}</td><td>{fmt(p.y)}</td></tr>))}</tbody></table></div>}
  </div>
  <footer className={styles.footer}>Synthetic or theoretical example · No student data used · Not a graded assessment</footer>
 </section>;
}
function MountedLab({spec}: {spec:LabSpec}){
 const mounted=useSyncExternalStore(subscribe,clientSnapshot,serverSnapshot);
 return mounted?<Experiment key={spec.lessonId} spec={spec}/>:<section className={styles.lab} aria-label={spec.title}><header className={styles.header}><span className={styles.kicker}>INTERACTIVE LAB</span><h2>{spec.title}</h2><p>{spec.task}</p></header><p className={styles.placeholder}>Interactive controls load in the browser.</p></section>;
}
export default function MatRegressionLab({courseId,lessonId}:{courseId?:string;lessonId?:string}){
 if(courseId!==REGRESSION_COURSE_ID)return null;
 const spec=LABS.find(l=>l.lessonId===lessonId);
 return spec?<MountedLab spec={spec}/>:null;
}
export function MatRegressionPreview(){
 const [lessonId,setLessonId]=useState(LABS[0].lessonId);
 const spec=LABS.find(l=>l.lessonId===lessonId)??LABS[0];
 return <main className={styles.preview}><h1>Regression interactive laboratory preview</h1><p>Local development only. All 48 synthetic experiments; no database access.</p><label htmlFor="mat-regression-preview">Choose experiment</label><select id="mat-regression-preview" value={lessonId} onChange={e=>setLessonId(e.target.value)}>{LABS.map(l=><option key={l.lessonId} value={l.lessonId}>L{String(l.lesson).padStart(2,"0")} · {l.title}</option>)}</select><MountedLab spec={spec}/></main>;
}
