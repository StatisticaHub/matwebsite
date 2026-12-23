import styles from "./MatCourseLibrary.module.css";

type Lesson = { id: string; title: string; completed: boolean; href: string; number: number };
type Module = { id: string; title: string; lessons: Lesson[] };
type Course = { id: string; title: string; code: string; level: string; status: string; modules: Module[]; resumeId: string | null; href: string };
type Props = { courses: Course[]; selectedId?: string; homeHref: string; assessmentHref?: string };

const labels: Record<string,string> = {active:"In progress",assigned:"Ready to start",paused:"Paused",completed:"Completed",withdrawn:"Withdrawn"};
function stats(course: Course) {
  const lessons = course.modules.flatMap(m => m.lessons);
  const done = lessons.filter(l => l.completed).length;
  const next = lessons.find(l => l.id === course.resumeId && !l.completed) ?? lessons.find(l => !l.completed);
  return { lessons, done, total: lessons.length, percent: lessons.length ? Math.round(done / lessons.length * 100) : 0, next };
}
function Progress({done,total,percent}: {done:number;total:number;percent:number}) {
  return <div className={styles.progress}><div><span>{done} of {total} lessons complete</span><strong>{percent}%</strong></div><progress value={done} max={Math.max(1,total)} aria-label="Course progress" /></div>;
}
function StudyAction({course}: {course:Course}) {
  const s=stats(course);
  const active=course.status==="active" || course.status==="assigned";
  const target=active ? s.next ?? s.lessons[0] : s.lessons[0];
  const text=active && s.next ? (s.done || course.status==="active" ? "Continue learning" : "Start learning") : "Review lessons";
  if (!target) return <p className={styles.muted}>Lessons are being prepared.</p>;
  return <div className={styles.studyAction}><div><small>{active && s.next ? "Next unfinished lesson" : "Study material"}</small><strong>{target.title}</strong></div><a className={styles.primary} href={target.href}>{text} <span aria-hidden="true">&#8594;</span></a></div>;
}
export default function MatCourseLibrary({courses,selectedId,homeHref,assessmentHref}:Props) {
  const selected=courses.find(c=>c.id===selectedId);
  if (selected) {
    const s=stats(selected);
    return <div className={styles.library} data-mat-course-view="overview">
      <a className={styles.back} href={homeHref}>&#8592; My courses</a>
      <header className={styles.hero}><div className={styles.eyebrow}>{selected.level} course</div><h1>{selected.title}</h1><p>{selected.modules.length} modules <span aria-hidden="true">&#183;</span> {s.total} lessons</p><Progress {...s}/><StudyAction course={selected}/>{selected.id==="9496da24-3085-4e21-81d1-a56cf8b13116"&&assessmentHref&&<a className={styles.secondary} href={assessmentHref}>Formal assessments →</a>}</header>
      <div className={styles.sectionHeading}><div><h2>Your learning pathway</h2><p>Follow the modules in order, or open any lesson to revise.</p></div></div>
      <div className={styles.modules}>{selected.modules.map((m,i)=>{const done=m.lessons.filter(l=>l.completed).length;return <details className={styles.module} key={m.id} open={m.lessons.some(l=>l.id===s.next?.id) || undefined}><summary><span className={styles.moduleNumber}>{String(i+1).padStart(2,"0")}</span><span className={styles.moduleTitle}><strong>{m.title}</strong><small>{done} of {m.lessons.length} lessons complete</small></span><span className={styles.chevron} aria-hidden="true"/></summary><ol>{m.lessons.map(l=><li key={l.id}><a href={l.href}><span className={l.completed?styles.finished:styles.lessonNumber} aria-label={l.completed?"Completed":undefined}>{l.completed?"\u2713":l.number}</span><span>{l.title}</span><span className={styles.openLabel}>{l.completed?"Review":"Open"} &#8594;</span></a></li>)}</ol></details>})}</div>
    </div>;
  }
  const total=courses.reduce((sum,c)=>sum+stats(c).total,0);
  const done=courses.reduce((sum,c)=>sum+stats(c).done,0);
  return <div className={styles.library} data-mat-course-view="library">
    <header className={styles.homeHead}><div className={styles.eyebrow}>Your learning workspace</div><h1>My courses</h1><p>Pick up where you left off, follow your learning pathway, and build your understanding one lesson at a time.</p></header>
    {courses.length>0&&<div className={styles.metrics}><div><strong>{courses.length}</strong><span>Enrolled {courses.length===1?"course":"courses"}</span></div><div><strong>{done}</strong><span>Lessons completed</span></div><div><strong>{Math.max(0,total-done)}</strong><span>Lessons remaining</span></div></div>}
    <div className={styles.sectionHeading}><div><h2>Enrolled courses</h2><p>Your assigned academic learning programmes.</p></div></div>
    {!courses.length?<div className={styles.empty}><h3>No courses assigned yet</h3><p>Your academic courses will appear here when assigned by your learning team.</p></div>:<div className={styles.cards}>{courses.map(c=>{const s=stats(c);return <article key={c.id} className={styles.card}><div className={styles.cardTop}><span>{c.level} <span aria-hidden="true">&#183;</span> {c.code}</span><span className={styles.status}>{labels[c.status]??c.status}</span></div><h3>{c.title}</h3><p>{c.modules.length} modules <span aria-hidden="true">&#183;</span> {s.total} lessons</p><Progress {...s}/><StudyAction course={c}/>{c.id==="9496da24-3085-4e21-81d1-a56cf8b13116"&&assessmentHref&&<a className={styles.secondary} href={assessmentHref}>Formal assessments →</a>}<a className={styles.secondary} href={c.href}>Browse lessons <span aria-hidden="true">&#8594;</span></a></article>})}</div>}
  </div>;
}
