import type {ReactNode} from "react";
import AcademicMarkdown from "@/components/AcademicMarkdown";
import MatInferenceStudy,{MatInferenceFrame,type StudyPart,type PracticeItem} from "./MatInferenceStudy";
import MatInferenceLab from "./MatInferenceLab";
import type {LabMode} from "@/lib/mat-inference-labs";
import data from "@/lib/mat-inference-study-data.json";
import depthData from "@/lib/mat-inference-depth.json";
import MatInferenceConceptMap from "./MatInferenceConceptMap";
const extraModes:Partial<Record<number,LabMode>>={2:"dependence",9:"weighted",17:"endpoint-rate",26:"student-t",34:"paired",43:"delta-second",48:"two-risk"};
type Depth={title:string;proof:string;limitation:string;worked:{question:string;solution:string};challenge:{question:string;hint:string;solution:string};experiment:string;diagram:string[]};
const depthByNumber=depthData as Record<string,Depth>;
export const INFERENCE_COURSE_ID="9496da24-3085-4e21-81d1-a56cf8b13116";
type Practice={question:string;hint:string;solution:string};
export type InferenceLesson={number:number;title:string;module:string;minutes:number;prerequisites:string;goals:string[];principle:string;formula:string;example:string;practice:Practice;check:string;choices:string[];correct:number;feedback:string;lab:LabMode;packs:{title:string;items:Practice[]}[];code:{title:string;code:string;task:string}|null};
const lessons:Record<string,InferenceLesson>=data as unknown as Record<string,InferenceLesson>;
export const inferenceLesson=(id:string):InferenceLesson|undefined=>Object.prototype.hasOwnProperty.call(lessons,id)?lessons[id]:undefined;
export function inferenceIndex(){return Object.entries(lessons).map(([id,row])=>({id,title:row.title,number:row.number,module:row.module})).sort((a,b)=>a.number-b.number);}
const md=(content:string)=><AcademicMarkdown content={content}/>;
function item(p:Practice):PracticeItem{return {question:md(p.question),hint:md(p.hint),solution:md(p.solution)};}
export default function MatInferenceReader({lessonId,sections,courseTitle,moduleTitle,position,total,done,completed,curriculum,homeHref,footer,assessmentHref,preview=false}:{lessonId:string;sections:{id:string;title:string|null;body:string|null;section_type?:string|null}[];courseTitle:string;moduleTitle?:string|null;position:number;total:number;done:number;completed:boolean;curriculum:ReactNode;homeHref:string;footer:ReactNode;assessmentHref?:string;preview?:boolean}){
 const l=inferenceLesson(lessonId); if(!l)throw Error("Unrecognised inference lesson identity.");
 const deep=depthByNumber[String(l.number)];if(!deep)throw Error("Missing lesson depth metadata");
 const extra=extraModes[l.number];
 const parts:StudyPart[]=sections.map(s=>({id:s.id,title:s.title||"Study material",kind:s.section_type||"theory",body:s.body?md(s.body):null}));
 const code=l.code?md(`**${l.code.title}**\n\nRun in base R on your own computer. No server execution is required.\n\n\`\`\`r\n${l.code.code}\n\`\`\`\n\n**Investigation.** ${l.code.task}`):null;
 return <MatInferenceFrame curriculum={<>{curriculum}{assessmentHref&&<a href={assessmentHref}>Formal assessments →</a>}</>} homeHref={homeHref} courseTitle={courseTitle} moduleTitle={moduleTitle||l.module} title={l.title} position={position} total={total} done={done} completed={completed} preview={preview}>
 <MatInferenceStudy key={lessonId} title={l.title} number={l.number} minutes={l.minutes} prerequisites={l.prerequisites} goals={l.goals} principle={<>{md(l.formula)}{md(l.principle)}</>} example={md(l.example)} practice={item(l.practice)} check={l.check} choices={l.choices} correct={l.correct} feedback={l.feedback} packs={l.packs.map(p=>({title:p.title,items:p.items.map(item)}))} code={code} deepDive={<>{md(deep.proof)}<div style={{marginTop:16,borderLeft:"3px solid #b68143",background:"#fff7e8",padding:"12px 16px",borderRadius:6}}><strong>Check the assumptions / failure case</strong>{md(deep.limitation)}</div></>} deepTitle={deep.title} workedExtension={<>{md(deep.worked.question)}<h4>Worked solution</h4>{md(deep.worked.solution)}</>} challenge={item(deep.challenge)} visual={<><MatInferenceConceptMap title={deep.title} labels={deep.diagram}/><MatInferenceLab key={lessonId} mode={l.lab}/><div style={{padding:"14px 16px",background:"#f0f6f0",borderRadius:8,margin:"12px 0 22px"}}><strong>Investigate</strong><p>{deep.experiment}</p></div>{extra&&<details style={{padding:"16px 0"}}><summary style={{fontWeight:650,cursor:"pointer"}}>Further interactive investigation</summary><MatInferenceLab key={`${lessonId}-advanced`} mode={extra}/></details>}</>} parts={parts} footer={<>{footer}{assessmentHref&&<p style={{marginTop:20}}><a href={assessmentHref}>Open formal assessments →</a></p>}</>}/>
 </MatInferenceFrame>;
}
