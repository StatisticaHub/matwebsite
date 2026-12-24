import Link from "next/link";

const founders = [
  {
    id: "rahul",
    initials: "R",
    name: "Rahul",
    role: "Founder & Academic Lead",
    specialism: "Statistics, Biostatistics & Data Science",
    education: [
      "MSc Medical Statistics & Health Data Science — University of Bristol",
      "MSc Statistics — IIT Kanpur",
    ],
    summary: "Rahul leads quantitative education, connecting mathematical statistics with statistical modelling, data science and health research.",
    biography: "His postgraduate training combines statistical theory with methods for medical research. His research explored epigenome-wide associations using longitudinal cohort data, with an emphasis on reproducible statistical analysis. His teaching connects mathematical derivations, practical R analysis and the interpretation of statistical findings.",
    teaching: "Work from the statistical question to assumptions, derivation, computation and interpretation.",
    topics: ["Statistical inference", "Regression & modelling", "Biostatistics", "Survival analysis", "Data science & machine learning", "R & reproducible research"],
  },
  {
    id: "mrinalini-gupta",
    initials: "MG",
    name: "Mrinalini Gupta",
    role: "Co-Founder & Academic Lead",
    specialism: "Bioinformatics, Biotechnology & Botany",
    education: [
      "MSc Bioinformatics — University of Bristol",
      "Postgraduate studies in Botany",
    ],
    summary: "Mrinalini leads life sciences education, bringing together molecular and plant biology with computational approaches to biological data.",
    biography: "Her postgraduate background in botany and bioinformatics connects biological mechanisms with computational analysis. Her teaching emphasises molecular biology, genomic data interpretation and bioinformatics workflows, helping learners understand why a method is used as well as how to apply it.",
    teaching: "Connect biological questions with experimental context, data processing and scientific interpretation.",
    topics: ["Molecular biology", "Genomics & transcriptomics", "Bioinformatics workflows", "Biotechnology", "Plant biology & botany", "Biological data analysis"],
  },
];

export default function MatFounders({ detailed = false }: { detailed?: boolean }) {
  return (
    <div className={`mat2-founder-grid mat-a033-founders${detailed ? " mat-a033-detailed" : ""}`}>
      {founders.map((founder) => (
        <article className="mat2-founder" key={founder.id} id={detailed ? founder.id : undefined} aria-labelledby={`${detailed ? "profile" : "lead"}-${founder.id}`}>
          <span className="mat2-founder-mark" aria-hidden="true">{founder.initials}</span>
          <div className="mat2-founder-body">
            <h3 id={`${detailed ? "profile" : "lead"}-${founder.id}`}>{founder.name}</h3>
            <p className="mat2-role">{founder.role}</p>
            <p className="mat2-founder-specialism">{founder.specialism}</p>
            <h4 className="mat-a033-qualification-label">Academic qualifications</h4>
            <ul className="mat2-founder-education" aria-label="Academic background">
              {founder.education.map((qualification) => <li key={qualification}>{qualification}</li>)}
            </ul>
            <p>{founder.summary}</p>
            {detailed ? (
              <>
                <p>{founder.biography}</p>
                <h4 className="mat2-founder-focus">Teaching approach</h4>
                <p>{founder.teaching}</p>
                <h4 className="mat2-founder-focus">Academic focus</h4>
                <ul className="mat2-founder-topics">
                  {founder.topics.map((topic) => <li key={topic}>{topic}</li>)}
                </ul>
              </>
            ) : (
              <Link className="mat2-text-link" href={`/about#${founder.id}`}>Read {founder.name === "Rahul" ? "Rahul’s" : "Mrinalini’s"} academic profile <span aria-hidden="true">↗</span></Link>
            )}
          </div>
        </article>
      ))}
    </div>
  );
}
