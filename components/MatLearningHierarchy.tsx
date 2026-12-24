import type { ReactNode } from "react";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "./MatLearningHierarchy.module.css";

type Lesson = { id: string; title: string; number: number; completed: boolean; href: string };
type Module = { id: string; title: string; code: string; lessons: Lesson[] };
type Course = { id: string; title: string; code: string; level: string; status: string; modules: Module[] };
type Props = { courses: Course[]; selectedId?: string; selectedModuleId?: string; homeHref: string; assessmentHref?: string };
const labels: Record<string,string> = { assigned:"Ready to start", active:"In progress", paused:"Paused", completed:"Completed" };
const INFERENCE_ID="9496da24-3085-4e21-81d1-a56cf8b13116";
export function learningHref(home:string,course?:string,module?:string){
 return home+(course?`&academicCourse=${encodeURIComponent(course)}`:"")+(course&&module?`&academicModule=${encodeURIComponent(module)}`:"");
}
function counts(lessons:Lesson[]){return {total:lessons.length,done:lessons.filter(l=>l.completed).length};}
function Progress({done,total}:{done:number;total:number}){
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
    <header className={styles.hero}><span className={styles.kicker}>{selected.code} · {module.code}</span><h1>{module.title}</h1>{info?.description&&<p>{info.description}</p>}{info?.learning_purpose&&<p><strong>Learning purpose:</strong> {info.learning_purpose}</p>}{info?.prerequisites_note&&<p><strong>Preparation:</strong> {info.prerequisites_note}</p>}<Progress {...stats}/></header>
    {detail.unavailable&&<p className={styles.note}>Some course details are temporarily unavailable. Your assigned lessons are listed below.</p>}
    <h2 className={styles.heading}>Lessons</h2>{module.lessons.length?<ol className={styles.rows}>{module.lessons.map(l=><li key={l.id}><a href={l.href} className={styles.row}><span className={styles.number}>{String(l.number).padStart(2,"0")}</span><span className={styles.rowText}><strong>{l.title}</strong><small>{l.completed?"Completed":"Not completed"}</small></span><span className={styles.action}>{l.completed?"Review":"Open lesson"} →</span></a></li>)}</ol>:<p className={styles.note}>No lessons are available in this module yet.</p>}
   </div>;
  }
  const stats=counts(selected.modules.flatMap(m=>m.lessons));
  return <div className={styles.root} data-mat-learning-level="course"><Trail home={homeHref}/><Back href={homeHref}>My learning</Back>
   <header className={styles.hero}><span className={styles.kicker}>{selected.code} · {selected.level}</span><h1>{selected.title}</h1>{detail.course?.description&&<p>{detail.course.description}</p>}<p className={styles.note}>{selected.modules.length} modules · {stats.total} lessons · {labels[selected.status]??selected.status}</p><Progress {...stats}/>{selected.id===INFERENCE_ID&&assessmentHref&&<a className={styles.secondary} href={assessmentHref}>Formal assessments →</a>}</header>
   {selectedModuleId&&!module&&<p className={styles.note}>That module is not available in this course. Choose a module below.</p>}
   {detail.unavailable&&<p className={styles.note}>Some additional course details are temporarily unavailable.</p>}
   {(detail.course?.prerequisites_note||detail.course?.audience_note||detail.outcomes.length>0)&&<section className={styles.details}><h2>About this course</h2>{detail.course?.audience_note&&<p>{detail.course.audience_note}</p>}{detail.course?.prerequisites_note&&<p><strong>Prerequisites:</strong> {detail.course.prerequisites_note}</p>}{detail.outcomes.length>0&&<details><summary>Learning outcomes ({detail.outcomes.length})</summary><ul>{detail.outcomes.map((o,i)=><li key={i}>{o.outcome}</li>)}</ul></details>}</section>}
   <h2 className={styles.heading}>Course curriculum</h2><p className={styles.note}>Select a module to view its lessons.</p>
   {selected.modules.length?<ol className={styles.rows}>{selected.modules.map((m,i)=>{const s=counts(m.lessons);const info=detail.modules.find(row=>row.id===m.id);return <li key={m.id}><a className={styles.row} href={learningHref(homeHref,selected.id,m.id)}><span className={styles.number}>{String(i+1).padStart(2,"0")}</span><span className={styles.rowText}><strong>{m.title}</strong>{info?.description&&<small>{info.description}</small>}<small>{s.done}/{s.total} lessons complete</small></span><span className={styles.action}>Open module →</span></a></li>;})}</ol>:<p className={styles.note}>Modules are being prepared.</p>}
  </div>;
 }
 return <div className={styles.root} data-mat-learning-level="library"><header className={styles.hero}><span className={styles.kicker}>Your learning workspace</span><h1>My learning</h1><p>Choose an assigned course to explore its curriculum, modules and lessons.</p><p className={styles.note}>{courses.length} assigned {courses.length===1?"course":"courses"}</p></header>{(selectedId||selectedModuleId)&&<p className={styles.note}>The requested course is not available in your learning workspace.</p>}
  {courses.length?<div className={styles.cards}>{courses.map(c=>{const s=counts(c.modules.flatMap(m=>m.lessons));return <a key={c.id} className={styles.courseCard} href={learningHref(homeHref,c.id)}><span className={styles.kicker}>{c.code} · {c.level}</span><h2>{c.title}</h2><span className={styles.note}>{labels[c.status]??c.status} · {c.modules.length} modules · {s.total} lessons</span><Progress {...s}/><span className={styles.action}>View curriculum →</span></a>;})}</div>:<p className={styles.note}>No courses assigned yet. Your academic learning programmes will appear here when assigned.</p>}
 </div>;
}
export function MatLearningLesson({homeHref,courseId,courseTitle,moduleId,moduleTitle,children}:{homeHref:string;courseId?:string;courseTitle?:string;moduleId:string;moduleTitle?:string;children:ReactNode}){
 const parent=learningHref(homeHref,courseId,moduleId);
 return <div className={styles.lessonShell} data-mat-learning-level="lesson"><div className={styles.lessonNav}><Trail home={homeHref} course={courseId?{id:courseId,title:courseTitle||"Course curriculum"}:undefined} module={courseId?{id:moduleId,title:moduleTitle||"Module"}:undefined}/><Back href={parent}>{courseId?"Module lessons":"My learning"}</Back></div><div className={styles.lessonBody}>{children}</div><div className={styles.lessonNav}><Back href={parent}>{courseId?"Module lessons":"My learning"}</Back></div></div>;
}
