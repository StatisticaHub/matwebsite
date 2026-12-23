import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = path => readFileSync(new URL('../'+path,import.meta.url),'utf8');
function load(path, imports) {
  const exports={};
  const output=ts.transpileModule(read(path),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022,jsx:ts.JsxEmit.ReactJSX}}).outputText;
  runInNewContext(output,{exports,FormData,URL,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name];}});
  return exports;
}
const tutor={id:'tutor-a',status:'active',portal_enabled:true,auth_user_id:'user-a'};
const session={user:{id:'user-a',email:'tutor@example.test'},tutor};
const caseRow={id:'case-a',tutor_id:'tutor-a',student_id:'student-a',engagement_id:'course-a'};
const course={id:'course-a',tutor_id:'tutor-a',student_id:'student-a'};
function retention({auth=session,row=caseRow,engagement=course,engagementError=null}={}) {
 const writes=[],reads=[];
 const supabase={from(table){reads.push(table);return {select(){return this},eq(){return this},maybeSingle:async()=>table==='retention_cases'?{data:row,error:null}:{data:engagement,error:engagementError},update(payload){writes.push({table,payload});return this},insert(payload){writes.push({table,payload});return this},then(resolve){resolve({error:null});}}}};
 const actions=load('app/tutor/retention-actions.ts',{'next/cache':{revalidatePath(){}},'next/navigation':{redirect(){throw Error('unauthorized')}},'@/lib/tutor-auth':{getTutorSession:async()=>auth},'@/lib/supabase/admin':{createAdminClient:()=>supabase}});
 const form=new FormData();for(const [k,v] of Object.entries({caseId:'case-a',channel:'email',outcome:'contacted',studentId:'forged',engagementId:'forged'}))form.set(k,v);
 return {actions,writes,reads,form};
}
for(const action of ['reviewTutorRetentionCase','logTutorRetentionOutreach']) {
 for(const [label,config] of [['signed out',{auth:null}],['foreign stored case',{row:{...caseRow,tutor_id:'tutor-b'}}],['reassigned course',{engagement:{...course,tutor_id:'tutor-b'}}],['different student',{engagement:{...course,student_id:'student-b'}}],['missing course',{engagement:null}],['database error',{engagementError:{message:'failed'}}]]) {
  test(`${action}: ${label} cannot write`,async()=>{const r=retention(config);await assert.rejects(r.actions[action](r.form),/unauthorized|do not have access/);assert.equal(r.writes.length,0);});
 }
 test(`${action}: current owner may write`,async()=>{const r=retention();await r.actions[action](r.form);assert.equal(r.writes.length,action==='reviewTutorRetentionCase'?1:2);if(action==='logTutorRetentionOutreach'){assert.equal(r.writes[0].payload.student_id,'student-a');assert.equal(r.writes[0].payload.engagement_id,'course-a');}});
}
function authModule(path,user,row=tutor) {
 const chain={select(){return this},eq(){return this},in(){return this},maybeSingle:async()=>({data:row,error:null})};
 return load(path,{'@/lib/supabase/server':{createClient:async()=>({auth:{getUser:async()=>({data:{user},error:null})}})},'@/lib/supabase/config':{hasPublicSupabaseConfig:()=>true},'@/lib/supabase/admin':{createAdminClient:()=>({from:()=>chain})}});
}
test('admin requires trusted app metadata, not editable user metadata',async()=>{const {getAdminSession}=authModule('lib/admin-auth.ts',{id:'user-a',user_metadata:{role:'admin'},app_metadata:{role:'tutor'}});assert.equal(await getAdminSession(),null);});
test('admin with trusted admin role is accepted',async()=>{const {getAdminSession}=authModule('lib/admin-auth.ts',{id:'admin',app_metadata:{role:'admin'}});assert.equal((await getAdminSession()).user.id,'admin');});
test('pending tutor can onboard but cannot access active teaching session',async()=>{const a=authModule('lib/tutor-auth.ts',{id:'user-a'},{...tutor,status:'pending'});assert.ok(await a.getTutorAccountSession());assert.equal(await a.getTutorSession(),null);});
test('missing tutor account cannot access active teaching session',async()=>{const a=authModule('lib/tutor-auth.ts',{id:'user-a'},null);assert.equal(await a.getTutorSession(),null);});
const jsx=(type,props)=>({type,props});
function lesson(owner,assigned='tutor-a') {
 const queries=[];const row={id:'lesson-a',tutor_id:assigned,status:'planned',topic:'Lesson',tutoring_engagements:{id:'course-a',tutor_id:owner,current_focus:'PRIVATE COURSE FOCUS',students:{name:'Student'}}};
 const supabase={from(table){queries.push(table);return {select(){return this},eq(){return this},neq(){return this},in(){return this},order(){return this},limit(){return this},single:async()=>({data:row,error:null}),maybeSingle:async()=>({data:{id:'other-lesson',topic:'PRIVATE HISTORY'},error:null}),then(resolve){resolve({data:[],error:null});}}}};
 const page=load('app/tutor/(protected)/sessions/[id]/page.tsx',{'react/jsx-runtime':{jsx,jsxs:jsx,Fragment:'fragment'},'next/link':()=>null,'next/navigation':{notFound(){throw Error('not found')}},'@/lib/tutor-auth':{getTutorSession:async()=>session},'@/lib/supabase/admin':{createAdminClient:()=>supabase},'@/lib/delivery-data':{sessionStatuses:['planned'],sessionStatusLabels:{planned:'Planned'}},'@/app/tutor/actions':{updateTutorSessionRecord(){}},'@/components/TutorLessonContinuityRecord':()=>null,'@/lib/time-zone':{DEFAULT_TIME_ZONE:'Europe/London',normalizeTimeZone:()=> 'Europe/London',formatDateTimeInTimeZone:()=> 'Date'}});
 return {queries,run:()=>page.default({params:Promise.resolve({id:'lesson-a'}),searchParams:Promise.resolve({})})};
}
test('lesson-only tutor cannot load other course history or homework',async()=>{const r=lesson('tutor-b');const result=JSON.stringify(await r.run());assert.deepEqual(r.queries,['tutoring_sessions']);assert.doesNotMatch(result,/PRIVATE COURSE FOCUS|PRIVATE HISTORY|Student workspace|Student tools/);assert.match(result,/Lesson record/);});
test('current course tutor retains preparation context',async()=>{const r=lesson('tutor-a');const result=JSON.stringify(await r.run());assert.deepEqual(r.queries,['tutoring_sessions','tutoring_sessions','homework']);assert.match(result,/PRIVATE COURSE FOCUS/);assert.match(result,/PRIVATE HISTORY/);});
test('unassigned tutor cannot open a foreign lesson',async()=>{const r=lesson('tutor-b','tutor-b');await assert.rejects(r.run(),/not found/);assert.deepEqual(r.queries,['tutoring_sessions']);});
test('all exported admin action declarations invoke an admin guard at entry (source check)',()=>{
 const dir=new URL('../app/admin/',import.meta.url);let count=0;
 for(const file of readdirSync(dir).filter(f=>f.endsWith('actions.ts'))){const sf=ts.createSourceFile(file,read('app/admin/'+file),ts.ScriptTarget.Latest,true);for(const node of sf.statements){if(!ts.isFunctionDeclaration(node)||!node.modifiers?.some(m=>m.kind===ts.SyntaxKind.ExportKeyword))continue;count++;const first=node.body?.statements[0]?.getText(sf)||'';assert.match(first,/await\s+(?:adminContext|requireAdmin|getAdminSession|rejectArchivedAction|sessionChangeContext)\s*\(/,`${file}:${node.name?.text}`);}}
 assert.ok(count>=86);assert.match(read('app/admin/session-management-actions.ts'),/async function sessionChangeContext[\s\S]*?await adminContext\(\)/);
});
