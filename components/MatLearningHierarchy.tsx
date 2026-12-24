import type { ReactNode } from "react";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "./MatLearningHierarchy.module.css";

type Lesson = { id: string; title: string; number: number; completed: boolean; href: string };
type Module = { id: string; title: string; code: string; lessons: Lesson[] };
type Course = { id: string; title: string; code: string; level: string; status: string; modules: Module[]; resumeId?: string | null };
type Props = { courses: Course[]; selectedId?: string; selectedModuleId?: string; homeHref: string; assessmentHref?: string };
const labels: Record<string,string> = { assigned:"Ready to start", active:"In progress", paused:"Paused", completed:"Completed" };
const INFERENCE_ID="9496da24-3085-4e21-81d1-a56cf8b13116";
export function learningHref(home:string,course?:string,module?:string){
 return home+(course?`&academicCourse=${encodeURIComponent(course)}`:"")+(course&&module?`&academicModule=${encodeURIComponent(module)}`:"");
}
// All links originate from already-authorised, published lessons supplied by the portal.
export function nextLearningLesson(course:Course,module?:Module):Lesson|undefined {
 if(!["assigned","active","completed"].includes(course.status)) return undefined;
 const lessons=module ? (course.modules.find(m=>m.id===module.id)?.lessons??[]) : course.modules.flatMap(m=>m.lessons);
 const unfinished=lessons.filter(l=>!l.completed);
 return unfinished.find(l=>l.id===course.resumeId)??unfinished[0];
}
function StudyNext({course,module}:{course:Course;module?:Module}){
 const next=nextLearningLesson(course,module);
 if(course.status==="paused")return <p className={styles.studyNote}>Course paused — you can review available lessons, but cannot record new completions.</p>;
 if(!next)return null;
 return <div className={styles.studyNext}><div><small>Next unfinished lesson</small><strong>{next.title}</strong></div><a className={styles.primary} href={next.href}>{course.status==="assigned"?"Start lesson":"Continue learning"} <span aria-hidden="true">→</span></a></div>;
}
function counts(lessons:Lesson[]){return {total:lessons.length,done:lessons.filter(l=>l.completed).length};}
function Progress({done,total}:{done:number;total:number}){
 if(!total)return <p className={styles.note}>No published lessons yet.</p>;
 return <div className={styles.progress}><div><span>{done} of {total} lessons complete</span><strong>{total?Math.round(done/total*100):0}%</strong></div><progress aria-label="Lesson completion" value={done} max={Math.max(total,1)}/></div>;
}
function Back({href,children}:{href:string;children:ReactNode}){return <a className={styles.back} href={href}>← {children}</a>;}
function Trail({home,course,module}:{home:string;course?:{id:string;title:string};module?:{id:string;title:string}}){
 return <nav className={styles.trail} aria-label="Learning breadcrumb"><a href={home}>My learning</a>{course&&<><span aria-hidden="true">/</span><a href={learningHref(home,course.id)}>{course.title}</a></>}{course&&module&&<><span aria-hidden="true">/</span><a href={learningHref(home,course.id,module.id)}>{module.title}</a></>}</nav>;
}
// Only look up display metadata after matching a course/module in the learner-scoped props.
// Never use arbitrary requested IDs to query a course. No student or assessment answers are fetched here.
type CourseDetails = {course:{description:string|null;prerequisites_note:string|null;audience_note:string|null}|null;modules:{id:string;description:string|null;learning_purpose:string|null;prerequisites_note:string|null}[];outcomes:{outcome:string}[];unavailable:boolean};
async function courseDetails(course:Course):Promise<CourseDetails>{
 const db=createAdminClient();
 const [details,modules,outcomes]=await Promise.all([
  db.from("academic_courses").select("description,prerequisites_note,audience_note").eq("id",course.id).eq("lifecycle_status","published").maybeSingle(),
  db.from("academic_course_modules").select("id,description,learning_purpose,prerequisites_note").eq("course_id",course.id).eq("lifecycle_status","published"),
  db.from("academic_course_learning_outcomes").select("outcome").eq("course_id",course.id).order("sort_order"),
 ]);
 return {course:details.error?null:details.data,modules:modules.error?[]:modules.data??[],outcomes:outcomes.error?[]:outcomes.data??[],unavailable:!!(details.error||modules.error||outcomes.error)};
}
export default async function MatLearningHierarchy({courses,selectedId,selectedModuleId,homeHref,assessmentHref}:Props){
 const selected=courses.find(c=>c.id===selectedId);
 const module=selected?.modules.find(m=>m.id===selectedModuleId);
 if(selected){
  const detail=await courseDetails(selected).catch(()=>({course:null,modules:[],outcomes:[],unavailable:true}));
  if(module){
   const info=detail.modules.find(m=>m.id===module.id);
   const stats=counts(module.lessons);
   return <div className={styles.root} data-mat-learning-level="module">
    <Trail home={homeHref} course={selected}/><Back href={learningHref(homeHref,selected.id)}>Course curriculum</Back>
    <header className={styles.hero}><span className={styles.kicker}>{selected.code} · {module.code}</span><h1>{module.title}</h1>{info?.description&&<p>{info.description}</p>}{info?.learning_purpose&&<p><strong>Learning purpose:</strong> {info.learning_purpose}</p>}{info?.prerequisites_note&&<p><strong>Preparation:</strong> {info.prerequisites_note}</p>}<Progress {...stats}/><StudyNext course={selected} module={module}/></header>
    {detail.unavailable&&<p className={styles.note}>Some course details are temporarily unavailable. Your assigned lessons are listed below.</p>}
    <h2 className={styles.heading}>Lessons</h2>{module.lessons.length?<ol className={styles.rows}>{module.lessons.map(l=><li key={l.id}><a href={l.href} className={styles.row}><span className={styles.number}>{String(l.number).padStart(2,"0")}</span><span className={styles.rowText}><strong>{l.title}</strong><small>{l.completed?"Completed":"Not completed"}</small></span><span className={styles.action}>{l.completed?"Review":"Open lesson"} →</span></a></li>)}</ol>:<p className={styles.note}>No lessons are available in this module yet.</p>}
   </div>;
  }
  const stats=counts(selected.modules.flatMap(m=>m.lessons));
  return <div className={styles.root} data-mat-learning-level="course"><Trail home={homeHref}/><Back href={homeHref}>My learning</Back>
   <header className={styles.hero}><span className={styles.kicker}>{selected.code} · {selected.level}</span><h1>{selected.title}</h1>{detail.course?.description&&<p>{detail.course.description}</p>}<p className={styles.note}>{selected.modules.length} modules · {stats.total} lessons · {labels[selected.status]??selected.status}</p><Progress {...stats}/><StudyNext course={selected}/>{selected.id===INFERENCE_ID&&assessmentHref&&<a className={styles.secondary} href={assessmentHref}>Formal assessments →</a>}</header>
   {selectedModuleId&&!module&&<p className={styles.note}>That module is not available in this course. Choose a module below.</p>}
   {detail.unavailable&&<p className={styles.note}>Some additional course details are temporarily unavailable.</p>}
   {(detail.course?.prerequisites_note||detail.course?.audience_note||detail.outcomes.length>0)&&<section className={styles.details}><h2>About this course</h2>{detail.course?.audience_note&&<p>{detail.course.audience_note}</p>}{detail.course?.prerequisites_note&&<p><strong>Prerequisites:</strong> {detail.course.prerequisites_note}</p>}{detail.outcomes.length>0&&<details><summary>Learning outcomes ({detail.outcomes.length})</summary><ul>{detail.outcomes.map((o,i)=><li key={i}>{o.outcome}</li>)}</ul></details>}</section>}
   <h2 className={styles.heading}>Course curriculum</h2><p className={styles.note}>Follow the modules in order, or choose a lesson to review.</p>
   {selected.modules.length?<ol className={styles.rows}>{selected.modules.map((m,i)=>{const s=counts(m.lessons);const info=detail.modules.find(row=>row.id===m.id);return <li key={m.id}><a className={styles.row} href={learningHref(homeHref,selected.id,m.id)}><span className={styles.number}>{String(i+1).padStart(2,"0")}</span><span className={styles.rowText}><strong>{m.title}</strong>{info?.description&&<small>{info.description}</small>}<small>{s.done}/{s.total} lessons complete{ s.total>0&&s.done===s.total?" · Complete":""}</small></span><span className={styles.action}>Open module →</span></a></li>;})}</ol>:<p className={styles.note}>Modules are being prepared.</p>}
  </div>;
 }
 return <div className={styles.root} data-mat-learning-level="library"><header className={styles.hero}><span className={styles.kicker}>Your learning workspace</span><h1>My learning</h1><p>Choose an assigned course to explore its curriculum, modules and lessons.</p><p className={styles.note}>{courses.length} assigned {courses.length===1?"course":"courses"}</p></header>{(selectedId||selectedModuleId)&&<p className={styles.note}>The requested course is not available in your learning workspace.</p>}
  {courses.length?<div className={styles.cards}>{courses.map(c=>{const s=counts(c.modules.flatMap(m=>m.lessons));return <article key={c.id} className={styles.courseCard}><span className={styles.kicker}>{c.code} · {c.level}</span><h2><a className={styles.courseTitle} href={learningHref(homeHref,c.id)}>{c.title}</a></h2><span className={styles.note}>{labels[c.status]??c.status} · {c.modules.length} modules · {s.total} lessons</span><Progress {...s}/><StudyNext course={c}/><a className={styles.secondary} href={learningHref(homeHref,c.id)}>View curriculum <span aria-hidden="true">→</span></a></article>;})}</div>:<p className={styles.note}>No courses assigned yet. Your academic learning programmes will appear here when assigned.</p>}
 </div>;
}
export function MatLearningLesson({homeHref,courseId,courseTitle,moduleId,moduleTitle,position=0,total=0,previous,next,children}:{homeHref:string;courseId?:string;courseTitle?:string;moduleId:string;moduleTitle?:string;position?:number;total?:number;previous?:{href:string;title:string};next?:{href:string;title:string};children:ReactNode}){
 const parent=learningHref(homeHref,courseId,moduleId);
 return <div className={styles.lessonShell} data-mat-learning-level="lesson"><div className={styles.lessonNav}><Trail home={homeHref} course={courseId?{id:courseId,title:courseTitle||"Course curriculum"}:undefined} module={courseId?{id:moduleId,title:moduleTitle||"Module"}:undefined}/><Back href={parent}>{courseId?"Module lessons":"My learning"}</Back><nav className={styles.readerSteps} aria-label="Quick lesson navigation">{previous?<a className={styles.step} href={previous.href}><small>← Previous lesson</small><span>{previous.title}</span></a>:<span className={styles.stepEmpty}/>}<span className={styles.readerPosition}>{position>0&&total>0?`Lesson ${position} of ${total}`:"Lesson"}</span>{next?<a className={styles.step} href={next.href}><small>Next lesson →</small><span>{next.title}</span></a>:<a className={styles.step} href={parent}><small>End of curriculum</small><span>Return to module →</span></a>}</nav></div><div className={styles.lessonBody}>{children}</div><div className={styles.lessonNav}><Back href={parent}>{courseId?"Module lessons":"My learning"}</Back></div></div>;
}
