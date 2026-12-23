import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = p => readFileSync(new URL('../'+p, import.meta.url),'utf8');
function load(path, imports={}, env={}) {
  const exports = {};
  runInNewContext(ts.transpileModule(read(path),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText,{exports,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name]},process:{env},TextDecoder,Uint8Array,Request,Response});
  return exports;
}
const parser=load('lib/parent-interest.ts');
const config=env=>load('lib/parent-interest-config.ts',{'server-only':{}},env);
const body={email:' PARENT@example.com ',country:'United Kingdom',subject:'Mathematics',level:'GCSE / IGCSE',ageBand:'13–15',adultGuardian:'yes',contactPermission:'yes',turnstileToken:'token',childName:'DO NOT SAVE',childEmail:'DO NOT SAVE',tutorId:'DO NOT SAVE'};
const normalized={guardian_email:'parent@example.com',country:'United Kingdom',subject:'Mathematics',level:'GCSE / IGCSE',age_band:'13–15'};
test('only expected minimal fields are persisted',()=>assert.deepEqual(JSON.parse(JSON.stringify(parser.parseParentInterest(body))),normalized));
for (const [key,value] of [['adultGuardian','no'],['contactPermission',true],['ageBand','18+'],['email','not-email'],['email',['a@b.com']],['subject','unlisted'],['country','child address'],['level','unlisted']]) test('reject invalid '+key+' '+String(value),()=>assert.equal(parser.parseParentInterest({...body,[key]:value}),null));
test('registration disabled by default and requires exact server flag',()=>{assert.equal(config({}).parentInterestEnabled(),false);assert.equal(config({MAT_PARENT_INTEREST_ENABLED:'1'}).parentInterestEnabled(),false);assert.equal(config({MAT_PARENT_INTEREST_ENABLED:'true'}).parentInterestEnabled(),true);});
function route({enabled=true,verified=true,configured=true,dbError=false}={}) {
  const calls=[];
  const {POST}=load('app/api/parent-interest/route.ts',{
    'next/server':{NextResponse:{json:(body,opts)=>Response.json(body,opts)}},
    '@/lib/supabase/admin':{createAdminClient(){calls.push('client');return {from(table){calls.push(table);return {async insert(fields){calls.push(JSON.parse(JSON.stringify(fields)));return {error:dbError?{message:'private'}:null};}}}}}},
    '@/lib/supabase/config':{hasServerSupabaseConfig:()=>configured},
    '@/lib/turnstile':{async verifyTurnstileToken(args){calls.push(['verify',args.expectedAction,args.expectedHostname]);return verified?{ok:true}:{ok:false,status:400,error:'Rejected'};}},
    '@/lib/bounded-request':load('lib/bounded-request.ts'),
    '@/lib/parent-interest':parser,
    '@/lib/parent-interest-config':{parentInterestEnabled:()=>enabled},
  });
  async function run(payload=JSON.stringify(body),origin='http://localhost:3001') {
    const req=new Request('http://localhost:3001/api/parent-interest',{method:'POST',headers:{origin},body:payload});
    req.nextUrl=new URL(req.url);return POST(req);
  }
  return {calls,run};
}
test('disabled API returns before database or verification',async()=>{const r=route({enabled:false});assert.equal((await r.run()).status,503);assert.deepEqual(r.calls,[]);});
test('foreign origin rejected',async()=>{const r=route();assert.equal((await r.run('{}','https://other.example')).status,403);assert.deepEqual(r.calls,[]);});
for(const [payload,status] of [['null',400],['{bad',400],['x'.repeat(8193),413]])test('reject malformed or oversized request '+status,async()=>{const r=route();assert.equal((await r.run(payload)).status,status);assert.deepEqual(r.calls,[]);});
test('honeypot does not write',async()=>{const r=route();assert.equal((await r.run(JSON.stringify({...body,companyWebsite:'bot'}))).status,200);assert.deepEqual(r.calls,[]);});
test('failed human verification does not write',async()=>{const r=route({verified:false});assert.equal((await r.run()).status,400);assert.equal(r.calls.length,1);});
test('no database configuration never returns false success',async()=>{const r=route({configured:false});assert.equal((await r.run()).status,503);assert.equal(r.calls.length,1);});
test('database errors hidden',async()=>{const r=route({dbError:true});const response=await r.run();assert.equal(response.status,503);assert.doesNotMatch(await response.text(),/private/);});
test('valid interest writes only separate table with no booking side effects',async()=>{const r=route();const response=await r.run();assert.equal(response.status,200);assert.match(response.headers.get('cache-control'),/no-store/);assert.deepEqual(r.calls,[['verify','parent_interest','localhost'],'client','mat_parent_interest',normalized]);});
test('admin guard precedes register query and removal; no conversion action',()=>{const page=read('app/admin/(protected)/parent-enquiries/page.tsx');const action=read('app/admin/parent-interest-actions.ts');for(const src of [page,action])assert.ok(src.indexOf('await getAdminSession()')<src.indexOf(".from('mat_parent_interest')"));assert.match(action,/confirmRemoval/);assert.doesNotMatch(page,/convertLeadToStudent|scheduleLeadTrial|updateLeadAssignment/);});
test('existing adult admission guard unchanged and flag gates public form',()=>{assert.match(read('app/api/tutoring-lead/route.ts'),/ageConfirmation !== "yes"/);assert.match(read('app/parent-enquiries/page.tsx'),/enabled \? [\s\S]*<ParentInterestForm/);assert.match(read('scripts/sql/mat-parent-interest-setup.sql'),/ENABLE ROW LEVEL SECURITY/);assert.match(read('scripts/sql/mat-parent-interest-setup.sql'),/FROM PUBLIC, anon, authenticated, service_role/);});
