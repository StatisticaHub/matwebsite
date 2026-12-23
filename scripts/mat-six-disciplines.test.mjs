import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { runInNewContext } from 'node:vm';
const ts = createRequire(import.meta.url)('typescript');
const read = p => readFileSync(new URL('../'+p, import.meta.url),'utf8');
function load(path, imports={}) {
  const exports={};
  runInNewContext(ts.transpileModule(read(path), {compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022,jsx:ts.JsxEmit.ReactJSX}}).outputText,{exports,require(name){assert.ok(Object.hasOwn(imports,name),name);return imports[name];}});
  return exports;
}
const catalogue=load('lib/tutoring-data.ts');
const editorial=load('lib/core-subject-content.ts');
const slugs=['statistics','mathematics','data-science','biostatistics','bioinformatics','biotechnology'];
test('six core subjects, legacy routes retained, no duplicate slugs',()=>{
  assert.deepEqual(Array.from(catalogue.coreSubjectSlugs),slugs);
  assert.equal(new Set(catalogue.subjects.map(s=>s.slug)).size,catalogue.subjects.length);
  assert.ok(catalogue.subjects.some(s=>s.slug==='physics'));
});
for(const slug of slugs) test(`${slug} has six distinct detailed areas`,()=>{
  const content=editorial.coreSubjectContent[slug];
  assert.equal(content.areas.length,6);
  assert.equal(new Set(content.areas.map(a=>a.title)).size,6);
  assert.ok(content.areas.every(a=>a.detail.length>40));
  assert.ok(content.outcomes.length>=3);
});
function jsx(type,props){return {type,props:props??{}};}
function* walk(node){if(Array.isArray(node)){for(const item of node)yield* walk(item);return;}if(!node||typeof node!=='object')return;yield node;yield* walk(node.props?.children);}
for(const [index,slug] of slugs.entries()) test(`interactive ${slug} selection renders matching topics and links`,()=>{
  let selected;
  const {default:Explorer}=load('components/MatHeroArt.tsx',{'react':{useState:()=>[index,n=>{selected=n;}]},'react/jsx-runtime':{jsx,jsxs:jsx},'next/link':{default:'link'},'@/lib/tutoring-data':catalogue,'@/lib/core-subject-content':editorial});
  const nodes=[...walk(Explorer())];
  const buttons=nodes.filter(n=>n.type==='button');
  assert.equal(buttons.length,6);
  assert.equal(buttons.filter(n=>n.props['aria-pressed']).length,1);
  assert.equal(buttons[index].props['aria-pressed'],true);
  buttons[(index+1)%6].props.onClick();assert.equal(selected,(index+1)%6);
  assert.ok(nodes.some(n=>n.props?.href===`/subjects/${slug}`));
  assert.deepEqual(nodes.filter(n=>n.type==='li').map(n=>n.props.children),Array.from(editorial.coreSubjectContent[slug].areas,a=>a.title));
  const diagram=nodes.find(n=>typeof n.type==='function'&&n.props.slug===slug);
  assert.ok(diagram);
  assert.ok([...walk(diagram.type(diagram.props))].some(n=>n.type==='svg'&&n.props['aria-hidden']==='true'));
});
test('Data Science courses and parent interest use existing identifiers and minimal fields',()=>{
  const {courseArea}=load('lib/public-course-catalogue.ts');
  assert.equal(courseArea('DS-UG-101').label,'Data Science');
  const {parseParentInterest}=load('lib/parent-interest.ts');
  const result=parseParentInterest({email:'parent@example.com',country:'United Kingdom',subject:'Data Science',level:'Secondary school',ageBand:'13–15',adultGuardian:'yes',contactPermission:'yes',childName:'not collected'});
  assert.equal(result.subject,'Data Science');assert.equal(Object.hasOwn(result,'childName'),false);
  assert.match(read('scripts/sql/mat-parent-interest-setup.sql'),/subject IN \([^)]*'Data Science'/);
});
test('public subject and founder update does not enable child admissions',()=>{
  assert.match(read('app/page.tsx'),/Live tutoring for adults aged 18\+/);
  assert.match(read('lib/parent-interest-config.ts'),/MAT_PARENT_INTEREST_ENABLED === 'true'/);
  assert.match(read('components/MatFounders.tsx'),/MSc Medical Statistics & Health Data Science — University of Bristol/);
  assert.match(read('components/MatFounders.tsx'),/MSc Statistics — IIT Kanpur/);
  assert.match(read('components/MatFounders.tsx'),/MSc Bioinformatics — University of Bristol/);
  assert.match(read('components/MatFounders.tsx'),/Postgraduate studies in Botany/);
});
