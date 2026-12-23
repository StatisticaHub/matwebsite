import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {createRequire} from 'node:module';
import {runInNewContext} from 'node:vm';
const ts=createRequire(import.meta.url)('typescript');
const read=p=>readFileSync(new URL('../'+p,import.meta.url),'utf8');
function load(path,imports={}) { const exports={}; runInNewContext(ts.transpileModule(read(path),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText,{exports,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name]}});return exports; }
const rules=load('lib/safeguarding-access.ts',{'server-only':{},'@/lib/safeguarding-readiness':load('lib/safeguarding-readiness.ts')});
const student='11111111-1111-4111-8111-111111111111',engagement='22222222-2222-4222-8222-222222222222';
function db({age='adult',error=null,foreign=false,missing=false,thrown=false,missingEngagement=false}={}) {const calls=[];return {calls,from(table){calls.push(table);return {select(){return this},eq(key,value){calls.push([key,value]);return this},async maybeSingle(){if(thrown)throw Error('database unavailable');return table==='mat_student_safeguarding'?{data:missing?null:{student_id:foreign?engagement:student,age_category:age},error}:{data:missingEngagement?null:{id:engagement,student_id:student},error:null}}}}};}
test('verified adult allowed from stored register',async()=>{const d=db();assert.equal(await rules.isVerifiedAdult(d,student),true);assert.deepEqual(d.calls,['mat_student_safeguarding',['student_id',student]]);});
for(const [label,opts] of [['unknown',{age:'unknown'}],['under 18',{age:'under_18'}],['missing row',{missing:true}],['different student',{foreign:true}],['query error',{error:{message:'failed'}}],['exception',{thrown:true}]])test(label+' fails closed',async()=>{assert.equal(await rules.isVerifiedAdult(db(opts),student),false);await assert.rejects(rules.requireVerifiedAdult(db(opts),student),/Safeguarding review required/);});
test('invalid ID rejected without query',async()=>{const d=db();assert.equal(await rules.isVerifiedAdult(d,'bad'),false);assert.equal(d.calls.length,0);});
test('engagement ownership derived from stored relationship',async()=>{const d=db();await rules.requireAdultEngagement(d,engagement);assert.deepEqual(d.calls,['tutoring_engagements',['id',engagement],'mat_student_safeguarding',['student_id',student]]);});
test('missing engagement denied',async()=>assert.rejects(rules.requireAdultEngagement(db({missingEngagement:true}),engagement),/verify the tutoring engagement/));
test('under-18 engagement denied',async()=>assert.rejects(rules.requireAdultEngagement(db({age:'under_18'}),engagement),/Safeguarding review required/));
function action(file,name){const s=read(file);const begin=s.indexOf('export async function '+name+'(');assert.ok(begin>=0,name);const end=s.indexOf('\nexport async function ',begin+1);return s.slice(begin,end<0?undefined:end);}
for(const [file,name,guard,mutation] of [
 ['app/admin/session-management-actions.ts','createTutoringSessionFromAdmin','requireVerifiedAdult(supabase, engagement.student_id)','await createZoomMeeting('],
 ['app/admin/session-management-actions.ts','updateTutoringSession','requireVerifiedAdult(supabase, relation.student_id)','await updateZoomMeeting('],
 ['app/admin/session-management-actions.ts','attachZoomMeetingToSession','requireVerifiedAdult(supabase, relation.student_id)','await createZoomMeeting('],
 ['app/admin/session-management-actions.ts','acceptSessionRescheduleRequest','requireVerifiedAdult(context.supabase, context.studentId)','await updateZoomMeeting('],
 ['app/admin/delivery-actions.ts','addTutoringSession','requireAdultEngagement(supabase, engagementId)','.insert({'],
 ['app/admin/delivery-actions.ts','updateTutoringSessionStatus','requireAdultEngagement(supabase, currentFinance.engagement_id)','.update(update)'],
 ['app/admin/delivery-actions.ts','updateEngagement','requireAdultEngagement(supabase, engagementId)','.update({'],
 ['app/admin/delivery-actions.ts','addCourseToExistingStudent','requireVerifiedAdult(supabase, student.id)','.insert({'],
 ['app/tutor/actions.ts','scheduleTutorSessionFromPortal','requireVerifiedAdult(supabase, engagement.student_id)','await createZoomMeeting('],
 ['app/tutor/actions.ts','updateTutorSessionRecord','requireVerifiedAdult(supabase, engagement?.student_id)','.update({'],
 ['app/tutor/week-actions.ts','createTutorSessionInWeek','requireVerifiedAdult(supabase, engagement.student_id)','.insert({'],
 ['app/tutor/week-actions.ts','createTutorSessionInWeekManaged','requireVerifiedAdult(supabase, engagement.student_id)','.insert({'],
])test(name+' age guard precedes mutation (source check)',()=>{const s=action(file,name);assert.ok(s.includes(guard),guard);assert.ok(s.includes(mutation),mutation);assert.ok(s.indexOf(guard)<s.indexOf(mutation));});
test('tutor reschedule age guard follows cancellation path',()=>{const s=action('app/tutor/actions.ts','respondTutorSessionChangeRequest');assert.ok(s.indexOf('responseKind ===\n      "cancel"')<s.indexOf('requireVerifiedAdult(supabase, relation?.student_id)'));assert.ok(s.indexOf('requireVerifiedAdult(supabase, relation?.student_id)')<s.indexOf('await updateZoomMeeting('));});
for(const [file,name] of [['app/admin/delivery-actions.ts','createStudentEngagement'],['app/admin/delivery-actions.ts','convertLeadToStudent'],['app/admin/session-management-actions.ts','convertBookedTrialToStudent']])test(name+' creates unassigned engagement (source check)',()=>{assert.match(action(file,name),/tutor_id: null,/);});
test('lead assignment and trial require explicit adult attestation',()=>{assert.match(action('app/admin/actions.ts','updateLeadAssignment'),/tutorId && formData.get\("adultAgeVerified"\) !== "on"/);assert.match(action('app/admin/follow-up-actions.ts','scheduleLeadTrial'),/formData.get\("adultAgeVerified"\) !== "on"/);});
test('tutor cannot create scheduled trial via outcome edit',()=>assert.match(action('app/tutor/actions.ts','updateTutorTrialRecord'),/status === "scheduled" && lead.trial_status !== "scheduled"/));
test('automatic recording disabled and forged legacy option rejected',()=>{assert.match(read('lib/zoom.ts'),/auto_recording:\s*"none"/);assert.match(action('app/admin/session-management-actions.ts','createTutoringSessionFromAdmin'),/if \(shouldRecordZoom\) throw/);});
test('new webhook recordings hidden, duplicate rows not overwritten',()=>{const s=read('app/api/zoom/webhook/route.ts');assert.match(s,/student_visible: false,\s*tutor_visible: false,/);assert.match(s,/ignoreDuplicates:\s*true/);});
