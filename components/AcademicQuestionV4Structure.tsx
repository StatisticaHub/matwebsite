import AcademicMarkdown from "@/components/AcademicMarkdown";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "./AcademicQuestionV4Structure.module.css";

type Part = { id:string; part_key:string; title:string|null; prompt:string; question_type:string; academic_level:string|null; difficulty:number|null; cognitive_level:string|null; response_mode:string; marks:number|null; estimated_minutes:number|null; sort_order:number; };
type PartHint = { id:string; part_id:string; hint_text:string; hint_level:number; sort_order:number; };
type PartOption = { id:string; part_id:string; option_key:string; option_text:string; is_correct:boolean; explanation:string|null; sort_order:number; };
type SolutionStep = { id:string; question_id:string; part_id:string|null; step_key:string|null; title:string|null; body:string; marks_supported:number|null; sort_order:number; };
type RubricCriterion = { id:string; question_id:string; part_id:string|null; criterion_key:string|null; criterion_type:string; criterion:string; marks:number; required:boolean; sort_order:number; };
type Asset = { id:string; question_id:string; part_id:string|null; asset_type:string; title:string|null; body_markdown:string|null; asset_url:string|null; sort_order:number; };

function label(value:string|null|undefined) {
  if (!value) return "—";
  return value.replaceAll("_"," ").replace(/\b\w/g,(l)=>l.toUpperCase());
}

export default async function AcademicQuestionV4Structure({ questionId }:{ questionId:string }) {
  const supabase = createAdminClient();

  const [partResult, stepResult, rubricResult, assetResult] = await Promise.all([
    supabase.from("academic_question_parts")
      .select("id,part_key,title,prompt,question_type,academic_level,difficulty,cognitive_level,response_mode,marks,estimated_minutes,sort_order")
      .eq("question_id",questionId).order("sort_order"),
    supabase.from("academic_question_solution_steps")
      .select("id,question_id,part_id,step_key,title,body,marks_supported,sort_order")
      .eq("question_id",questionId).order("sort_order"),
    supabase.from("academic_question_rubric_criteria")
      .select("id,question_id,part_id,criterion_key,criterion_type,criterion,marks,required,sort_order")
      .eq("question_id",questionId).order("sort_order"),
    supabase.from("academic_question_assets")
      .select("id,question_id,part_id,asset_type,title,body_markdown,asset_url,sort_order")
      .eq("question_id",questionId).order("sort_order"),
  ]);

  for (const result of [partResult,stepResult,rubricResult,assetResult]) {
    if (result.error) throw new Error(result.error.message);
  }

  const parts=(partResult.data||[]) as Part[];
  const steps=(stepResult.data||[]) as SolutionStep[];
  const rubric=(rubricResult.data||[]) as RubricCriterion[];
  const assets=(assetResult.data||[]) as Asset[];

  if (!parts.length && !steps.length && !rubric.length && !assets.length) return null;

  const partIds=parts.map((p)=>p.id);
  let hints:PartHint[]=[];
  let options:PartOption[]=[];

  if (partIds.length) {
    const [h,o]=await Promise.all([
      supabase.from("academic_question_part_hints")
        .select("id,part_id,hint_text,hint_level,sort_order")
        .in("part_id",partIds).order("sort_order"),
      supabase.from("academic_question_part_options")
        .select("id,part_id,option_key,option_text,is_correct,explanation,sort_order")
        .in("part_id",partIds).order("sort_order"),
    ]);
    if (h.error) throw new Error(h.error.message);
    if (o.error) throw new Error(o.error.message);
    hints=(h.data||[]) as PartHint[];
    options=(o.data||[]) as PartOption[];
  }

  const totalMarks=parts.reduce((sum,p)=>sum+Number(p.marks||0),0);

  return (
    <section className={styles.shell}>
      <header className={styles.header}>
        <div>
          <span className={styles.eyebrow}>Question Bank v4</span>
          <h2>University assessment structure</h2>
          <p>Multipart question, progressive hints, worked solution steps and analytic marking rubric.</p>
        </div>
        <div className={styles.summary}>
          <strong>{parts.length}</strong><span>parts</span>
          <strong>{totalMarks}</strong><span>marks</span>
        </div>
      </header>

      {parts.map((part)=>{
        const ph=hints.filter((x)=>x.part_id===part.id);
        const po=options.filter((x)=>x.part_id===part.id);
        const ps=steps.filter((x)=>x.part_id===part.id);
        const pr=rubric.filter((x)=>x.part_id===part.id);
        const pa=assets.filter((x)=>x.part_id===part.id);

        return (
          <article className={styles.part} key={part.id}>
            <div className={styles.partHead}>
              <div className={styles.partIdentity}>
                <span className={styles.partKey}>{part.part_key}</span>
                <div>
                  <h3>{part.title||`Part ${part.part_key}`}</h3>
                  <div className={styles.meta}>
                    <span>{label(part.academic_level)}</span>
                    <span>{label(part.question_type)}</span>
                    <span>{label(part.cognitive_level)}</span>
                    {part.difficulty?<span>Difficulty {part.difficulty}/5</span>:null}
                    {part.estimated_minutes?<span>{part.estimated_minutes} min</span>:null}
                  </div>
                </div>
              </div>
              <strong className={styles.marks}>{part.marks??"—"} marks</strong>
            </div>

            <section className={styles.prompt}><AcademicMarkdown content={part.prompt} /></section>

            {pa.length?(
              <section className={styles.segment}>
                <h4>Question material</h4>
                <div className={styles.stack}>
                  {pa.map((a)=>(
                    <article className={styles.card} key={a.id}>
                      <div className={styles.segmentTitle}><strong>{a.title||label(a.asset_type)}</strong><span>{label(a.asset_type)}</span></div>
                      {a.body_markdown?<div className={styles.markdown}><AcademicMarkdown content={a.body_markdown} /></div>:null}
                      {a.asset_url?<p className={styles.assetUrl}>Stored asset: {a.asset_url}</p>:null}
                    </article>
                  ))}
                </div>
              </section>
            ):null}

            {po.length?(
              <section className={styles.segment}>
                <h4>Options</h4>
                <div className={styles.stack}>
                  {po.map((o)=>(
                    <article className={styles.option} key={o.id}>
                      <strong>{o.option_key}</strong>
                      <div>
                        <AcademicMarkdown content={o.option_text} />
                        {o.explanation?<details className={styles.details}><summary>Explanation</summary><AcademicMarkdown content={o.explanation} /></details>:null}
                      </div>
                    </article>
                  ))}
                </div>
              </section>
            ):null}

            {ph.length?(
              <section className={styles.segment}>
                <h4>Progressive hints</h4>
                <div className={styles.stack}>
                  {ph.map((h)=>(
                    <details className={styles.details} key={h.id}>
                      <summary>Hint {h.hint_level}</summary><AcademicMarkdown content={h.hint_text} />
                    </details>
                  ))}
                </div>
              </section>
            ):null}

            {ps.length?(
              <section className={styles.segment}>
                <h4>Worked solution</h4>
                <div className={styles.stack}>
                  {ps.map((s,i)=>(
                    <article className={styles.card} key={s.id}>
                      <div className={styles.segmentTitle}>
                        <strong>{s.title||`Solution step ${i+1}`}</strong>
                        {s.marks_supported!==null?<span>supports {s.marks_supported} marks</span>:null}
                      </div>
                      <div className={styles.markdown}><AcademicMarkdown content={s.body} /></div>
                    </article>
                  ))}
                </div>
              </section>
            ):null}

            {pr.length?(
              <section className={styles.segment}>
                <h4>Analytic rubric</h4>
                <div className={styles.rubric}>
                  {pr.map((r)=>(
                    <article key={r.id}>
                      <div className={styles.rubricMeta}><span>{label(r.criterion_type)}</span><strong>{r.marks} marks</strong></div>
                      <div className={styles.markdown}><AcademicMarkdown content={r.criterion} /></div>
                    </article>
                  ))}
                </div>
              </section>
            ):null}
          </article>
        );
      })}
    </section>
  );
}
