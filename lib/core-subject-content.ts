// Public editorial catalogue; these are potential tutoring topics, not published courses.
export const coreSubjectContent: Record<string, {
  headline: string;
  introduction: string;
  areas: { title: string; detail: string }[];
  outcomes: string[];
}> = {
  statistics: {
    headline: "Reason with data and uncertainty.",
    introduction: "Understand statistical theory, choose suitable methods and interpret results. Develop practical skills in R, SPSS or Stata alongside the mathematics behind the analysis.",
    areas: [
      { title: "Probability & distributions", detail: "Random variables, conditional probability, common distributions, expectation, variance and limit theorems." },
      { title: "Statistical inference", detail: "Sampling distributions, estimation, likelihood, confidence intervals, hypothesis testing and statistical power." },
      { title: "Regression & experimental design", detail: "Linear and logistic regression, generalised linear models, ANOVA, factorial designs and diagnostics." },
      { title: "Bayesian & computational statistics", detail: "Prior and posterior distributions, Bayesian inference, simulation, Monte Carlo methods and resampling." },
      { title: "Multivariate & time-series analysis", detail: "Principal components, factor analysis, clustering, autocorrelation and forecasting foundations." },
      { title: "Statistical software & research", detail: "R, SPSS, Stata, exploratory analysis, reproducible reporting and interpretation of uncertainty." },
    ],
    outcomes: ["Explain why a statistical method is appropriate.", "Work through calculations and model assumptions independently.", "Interpret software output and communicate uncertainty."],
  },
  mathematics: {
    headline: "Build understanding from first principles.",
    introduction: "Develop mathematical intuition through definitions, derivations and carefully worked problems, from school-level foundations and adult resit preparation to applied university mathematics.",
    areas: [
      { title: "Algebra, functions & trigonometry", detail: "Equations, inequalities, polynomials, logarithms, exponentials, graphs and trigonometric identities." },
      { title: "Calculus & analysis", detail: "Limits, differentiation, integration, multivariable calculus, sequences, series and real analysis foundations." },
      { title: "Linear algebra", detail: "Vectors, matrices, linear systems, vector spaces, orthogonality, eigenvalues and eigenvectors." },
      { title: "Differential equations", detail: "Ordinary differential equations, systems, initial conditions and mathematical modelling." },
      { title: "Discrete mathematics & probability", detail: "Logic, sets, combinatorics, proof techniques, graphs and probability foundations." },
      { title: "Numerical methods & optimisation", detail: "Approximation, root finding, numerical integration, constrained optimisation and computational methods." },
    ],
    outcomes: ["Connect definitions and results to problem-solving methods.", "Construct clear, justified mathematical arguments.", "Recognise which techniques apply to unfamiliar problems."],
  },
  "data-science": {
    headline: "Turn data into reliable insights.",
    introduction: "Develop practical and statistical understanding of the full data science workflow, from programming and data preparation to model evaluation and reproducible communication.",
    areas: [
      { title: "Programming & data handling", detail: "Python, R, SQL, pandas, data structures, functions, cleaning, joins and missing values." },
      { title: "Exploratory analysis & visualisation", detail: "Summary statistics, distributions, ggplot2, Matplotlib, visual reasoning and communicating results." },
      { title: "Supervised machine learning", detail: "Regression, classification, decision trees, random forests, boosting and feature engineering." },
      { title: "Unsupervised learning", detail: "Clustering, principal component analysis, dimension reduction and exploratory pattern discovery." },
      { title: "Model evaluation & responsible AI", detail: "Train/test splits, cross-validation, tuning, metrics, calibration, overfitting, bias and model interpretation." },
      { title: "Reproducible data projects", detail: "Notebooks, Git, structured workflows, documentation and research-oriented data science projects." },
    ],
    outcomes: ["Build understandable, reproducible data workflows.", "Evaluate models on appropriate held-out data.", "Explain results, limitations and practical trade-offs."],
  },
  biostatistics: {
    headline: "Make sense of evidence in health research.",
    introduction: "Connect statistical reasoning with clinical, epidemiological and biological questions. Learn to evaluate study designs, analyse health data and interpret findings responsibly.",
    areas: [
      { title: "Epidemiology & study design", detail: "Cohort, case-control and cross-sectional studies, measures of association, bias and confounding." },
      { title: "Clinical trials & sample size", detail: "Randomisation, endpoints, allocation, power, sample size, analysis populations and interpretation." },
      { title: "Survival & event-history analysis", detail: "Censoring, Kaplan–Meier curves, log-rank tests, Cox models and proportional hazards." },
      { title: "Longitudinal & missing data", detail: "Repeated measurements, mixed models, missing-data mechanisms, multiple imputation and sensitivity analysis." },
      { title: "Causal inference & evidence synthesis", detail: "Causal diagrams, confounding adjustment, systematic reviews, meta-analysis and heterogeneity." },
      { title: "Health prediction & statistical computing", detail: "Diagnostic accuracy, prediction modelling, calibration, validation, analysis plans and R/Stata workflows." },
    ],
    outcomes: ["Relate study design to the research question.", "Choose and explain appropriate methods for health data.", "Interpret effect estimates, uncertainty and limitations."],
  },
  bioinformatics: {
    headline: "Connect biological questions with computation.",
    introduction: "Learn how biological data are processed, analysed and interpreted. Develop the reasoning behind genomic workflows alongside practical computational skills.",
    areas: [
      { title: "Sequences & comparative genomics", detail: "Biological databases, sequence alignment, BLAST, genome annotation and phylogenetic foundations." },
      { title: "Next-generation sequencing", detail: "FASTQ files, quality control, alignment, mapping metrics, variants and workflow interpretation." },
      { title: "Transcriptomics", detail: "RNA-seq counts, normalisation, differential expression, enrichment analysis and visualisation." },
      { title: "Single-cell & multi-omics", detail: "Single-cell quality control, clustering, annotation, epigenomics and integration concepts." },
      { title: "Statistical genetics & systems biology", detail: "Association analysis, multiple testing, pathways, gene regulation and biological networks." },
      { title: "Computational workflows", detail: "R, Bioconductor, Python, Perl, Linux, reproducible pipelines and high-performance computing foundations." },
    ],
    outcomes: ["Explain the purpose and assumptions of each analysis step.", "Understand and troubleshoot computational workflows.", "Connect statistical findings with biological questions."],
  },
  biotechnology: {
    headline: "Understand the science behind biological innovation.",
    introduction: "Explore molecular, cellular and plant biology and the experimental principles used to investigate them, with an emphasis on scientific reasoning and interpretation.",
    areas: [
      { title: "Molecular biology & genetics", detail: "DNA, RNA, replication, transcription, translation, inheritance and gene regulation." },
      { title: "Cell biology & biochemistry", detail: "Cell structure, signalling, proteins, enzymes, metabolism and cellular processes." },
      { title: "Plant biology & botany", detail: "Plant anatomy, physiology, photosynthesis, development, genetics and plant biotechnology foundations." },
      { title: "Recombinant DNA & molecular methods", detail: "Concepts of cloning, vectors, PCR, qPCR, electrophoresis and gene-editing principles." },
      { title: "Applied biotechnology", detail: "Microbial, plant and medical biotechnology concepts, bioprocessing foundations and biological products." },
      { title: "Experimental design & interpretation", detail: "Controls, replication, experimental measurements, biological variation and critical interpretation of evidence." },
    ],
    outcomes: ["Explain molecular and cellular mechanisms clearly.", "Relate experimental techniques to their scientific purpose.", "Evaluate biological evidence and recognise limitations."],
  },
};
