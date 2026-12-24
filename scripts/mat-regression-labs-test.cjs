// Run from any directory: node scripts/mat-regression-labs-test.cjs
const fs=require('node:fs'),os=require('node:os'),path=require('node:path'),{execFileSync}=require('node:child_process');
const root=path.resolve(__dirname,'..'),tmp=fs.mkdtempSync(path.join(os.tmpdir(),'mat-regression-test-'));
try {
 execFileSync(process.execPath,[require.resolve('typescript/bin/tsc',{paths:[root]}),'--strict','--skipLibCheck','--target','es2020','--module','commonjs','--outDir',tmp,path.join(root,'lib/mat-regression-model.ts'),path.join(root,'lib/mat-regression-catalog.ts')],{cwd:root,stdio:'inherit'});
const assert=require('node:assert/strict');
const { LABS }=require(path.join(tmp,'mat-regression-catalog.js'));
const { evaluate,fit }=require(path.join(tmp,'mat-regression-model.js'));
const close=(a,b,tag)=>assert.ok(Math.abs(a-b)<1e-8,`${tag}: ${a} != ${b}`);
const m=(n,t,k)=>{const value=evaluate(n,t).metrics[k];assert.ok(value);return value.value};
assert.equal(LABS.length,48);assert.equal(new Set(LABS.map(s=>s.lessonId)).size,48);
const modules=new Map();let states=0;
for(const s of LABS){modules.set(s.moduleId,(modules.get(s.moduleId)||0)+1);for(let i=0;i<=Math.round((s.max-s.min)/s.step);i++){const v=Number((s.min+i*s.step).toFixed(10));const r=evaluate(s.lesson,v);assert.ok(r.metrics.length>=2&&r.series.length);for(const a of r.metrics)assert.ok(Number.isFinite(a.value),`${s.lesson} ${v} ${a.label}`);for(const a of r.series){assert.ok(a.points.length);for(const p of a.points)assert.ok(Number.isFinite(p.x)&&Number.isFinite(p.y),`${s.lesson} ${v}`)}states++}}
assert.equal(modules.size,12);assert.ok([...modules.values()].every(n=>n===4));
close(m(3,2,1),0,'projection orthogonality');close(m(7,1.5,2),0,'normal equation');close(m(8,1,1),m(8,4,1),'correlation invariance');close(m(9,3,3),0,'TSS identity');close(m(13,1.7,1),2,'FWL');close(m(14,3,0),3.5,'OVB');close(m(16,10,1),2,'trace H');close(m(17,4,3),0,'TSS identity');close(m(18,2,2),2,'alias');close(m(19,2,2),0,'estimability');close(m(22,0,1),.1,'Gauss-Markov equality');close(m(23,8,1),.75,'ML expectation');close(m(25,.8,2),.8,'shrinkage risk');close(m(28,15,1),10,'nested F');assert.ok(m(29,0,2)>m(29,0,1));close(m(30,20,0),1-.95**20,'FWER');close(m(32,2,1),6,'within SS');close(m(33,.7,1),0,'contrast weights');close(m(34,4,2),4,'interaction');close(m(36,.5,2),3,'marginal means');close(m(38,21,0),2.7,'full slope');close(m(38,21,3),5.7,'Cook distance');close(m(40,.2,0),1.8,'design effect');close(m(42,.95,0),1/(1-.95**2),'VIF');close(m(43,0,2),1,'lognormal equality');close(m(47,1,1),m(47,1,2),'WLS equal weights');close(m(48,0,1),m(47,1,2),'GLS independence');close(m(49,4,0),m(49,4,1),'known WLS covariance');close(m(50,.5,1),1,'AR forecast');close(m(51,.8,2),4.8,'prediction risk');close(m(52,0,2),2,'ridge df');close(m(53,2,1),0,'LASSO threshold');close(m(57,.5,0),-5,'standardisation');close(m(57,.5,1),Math.sqrt(16/11),'SE');close(m(58,8,1),2.5,'within slope');close(m(60,0,0),0,'calibration mean');
const f=fit([0,1,2,3],[1,3,4,9],[4,4,1,1]);close(f.b,2.348314606741573,'WLS slope');
console.log(JSON.stringify({experiments:LABS.length,modules:modules.size,sliderStates:states,numericalIdentityChecks:'PASS'}));

} finally { fs.rmSync(tmp,{recursive:true,force:true}); }
