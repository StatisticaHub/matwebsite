"use client";

import { useState } from "react";
import Link from "next/link";
import { coreSubjects } from "@/lib/tutoring-data";

const details: Record<string, { description: string; topics: string[] }> = {
  statistics: { description: "Build a firm grounding in statistical theory, then apply it to modelling, inference and data analysis.", topics: ["Probability & inference", "Regression & modelling", "Bayesian statistics", "Statistical computing"] },
  mathematics: { description: "Develop the mathematical reasoning and problem-solving skills behind quantitative degrees.", topics: ["Calculus", "Linear algebra", "Differential equations", "Mathematical analysis"] },
  biostatistics: { description: "Understand the statistical methods used to answer questions in medicine, epidemiology and health research.", topics: ["Epidemiology", "Clinical trials", "Survival analysis", "Longitudinal data"] },
  bioinformatics: { description: "Connect biological questions with computational tools and reproducible analysis of molecular data.", topics: ["Genomics", "RNA sequencing", "Sequence analysis", "Computational biology"] },
  biotechnology: { description: "Explore the molecular and cellular mechanisms that underpin modern biological research and biotechnology.", topics: ["Molecular biology", "Genetics", "Cell biology", "Experimental design"] },
};

export default function MatHeroArt() {
  const [selected, setSelected] = useState(0);
  const subject = coreSubjects[selected];
  const detail = details[subject.slug];
  return (
    <div className="mat-home-explorer" aria-label="Explore our academic subjects">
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
          <h3>{subject.name}</h3>
          <p>{detail.description}</p>
          <ul aria-label="Topics">{detail.topics.map(topic => <li key={topic}>{topic}</li>)}</ul>
          <div className="mat2-actions">
            <Link href={`/subjects/${subject.slug}`} className="mat2-primary">Explore {subject.name}<span aria-hidden="true">↗</span></Link>
            <Link href={`/find-a-tutor?subject=${encodeURIComponent(subject.name)}#tutoring-enquiry`} className="mat2-secondary">Request tutoring</Link>
          </div>
        </div>
      </div>
    </div>
  );
}
