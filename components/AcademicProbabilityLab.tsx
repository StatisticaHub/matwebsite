"use client";

import { useState, useId } from "react";
import AcademicMarkdown from "@/components/AcademicMarkdown";
import styles from "./AcademicProbabilityLab.module.css";

type Mode = "normal" | "binomial" | "poisson" | "exponential" | "uniform" | "geometric" | "bayes" | "lln" | "clt";
const titles: Record<Mode,string> = {normal:"Normal distribution",binomial:"Binomial distribution",poisson:"Poisson distribution",exponential:"Exponential distribution",uniform:"Uniform distribution",geometric:"Geometric distribution",bayes:"Bayesian updating",lln:"Law of large numbers",clt:"Central limit theorem"};
const modes = Object.keys(titles) as Mode[];
const defaultValues: Record<Mode,[number,number]> = {normal:[0,1],binomial:[10,.4],poisson:[4,0],exponential:[1,0],uniform:[0,2],geometric:[.35,0],bayes:[.05,.05],lln:[.5,100],clt:[5,0]};
const descriptions: Record<Mode,string> = {normal:"Change location and spread. Compare the density shape with its mean and variance.",binomial:"Change the number of trials or success probability. Observe probability mass and its spread.",poisson:"Change the expected count. Observe how the probability mass shifts and spreads.",exponential:"Change the rate. A higher rate produces shorter waiting times.",uniform:"Change the support while keeping its width positive. The total area remains one.",geometric:"Change the probability of success. Count trials until the first success, including that trial.",bayes:"Keep sensitivity at 90%. Change prevalence and the false-positive rate to see how positive predictive value changes.",lln:"Watch a seeded sequence of Bernoulli trials. The running mean fluctuates but tends towards the success probability as the sample grows.",clt:"Compare the exact distribution of a sum of independent fair Bernoulli variables, standardised to mean zero and variance one, with the standard normal CDF."};
function choose(n:number,k:number){let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
function normalPdf(x:number,mu:number,sigma:number){return Math.exp(-.5*((x-mu)/sigma)**2)/(sigma*Math.sqrt(2*Math.PI));}
function normalCdf(x:number){ // Numerical quadrature of the standard normal density.
  if(x<=-8)return 0;if(x>=8)return 1;const n=300;const h=(x+8)/n;let sum=0;for(let i=0;i<=n;i++)sum+=(i===0||i===n?1:i%2===0?2:4)*normalPdf(-8+i*h,0,1);return Math.max(0,Math.min(1,sum*h/3));
}
function sampleUniform(i:number){ // deterministic illustrative sequence, not cryptographic randomness
  let x=(i+1)|0;x=Math.imul(x^ (x>>>16),0x45d9f3b);x=Math.imul(x^(x>>>16),0x45d9f3b);return ((x^(x>>>16))>>>0)/4294967296;
}
const fmt=(x:number)=>Number(x.toFixed(3)).toString();
export function probabilityModeForTitle(title:string):Mode|null{
  const t=title.toLowerCase();
  if(/central limit|\bclt\b/.test(t))return "clt";
  if(/law of large numbers|\blln\b/.test(t))return "lln";
  if(/bayes|predictive value|diagnostic screening/.test(t))return "bayes";
  if(/negative binomial|hypergeometric|gamma|beta|lognormal|multinomial|bivariate|multivariate/.test(t))return null;
  if(/\bnormal\b|gaussian/.test(t))return "normal";
  if(/\bbinomial\b|bernoulli/.test(t))return "binomial";
  if(/poisson/.test(t))return "poisson";
  if(/exponential/.test(t))return "exponential";
  if(/\buniform\b/.test(t))return "uniform";
  if(/\bgeometric\b/.test(t))return "geometric";
  return null;
}
export default function AcademicProbabilityLab({initialMode="normal",allowSwitch=false}:{initialMode?:Mode;allowSwitch?:boolean}){
  const [mode,setMode]=useState<Mode>(initialMode);
  const [values,setValues]=useState<[number,number]>(defaultValues[initialMode]);
  const [a,b]=values;
  const id=useId();
  function reset(m:Mode){setMode(m);setValues(defaultValues[m]);}
  const update=(i:0|1,v:number)=>setValues(old=>i===0?[v,old[1]]:[old[0],v]);
  const controls:Record<Mode,Array<[string,number,number,number,0|1]>>={normal:[["Mean",-3,3,.1,0],["Standard deviation",.5,2,.1,1]],binomial:[["Trials",1,30,1,0],["Success probability",.05,.95,.05,1]],poisson:[["Expected count",.5,12,.5,0]],exponential:[["Rate",.25,3,.25,0]],uniform:[["Lower endpoint",-3,3,.25,0],["Width",.5,5,.25,1]],geometric:[["Success probability",.1,.9,.05,0]],bayes:[["Prevalence",.01,.5,.01,0],["False-positive rate",.01,.3,.01,1]],lln:[["Success probability",.1,.9,.05,0],["Number of trials",20,500,10,1]],clt:[["Number of summands",1,80,1,0]]};
  let data:[number,number][]=[], reference:[number,number][]=[], stats:[string,string][]=[], formula="", bar=false, xMin=0,xMax=1,yMax=1,xLabel="x",yLabel="Probability density",note="";
  if(mode==="normal"){
    xMin=-9;xMax=9;yMax=.85;data=Array.from({length:241},(_,i)=>{const x=-9+18*i/240;return [x,normalPdf(x,a,b)]});stats=[["Mean",fmt(a)],["Variance",fmt(b*b)]];formula=String.raw`X\sim N(\mu,\sigma^2),\quad f(x)=\frac{e^{-(x-\mu)^2/(2\sigma^2)}}{\sigma\sqrt{2\pi}}`;
  }else if(mode==="binomial"){
    const n=Math.round(a);bar=true;xMin=-.7;xMax=n+.7;yMax=1;yLabel="Probability mass";data=Array.from({length:n+1},(_,k)=>[k,choose(n,k)*b**k*(1-b)**(n-k)]);stats=[["Mean",fmt(n*b)],["Variance",fmt(n*b*(1-b))]];formula=String.raw`P(X=k)=\binom nk p^k(1-p)^{n-k}`;
  }else if(mode==="poisson"){
    bar=true;xMin=-.7;xMax=30.7;yMax=1;yLabel="Probability mass";let p=Math.exp(-a);data=[[0,p]];for(let k=1;k<=30;k++){p*=a/k;data.push([k,p]);}stats=[["Mean",fmt(a)],["Variance",fmt(a)]];formula=String.raw`P(X=k)=e^{-\lambda}\frac{\lambda^k}{k!}`;note="Counts 0–30 are shown; the remaining tail is omitted.";
  }else if(mode==="exponential"){
    xMin=0;xMax=20;yMax=3.1;data=Array.from({length:241},(_,i)=>{const x=i/12;return [x,a*Math.exp(-a*x)]});stats=[["Mean",fmt(1/a)],["Variance",fmt(1/(a*a))]];formula=String.raw`f(x)=\lambda e^{-\lambda x},\quad x\geq 0`;note="The positive support continues beyond the displayed range.";
  }else if(mode==="uniform"){
    xMin=-4;xMax=9;yMax=2.1;data=[[xMin,0],[a,0],[a,1/b],[a+b,1/b],[a+b,0],[xMax,0]];stats=[["Mean",fmt(a+b/2)],["Variance",fmt(b*b/12)]];formula=String.raw`f(x)=\frac{1}{w}\quad(a<x<a+w)`;
  }else if(mode==="geometric"){
    bar=true;xMin=.3;xMax=30.7;yMax=1;yLabel="Probability mass";data=Array.from({length:30},(_,i)=>[i+1,a*(1-a)**i]);stats=[["Mean trials",fmt(1/a)],["Variance",fmt((1-a)/(a*a))]];formula=String.raw`P(T=k)=p(1-p)^{k-1},\quad k=1,2,\ldots`;note="The first 30 possible waiting times are shown.";
  }else if(mode==="bayes"){
    const tp=.9*a,fp=b*(1-a),ppv=tp/(tp+fp);bar=true;xMin=-.6;xMax=1.6;yMax=1;yLabel="Conditional probability";xLabel="Positive test: 0 = no condition, 1 = condition";data=[[0,1-ppv],[1,ppv]];stats=[["Positive predictive value",`${(ppv*100).toFixed(1)}%`],["Positive test probability",`${((tp+fp)*100).toFixed(1)}%`]];formula=String.raw`P(D\mid +)=\frac{0.9p}{0.9p+q(1-p)}`;note="Hypothetical example for learning, not clinical guidance.";
  }else if(mode==="lln"){
    xMin=1;xMax=b;yMax=1;yLabel="Running proportion";xLabel="Trial";let count=0;for(let i=1;i<=b;i++){count+=sampleUniform(i)<a?1:0;data.push([i,count/i]);}reference=[[1,a],[b,a]];stats=[["Final sample mean",fmt(count/b)],["Population mean",fmt(a)]];formula=String.raw`\bar X_n=\frac1n\sum_{i=1}^n X_i\xrightarrow{P}p`;
  }else{
    const n=Math.round(a);xMin=-5;xMax=5;yMax=1;yLabel="Cumulative probability";xLabel="Standardised sum";let sum=0;data=[[xMin,0]];for(let k=0;k<=n;k++){const z=(k-n/2)/Math.sqrt(n/4);if(z<xMin){sum+=choose(n,k)*.5**n;data[0][1]=sum;continue;}if(z>xMax)break;data.push([z,sum]);sum+=choose(n,k)*.5**n;data.push([z,sum]);}data.push([xMax,sum]);reference=Array.from({length:161},(_,i)=>{const x=-5+i/16;return [x,normalCdf(x)]});stats=[["Mean", "0"],["Variance","1"]];formula=String.raw`Z_n=\frac{S_n-n/2}{\sqrt{n/4}}\xrightarrow{d}N(0,1)`;note="Solid: exact CDF. Dashed: standard normal CDF. Displayed range: −5 to 5.";
  }
  const X=(v:number)=>56+(v-xMin)/(xMax-xMin)*420,Y=(v:number)=>200-v/yMax*168;
  const line=(points:[number,number][])=>points.map(([x,y],i)=>`${i?"L":"M"}${X(x).toFixed(2)},${Y(y).toFixed(2)}`).join(" ");
  const bw=Math.max(3,Math.min(110,420/(xMax-xMin)*.7));
  const minTick=Math.max(0,Math.ceil(xMin));
  const ticks=bar?(mode==="bayes"?[0,1]:Array.from(new Set(Array.from({length:5},(_,i)=>Math.round(minTick+(Math.floor(xMax)-minTick)*i/4))))):Array.from({length:5},(_,i)=>xMin+(xMax-xMin)*i/4);
  return <section className={styles.lab} aria-labelledby={`${id}-title`}>
    <div className={styles.head}><span>Interactive learning lab</span><h3 id={`${id}-title`}>{titles[mode]}</h3><p>{descriptions[mode]}</p></div>
    {allowSwitch&&<label className={styles.select}>Explore a topic<select value={mode} onChange={e=>reset(e.target.value as Mode)}>{modes.map(m=><option key={m} value={m}>{titles[m]}</option>)}</select></label>}
    <AcademicMarkdown content={`$$\n${formula}\n$$`}/>
    <div className={styles.graph}><svg viewBox="0 0 500 245" role="img" aria-label={`${titles[mode]} graph. ${stats.map(s=>s.join(": ")).join(". ")}`}>
      {[0,.25,.5,.75,1].map(t=><g key={t}><line x1="56" x2="476" y1={Y(t*yMax)} y2={Y(t*yMax)} stroke="#dce8e2"/><text x="48" y={Y(t*yMax)+4} textAnchor="end" fontSize="10" fill="#36554d">{fmt(t*yMax)}</text></g>)}
      <line x1="56" x2="56" y1="32" y2="200" stroke="#78948b"/><line x1="56" x2="476" y1="200" y2="200" stroke="#78948b"/>
      {ticks.map((v,i)=><text key={i} x={X(v)} y="216" textAnchor="middle" fontSize="10" fill="#36554d">{fmt(v)}</text>)}
      <text x="56" y="18" fontSize="11" fill="#36554d">{yLabel}</text><text x="266" y="238" fontSize="10" textAnchor="middle" fill="#36554d">{xLabel}</text>
      {bar?data.map(([x,y])=><rect key={x} x={X(x)-bw/2} y={Y(y)} width={bw} height={Math.max(0,200-Y(y))} rx="2" fill="#187769"/>):<path d={line(data)} fill="none" stroke="#187769" strokeWidth="2.7" strokeLinejoin="round"/>}
      {reference.length>0&&<path d={line(reference)} fill="none" stroke="#9b5625" strokeWidth="2" strokeDasharray="6 4"/>}
    </svg></div>
    <div className={styles.controls}>{controls[mode].map(([label,min,max,step,i])=><label key={label} className={styles.control}><span>{label}<output>{fmt(values[i])}</output></span><input type="range" min={min} max={max} step={step} value={values[i]} onChange={e=>update(i,Number(e.target.value))}/></label>)}</div>
    <dl className={styles.stats} aria-live="polite">{stats.map(([key,value])=><div key={key}><dt>{key}</dt><dd>{value}</dd></div>)}</dl>
    {note&&<p className={styles.note}>{note}</p>}<button className={styles.reset} type="button" onClick={()=>reset(mode)}>Reset experiment</button>
  </section>;
}

export function AcademicLessonVisual({lessonTitle}:{lessonTitle:string}){
  const mode=probabilityModeForTitle(lessonTitle);
  if (!mode && /\b(expectation|expected value)\b/i.test(lessonTitle) && !/conditional|joint|generating/i.test(lessonTitle)) return <ExpectationTeachingLab/>;
  return mode?<AcademicProbabilityLab key={mode} initialMode={mode}/>:null;
}


// A supplementary, self-contained worked example. It does not change lesson content or grades.
function ExpectationTeachingLab() {
  const [p, setP] = useState(0.30);
  const id = useId();
  const q = (1 - p) / 2;
  const rows = [[0, q], [2, q], [6, p]];
  const mean = 1 + 5 * p;
  const variance = 4 * q + 36 * p - mean * mean;
  const f = (x: number) => x.toFixed(2);
  const x = (v: number) => 52 + v * 60;
  const y = (v: number) => 174 - v * 140;
  return <section className={styles.lab} aria-labelledby={`${id}-title`}>
    <div className={styles.head}><span>Worked example · explore</span>
      <h3 id={`${id}-title`}>Expectation is a weighted average</h3>
      <p>Consider a random variable taking values 0, 2 and 6. Change the probability of 6; the remaining probability is split equally between 0 and 2. Watch the centre of mass move.</p>
    </div>
    <AcademicMarkdown content={String.raw`$$
\mathbb E[X]=\sum_x x\,P(X=x)
$$`}/>
    <div className={styles.graph}><svg viewBox="0 0 455 220" role="img" aria-label={`Probability mass at 0, 2 and 6: ${f(q)}, ${f(q)}, ${f(p)}. Mean ${f(mean)}.`}>
      {[0,.25,.5,.75,1].map(v=><g key={v}><line x1="38" x2="436" y1={y(v)} y2={y(v)} stroke="#dce8e2"/><text x="32" y={y(v)+4} textAnchor="end" fontSize="10" fill="#36554d">{v}</text></g>)}
      <text x="38" y="18" fontSize="11" fill="#36554d">Probability mass</text>
      {rows.map(([v,w])=><g key={v}><rect x={x(v)-14} y={y(w)} width="28" height={174-y(w)} rx="2" fill="#187769"/><text x={x(v)} y="192" fontSize="12" textAnchor="middle" fill="#36554d">{v}</text></g>)}
      <line x1={x(mean)} x2={x(mean)} y1="26" y2="174" stroke="#9b5625" strokeWidth="2" strokeDasharray="5 4"/>
      <line x1="38" x2="436" y1="174" y2="174" stroke="#78948b"/>
      <text x="237" y="211" fontSize="11" textAnchor="middle" fill="#36554d">Possible value of X</text>
    </svg></div>
    <p className={styles.note}>Green bars: probability at each possible value. Dashed brown line: expected value.</p>
    <div className={styles.controls}><label className={styles.control}><span>Probability of X = 6 <output>{f(p)}</output></span><input type="range" min="0" max="1" step="0.05" value={p} onChange={e=>setP(Number(e.target.value))}/></label></div>
    <AcademicMarkdown content={`| Value | Probability | Contribution to mean |\n| ---: | ---: | ---: |\n${rows.map(([v,w])=>`| ${v} | ${w.toFixed(3)} | ${f(v*w)} |`).join("\n")}\n| Total | 1 | ${f(mean)} |`}/>
    <AcademicMarkdown content={`$$\n\\mathbb E[X]=0(${q.toFixed(3)})+2(${q.toFixed(3)})+6(${f(p)})=${f(mean)}\n$$`}/>
    <dl className={styles.stats} aria-live="polite"><div><dt>Expected value</dt><dd>{f(mean)}</dd></div><div><dt>Variance</dt><dd>{f(Math.max(0,variance))}</dd></div></dl>
    <div className="mat-expectation-check"><strong>Check your understanding</strong><p>Set the probability of 6 to 0.30. Is the expected value itself a possible outcome?</p><details><summary>Reveal explanation</summary><p>No. The expected value is 2.5, whereas the possible values are 0, 2 and 6. Expectation describes the weighted centre of a probability law, not necessarily a possible observation.</p></details></div>
    <button className={styles.reset} type="button" onClick={()=>setP(.30)}>Reset example</button>
  </section>;
}
