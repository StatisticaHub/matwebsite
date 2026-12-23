import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = path => readFileSync(new URL('../' + path, import.meta.url), 'utf8');
function load(path, imports, globals = {}) {
  const exports = {};
  const output = ts.transpileModule(read(path), {compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText;
  runInNewContext(output,{exports,URL,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name];},...globals});
  return exports;
}
function mockDb(resolve, seen) {
  return {from(table){seen.push(table);const chain={};for(const method of ['select','eq','gte','lte','lt','is','in','not','order','limit','maybeSingle'])chain[method]=()=>chain;chain.then=(ok,fail)=>Promise.resolve(resolve(table)).then(ok,fail);return chain;}};
}
const environment={SUPABASE_SECRET_KEY:'test',RESEND_API_KEY:'test',CRON_SECRET:'test',ZOOM_WEBHOOK_SECRET_TOKEN:'test'};
function health({zoom=true,growthError=false,databaseError=false,env=environment}={}) {
  const seen=[];
  const db=mockDb(table=>({data:table==='notification_settings'?{automation_enabled:true}:table==='retention_settings'?{automation_enabled:true,last_scan_at:new Date().toISOString(),scan_interval_hours:6}:table==='content_performance_snapshots'?null:[],count:0,error:(growthError&&table==='content_growth_items')||(databaseError&&table==='tutoring_leads')?{message:'simulated error'}:null}),seen);
  const {loadSystemHealthReport}=load('lib/system-health.ts',{'@/lib/supabase/admin':{createAdminClient:()=>db},'@/lib/zoom':{isZoomConfigured:()=>zoom}},{process:{env}});
  return {seen,run:loadSystemHealthReport};
}
test('paused tools do not query historical automation or reporting tables',async()=>{
  const {seen,run}=health();const r=await run();
  assert.equal(r.overall,'healthy');
  for(const table of ['lead_nurture_settings','lead_nurture_log','ga4_lifecycle_event_log','progress_reports'])assert.ok(!seen.includes(table),table);
  assert.ok(!r.checks.some(c=>/nurture|ga4|progress-reporting/.test(c.id)));
});
test('optional growth failure does not affect core status or totals',async()=>{
  const r=await health({growthError:true}).run();assert.equal(r.overall,'healthy');assert.equal(r.totals.failed,0);
  assert.equal(r.checks.find(c=>c.id==='content-ops').status,'failed');
  assert.equal(Object.values(r.totals).reduce((a,b)=>a+b,0),r.checks.filter(c=>c.group!=='Growth & analytics').length);
});
test('missing Zoom credentials and webhook secret still fail core checks',async()=>{
  const r=await health({zoom:false,env:{...environment,ZOOM_WEBHOOK_SECRET_TOKEN:' '}}).run();
  assert.equal(r.overall,'failed');assert.equal(r.checks.find(c=>c.id==='zoom-config').status,'failed');assert.equal(r.checks.find(c=>c.id==='zoom-webhook').status,'failed');
});
test('database failure is not hidden by optional checks',async()=>{
  const r=await health({databaseError:true}).run();assert.equal(r.overall,'failed');assert.equal(r.checks.length,1);
});
test('student follow-up freshness does not assert cron or email delivery',async()=>{
  const r=await health().run();assert.match(r.checks.find(c=>c.id==='cron-pulse').detail,/does not prove/);
});
test('business reports count loaded completed sessions including those outside the cohort',async()=>{
  const lead={id:'l1',reference:'L1',created_at:new Date().toISOString(),status:'ongoing',subject:'Statistics'};
  const students=[{id:'s1',source_lead_id:'l1',status:'active',created_at:lead.created_at},{id:'s2',source_lead_id:null,status:'active'}];
  const engagements=[{id:'e1',student_id:'s1',status:'active'},{id:'e2',student_id:'s2',status:'active'}];
  const session={duration_minutes:60,currency:'GBP',student_rate:20,tutor_rate:10,payment_status:'paid',amount_paid:20,tutor_payout_status:'paid',tutor_payout_amount:10};
  const rows={tutoring_leads:[lead],students,tutoring_engagements:engagements,tutoring_sessions:[{...session,id:'a',engagement_id:'e1',status:'completed'},{...session,id:'b',engagement_id:'e2',status:'completed'},{...session,id:'c',engagement_id:'e1',status:'planned'}]};
  const db=mockDb(table=>({data:rows[table],error:null}),[]);
  const {loadBusinessIntelligence}=load('lib/business-intelligence.ts',{'@/lib/supabase/admin':{createAdminClient:()=>db}});
  const data=await loadBusinessIntelligence('all');assert.equal(data.loadedCompletedSessions,2);assert.equal(data.totals.completedSessions,1);assert.equal(data.totals.actualRevenue.GBP,20);assert.equal(data.totals.actualTutorPayouts.GBP,10);
});
test('report UI discloses scope, period and financial limits',()=>{
  const page=read('app/admin/(protected)/business-intelligence/page.tsx');assert.match(page,/Enquiry-linked reporting only/);assert.match(page,/regardless of when lessons or payments occurred/);assert.match(page,/not company-wide financial totals/);assert.match(page,/not profit/);assert.match(page,/maximumFractionDigits: 2/);
});
