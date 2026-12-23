import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = path => readFileSync(new URL('../'+path,import.meta.url),'utf8');
function load(path,imports={}) {
  const exports={};
  runInNewContext(ts.transpileModule(read(path),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText,{exports,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name]}});
  return exports;
}
const rules=load('lib/safeguarding-readiness.ts');
function form(fields={}){const f=new FormData();for(const [k,v] of Object.entries(fields))f.set(k,v);return f;}
const guardian={ageCategory:'under_18',guardianName:'Test Guardian',guardianEmail:'GUARDIAN@example.test',guardianVerified:'on',agreementDocumented:'on'};
const checkedTutor={identityChecked:'on',referencesChecked:'on',suitabilityChecked:'on',trainingChecked:'on',agreementDocumented:'on',checksDocumented:'on',reviewDue:'2027-12-31'};
test('unknown remains unknown; no guardian data retained',()=>{const v=rules.studentReadiness(form({...guardian,ageCategory:'unknown'}));assert.equal(v.age_category,'unknown');assert.equal(v.guardian_email,null);assert.equal(v.guardian_verified,false);});
test('adult clears guardian and recording fields',()=>{const v=rules.studentReadiness(form({...guardian,ageCategory:'adult',recordingPermissionDocumented:'on'}));assert.equal(v.guardian_name,null);assert.equal(v.agreement_documented,false);assert.equal(v.recording_permission_documented,false);});
test('under-18 can be recorded as pending without guardian data',()=>{const v=rules.studentReadiness(form({ageCategory:'under_18'}));assert.equal(v.guardian_verified,false);assert.equal(v.recording_permission_documented,false);});
test('invalid age category rejected',()=>assert.throws(()=>rules.studentReadiness(form({ageCategory:'auto'})),/age category/));
test('guardian verification needs contact details',()=>assert.throws(()=>rules.studentReadiness(form({...guardian,guardianEmail:''})),/name and email/));
test('malformed guardian email rejected',()=>assert.throws(()=>rules.studentReadiness(form({...guardian,guardianEmail:'bad'})),/email/));
test('guardian agreement cannot precede verification',()=>assert.throws(()=>rules.studentReadiness(form({...guardian,guardianVerified:''})),/Verify/));
test('recording permission cannot precede agreement',()=>assert.throws(()=>rules.studentReadiness(form({...guardian,agreementDocumented:'',recordingPermissionDocumented:'on'})),/agreement/));
test('completed guardian checks save normalized email, recording off by default',()=>{const v=rules.studentReadiness(form(guardian));assert.equal(v.guardian_email,'guardian@example.test');assert.equal(v.agreement_documented,true);assert.equal(v.recording_permission_documented,false);});
test('tutor default remains unreviewed',()=>assert.equal(rules.tutorReadiness(form()).checks_documented,false));
test('tutor completion requires every attestation',()=>assert.throws(()=>rules.tutorReadiness(form({...checkedTutor,trainingChecked:''}),'2026-12-23'),/Complete all/));
test('tutor completion requires future review date',()=>assert.throws(()=>rules.tutorReadiness(form({...checkedTutor,reviewDue:'2026-12-23'}),'2026-12-23'),/future review/));
test('impossible review date rejected',()=>assert.throws(()=>rules.tutorReadiness(form({...checkedTutor,reviewDue:'2027-02-31'}),'2026-12-23'),/Invalid review/));
test('all attested tutor fields accepted',()=>assert.equal(rules.tutorReadiness(form(checkedTutor),'2026-12-23').checks_documented,true));
const id='11111111-1111-4111-8111-111111111111';
function action({auth={user:{id:'verified-admin'}},entity={id},lookupError=null,error=null}={}) {
  const reads=[],writes=[];
  const supabase={from(table){reads.push(table);return {select(){return this},eq(){return this},maybeSingle:async()=>({data:entity,error:lookupError}),upsert:async(payload,options)=>{writes.push({table,payload,options});return {error}}}}};
  const {saveSafeguardingReadiness}=load('app/admin/safeguarding-actions.ts',{'next/navigation':{redirect(path){throw Error('redirect '+path)}},'next/cache':{revalidatePath(){}},'@/lib/admin-auth':{getAdminSession:async()=>auth},'@/lib/supabase/admin':{createAdminClient:()=>supabase},'@/lib/safeguarding-readiness':rules});
  return {reads,writes,run:(fields={})=>saveSafeguardingReadiness(form({kind:'student',id,...guardian,...fields}))};
}
test('signed-out caller cannot read or write',async()=>{const a=action({auth:null});await assert.rejects(a.run(),/redirect \/admin\/login/);assert.equal(a.reads.length,0);});
test('unknown kind denied before database access',async()=>{const a=action();await assert.rejects(a.run({kind:'__proto__'}),/Invalid/);assert.equal(a.reads.length,0);});
test('invalid ID denied before database access',async()=>{const a=action();await assert.rejects(a.run({id:'bad'}),/Invalid/);assert.equal(a.reads.length,0);});
test('missing profile cannot create record',async()=>{const a=action({entity:null});await assert.rejects(a.run(),/Unable to verify/);assert.equal(a.writes.length,0);});
test('mismatched profile cannot create record',async()=>{const a=action({entity:{id:'other'}});await assert.rejects(a.run(),/Unable to verify/);assert.equal(a.writes.length,0);});
test('lookup failure cannot create record',async()=>{const a=action({lookupError:{message:'failed'}});await assert.rejects(a.run(),/Unable to verify/);assert.equal(a.writes.length,0);});
test('verified admin writes only readiness record with trusted actor',async()=>{const a=action();await assert.rejects(a.run({reviewed_by:'forged'}),/saved=1/);assert.equal(a.writes.length,1);assert.equal(a.writes[0].table,'mat_student_safeguarding');assert.equal(a.writes[0].payload.reviewed_by,'verified-admin');assert.equal(a.writes[0].payload.student_id,id);});
test('failed write does not report success',async()=>{const a=action({error:{message:'failed'}});await assert.rejects(a.run(),/Unable to save/);});
test('page verifies admin before creating privileged client',()=>{const source=read('app/admin/(protected)/safeguarding/[kind]/[id]/page.tsx');assert.ok(source.indexOf('await getAdminSession()')<source.indexOf('const supabase = createAdminClient()'));});
test('new SQL enables RLS and revokes direct access without changing existing tables',()=>{const s=read('scripts/sql/mat-safeguarding-readiness.sql');assert.match(s,/ALTER TABLE public\.mat_student_safeguarding ENABLE ROW LEVEL SECURITY/);assert.match(s,/ALTER TABLE public\.mat_tutor_safeguarding ENABLE ROW LEVEL SECURITY/);assert.match(s,/FROM PUBLIC, anon, authenticated, service_role/);assert.match(s,/GRANT SELECT, INSERT, UPDATE/);assert.doesNotMatch(s,/ALTER TABLE public\.(students|tutors)\b/);});
test('public admissions remain 18+ during preparation',()=>{assert.match(read('app/safeguarding/page.tsx'),/not currently accepting tutoring bookings/);assert.match(read('components/TutoringLeadForm.tsx'),/I confirm that I am aged 18 or over/);});
