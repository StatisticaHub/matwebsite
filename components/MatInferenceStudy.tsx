"use client";
import {useId,useRef,useState,type ReactNode} from "react";
import styles from "./MatInferenceStudy.module.css";
export type StudyPart={id:string;title:string;kind:string;body:ReactNode};
export type PracticeItem={question:ReactNode;hint:ReactNode;solution:ReactNode};
export type ReviewPack={title:string;items:PracticeItem[]};
export type StageData={title:string;number:number;minutes:number;prerequisites:string;goals:string[];principle:ReactNode;example:ReactNode;practice:PracticeItem;check:string;choices:string[];correct:number;feedback:string;packs:ReviewPack[];code:ReactNode;visual:ReactNode;parts:StudyPart[];footer:ReactNode;deepTitle:string;deepDive:ReactNode;workedExtension:ReactNode;challenge:PracticeItem;};
const labels:Record<string,string>={orientation:"Motivation",theory:"Theory",proof:"Proof",derivation:"Derivation",worked_example:"Worked example",application:"Application",computation:"Computation",extension:"Further study",practice:"Independent exercise",summary:"Summary",misconception:"Common misconception",mastery_check:"Mastery check",solution:"Solution",definition:"Definition",theorem:"Theorem",assumptions:"Assumptions"};
export function inferenceStage(kind:string){switch(kind){case "orientation":return 0;case "worked_example":case "application":case "computation":case "extension":return 2;case "practice":return 3;case "summary":case "misconception":case "mastery_check":case "solution":case "solutions":return 4;default:return 1;}}
function Section({part,index}:{part:StudyPart;index:number}){return <section className={`${styles.section} ${part.kind==="proof"||part.kind==="derivation"?styles.proof:""}`} id={`inference-${part.id}`}><div className={styles.sectionLabel}>{String(index+1).padStart(2,"0")} · {labels[part.kind]||"Study material"}</div><h3>{part.title}</h3><div className={styles.prose}>{part.body}</div></section>}
function Exercise({item,index}:{item:PracticeItem;index?:number}){return <div className={styles.exercise}>{index!==undefined&&<span className={styles.eyebrow}>QUESTION {index+1}</span>}<div className={styles.prose}>{item.question}</div><details><summary>Show a hint</summary><div className={styles.prose}>{item.hint}</div></details><details><summary>Compare with worked solution</summary><div className={styles.prose}>{item.solution}</div></details></div>}
export default function MatInferenceStudy(data:StageData){
 const [choice,setChoice]=useState<number|null>(null),[checked,setChecked]=useState(false),[scratch,setScratch]=useState("");
 const id=useId();
 const orientation=data.parts.filter(p=>p.kind==="orientation");
 const core=data.parts.filter(p=>inferenceStage(p.kind)===1||inferenceStage(p.kind)===2);
 const practice=data.parts.filter(p=>inferenceStage(p.kind)===3);
 const review=data.parts.filter(p=>inferenceStage(p.kind)===4);
 const indexOf=(p:StudyPart)=>data.parts.findIndex(v=>v.id===p.id);
 const renderParts=(items:StudyPart[])=>items.map(p=><Section key={p.id} part={p} index={indexOf(p)}/>);
 const outline=[['foundations','Foundations'],['mathematics','Mathematical development'],['experiment','Experiment and worked problem'],['practice','Independent practice'],['review','Review and completion']];
 return <div className={`${styles.study} ${styles.chapter}`}>
  <nav className={styles.chapterNav} aria-label="Chapter navigation">{outline.map(([anchor,label])=><a key={anchor} href={`#chapter-${anchor}`}>{label}</a>)}</nav>
  <section id="chapter-foundations" className={styles.chapterBlock}>
   <span className={styles.eyebrow}>01 / FOUNDATIONS</span><h2>What you will learn</h2>
   <p className={styles.studyNote}><strong>Prerequisite:</strong> {data.prerequisites} <span aria-hidden="true">·</span> <strong>Suggested study:</strong> {data.minutes} minutes</p>
   <ol className={styles.goalList}>{data.goals.map(g=><li key={g}>{g}</li>)}</ol>
   {renderParts(orientation)}
   {data.parts.length>0&&<details className={styles.contents}><summary>Full chapter contents ({data.parts.length} original sections)</summary><ol>{data.parts.filter(p=>inferenceStage(p.kind)!==4).map(p=><li key={p.id}><a href={`#inference-${p.id}`}>{p.title}</a></li>)}</ol><a href="#chapter-review">Review and solutions</a></details>}
  </section>
  <section id="chapter-mathematics" className={styles.chapterBlock}>
   <span className={styles.eyebrow}>02 / MATHEMATICAL DEVELOPMENT</span><h2>Theory, proofs and derivations</h2>
   <p className={styles.studyNote}>Read in the order below. Check the hypotheses before using each result; reconstruct the proofs and calculations on paper.</p>
   {core.length===0&&<p role="status">The original chapter sections were not supplied. The key result below is a supplementary explanation, not the full chapter.</p>}
   {renderParts(core)}
   <section className={styles.key}><span className={styles.eyebrow}>KEY RESULT</span><h3>Consolidate the mathematical argument</h3><div className={styles.prose}>{data.principle}</div></section>
   <section className={`${styles.section} ${styles.proof}`}><div className={styles.sectionLabel}>ADVANCED MATHEMATICAL DEVELOPMENT</div><h3>{data.deepTitle}</h3><div className={styles.prose}>{data.deepDive}</div></section>
  </section>
  <section id="chapter-experiment" className={styles.chapterBlock}>
   <span className={styles.eyebrow}>03 / VISUAL AND NUMERICAL REASONING</span><h2>From theory to calculation</h2>
   {data.visual}
   <section className={styles.worked}><span className={styles.eyebrow}>ADDITIONAL WORKED EXAMPLE</span><h3>Apply the result</h3><div className={styles.prose}>{data.example}</div></section>
   <section className={styles.worked}><span className={styles.eyebrow}>WORKED EXTENSION · APPLY AND JUSTIFY</span><h3>Build the next step</h3><div className={styles.prose}>{data.workedExtension}</div></section>
   {data.code&&<details className={styles.code}><summary>Reproduce the result in R</summary><div className={styles.prose}>{data.code}</div></details>}
  </section>
  <section id="chapter-practice" className={styles.chapterBlock}>
   <span className={styles.eyebrow}>04 / INDEPENDENT PRACTICE</span><h2>Test your mathematical reasoning</h2>
   <p className={styles.studyNote}>Attempt each problem independently. Reveal the hint only if you need help, then compare your reasoning with the solution.</p>
   {renderParts(practice)}
   <section className={styles.worked}><h3>Additional mathematical problem</h3><Exercise item={data.practice}/></section>
   <section className={styles.worked}><span className={styles.eyebrow}>ADVANCED CHALLENGE</span><h3>Prove, derive or evaluate</h3><Exercise item={data.challenge}/></section>
   <section className={styles.quiz}><span className={styles.eyebrow}>CONCEPT CHECK · NOT GRADED</span><h3>{data.check}</h3><fieldset><legend className={styles.sr}>Choose an answer</legend>{data.choices.map((v,i)=><label key={i} className={choice===i?styles.selected:""}><input type="radio" name={`${id}-choice`} checked={choice===i} onChange={()=>{setChoice(i);setChecked(false)}}/><span>{v}</span></label>)}</fieldset><button className={styles.primary} type="button" disabled={choice===null} onClick={()=>setChecked(true)}>Check answer</button>{checked&&<p role="status" className={choice===data.correct?styles.correct:styles.feedback}><strong>{choice===data.correct?"Correct. ":"Not quite. "}</strong>{data.feedback}</p>}</section>
   <details className={styles.scratch}><summary>Optional working space (not saved)</summary><label htmlFor={`${id}-scratch`} className={styles.sr}>Your working</label><textarea id={`${id}-scratch`} rows={5} value={scratch} onChange={e=>setScratch(e.target.value)}/></details>
  </section>
  <section id="chapter-review" className={styles.chapterBlock}>
   <span className={styles.eyebrow}>05 / CONSOLIDATION</span><h2>Review and mastery</h2>
   {review.length>0&&<details className={styles.pack}><summary>Review material, misconceptions and solutions ({review.length} sections)</summary>{renderParts(review)}</details>}
   {data.packs.map((pack,i)=><details key={i} className={styles.pack}><summary>{pack.title} · {pack.items.length} questions</summary><p>Practice only. Attempt the questions on paper before comparing solutions.</p>{pack.items.map((item,j)=><Exercise key={j} item={item} index={j}/>)}</details>)}
   <section className={styles.finish}><h3>Ready to move on?</h3><p>Before completing this lesson, make sure you can explain the key result, state its assumptions, reproduce the proof and solve the independent problem. Completion is not a formal assessment grade.</p>{data.footer}</section>
  </section>
 </div>;
}

export function MatInferenceFrame({children,curriculum,homeHref,courseTitle,moduleTitle,title,position,total,done,completed,preview=false}:{children:ReactNode;curriculum:ReactNode;homeHref:string;courseTitle:string;moduleTitle:string;title:string;position:number;total:number;done:number;completed:boolean;preview?:boolean}){
 const dialog=useRef<HTMLDialogElement>(null),trigger=useRef<HTMLButtonElement>(null),[large,setLarge]=useState(false),id=useId();
 return <div className={`${styles.frame} ${large?styles.large:""}`}>
 <header className={styles.frameBar}><div><a className={styles.back} href={homeHref}>{preview?"← Preview start":"← My courses"}</a><strong>{courseTitle}</strong><small>{preview?"Local development preview · complete chapter":`${done} of ${total} lessons complete`}</small></div><div className={styles.frameActions}><button type="button" ref={trigger} aria-haspopup="dialog" onClick={()=>dialog.current?.showModal()}>Browse lessons</button><button type="button" aria-pressed={large} onClick={()=>setLarge(v=>!v)} aria-label="Toggle larger text">Aa</button></div>{!preview&&<progress value={done} max={Math.max(1,total)} aria-label="Course completion"/>}</header>
 <dialog className={styles.dialog} ref={dialog} aria-labelledby={`${id}-curriculum`} onClose={()=>trigger.current?.focus()} onClick={e=>{if(e.target===e.currentTarget)dialog.current?.close()}}><div><header><h2 id={`${id}-curriculum`}>Course pathway</h2><button type="button" onClick={()=>dialog.current?.close()} aria-label="Close lesson browser">×</button></header><nav aria-label="Course lessons">{curriculum}</nav></div></dialog>
 <article className={styles.paper} aria-label="Statistical inference lesson"><header className={styles.lessonHead}><div className={styles.eyebrow}>STATISTICAL INFERENCE · {moduleTitle}</div><h1>{title}</h1><div><span>Lesson {position} of {total}</span><span>{preview?"Preview":completed?"Completed":"Not completed"}</span></div></header>{children}</article>
 </div>;
}
