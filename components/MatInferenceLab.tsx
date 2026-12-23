"use client";
import {useId, useMemo, useState, useSyncExternalStore} from "react";
import {inferenceExperiment,labControls,type LabMode} from "@/lib/mat-inference-labs";
import styles from "./MatInferenceStudy.module.css";
const colours=["#146b56","#355a9a","#aa591f","#73569b"];
const tick=(v:number)=>Math.abs(v)>=1000?v.toExponential(1):Number(v.toPrecision(3)).toString();

// MAT_LAB_HYDRATION_BOUNDARY_V1
// Numerical SVG coordinates can differ between JS runtimes.
// Use an identical initial server and client snapshot.

const subscribeHydration = (
  _onStoreChange: () => void
) => () => {};

const clientSnapshot = () => true;
const serverSnapshot = () => false;

export default function MatInferenceLab(
  { mode }: { mode: LabMode }
) {
  const hydrated = useSyncExternalStore(
    subscribeHydration,
    clientSnapshot,
    serverSnapshot
  );

  if (!hydrated) {
    return (
      <figure
        className={styles.lab}
        aria-busy="true"
      >
        <figcaption>
          <span className={styles.eyebrow}>
            INTERACTIVE MATHEMATICAL LAB
          </span>
          <h3>Interactive experiment</h3>
        </figcaption>

        <div
          role="status"
          style={{
            minHeight: 260,
            display: "grid",
            placeItems: "center",
            color: "#456158"
          }}
        >
          Preparing interactive experiment...
        </div>
      </figure>
    );
  }

  return (
    <MatInferenceLabContent
      key={mode}
      mode={mode}
    />
  );
}

function MatInferenceLabContent({mode}:{mode:LabMode}){

 const id=useId(), controls=labControls[mode];
 const [values,setValues]=useState(()=>controls.map(c=>c.initial));
 const experiment=useMemo(()=>inferenceExperiment(mode,values),[mode,values]);
 const pts=experiment.series.flatMap(s=>s.points).filter(([x,y])=>Number.isFinite(x)&&Number.isFinite(y));
 const [xmin,xmax]=experiment.domain??[Math.min(...pts.map(p=>p[0])),Math.max(...pts.map(p=>p[0]))];
 const [ymin0,ymax0]=experiment.range??[Math.min(0,...pts.map(p=>p[1])),Math.max(0,...pts.map(p=>p[1]))];
 const ymin=ymin0,ymax=ymax0>ymin0?ymax0:1;
 const W=620,H=310,L=69,R=596,T=20,B=249, x=(v:number)=>L+(R-L)*(v-xmin)/Math.max(xmax-xmin,1e-9),y=(v:number)=>B-(B-T)*(v-ymin)/(ymax-ymin);
 const y0=y(Math.max(ymin,Math.min(0,ymax)));
 const grid=Array.from({length:5},(_,i)=>i/4);
 return <figure className={styles.lab} aria-labelledby={`${id}-title`}>
  <figcaption><span className={styles.eyebrow}>INTERACTIVE MATHEMATICAL LAB</span><h3 id={`${id}-title`}>{experiment.title}</h3><p>{experiment.description}</p></figcaption>
  <div className={styles.controls}>{controls.map((c,i)=><label key={c.label} htmlFor={`${id}-${i}`}><span>{c.label}<output>{tick(values[i])}</output></span><input id={`${id}-${i}`} type="range" min={c.min} max={c.max} step={c.step} value={values[i]} onChange={e=>setValues(old=>old.map((v,j)=>j===i?Number(e.target.value):v))}/></label>)}</div>
  <div className={styles.graph}>
   <svg viewBox={`0 0 ${W} ${H}`} role="img" aria-labelledby={`${id}-plot-title ${id}-plot-desc`}>
    <title id={`${id}-plot-title`}>{experiment.title}</title><desc id={`${id}-plot-desc`}>{experiment.xLabel} versus {experiment.yLabel}. {experiment.stats.map(([k,v])=>`${k}: ${v}`).join(". ")}. {experiment.note}</desc>
    <defs><clipPath id={`${id}-clip`}><rect x={L} y={T} width={R-L} height={B-T}/></clipPath></defs>
    {grid.map(t=>{const v=ymin+(ymax-ymin)*t;return <g key={`y${t}`}><line x1={L} x2={R} y1={y(v)} y2={y(v)} stroke="#dce7e1"/><text x={L-9} y={y(v)+4} textAnchor="end" fontSize="12" fill="#456158">{tick(v)}</text></g>})}
    {grid.map(t=>{const v=xmin+(xmax-xmin)*t;return <g key={`x${t}`}><line x1={x(v)} x2={x(v)} y1={T} y2={B} stroke="#edf2ef"/><text x={x(v)} y={B+21} textAnchor="middle" fontSize="12" fill="#456158">{tick(v)}</text></g>})}
    <path d={`M${L} ${T} V${B} H${R}`} stroke="#59746a" strokeWidth="1.4" fill="none"/>
    <text transform={`translate(15 ${(T+B)/2}) rotate(-90)`} fontSize="13" fill="#173c31" textAnchor="middle">{experiment.yLabel}</text><text x={(L+R)/2} y={H-12} textAnchor="middle" fontSize="13" fill="#173c31">{experiment.xLabel}</text>
    <g clipPath={`url(#${id}-clip)`}>{experiment.series.map((s,i)=>{const colour=colours[s.colour??i%colours.length], bw=Math.max(2,Math.min(26,(R-L)/(Math.max(1,s.points.length)*1.25)));return s.bars?<g key={i}>{s.points.map(([xx,yy],j)=><rect key={j} x={x(xx)-bw/2} y={Math.min(y0,y(yy))} width={bw} height={Math.abs(y(yy)-y0)} rx="1.5" fill={colour}/>)}</g>:<path key={i} d={s.points.map(([xx,yy],j)=>`${j?"L":"M"}${x(xx)},${y(yy)}`).join(" ")} fill="none" stroke={colour} strokeWidth={s.hideLegend?3:2.4} strokeDasharray={s.colour===3?"3 4":s.colour===1?"8 4":undefined} strokeLinejoin="round"/>})}</g>
   </svg>
   <div className={styles.legend}>{experiment.series.filter(s=>!s.hideLegend).map((s,i)=><span key={`${s.name}-${i}`}><i style={{background:colours[s.colour??i%colours.length]}}/>{s.name}</span>)}</div>
  </div>
  <dl className={styles.metrics} aria-live="polite">{experiment.stats.map(([name,v])=><div key={name}><dt>{name}</dt><dd>{v}</dd></div>)}</dl>
  <p className={styles.insight}><strong>Interpretation.</strong> {experiment.note}</p>
  <button type="button" className={styles.secondary} onClick={()=>setValues(controls.map(c=>c.initial))}>Reset experiment</button>
 </figure>;
}
