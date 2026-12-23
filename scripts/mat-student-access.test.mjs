import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
import * as crypto from 'node:crypto';
const ts = createRequire(import.meta.url)('typescript');
const read = path => readFileSync(new URL('../' + path, import.meta.url), 'utf8');
function load(path, imports) {
  const exports = {};
  const output = ts.transpileModule(read(path), {compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText;
  runInNewContext(output,{exports,URL,Response,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name];}});
  return exports;
}
const future=()=>new Date(Date.now()+3600000).toISOString();
const valid=()=>({student_id:'student-a',access_kind:'authenticated_session',expires_at:future(),revoked_at:null});
function resolver({session={student:{id:'student-a'}},row=valid(),error=null}={}) {
  const seen=[];
  const chain={select(){return this},eq(...args){seen.push(args);return this},is(...args){seen.push(args);return this},maybeSingle:async()=>({data:row,error})};
  const {resolvePortalLink,generatePortalToken}=load('lib/student-portal.ts',{'node:crypto':crypto,'@/lib/supabase/admin':{createAdminClient:()=>({from(table){seen.push(table);return chain}})},'@/lib/student-auth':{getStudentSession:async()=>session}});
  return {seen,run:()=>resolvePortalLink(generatePortalToken())};
}
test('signed-out callers never query private token table',async()=>{const r=resolver({session:null});assert.equal(await r.run(),null);assert.equal(r.seen.length,0);});
test('matching authenticated student and valid token are allowed',async()=>{const row=valid();const r=resolver({row});assert.equal(await r.run(),row);assert.ok(r.seen.some(x=>Array.isArray(x)&&x[0]==='student_id'&&x[1]==='student-a'));assert.ok(r.seen.some(x=>Array.isArray(x)&&x[0]==='access_kind'&&x[1]==='authenticated_session'));});
for(const [name,patch] of [['legacy',{access_kind:'admin_link'}],['other student',{student_id:'student-b'}],['revoked',{revoked_at:new Date().toISOString()}],['expired',{expires_at:new Date(Date.now()-1000).toISOString()}],['missing expiry',{expires_at:null}],['malformed expiry',{expires_at:'invalid'}]]) {
  test(`${name} token rejected even if returned by the database`,async()=>assert.equal(await resolver({row:{...valid(),...patch}}).run(),null));
}
test('database errors fail closed',async()=>assert.equal(await resolver({error:{message:'failed'}}).run(),null));
test('legacy creation endpoint is retired and does not touch database or email',async()=>{
  const {POST}=load('app/api/admin/student-portals/route.ts',{'next/server':{NextResponse:Response},'@/lib/admin-auth':{getAdminSession:async()=>({user:{id:'admin'}})},'@/lib/supabase/admin':{createAdminClient:()=>{throw Error('Unexpected database call')}}});
  const r=await POST(new Request('https://example.test/api/admin/student-portals',{method:'POST'}));assert.equal(r.status,410);assert.equal(r.headers.get('cache-control'),'no-store');
});
test('student session requires linked active enabled account',async()=>{
 const seen=[];const chain={select(){return this},eq(...args){seen.push(args);return this},maybeSingle:async()=>({data:null,error:null})};
 const {getStudentSession}=load('lib/student-auth.ts',{'@/lib/supabase/server':{createClient:async()=>({auth:{getUser:async()=>({data:{user:{id:'user-a'}},error:null})}})},'@/lib/supabase/admin':{createAdminClient:()=>({from:()=>chain})}});
 assert.equal(await getStudentSession(),null);assert.deepEqual(seen.map(x=>[...x]),[['auth_user_id','user-a'],['portal_enabled',true],['status','active']]);
});
test('expired page token recovers through own authenticated account',()=>{const s=read('app/portal/[token]/page.tsx');assert.match(s,/if \(!context\) \{\s*if \(await getStudentSession\(\)\) redirect\("\/portal\/open"\)/);});
test('admin account disable revokes all link kinds; health excludes legacy links',()=>{const s=read('app/admin/student-access-actions.ts').split('export async function disableStudentAccount')[1];assert.match(s,/revokeError/);assert.doesNotMatch(s,/"Authenticated student login"/);assert.doesNotMatch(read('lib/system-health.ts'),/validPortalStudents|from\("student_portal_links"\)/);});
