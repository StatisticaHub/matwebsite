import AcademicMarkdown from "@/components/AcademicMarkdown";
import type {Paper,Question,Attempt} from "@/lib/mat-inference-assessments";
import styles from "./MatInferenceAssessment.module.css";
export {styles as assessmentStyles};

const statusLabel=(status?:string)=>status==="draft"?"Draft saved":status==="submitted"?"Awaiting marking":status==="reviewed"?"Feedback available":"Not started";
const paperKind=(type:string)=>type.replace(/_/g," ");
// Add paragraph breaks before explicitly labelled subparts. Do not rewrite any mathematical content.
const paperPrompt=(source:string)=>source.replace(/\r\n/g,"\n").replace(/([^\n])\n(?=[ \t]*\([a-z]\)[ \t]+)/g,"$1\n\n");

export function PaperList({papers,attempts=[],href,preview=false}:{papers:Paper[];attempts?:Attempt[];href:(id:string)=>string;preview?:boolean}){
 const reviewed=attempts.filter(a=>a.status==="reviewed").length;
 const submitted=attempts.filter(a=>a.status==="submitted"||a.status==="reviewed").length;
 return <div className={styles.list}>
  {!preview&&<div className={styles.summary}><div><small>Assessment progress</small><strong>{submitted} of {papers.length} submitted</strong></div><progress aria-label="Papers submitted" max={Math.max(1,papers.length)} value={submitted}/><span>{reviewed} marked</span></div>}
  {papers.map((p,i)=>{const a=attempts.find(x=>x.assessment_id===p.id);return <article key={p.id} className={styles.paperRow}>
    <span className={styles.paperNumber} aria-label={`Assessment ${i+1}`}>{String(i+1).padStart(2,"0")}</span>
    <div className={styles.paperInfo}><div className={styles.eyebrow}>{paperKind(p.assessment_type)} <span aria-hidden="true">·</span> {preview?p.lifecycle_status:statusLabel(a?.status)}</div><h2><a href={href(p.id)}>{p.title}</a></h2><p>{p.description}</p><div className={styles.metadata}><span>{p.marks??"—"} marks</span><span>{p.estimated_minutes??"—"} min suggested</span>{a?.status==="reviewed"&&<span>Result: {a.awarded_marks}/{a.total_marks}</span>}</div></div>
    <a className={styles.openPaper} href={href(p.id)}>{preview?"View paper":a?.status==="reviewed"?"View feedback":a?.status==="submitted"?"View submission":a?.status==="draft"?"Resume":"Start"} <span aria-hidden="true">→</span></a>
   </article>})}
  {!papers.length&&<p>No approved assessment papers are available yet.</p>}
 </div>;
}

export function PaperForm({paper,questions,attempt,action,preview=false,notice}:{paper:Paper;questions:Question[];attempt?:Attempt;action?:(form:FormData)=>Promise<void>;preview?:boolean;notice?:string}){
 const locked=preview||!!attempt&&attempt.status!=="draft";
 const total=questions.reduce((sum,q)=>sum+q.marks,0);
 const saved=questions.filter(q=>Boolean(attempt?.answers[q.id]?.trim())).length;
 const mismatch=paper.marks!=null&&total!==Number(paper.marks);
 const items=questions.map((q,i)=><section className={styles.question} key={q.id} id={`question-${i+1}`} aria-labelledby={`question-title-${i+1}`}>
   {q.section&&<div className={styles.sectionLabel}>{q.section}</div>}
   <div className={styles.questionHeading}><div className={styles.questionNumber}>Q{String(i+1).padStart(2,"0")}</div><div className={styles.questionTitle}><h2 id={`question-title-${i+1}`}>{q.title}</h2><span>{q.required?"Required question":"Optional question"}</span></div><div className={styles.markLabel}>{q.marks} <small>marks</small></div></div>
   <div className={styles.questionBody}><AcademicMarkdown content={paperPrompt(q.prompt)}/>
   {q.options.length>0&&<ul className={styles.options}>{q.options.map((o,j)=><li key={j}><AcademicMarkdown content={o}/></li>)}</ul>}
   {q.parts.map((p,j)=><div key={j} className={styles.part}><div className={styles.partHead}><h3>{p.title||`Part ${j+1}`}</h3>{p.marks!=null&&<span>{p.marks} marks</span>}</div><AcademicMarkdown content={paperPrompt(p.prompt)}/>{p.options.map((o,k)=><AcademicMarkdown key={k} content={o}/>)}</div>)}
   {!preview&&(locked?<div className={styles.responseBlock}><h3>Your submitted answer</h3><pre className={styles.answer}>{attempt?.answers[q.id]||"No response recorded."}</pre></div>:<div className={styles.responseBlock}><label className={styles.response} htmlFor={`answer-${q.id}`}>Your answer</label><p className={styles.help} id={`help-${q.id}`}>Label each part, show mathematical working and justify your conclusions. Include code where requested.</p><textarea className={styles.writingArea} id={`answer-${q.id}`} aria-describedby={`help-${q.id}`} name={`answer-${q.id}`} defaultValue={attempt?.answers[q.id]??""} rows={9} maxLength={24000} placeholder="Write your reasoning here…"/></div>)}
   </div>
 </section>);
 return <div className={styles.paperWorkspace}>
  <header className={styles.paperCover}>
   <div className={styles.coverLine}><span>STAT-UG-102 / STATISTICAL INFERENCE</span><span>{preview?"READ-ONLY DRAFT PREVIEW":attempt?.status?statusLabel(attempt.status):"FORMAL ASSESSMENT"}</span></div>
   <h1>{paper.title}</h1><p className={styles.description}>{paper.description}</p>
   <div className={styles.metrics}><div><span>Questions</span><strong>{questions.length}</strong></div><div><span>Total marks</span><strong>{total}</strong></div><div><span>Suggested duration</span><strong>{paper.estimated_minutes??"—"}<small> min</small></strong></div></div>
   <p className={styles.paperMeta}>{questions.length} questions · {total} linked marks · {paper.estimated_minutes??"—"} suggested minutes</p>
   {mismatch&&<p role="alert" className={styles.empty}>Paper mark total differs from linked question marks. Ask MAT to reconcile it before publication.</p>}
  </header>
  <section className={styles.instructions}><h2>Instructions</h2><p>Answer every required question. Show calculations, state relevant assumptions and justify each conclusion. Marks shown beside each question indicate its weighting.</p>{paper.assessment_type==="oral_viva"&&<p>The written response is preparation for the oral defence; the reviewer must conduct the viva before assigning marks.</p>}{!preview&&!locked&&<p>You may save a draft and return later. Final submission locks your answers for human marking. Do not include private research data.</p>}</section>
  {notice&&<p role="status" className={styles.notice}>{notice==="required"?"Draft saved. Answer every required question before submitting.":notice==="submitted"?"Submission saved. Awaiting academic review.":"Draft saved."}</p>}
  {attempt?.status==="reviewed"&&<section className={styles.feedback}><span className={styles.eyebrow}>Released result</span><h2>{attempt.awarded_marks} / {attempt.total_marks} marks</h2><h3>Academic feedback</h3><AcademicMarkdown content={attempt.feedback??""}/></section>}
  {attempt?.status==="submitted"&&<p className={styles.notice}>Submitted for review. Your answers are locked.</p>}
  <nav className={styles.questionNav} aria-label="Question navigation"><div className={styles.navLabel}><strong>Jump to question</strong>{!preview&&<span>{saved} of {questions.length} answers saved</span>}</div><div className={styles.questionLinks}>{questions.map((q,i)=><a key={q.id} href={`#question-${i+1}`} aria-label={`Question ${i+1}, ${q.marks} marks${!preview&&attempt?.answers[q.id]?.trim()?", answer saved":""}`}>{i+1}{!preview&&attempt?.answers[q.id]?.trim()&&<span aria-hidden="true"> ✓</span>}</a>)}{!locked&&<a className={styles.saveLink} href="#assessment-submit">Save / submit ↓</a>}</div></nav>
  {locked?<div className={styles.questionSheet}>{items}</div>:<form action={action} className={styles.paperForm}><input type="hidden" name="revision" value={attempt?.updated_at??""}/><div className={styles.questionSheet}>{items}</div><section id="assessment-submit" className={styles.submission}><div><h2>Finish your assessment</h2><p>Save a draft to continue later, or submit when your required answers are complete. Submission locks the paper.</p></div><div className={styles.actions}><button className={styles.secondary} name="intent" value="draft" type="submit">Save draft</button><button className={styles.button} name="intent" value="submit" type="submit">Submit for marking</button></div></section></form>}
  <footer className={styles.paperFooter}>End of paper <span>·</span> {total} marks</footer>
 </div>;
}
