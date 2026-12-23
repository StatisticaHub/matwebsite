// Read-only local benchmark. No private routes, credentials or mutations.
import { performance } from 'node:perf_hooks';
const base = new URL(process.argv[2] || 'http://localhost:3001');
if (base.protocol !== 'http:' || !['localhost', '127.0.0.1', '[::1]'].includes(base.hostname) || base.username || base.password || base.pathname !== '/' || base.search || base.hash) {
  console.error('Use a local HTTP origin only.'); process.exit(2);
}
const paths = ['/', '/courses', '/subjects/statistics', '/learn', '/find-a-tutor', '/pricing'];
const median = values => { const s = [...values].sort((a,b) => a-b); return Math.round(s[Math.floor(s.length/2)]); };
async function sample(path) {
  const start = performance.now();
  const response = await fetch(new URL(path, base), { redirect: 'manual', signal: AbortSignal.timeout(30000), cache: 'no-store' });
  const headersMs = performance.now() - start;
  const bytes = (await response.arrayBuffer()).byteLength;
  if (response.status !== 200) throw new Error(`HTTP ${response.status}`);
  return {headersMs, totalMs: performance.now() - start, bytes};
}
let failed = false;
const results = [];
for (const path of paths) {
  try {
    const first = await sample(path);
    await sample(path); // second warm-up, excluded from measured samples
    const samples = [];
    for (let i=0; i<5; i++) samples.push(await sample(path));
    results.push({path, firstFullMs: Math.round(first.totalMs), medianHeadersMs: median(samples.map(s=>s.headersMs)), medianFullMs: median(samples.map(s=>s.totalMs)), medianHtmlKiB: Math.round(median(samples.map(s=>s.bytes))/1024), result:'PASS'});
  } catch (e) {
    failed = true;
    results.push({path, result:'FAIL', issue:e instanceof Error ? e.message : 'Request failed'});
  }
}
console.table(results);
console.log('First sample + one warm-up + five measured requests per route. Headers and full-body timings are local HTTP samples; HTML sizes are decoded response bodies, not transfer sizes. No browser rendering, private or authenticated tests.');
process.exitCode = failed ? 1 : 0;
