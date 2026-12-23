"use server";
import {redirect} from "next/navigation";
import {getPapers,getQuestions,getAttempts,studentAccess,uuid} from "@/lib/mat-inference-assessments";
import {createAdminClient} from "@/lib/supabase/admin";
import {getAdminSession} from "@/lib/admin-auth";
export async function saveInferenceAttempt(token:string,paperId:string,form:FormData){
 const access=await studentAccess(token);if(!access||!uuid(paperId))throw Error("Assessment access denied");
 const {db,enrollment}=access;const base=`/portal/${encodeURIComponent(token)}/inference-assessments?paper=${encodeURIComponent(paperId)}`;
 const intent=form.get("intent");if(intent!=="draft"&&intent!=="submit")throw Error("Invalid action");
 const paper=(await getPapers()).find(p=>p.id===paperId);if(!paper)throw Error("Assessment unavailable");
 const old=(await getAttempts(db,enrollment.id)).find(a=>a.assessment_id===paperId);
 if(old&&old.status!=="draft")redirect(base);
 const questions=old?.paper_snapshot.questions??await getQuestions(paper);const answers:Record<string,string>={};
 for(const q of questions){const value=form.get(`answer-${q.id}`);if(typeof value!=="string"||value.length>24000)throw Error("Invalid or oversized answer");answers[q.id]=value.trim();}
 if(JSON.stringify(answers).length>180000)throw Error("Assessment response is too large");
 const incomplete=intent==="submit"&&(questions.some(q=>q.required&&!answers[q.id])||!Object.values(answers).some(Boolean));
 const submit=intent==="submit"&&!incomplete;
 const total=questions.reduce((n,q)=>n+q.marks,0);if(!Number.isFinite(total)||total<=0)throw Error("Invalid marks");
 if(!old&&paper.marks!=null&&total!==Number(paper.marks))throw Error("Paper marks need academic reconciliation before attempts can be saved");
 const timestamp=new Date().toISOString();const values={answers,status:submit?"submitted":"draft",updated_at:timestamp,submitted_at:submit?timestamp:null};
 // Optimistic revision check: a second browser tab cannot overwrite a newer draft or a submitted paper.
 const result=old?await db.from("mat_inference_assessment_attempts").update(values).eq("id",old.id).eq("enrollment_id",enrollment.id).eq("status","draft").eq("updated_at",old.updated_at).eq("updated_at",String(form.get("revision")??"")).select("id"):await db.from("mat_inference_assessment_attempts").insert({...values,enrollment_id:enrollment.id,assessment_id:paper.id,paper_snapshot:{title:paper.title,questions},total_marks:total}).select("id");
 if(result.error||result.data?.length!==1)throw Error("Not saved: a concurrent change or database error occurred. Reload and check your submission.");
 redirect(base+"&notice="+(incomplete?"required":submit?"submitted":"saved"));
}
export async function reviewInferenceAttempt(id:string,form:FormData){
 const session=await getAdminSession();if(!session||!uuid(id))throw Error("Reviewer access denied");
 const db=createAdminClient();const {data:row,error}=await db.from("mat_inference_assessment_attempts").select("id,status,total_marks").eq("id",id).maybeSingle();if(error||!row||row.status!=="submitted")throw Error("Submission not available for review");
 const raw=String(form.get("marks")??"").trim();const marks=Number(raw);const feedback=String(form.get("feedback")??"").trim();if(!raw||!Number.isFinite(marks)||marks<0||marks>Number(row.total_marks)||!feedback||feedback.length>24000)throw Error("Enter valid marks and constructive feedback");
 const now=new Date().toISOString();const saved=await db.from("mat_inference_assessment_attempts").update({status:"reviewed",awarded_marks:marks,feedback,reviewed_at:now,reviewed_by_user_id:session.user.id,updated_at:now}).eq("id",id).eq("status","submitted").select("id");if(saved.error||saved.data?.length!==1)throw Error("Review was not saved");redirect("/admin/inference-assessment-review");
}
