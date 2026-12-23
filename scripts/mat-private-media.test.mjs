import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const req=createRequire(import.meta.url), ts=req('typescript');
function load(path,imports={}) {
 const exports={};const output=ts.transpileModule(readFileSync(new URL('../'+path,import.meta.url),'utf8'),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText;
 runInNewContext(output,{exports,URL,require(name){if(name==='node:crypto')return req(name);assert.ok(Object.hasOwn(imports,name),name);return imports[name];}});return exports;
}
const media=load('lib/learning-materials.ts'), zoom=load('lib/private-recording-url.ts');
const release=load('lib/recording-release.ts');
const safeguarding=load('lib/safeguarding-access.ts',{'server-only':{},'@/lib/safeguarding-readiness':load('lib/safeguarding-readiness.ts')});
const student='aaabbbbb-cccc-4ddd-8eee-ffffffffffff', course='aaabbbbb-cccc-4ddd-8eee-fffffffffff1', id='aaabbbbb-cccc-4ddd-8eee-fffffffffff2';
const path=media.materialStoragePath({studentId:student,engagementId:course,role:'student',filename:'Notes.pdf'});
const record={student_id:student,engagement_id:course,uploaded_by_role:'student',storage_bucket:'learning-materials',storage_path:path,status:'active',material_type:'file',visible_to_student:true,visible_to_tutor:true,original_filename:'Notes.pdf'};
for(const url of ['https://zoom.us/rec/play/example','https://us02web.zoom.us/rec/play/example','https://zoom.com/rec/play/example'])test('valid Zoom host: '+url,()=>assert.ok(zoom.safeZoomRecordingUrl(url)));
for(const url of ['http://zoom.us/rec/play/example','https://zoom.us.example.com/rec/play/example','https://notzoom.us/rec/play/example','https://zoom.us@evil.example/rec/play/example','https://user:pass@zoom.us/rec/play/example','https://zoom.us:8443/rec/play/example','javascript:alert(1)','not a URL'])test('reject invalid recording URL: '+url,()=>assert.equal(zoom.safeZoomRecordingUrl(url),null));
test('generated material path passes',()=>assert.ok(media.validMaterialDownload(record)));
for(const [name,change] of [['foreign bucket',{storage_bucket:'tutor-application-documents'}],['foreign student',{student_id:id}],['foreign course',{engagement_id:id}],['foreign uploader role',{uploaded_by_role:'tutor'}],['nested path',{storage_path:student+'/'+course+'/student/../'+id+'-Notes.pdf'}],['non-generated object name',{storage_path:student+'/'+course+'/student/Notes.pdf'}]])test('reject '+name,()=>assert.equal(media.validMaterialDownload({...record,...change}),false));
const good={size:100,mimetype:'application/pdf'};
test('storage metadata verified',()=>assert.equal(media.verifiedLearningFile({metadata:good,filename:'Notes.pdf',declaredSize:100}).sizeBytes,100));
for(const [label,metadata,declaredSize] of [['missing',null,100],['wrong size',good,101],['oversize',{size:media.LEARNING_MATERIAL_MAX_BYTES+1,mimetype:'application/pdf'},media.LEARNING_MATERIAL_MAX_BYTES+1],['unsupported MIME',{size:100,mimetype:'text/html'},100],['empty',{size:0,mimetype:'application/pdf'},0],['fractional size',{size:1.5,mimetype:'application/pdf'},1.5]])test('reject '+label+' metadata',()=>assert.equal(media.verifiedLearningFile({metadata,filename:'Notes.pdf',declaredSize}),null));
const NextResponse={json:(body,options)=>({body,...options}),redirect:(url,status)=>({url:String(url),status:typeof status==='number'?status:status.status,headers:new Headers()})};
function download(role,change={},auth=true,owns=true){
 const signs=[];const data={...record,...change};
 const supabase={from(table){return {select(){return this},eq(){return this},maybeSingle:async()=>({data:table==='learning_materials'?data:owns?{id:course}:null,error:null})}},storage:{from(bucket){return {createSignedUrl:async(object,seconds,opts)=>{signs.push({bucket,object,seconds,opts});return {data:{signedUrl:'https://storage.example/signed'},error:null}}}}}};
 const route=load(role==='student'?'app/api/portal/[token]/materials/[id]/route.ts':'app/api/tutor/materials/[id]/route.ts',{'next/server':{NextResponse},'@/lib/student-portal':{resolvePortalLink:async()=>auth?{student_id:student}:null},'@/lib/tutor-auth':{getTutorSession:async()=>auth?{tutor:{id}}:null},'@/lib/supabase/admin':{createAdminClient:()=>supabase},'@/lib/learning-materials':media});
 return {signs,run:()=>route.GET(new Request('https://example.test'),{params:Promise.resolve({id,token:'test'})})};
}
for(const role of ['student','tutor']){
 test(role+' authorized download signs only valid object for 120 seconds',async()=>{const r=download(role);assert.equal((await r.run()).status,302);assert.equal(r.signs.length,1);assert.equal(r.signs[0].seconds,120);});
 test(role+' invalid bucket never signed',async()=>{const r=download(role,{storage_bucket:'foreign'});assert.equal((await r.run()).status,404);assert.equal(r.signs.length,0);});
 test(role+' signed-out download never signed',async()=>{const r=download(role,{},false);assert.ok([401,404].includes((await r.run()).status));assert.equal(r.signs.length,0);});
 test(role+' hidden file never signed',async()=>{const r=download(role,{['visible_to_'+role]:false});assert.equal((await r.run()).status,404);assert.equal(r.signs.length,0);});
}
test('tutor cannot sign foreign engagement file',async()=>{const r=download('tutor',{},true,false);assert.equal((await r.run()).status,404);assert.equal(r.signs.length,0);});
function recordingRoute(role,{url='https://us02web.zoom.us/rec/play/example',auth=true,owns=true,visible=true,age='adult',ageError=false,approved=true,wrongRecipient=false,wrongTutor=false}={}){
 const rec={id,session_id:id,file_type:'MP4',play_url:url,download_url:null,play_passcode:'sample-passcode',status:'completed',student_visible:visible,tutor_visible:visible,release_student_id:approved?(wrongRecipient?id:student):null,release_tutor_id:approved?(wrongRecipient?student:id):null,release_reviewed_by:approved?id:null,release_reviewed_at:approved?'2020-01-01T00:00:00Z':null};
 const rows={session_recordings:visible?rec:null,tutoring_sessions:{id,engagement_id:course,tutor_id:owns&&!wrongTutor?id:'other',tutoring_engagements:{tutor_id:owns?id:'other',student_id:student}},tutoring_engagements:owns?{id:course}:null,mat_student_safeguarding:age===null?null:{student_id:student,age_category:age}};
 const db={from(table){return {select(){return this},eq(){return this},maybeSingle:async()=>({data:rows[table],error:table==='mat_student_safeguarding'&&ageError?{message:'unavailable'}:null})}}};
 const route=load(role==='student'?'app/api/portal/[token]/recordings/[recordingId]/route.ts':'app/api/tutor/recordings/[recordingId]/route.ts',{'next/server':{NextResponse},'@/lib/student-portal-auth':{getAuthenticatedPortalStudent:async()=>auth?{student:{id:student}}:null},'@/lib/tutor-auth':{getTutorSession:async()=>auth?{tutor:{id}}:null},'@/lib/supabase/admin':{createAdminClient:()=>db},'@/lib/learning-materials':media,'@/lib/private-recording-url':zoom,'@/lib/safeguarding-access':safeguarding,'@/lib/recording-release':release});
 return route.GET(new Request('https://example.test'),{params:Promise.resolve({recordingId:id,token:'test'})});
}
for(const role of ['student','tutor']){
 test(role+' own recording redirects to Zoom',async()=>{const r=await recordingRoute(role);assert.equal(r.status,302);assert.equal(new URL(r.url).searchParams.get('pwd'),'sample-passcode');});
 for(const [label,opts,status] of [['untrusted host',{url:'https://untrusted.example/recording'},404],['foreign lesson',{owns:false},404],['hidden recording',{visible:false},404],['signed out',{auth:false},401]])test(role+' '+label+' denied',async()=>{const r=await recordingRoute(role,opts);assert.equal(r.status,status);assert.equal(r.url,undefined);});
}

for(const role of ['student','tutor']){
 for(const [label,opts] of [['unknown age',{age:'unknown'}],['missing age',{age:null}],['under 18',{age:'under_18'}],['register error',{ageError:true}]]) test(role+' recording denied for '+label,async()=>{const r=await recordingRoute(role,opts);assert.equal(r.status,404);assert.equal(r.url,undefined);});
}

for(const role of ['student','tutor']){
 for(const [label,opts] of [['no approval',{approved:false}],['foreign approval',{wrongRecipient:true}]]) test(role+' recording denied for '+label,async()=>{const r=await recordingRoute(role,opts);assert.equal(r.status,404);assert.equal(r.url,undefined);});
}
test('course tutor cannot access recording of another actual tutor',async()=>{assert.equal((await recordingRoute('tutor',{wrongTutor:true})).status,404);});
