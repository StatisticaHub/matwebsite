import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = path => readFileSync(new URL('../' + path, import.meta.url), 'utf8');
function fixture({ signedIn = true, status = 'approved', consent = true, rating = 5, review = 'Genuine feedback', writeError = false, stale = false } = {}) {
  const writes = [], filters = [], paths = [], exports = {};
  const row = { id: 'review-id', status, consent_to_publish: consent, rating, review_text: review, subject: 'Statistics' };
  const db = { from(table) {
    assert.equal(table, 'testimonials');
    let updating = false;
    return {
      select() { return this; },
      eq(key, value) { if (updating) filters.push([key, value]); return this; },
      single: async () => ({ data: row, error: null }),
      update(values) { updating = true; writes.push(values); return this; },
      maybeSingle: async () => ({ data: writeError || stale ? null : { id: row.id }, error: writeError ? { message: 'write failed' } : null }),
    };
  } };
  const imports = {
    'next/cache': { revalidatePath: path => paths.push(path) },
    'next/navigation': { redirect: path => { throw Error('REDIRECT ' + path); } },
    '@/lib/admin-auth': { getAdminSession: async () => signedIn ? { user: { id: 'admin' } } : null },
    '@/lib/supabase/admin': { createAdminClient: () => db },
    '@/lib/email/testimonials': {}, '@/lib/student-communications': {},
  };
  runInNewContext(ts.transpileModule(read('app/admin/testimonial-actions.ts'), { compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022 } }).outputText, { exports, require(name) { assert.ok(Object.hasOwn(imports, name), name); return imports[name]; } });
  return { writes, filters, paths, run(featured) { const data = new FormData(); data.set('testimonialId', row.id); data.set('decision', 'save'); data.set('adminNote', 'Internal note'); if (featured) data.set('featured', 'on'); return exports.moderateTestimonial(data); } };
}
for (const featured of [true, false]) test(`save featured=${featured} without changing publication or consent`, async () => {
  const f = fixture(); await assert.rejects(f.run(featured), /REDIRECT .*saved=1/);
  assert.equal(f.writes.length, 1); assert.equal(f.writes[0].featured, featured);
  assert.equal(f.writes[0].admin_note, 'Internal note');
  assert.deepEqual(Object.keys(f.writes[0]).sort(), ['admin_note', 'featured', 'updated_at']);
  assert.deepEqual(f.filters, [['id', 'review-id'], ['status', 'approved'], ['consent_to_publish', true]]);
  assert.ok(f.paths.includes('/')); assert.ok(f.paths.includes('/testimonials')); assert.ok(f.paths.includes('/admin/testimonials'));
});
for (const [label, options] of [['signed out', { signedIn: false }], ['unpublished', { status: 'submitted' }], ['no consent', { consent: false }], ['incomplete review', { review: '' }]]) test(`${label} cannot save featured`, async () => {
  const f = fixture(options); await assert.rejects(f.run(true), /REDIRECT/); assert.equal(f.writes.length, 0);
});
for (const options of [{ writeError: true }, { stale: true }]) test(`failed or stale write is not reported as saved: ${JSON.stringify(options)}`, async () => {
  const f = fixture(options); await assert.rejects(f.run(false), /REDIRECT .*error=/); assert.equal(f.paths.length, 0);
});
test('published review form contains independent save button', () => {
  assert.match(read('app/admin/(protected)/testimonials/page.tsx'), /name="decision" value="save" type="submit"[^>]*>Save changes<\/button>/);
});
