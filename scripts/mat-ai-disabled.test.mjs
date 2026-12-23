import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import ts from 'typescript';
import { POST } from '../app/api/ai-tutor/route.ts';
import { GET } from '../app/api/cron/ai-operations/route.ts';
import { assertMatAiExecutionEnabled } from '../lib/ai-operations/disabled.ts';

const read = path => readFileSync(new URL('../' + path, import.meta.url), 'utf8');

test('public AI refuses requests even with an API key configured', async () => {
  const previous = process.env.OPENAI_API_KEY;
  try {
    process.env.OPENAI_API_KEY = 'dummy-test-key';
    const response = await POST();
    assert.equal(response.status, 503);
    assert.equal((await response.json()).status, 'disabled');
    assert.equal(response.headers.get('cache-control'), 'no-store');
  } finally {
    if (previous === undefined) delete process.env.OPENAI_API_KEY;
    else process.env.OPENAI_API_KEY = previous;
  }
});
test('cron rejects absent and incorrect credentials; valid credentials perform a no-op', async () => {
  const previous = process.env.CRON_SECRET;
  const request = token => new Request('https://example.test/api/cron/ai-operations', { headers: token ? {authorization: `Bearer ${token}`} : {} });
  try {
    delete process.env.CRON_SECRET;
    assert.equal((await GET(request('dummy-secret'))).status, 401);
    process.env.CRON_SECRET = 'dummy-secret';
    assert.equal((await GET(request())).status, 401);
    assert.equal((await GET(request('incorrect'))).status, 401);
    const response = await GET(request('dummy-secret'));
    assert.equal(response.status, 200);
    assert.deepEqual(await response.json(), {ok:true,status:'disabled'});
  } finally {
    if (previous === undefined) delete process.env.CRON_SECRET;
    else process.env.CRON_SECRET = previous;
  }
});
test('execution guard always fails closed', () => assert.throws(assertMatAiExecutionEnabled, /execution is disabled/));
for (const [file, name] of [
  ['control-plane','runManagedMatTask'], ['daily-cycle','runDailyMatOperationsCycle'],
  ['orchestrator','runMatOperationsTask'], ['approved-preparation-execution','executeApprovedSessionReadPreparation'],
  ['approval-decisions','decideMatWorkPreparationApproval']
]) {
  test(`${name} checks the guard before its original workflow`, () => {
    const source = ts.createSourceFile(file+'.ts', read(`lib/ai-operations/${file}.ts`), ts.ScriptTarget.Latest, true);
    const declaration = source.statements.find(s => ts.isFunctionDeclaration(s) && s.name?.text === name);
    assert.equal(declaration?.body?.statements[0]?.getText(source), 'assertMatAiExecutionEnabled();');
  });
}
test('old admin action exports all call the authenticated archive redirect', () => {
  const source = ts.createSourceFile('actions.ts', read('app/admin/ai-operations-actions.ts'), ts.ScriptTarget.Latest, true);
  const exports = source.statements.filter(s=>ts.isFunctionDeclaration(s)&&s.modifiers?.some(m=>m.kind===ts.SyntaxKind.ExportKeyword));
  assert.deepEqual(exports.map(s=>s.name.text).sort(), ['decideMatAiPreparationApproval','runApprovedMatAiPreparation','submitMatAiCommand'].sort());
  for(const action of exports) assert.deepEqual(action.body.statements.map(s=>s.getText(source)), ['await rejectArchivedAction();']);
  assert.match(source.text, /if \(!\(await getAdminSession\(\)\)\) redirect\("\/admin\/login"\)/);
  assert.doesNotMatch(source.text, /from ["']@\/lib\/ai-operations/);
});
test('archive has no mutation forms and explicitly checks admin access', () => {
  const page = read('app/admin/(protected)/ai-operations/page.tsx');
  assert.doesNotMatch(page, /<form\b|action=\{/);
  assert.match(page, /if \(!\(await getAdminSession\(\)\)\) redirect\("\/admin\/login"\)/);
});
