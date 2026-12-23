import {createAdminClient} from "@/lib/supabase/admin";
import {resolvePortalLink} from "@/lib/student-portal";
export const COURSE_ID="9496da24-3085-4e21-81d1-a56cf8b13116";
const READY=["approved","published"];
export type Paper={id:string;title:string;description:string|null;marks:number|null;estimated_minutes:number|null;assessment_type:string;lifecycle_status:string};
export type Question={id:string;title:string;prompt:string;marks:number;required:boolean;section:string|null;options:string[];parts:{title:string|null;prompt:string;marks:number|null;options:string[]}[]};
export type Attempt={id:string;assessment_id:string;status:string;answers:Record<string,string>;paper_snapshot:{title:string;questions:Question[]};total_marks:number;awarded_marks:number|null;feedback:string|null;updated_at:string;submitted_at:string|null};
const FIELDS="id,assessment_id,status,answers,paper_snapshot,total_marks,awarded_marks,feedback,updated_at,submitted_at";
export const uuid=(s:string)=>/^[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}$/i.test(s);
export async function studentAccess(token:string){
 const link=await resolvePortalLink(token); if(!link)return null;
 const db=createAdminClient();
 const {data:learner,error:le}=await db.from("learner_profiles").select("id").eq("student_id",link.student_id).maybeSingle();if(le||!learner)return null;
 const {data:course,error:ce}=await db.from("academic_courses").select("id,lifecycle_status").eq("id",COURSE_ID).eq("lifecycle_status","published").maybeSingle();if(ce||!course)return null;
 const {data:enrollment,error:ee}=await db.from("learner_course_enrollments").select("id,status").eq("learner_id",learner.id).eq("course_id",COURSE_ID).in("status",["assigned","active","completed"]).maybeSingle();
 return ee||!enrollment?null:{db,enrollment};
}
export async function getPapers(preview=false):Promise<Paper[]>{
 const db=createAdminClient();let q=db.from("academic_course_assessments").select("id,title,description,marks,estimated_minutes,assessment_type,lifecycle_status").eq("course_id",COURSE_ID);if(!preview)q=q.in("lifecycle_status",READY);
 const {data,error}=await q.order("sort_order");if(error)throw Error("Unable to load assessment list");return (data??[]) as Paper[];
}
export async function getQuestions(paper:Paper,preview=false):Promise<Question[]>{
 const db=createAdminClient();
 const {data:links,error}=await db.from("academic_course_assessment_questions").select("id,question_id,required,marks_override,section_label").eq("assessment_id",paper.id).order("sort_order");if(error||!links?.length)throw Error("No assessment questions available");
 const ids=links.map(x=>x.question_id);
 let query=db.from("academic_questions").select("id,title,prompt,marks,lifecycle_status").in("id",ids);if(!preview)query=query.in("lifecycle_status",READY);
 const [questions,options,parts]=await Promise.all([query,db.from("academic_question_options").select("question_id,option_key,option_text").in("question_id",ids).order("sort_order"),db.from("academic_question_parts").select("id,question_id,title,prompt,marks").in("question_id",ids).order("sort_order")]);
 if(questions.error||options.error||parts.error)throw Error("Unable to load complete assessment paper");
 const partIds=(parts.data??[]).map(x=>x.id);const partOptions=partIds.length?await db.from("academic_question_part_options").select("part_id,option_key,option_text").in("part_id",partIds).order("sort_order"):{data:[],error:null};if(partOptions.error)throw Error("Unable to load part options");
 return links.map(link=>{const q=questions.data?.find(x=>x.id===link.question_id);if(!q)throw Error("An assessment question is missing or unapproved");const marks=Number(link.marks_override??q.marks);if(!Number.isFinite(marks)||marks<=0)throw Error("Invalid question marks");return {id:link.id,title:q.title,prompt:q.prompt,marks,required:link.required,section:link.section_label,options:(options.data??[]).filter(o=>o.question_id===q.id).map(o=>`${o.option_key}. ${o.option_text}`),parts:(parts.data??[]).filter(p=>p.question_id===q.id).map(p=>({title:p.title,prompt:p.prompt,marks:p.marks,options:(partOptions.data??[]).filter(o=>o.part_id===p.id).map(o=>`${o.option_key}. ${o.option_text}`)}))};});
}
export async function getAttempts(db:ReturnType<typeof createAdminClient>,enrollmentId:string):Promise<Attempt[]>{const {data,error}=await db.from("mat_inference_assessment_attempts").select(FIELDS).eq("enrollment_id",enrollmentId);if(error)throw Error("Assessment storage is not ready. Ask MAT to install the assessment migration.");return (data??[]) as Attempt[];}
