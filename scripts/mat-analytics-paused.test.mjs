import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
import { randomUUID } from 'node:crypto';
const ts = createRequire(import.meta.url)('typescript');
const read = p => readFileSync(new URL('../'+p, import.meta.url),'utf8');
function load(path, imports={}, globals={}) {
  const exports={};
  runInNewContext(ts.transpileModule(read(path),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText,{exports,require(n){assert.ok(Object.hasOwn(imports,n),n);return imports[n]},Request,Response,URL,TextDecoder,TextEncoder,Uint8Array,crypto:{randomUUID},console:{log(){},error(){}},...globals});
  return exports;
}
const gaEnv={NEXT_PUBLIC_GA_MEASUREMENT_ID:'G-TEST',GA4_MEASUREMENT_PROTOCOL_SECRET:'mock-only'};
test('configured GA keys cannot enable lifecycle calls or access the database',async()=>{
  const mod=load('lib/analytics/ga4-lifecycle.ts',{}, {process:{env:gaEnv},fetch(){assert.fail('network call')}});
  assert.equal(mod.ga4LifecycleConfigStatus().enabled,false);
  const result=await mod.sendGa4LeadLifecycleEvent({leadId:'test',eventName:'working_lead',sourceAction:'test'});
  assert.equal(result.ok,false);assert.equal(result.skipped,true);
});
for(const supplied of [true,false]) test('adult enquiry persists no GA identifiers, submitted='+supplied,async()=>{
  let lead;let emails=0;
  const db={from(table){return {insert(fields){if(table==='tutoring_leads'){lead=fields;return {select(){return {async single(){return {data:{id:'test',reference:'TEST'},error:null}}}}}}return Promise.resolve({error:null});}}}};
  const mail=async()=>{emails++;return {ok:true}};
  const {POST}=load('app/api/tutoring-lead/route.ts',{'next/server':{NextResponse:Response},'@/lib/supabase/admin':{createAdminClient:()=>db},'@/lib/supabase/config':{hasServerSupabaseConfig:()=>true},'@/lib/turnstile':{verifyTurnstileToken:async()=>({ok:true})},'@/lib/email/resend':{sendNewLeadNotification:mail,sendStudentAcknowledgement:mail},'@/lib/bounded-request':load('lib/bounded-request.ts')},{process:{env:gaEnv}});
  const raw={name:'Test adult',email:'test@example.com',requirements:'I would like to learn statistics.',country:'United Kingdom',level:'University',subject:'Statistics',supportType:'Tutoring',consent:'yes',ageConfirmation:'yes',turnstileToken:'test',source:'website',...(supplied?{gaClientId:'123.456',gaSessionId:'1234'}:{})};
  const req=new Request('https://www.myacademictutor.com/api/tutoring-lead',{method:'POST',headers:{origin:'https://www.myacademictutor.com',cookie:'_ga=GA1.1.123.456'},body:JSON.stringify(raw)});
  req.nextUrl=new URL(req.url);Object.defineProperty(req,'cookies',{get(){assert.fail('GA cookies must not be read')}});
  assert.equal((await POST(req)).status,200);assert.ok(lead);assert.equal(lead.ga_client_id,null);assert.equal(lead.ga_session_id,null);assert.equal(lead.ga_captured_at,null);assert.equal(emails,2);
});
test('browser links and admin archive do not transmit analytics',()=>{
  assert.doesNotMatch(read('components/TrackedLink.tsx'),/gtag|fetch\(/);
  assert.match(read('app/layout.tsx'),/Browser analytics intentionally paused/);
  const page=read('app/admin/(protected)/ga4-lifecycle/page.tsx');assert.match(page,/await getAdminSession\(\)/);assert.doesNotMatch(page,/createAdminClient|fetch\(/);
});
