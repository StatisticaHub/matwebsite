import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
const read = p => readFileSync(new URL('../' + p, import.meta.url), 'utf8');
for (const route of ['academic-integrity','safeguarding','privacy','terms']) test(route + ' uses the shared policy layout and unique section anchors', () => {
  const page = read(`app/${route}/page.tsx`);
  assert.match(page, /<MatPolicyPage/);
  const ids = [...page.matchAll(/\{ id: "([a-z-]+)"/g)].map(m => m[1]);
  assert.ok(ids.length >= 6);
  assert.equal(new Set(ids).size, ids.length);
});
test('logo keeps existing artwork and circular presentation', () => {
  assert.match(read('components/Header.tsx'), /src="\/logo\.png"/);
  assert.match(read('app/mat2.css'), /\.mat2-brand img\s*\{[^}]*border-radius:\s*50%/);
});
test('terms distinguish statutory cancellation from individual booking rules', () => {
  const page = read('app/terms/page.tsx');
  for (const phrase of ['14 days','express request','proportionate amount','full performance','Statutory cancellation and consumer remedies take priority']) assert.ok(page.includes(phrase));
});
test('privacy describes rights and acknowledges existing legacy analytics inputs', () => {
  const page = read('app/privacy/page.tsx');
  assert.match(page,/right to object/);
  assert.match(page,/International processing/);
  assert.match(page,/historic analytics identifiers/);
});
test('child admissions are not opened by the policy rewrite', () => {
  assert.match(read('app/safeguarding/page.tsx'),/not currently accepting tutoring bookings/);
  assert.match(read('lib/parent-interest-config.ts'),/MAT_PARENT_INTEREST_ENABLED === 'true'/);
  assert.match(read('lib/safeguarding-access.ts'),/data.age_category === 'adult'/);
});
