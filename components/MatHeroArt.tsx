"use client";

import { useState } from "react";
import Link from "next/link";
import { coreSubjects } from "@/lib/tutoring-data";
import { coreSubjectContent } from "@/lib/core-subject-content";

const illustrations = {
  statistics: { label: "Probability & uncertainty", note: "Distribution · Inference · Variation" },
  mathematics: { label: "Mathematical relationships", note: "Functions · Vectors · Structure" },
  "data-science": { label: "Learning from data", note: "Features · Models · Evaluation" },
  biostatistics: { label: "Evidence over time", note: "Survival · Risk · Health outcomes" },
  bioinformatics: { label: "Patterns in molecular data", note: "Genomics · Expression · Analysis" },
  biotechnology: { label: "From molecules to living systems", note: "Cells · Genes · Plant biology" },
} as const;
type SubjectSlug = keyof typeof illustrations;

// Lightweight schematic illustrations, not empirical results or externally loaded images.
function SubjectIllustration({ slug }: { slug: SubjectSlug }) {
  const point = [ [48,150],[72,136],[89,151],[108,118],[128,125],[148,100],[168,109],[190,73],[212,83],[237,52],[262,65],[284,38] ];
  return <svg className="mat-subject-illustration" viewBox="0 0 360 190" aria-hidden="true" focusable="false">
    <g stroke="#c8d8cc" strokeWidth=".7" fill="none" opacity=".65">{[35,75,115,155].map(y=><path key={y} d={`M24 ${y}H336`}/>)}{[60,120,180,240,300].map(x=><path key={x} d={`M${x} 16V170`}/>)}</g>
    {slug === "statistics" && <g><path d="M30 157 C80 157 96 150 119 116 S151 27 180 27 S216 73 241 116 S280 157 330 157Z" fill="#b9d4c5" opacity=".72"/><path d="M30 157 C80 157 96 150 119 116 S151 27 180 27 S216 73 241 116 S280 157 330 157" stroke="#0c5b50" strokeWidth="2.7" fill="none"/><path d="M180 27V157M125 109V157M235 109V157" stroke="#5a8076" strokeDasharray="4 5" fill="none"/><path d="M28 158H332" stroke="#102f36"/><text x="180" y="177" textAnchor="middle" fill="#425b5b" fontSize="10">μ</text></g>}
    {slug === "mathematics" && <g fill="none"><path d="M35 145H330M180 14V172" stroke="#698b81"/><path d="M35 145Q105 28 180 145T325 145" stroke="#0c5b50" strokeWidth="2.6"/><path d="M75 145L180 49L285 145Z" stroke="#aa8150" strokeWidth="1.8" fill="#d9c9a5" fillOpacity=".26"/><path d="M180 49V145" stroke="#aa8150" strokeDasharray="4 4"/><circle cx="180" cy="49" r="4" fill="#0c5b50" stroke="none"/><text x="319" y="160" fill="#425b5b" fontSize="10">x</text><text x="187" y="23" fill="#425b5b" fontSize="10">y</text></g>}
    {slug === "data-science" && <g><path d="M35 160L310 30" stroke="#0c5b50" strokeWidth="2.4" fill="none"/><path d="M35 174L310 48M35 146L310 12" stroke="#779b8c" strokeDasharray="4 5" fill="none"/>{point.map(([x,y],i)=><circle key={i} cx={x} cy={y} r="5" fill={i%3===0?"#aa8150":"#0c5b50"} fillOpacity=".85"/>)}<path d="M29 16V170H334" stroke="#698b81" fill="none"/></g>}
    {slug === "biostatistics" && <g fill="none"><path d="M35 23V165H332" stroke="#698b81"/><path d="M35 37H83V48H128V64H168V77H213V101H255V113H309V130H330" stroke="#0c5b50" strokeWidth="2.8"/><path d="M35 37H72V59H106V80H150V105H195V123H242V139H286V151H330" stroke="#aa8150" strokeWidth="2.5" strokeDasharray="7 3"/>{[[83,48],[168,77],[255,113],[106,80],[242,139]].map(([x,y],i)=><path key={i} d={`M${x-3} ${y}H${x+3}M${x} ${y-3}V${y+3}`} stroke="#425b5b"/>)}<text x="180" y="181" textAnchor="middle" fill="#425b5b" fontSize="10">Time</text></g>}
    {slug === "bioinformatics" && <g>{Array.from({length:7},(_,r)=>Array.from({length:12},(_,c)=>{const v=(r*17+c*7+r*c*3)%11;return <rect key={`${r}-${c}`} x={49+c*23} y={24+r*20} width="19" height="16" rx="1.5" fill={v<3?"#d0dfd4":v<6?"#79aa95":v<9?"#267568":"#b38a55"}/>;}))}<path d="M34 30H27V83H34M34 90H19V151H34" stroke="#698b81" fill="none"/><path d="M50 171H318" stroke="#698b81"/></g>}
    {slug === "biotechnology" && <g><ellipse cx="180" cy="95" rx="125" ry="70" fill="#dce8d9" stroke="#0c5b50" strokeWidth="2"/><ellipse cx="180" cy="95" rx="116" ry="61" fill="none" stroke="#8fae99"/><circle cx="180" cy="95" r="36" fill="#a6c8b6" stroke="#0c5b50" strokeWidth="1.7"/><path d="M166 70C201 84 157 105 194 119M194 70C159 84 203 105 166 119" stroke="#0c5b50" strokeWidth="2" fill="none"/>{[[75,93],[107,58],[250,65],[278,108],[109,132],[234,132]].map(([x,y],i)=><g key={i} transform={`translate(${x} ${y}) rotate(${i*29})`}><ellipse rx="13" ry="7" fill="#c8b68b" stroke="#9b794c"/><path d="M-8 0Q-4 -5 0 0T8 0" fill="none" stroke="#9b794c"/></g>)}</g>}
  </svg>;
}

export default function MatHeroArt() {
  const [selected, setSelected] = useState(0);
  const subject = coreSubjects[selected];
  const detail = coreSubjectContent[subject.slug];
  const illustration = illustrations[subject.slug as SubjectSlug];
  return (
    <div className="mat-home-explorer mat-discipline-atlas" aria-label="Explore our academic subjects">
      <div className="mat-home-subject-list" role="group" aria-label="Choose a subject">
        {coreSubjects.map((item, index) => (
          <button key={item.slug} type="button" aria-pressed={index === selected} aria-controls="mat-home-subject-detail" onClick={() => setSelected(index)}>
            <span className="mat-home-subject-number" aria-hidden="true">{String(index + 1).padStart(2, "0")}</span>
            <span>{item.name}</span>
            <span className="mat-home-subject-arrow" aria-hidden="true">↗</span>
          </button>
        ))}
      </div>
      <div id="mat-home-subject-detail" className="mat-home-subject-detail" aria-live="polite">
        <div key={subject.slug} className="mat-home-subject-content">
          <div className="mat-atlas-visual" aria-hidden="true">
            <div className="mat-atlas-visual-label"><span>Discipline {String(selected + 1).padStart(2, "0")} / {String(coreSubjects.length).padStart(2, "0")}</span><span>Scientific schematic</span></div>
            <SubjectIllustration slug={subject.slug as SubjectSlug}/>
            <div className="mat-atlas-visual-caption"><strong>{illustration.label}</strong><span>{illustration.note}</span></div>
          </div>
          <h3>{subject.name}</h3>
          <p>{subject.short} Explore topics subject to suitable tutor availability.</p>
          <ul aria-label="Topics">{detail.areas.map(area => <li key={area.title}>{area.title}</li>)}</ul>
          <div className="mat2-actions">
            <Link href={`/subjects/${subject.slug}`} className="mat2-primary">Explore {subject.name}<span aria-hidden="true">↗</span></Link>
            <Link href={`/find-a-tutor?subject=${encodeURIComponent(subject.name)}#tutoring-enquiry`} className="mat2-secondary">Request tutoring</Link>
          </div>
        </div>
      </div>
    </div>
  );
}
