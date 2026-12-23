import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = path => readFileSync(new URL('../' + path, import.meta.url), 'utf8');
// Load actual TypeScript modules with strictly mocked imports; no live network or database.
function load(path, imports = {}, globals = {}) {
  const output = ts.transpileModule(read(path), { compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022 } }).outputText;
  const exports = {};
  runInNewContext(output, { exports, Error, require(name) { assert.ok(Object.hasOwn(imports, name), `Unexpected import ${name}`); return imports[name]; }, ...globals });
  return exports;
}
const plain = value => JSON.parse(JSON.stringify(value));
const disabled = {sent:0,failed:0,skipped:0,checked:0,disabled:true};
test('old nurture engine cannot query or deliver, for either trigger', async () => {
  const {runLeadNurtureEngine} = load('lib/lead-nurture-engine.ts');
  for (const trigger of ['cron','manual']) assert.deepEqual(plain(await runLeadNurtureEngine(trigger)), disabled);
});
test('old nurture mail helper cannot access provider even directly', async () => {
  const {sendLeadNurtureEmail} = load('lib/email/nurture.ts');
  assert.deepEqual(plain(await sendLeadNurtureEmail({})), {ok:false,skipped:true,error:'Automated lead nurture is disabled.'});
});
test('cron rejects invalid secret, runs only reminders and retention with valid secret', async () => {
  const calls=[];
  const {GET}=load('app/api/cron/reminders/route.ts', {
    'next/server': {NextResponse:Response},
    '@/lib/notification-engine': {runNotificationEngine: async t=>{calls.push(['notification',t]);return {sent:0};}},
    '@/lib/retention-engine': {runRetentionEngine: async t=>{calls.push(['retention',t]);return {checked:0};}},
  }, {process:{env:{CRON_SECRET:'test-secret'}},console});
  const req = value => new Request('https://example.test/cron',{headers:value?{authorization:value}:{}});
  assert.equal((await GET(req())).status,401);
  assert.equal((await GET(req('Bearer wrong'))).status,401);
  assert.deepEqual(calls,[]);
  const result=await GET(req('Bearer test-secret'));
  assert.equal(result.status,200);
  assert.deepEqual((await result.json()).nurture,disabled);
  assert.deepEqual(calls,[['notification','cron'],['retention','cron']]);
});
test('monthly flag cannot cause progress report reads or emails in either trigger', async () => {
  const seen=[];
  const {runNotificationEngine}=load('lib/notification-engine.ts', {
    '@/lib/supabase/admin': {createAdminClient:()=>({from(name){seen.push(name);assert.equal(name,'notification_settings');return {select(){return this;},eq(){return this;},single:async()=>({data:{automation_enabled:true,monthly_progress_enabled:true},error:null})};}})},
    '@/lib/email/notifications':{sendNotificationEmail:()=>assert.fail('Unexpected email')},
  });
  for(const trigger of ['cron','manual']) assert.equal((await runNotificationEngine(trigger)).sent,0);
  assert.deepEqual(seen,['notification_settings','notification_settings']);
});
test('retained reminder handlers remain in the execution flow', () => {
  const source=read('lib/notification-engine.ts');
  const ast=ts.createSourceFile('engine.ts',source,ts.ScriptTarget.Latest,true);
  const fn=ast.statements.find(s=>ts.isFunctionDeclaration(s)&&s.name?.text==='runNotificationEngine');
  const calls=fn.body.statements.map(s=>s.getText(ast)).filter(s=>s.startsWith('await process'));
  assert.deepEqual(calls,['processSessionReminders','processTrialReminders','processOverdueHomework','processMissingTutorNotes','processOverdueFollowups'].map(n=>`await ${n}(settings, summary, trigger, now);`));
  assert.doesNotMatch(source,/processMonthlyProgress|monthly_progress_due/);
});
test('notification manual run reports success and actual failures correctly', async () => {
  let fail=false;
  const redirected = url=>{throw new Error(url);};
  const {runNotificationsNow}=load('app/admin/notification-actions.ts', {
    'next/navigation':{redirect:redirected}, 'next/cache':{revalidatePath(){}},
    '@/lib/admin-auth':{getAdminSession:async()=>({})}, '@/lib/supabase/admin':{},
    '@/lib/notification-engine':{runNotificationEngine:async()=>{if(fail)throw new Error('simulated');return {sent:1,failed:0,skipped:2};}},
  });
  await assert.rejects(runNotificationsNow(),{message:'/admin/notifications?run=1&sent=1&failed=0&skipped=2'});
  fail=true; await assert.rejects(runNotificationsNow(),{message:'/admin/notifications?error=simulated'});
});
test('legacy nurture actions require admin and never execute or mutate', async () => {
  let admin=false;
  const actions=load('app/admin/nurture-actions.ts',{'next/navigation':{redirect:url=>{throw new Error(url);}},'@/lib/admin-auth':{getAdminSession:async()=>admin?{}:null}});
  for(const fn of Object.values(actions)) await assert.rejects(fn(),{message:'/admin/login'});
  admin=true;
  for(const fn of Object.values(actions)) await assert.rejects(fn(),{message:'/admin/nurture?disabled=1'});
});
test('archive is read-only; settings cannot re-enable monthly reminders', () => {
  const page=read('app/admin/(protected)/nurture/page.tsx');
  assert.doesNotMatch(page,/<form\b|action=\{/);
  assert.match(page,/getAdminSession\(\)/);
  assert.doesNotMatch(read('app/admin/(protected)/notifications/page.tsx'),/name="monthly_progress_enabled"/);
  assert.match(read('app/admin/notification-actions.ts'),/monthly_progress_enabled: false/);
});
