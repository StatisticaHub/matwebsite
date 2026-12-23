import AcademicMarkdown from "@/components/AcademicMarkdown";
import { probabilityStudyExamples } from "@/lib/mat-probability-presentation";
import styles from "./AcademicCourseStudyVisual.module.css";

// Only plot comparable quantities. All other lessons use labelled examples or mappings.
const chartNumbers = new Set([2,3,11,12,13,20,21,22,23,24,25,31,39,41,44]);
function numeric(value:string):number {
  const fraction=value.match(/^(\d+)\/(\d+)$/);
  return fraction ? Number(fraction[1])/Number(fraction[2]) : Number(value);
}
export default function AcademicCourseStudyVisual({lessonTitle}:{lessonTitle:string}) {
  const example=probabilityStudyExamples[lessonTitle];
  if(!example) return null;
  const values=example.rows.map(row=>numeric(row[1]));
  const showChart=chartNumbers.has(example.number)&&values.every(x=>Number.isFinite(x)&&x>=0)&&Math.max(...values)>0;
  const max=showChart?Math.max(...values):1;
  return <section className={styles.study} aria-label={`Visual study example: ${example.heading}`}>
    <div className={styles.eyebrow}>Visual study guide · Lesson {example.number}</div>
    <h2>{example.heading}</h2>
    <p>{example.description}</p>
    {example.number===10 ? <figure className={styles.mapping}>
      <figcaption>Outcomes mapped to the number of heads</figcaption>
      <div className={styles.mapHead}><span>Outcome ω</span><span>Map X</span><span>Value x</span></div>
      {[["TT","0"],["HT","1"],["TH","1"],["HH","2"]].map(([outcome,value])=><div className={styles.mapRow} key={outcome}><span>{outcome}</span><span aria-hidden="true">→</span><strong>{value}</strong></div>)}
      <p>Two outcomes map to 1, giving probability 2/4.</p>
    </figure> : <dl className={showChart?styles.chart:styles.rows} aria-label={showChart?"Illustrative values, bars scaled to the largest displayed value":"Illustrative quantities"}>
      {example.rows.map(([label,value],i)=><div key={`${i}-${label}`}><dt>{label}</dt><dd>{showChart&&<span className={styles.track} aria-hidden="true"><span style={{width:`${100*values[i]/max}%`}}/></span>}<strong>{value}</strong></dd></div>)}
    </dl>}
    {showChart&&<p className={styles.caption}>Bar lengths are relative to the largest displayed value; the exact values are labelled.</p>}
    <div className={styles.formula}><span>Mathematical connection</span><AcademicMarkdown content={`$$\n${example.formula}\n$$`}/></div>
    <details className={styles.check}><summary>Test your understanding</summary><p>{example.question}</p><details><summary>Reveal explanation</summary><p>{example.answer}</p></details></details>
  </section>;
}
