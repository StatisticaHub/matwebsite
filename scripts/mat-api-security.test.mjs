import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const require = createRequire(import.meta.url), ts = require('typescript');
function load(path, imports = {}, globals = {}) {
  const exports = {};
  const output = ts.transpileModule(readFileSync(new URL('../'+path, import.meta.url), 'utf8'), {compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText;
  runInNewContext(output, {exports, Request, Response, URL, URLSearchParams, TextDecoder, TextEncoder, Uint8Array, AbortSignal, Buffer, console:{error(){},warn(){},log(){}}, require(name){ if(name==='node:crypto') return require(name); assert.ok(Object.hasOwn(imports,name), name); return imports[name]; }, ...globals});
  return exports;
}
const bounded = load('lib/bounded-request.ts');
const req = (body, headers={}) => new Request('https://www.myacademictutor.com/api/test', {method:'POST',body,headers});
const streaming = chunks => new Request('https://www.myacademictutor.com/api/test',{method:'POST',duplex:'half',body:new ReadableStream({start(c){for(const v of chunks)c.enqueue(new TextEncoder().encode(v));c.close();}})});
test('read exact bytes including multibyte characters',async()=>assert.equal(new TextDecoder().decode(await bounded.readBoundedBody(req('é'),2)),'é'));
test('oversized declared length rejected',async()=>assert.rejects(bounded.readBoundedBody(req('a',{'content-length':'100'}),10),bounded.RequestTooLargeError));
test('oversized actual length rejected even with false declared length',async()=>assert.rejects(bounded.readBoundedBody(req('123456',{'content-length':'1'}),5),bounded.RequestTooLargeError));
test('stream without length rejected when cumulative bytes exceed limit',async()=>assert.rejects(bounded.readBoundedBody(streaming(['123','456']),5),bounded.RequestTooLargeError));
test('empty body returns zero bytes',async()=>assert.equal((await bounded.readBoundedBody(new Request('https://example.com'),5)).length,0));
test('JSON object check rejects arrays, null and primitives',()=>{for(const x of [null,[],1,'x',false])assert.equal(bounded.isJsonObject(x),false);assert.equal(bounded.isJsonObject({event:'test'}),true);});
const dummy='1x0000000000000000000000000000000AA';
function verification({secret='real-secret',host='www.myacademictutor.com',action='tutoring_enquiry',result={success:true,action:'tutoring_enquiry',hostname:'www.myacademictutor.com'},env='preview',token='sample-token'}={}) {
  let calls=0;
  const {verifyTurnstileToken}=load('lib/turnstile.ts',{'server-only':{}},{process:{env:{TURNSTILE_SECRET_KEY:secret,VERCEL_ENV:env}},fetch:async()=>{calls++;return Response.json(result);}});
  return {run:()=>verifyTurnstileToken({token,expectedAction:action,expectedHostname:host}),calls:()=>calls};
}
test('real verification with matching action and hostname accepted',async()=>assert.equal((await verification().run()).ok,true));
test('wrong hostname rejected',async()=>assert.equal((await verification({result:{success:true,action:'tutoring_enquiry',hostname:'other.example'}}).run()).ok,false));
test('missing hostname rejected',async()=>assert.equal((await verification({result:{success:true,action:'tutoring_enquiry'}}).run()).ok,false));
test('wrong action rejected',async()=>assert.equal((await verification({action:'tutor_application'}).run()).ok,false));
test('dummy key refused on public hostname before network request',async()=>{const v=verification({secret:dummy});assert.equal((await v.run()).status,503);assert.equal(v.calls(),0);});
test('dummy key refused on Vercel production even with loopback hostname',async()=>{const v=verification({secret:dummy,host:'localhost',env:'production'});assert.equal((await v.run()).status,503);assert.equal(v.calls(),0);});
test('local test secret remains supported',async()=>assert.equal((await verification({secret:dummy,host:'localhost',result:{success:true,hostname:'example.com'}}).run()).ok,true));
test('non-string verification token rejected before network request',async()=>{const v=verification({token:{value:'token'}});assert.equal((await v.run()).status,400);assert.equal(v.calls(),0);});
const webhook=load('app/api/zoom/webhook/route.ts',{'next/server':{NextResponse:Response},'@/lib/bounded-request':bounded,'@/lib/supabase/admin':{createAdminClient(){assert.fail('Unexpected database access');}}},{process:{env:{ZOOM_WEBHOOK_SECRET_TOKEN:'mock-only'}}});
test('webhook rejects malformed JSON and non-object payloads',async()=>{for(const v of ['null','[]','{}','{'])assert.equal((await webhook.POST(req(v))).status,400);});
test('webhook rejects oversized actual body',async()=>assert.equal((await webhook.POST(req('x'.repeat(1024*1024+1)))).status,413));
test('webhook rejects unsigned normal event',async()=>assert.equal((await webhook.POST(req('{"event":"meeting.started"}'))).status,401));
test('webhook rejects non-string validation token',async()=>assert.equal((await webhook.POST(req('{"event":"endpoint.url_validation","payload":{"plainToken":123}}'))).status,400));
test('valid Zoom endpoint challenge still works',async()=>{const r=await webhook.POST(req('{"event":"endpoint.url_validation","payload":{"plainToken":"test"}}'));assert.equal(r.status,200);assert.equal((await r.json()).encryptedToken,require('node:crypto').createHmac('sha256','mock-only').update('test').digest('hex'));});
