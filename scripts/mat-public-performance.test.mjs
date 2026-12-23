import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, statSync } from 'node:fs';
import { spawnSync } from 'node:child_process';
const read = p => readFileSync(new URL(`../${p}`, import.meta.url), 'utf8');
const asset = p => statSync(new URL(`../public/mat/${p}`, import.meta.url)).size;
test('hero keeps original fallback and prioritises responsive candidates', () => {
  const page = read('app/page.tsx');
  assert.match(page, /src="\/mat\/science-editorial\.webp"/);
  assert.match(page, /srcSet="[^"]*480w[^"]*768w[^"]*960w[^"]*1266w"/);
  assert.match(page, /sizes="\(max-width: 700px\)/);
  assert.match(page, /fetchPriority="high"/);
  const original = asset('science-editorial.webp');
  for (const size of [480,768,960]) assert.ok(asset(`science-editorial-${size}.webp`) < original);
});
test('testimonials remain consent-filtered and uncached', () => {
  assert.match(read('app/page.tsx'), /dynamic = "force-dynamic"/);
  assert.match(read('lib/testimonials.ts'), /\.eq\("consent_to_publish", true\)/);
  assert.match(read('app/page.tsx'), /<Suspense fallback=\{null\}><HomeTestimonials/);
});
test('course shell streams while live published records load', () => {
  const page = read('app/courses/page.tsx');
  assert.match(page, /dynamic = "force-dynamic"/);
  assert.match(page, /\.eq\("lifecycle_status", "published"\)/);
  assert.match(page, /if \(error\) throw new Error/);
  assert.match(page, /<Suspense fallback=\{<div[^>]*role="status">Loading published courses/);
  assert.match(page, /<PublishedCourseCatalogue \/>/);
});
test('benchmark rejects production and credential-bearing URLs before requests', () => {
  const script = new URL('./mat-public-performance.mjs', import.meta.url);
  for (const url of ['https://www.myacademictutor.com','http://user:pass@localhost:3001','http://localhost:3001/admin']) {
    const p = spawnSync(process.execPath, [script.pathname,url], {encoding:'utf8'});
    assert.equal(p.status,2); assert.match(p.stderr,/local HTTP origin only/);
  }
});
