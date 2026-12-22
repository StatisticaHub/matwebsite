import Link from "next/link";

const founders = [
  {
    id: "rahul",
    initials: "R",
    name: "Rahul",
    role: "Founder & Academic Lead",
    specialism: "Statistics & Biostatistics",
    education: [
      "MSc Medical Statistics & Health Data Science — University of Bristol",
      "MSc Statistics — IIT Kanpur",
    ],
    summary: "Rahul leads MAT’s quantitative education, bringing together mathematical reasoning, statistical theory and applied health data analysis.",
    biography: "His academic training combines rigorous statistical foundations with practical methods for medical research. His postgraduate research explored epigenome-wide associations using longitudinal cohort data, with an emphasis on reproducible statistical analysis. At MAT, his teaching approach connects first principles with worked examples, interpretation and real research applications.",
    topics: ["Statistical inference", "Regression & modelling", "Biostatistics", "Survival analysis", "R & reproducible research"],
  },
  {
    id: "mrinalini-gupta",
    initials: "MG",
    name: "Mrinalini Gupta",
    role: "Co-Founder & Academic Lead",
    specialism: "Bioinformatics & Biotechnology",
    education: [
      "Postgraduate education in Bioinformatics — University of Bristol",
      "Academic background in Botany",
    ],
    summary: "Mrinalini leads MAT’s life sciences education, connecting biological understanding with computational methods and practical data analysis.",
    biography: "Her academic background spans botany and bioinformatics, bringing together biological foundations and computational approaches to studying living systems. At MAT, her teaching approach emphasises understanding biological mechanisms, interpreting scientific data and developing confidence with bioinformatics workflows. Her focus is on helping learners connect molecular and genomic concepts with practical analysis.",
    topics: ["Molecular biology", "Genomics & transcriptomics", "Bioinformatics workflows", "Biotechnology", "Biological data analysis"],
  },
];

export default function MatFounders({ detailed = false }: { detailed?: boolean }) {
  return (
    <div className="mat2-founder-grid">
      {founders.map((founder) => (
        <article className="mat2-founder" key={founder.id} id={detailed ? founder.id : undefined}>
          <span className="mat2-founder-mark" aria-hidden="true">{founder.initials}</span>
          <div className="mat2-founder-body">
            <h3>{founder.name}</h3>
            <p className="mat2-role">{founder.role}</p>
            <p className="mat2-founder-specialism">{founder.specialism}</p>
            <ul className="mat2-founder-education" aria-label="Academic background">
              {founder.education.map((qualification) => <li key={qualification}>{qualification}</li>)}
            </ul>
            <p>{founder.summary}</p>
            {detailed ? (
              <>
                <p>{founder.biography}</p>
                <h4 className="mat2-founder-focus">Academic focus</h4>
                <ul className="mat2-founder-topics">
                  {founder.topics.map((topic) => <li key={topic}>{topic}</li>)}
                </ul>
              </>
            ) : (
              <Link className="mat2-text-link" href={`/about#${founder.id}`}>Read academic profile <span aria-hidden="true">↗</span></Link>
            )}
          </div>
        </article>
      ))}
    </div>
  );
}
