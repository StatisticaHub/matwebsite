// Read-only, unauthenticated local smoke test. No cookies, tokens or secrets.
const base = new URL(process.argv[2] || 'http://localhost:3001');
if (base.protocol !== 'http:' || !['localhost','127.0.0.1','[::1]'].includes(base.hostname) || base.username || base.password || base.pathname !== '/' || base.search || base.hash) {
  console.error('Use a local HTTP origin only.'); process.exit(2);
}
let failures = 0;
const results = [];
async function check(path, validate) {
  const started = performance.now();
  try {
    const response = await fetch(new URL(path,base), {redirect:'manual', signal:AbortSignal.timeout(30000), cache:'no-store'});
    const body = await response.text();
    const issues = validate(response,body);
    if (issues.length) failures++;
    results.push({path,status:response.status,ms:Math.round(performance.now()-started),result:issues.length?'FAIL':'PASS',issues:issues.join('; ')});
  } catch {
    failures++;
    results.push({path,status:'ERROR',ms:Math.round(performance.now()-started),result:'FAIL',issues:'Request failed or timed out'});
  }
}
const publicPages=['/','/about','/subjects','/subjects/statistics','/subjects/mathematics','/subjects/data-science','/subjects/biostatistics','/subjects/bioinformatics','/subjects/biotechnology','/courses','/tutoring','/find-a-tutor','/tutors','/pricing','/how-it-works','/faq','/contact','/learn','/learn/statistics','/learn/understanding-p-values','/learn/editorial-policy',...['uk','us','ca'].flatMap(region=>['','/statistics','/r-spss-data-analysis'].map(suffix=>`/${region}${suffix}`))];
for (const path of publicPages) await check(path,(r,b)=>[
  ...(r.status===200?[]:['Expected HTTP 200']),
  ...(/noindex/i.test(r.headers.get('x-robots-tag')||'')?['Unexpected private indexing header']:[]),
  ...(/https?:\/\/www\.googletagmanager\.com\/gtag\/js/i.test(b)?['Browser analytics script found']:[]),
]);
await check('/find-a-tutor?level=Undergraduate&subject=Statistics',(r,b)=>[
  ...(r.status===200?[]:['Expected HTTP 200']),
  ...(['tutoring-enquiry-form','name="subject"','name="level"','name="supportType"','name="requirements"','name="ageConfirmation"','name="consent"'].every(t=>b.includes(t))?[]:['Expected enquiry form fields']),
]);
function privateHeaders(r) {
  return [
    ...(/no-store/i.test(r.headers.get('cache-control')||'')?[]:['Missing no-store']),
    ...(/noindex/i.test(r.headers.get('x-robots-tag')||'')?[]:['Missing noindex']),
    ...(r.headers.get('referrer-policy')==='no-referrer'?[]:['Missing no-referrer']),
  ];
}
for (const [path,destination] of [['/admin','/admin/login'],['/admin/finance','/admin/login'],['/tutor','/tutor/login'],['/tutor/earnings','/tutor/login'],['/portal/me','/portal/login'],['/portal/payments','/portal/login'],['/portal/open','/portal/login']]) await check(path,(r)=>{
  let location; try { location=new URL(r.headers.get('location')||'',base); } catch {}
  return [...privateHeaders(r),...([301,302,303,307,308].includes(r.status)&&location?.origin===base.origin&&location.pathname===destination?[]:['Expected same-origin login redirect; inspect if streaming redirect'])];
});
for (const path of ['/admin/login','/tutor/login','/portal/login']) await check(path,(r)=>[...privateHeaders(r),...(r.status===200?[]:['Expected HTTP 200'])]);
for (const path of ['/api/admin/business-intelligence/export','/api/cron/ai-operations','/api/cron/reminders']) await check(path,(r)=>[...privateHeaders(r),...(r.status===401||r.status===403?[]:['Expected unauthenticated rejection'])]);
await check('/sitemap.xml',(r,b)=>[...(r.status===200?[]:['Expected HTTP 200']),...(['statistics','mathematics','data-science','biostatistics','bioinformatics','biotechnology'].every(s=>b.includes('/subjects/'+s))?[]:['Missing core subject URL']),...(/<loc>[^<]*\/(admin|portal|tutor|intake|api)(\/|<)/i.test(b)?['Private URL in sitemap']:[])]);
console.table(results);
console.log(`${results.length-failures}/${results.length} checks passed; ${failures} need review.`);
console.log('Timings are local response samples, not Lighthouse scores. No authenticated or cross-account testing performed.');
process.exitCode=failures?1:0;
