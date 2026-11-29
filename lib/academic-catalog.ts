export type AcademicLevel =
  | "undergraduate"
  | "postgraduate";

export type AcademicCoursePlan = {
  code: string;
  title: string;
  purpose: string;
  minimumLessons: number;
  targetLessons: string;
};

export type AcademicSubjectPlan = {
  key:
    | "statistics"
    | "medical-statistics"
    | "mathematics"
    | "bioinformatics"
    | "data-science";
  name: string;
  description: string;
  undergraduate: AcademicCoursePlan[];
  postgraduate: AcademicCoursePlan[];
};

function course(
  code: string,
  title: string,
  purpose: string,
  targetLessons = "36–48",
): AcademicCoursePlan {
  return {
    code,
    title,
    purpose,
    minimumLessons: 30,
    targetLessons,
  };
}

export const academicSubjectPlans: AcademicSubjectPlan[] = [
  {
    key: "statistics",
    name: "Statistics",
    description:
      "Mathematical, computational and applied statistical training from undergraduate foundations through advanced postgraduate practice.",
    undergraduate: [
      course("STAT-UG-101", "Probability & Random Variables", "Probability foundations, random variables, distributions, expectation, transformations and limit ideas."),
      course("STAT-UG-102", "Statistical Thinking & Data Analysis", "Data-generating processes, exploratory analysis, uncertainty, study design and statistical reasoning."),
      course("STAT-UG-201", "Statistical Inference", "Estimation, likelihood, confidence intervals, hypothesis testing and foundational asymptotic reasoning.", "40–50"),
      course("STAT-UG-202", "Linear Models & Regression", "Least squares, multiple regression, inference, diagnostics, model criticism and computational practice.", "44–52"),
      course("STAT-UG-203", "Statistical Computing & Simulation", "R/Python statistical workflows, simulation, numerical methods, reproducibility and computational diagnostics."),
      course("STAT-UG-301", "Experimental Design", "Randomisation, blocking, factorial designs, ANOVA structures, power and design-based reasoning."),
      course("STAT-UG-302", "Stochastic Processes", "Markov chains, Poisson processes, renewal ideas and stochastic modelling."),
      course("STAT-UG-303", "Statistical Learning", "Prediction, regularisation, resampling, trees, ensembles and principled model assessment.", "40–50"),
      course("STAT-UG-304", "Time Series", "Dependence, stationarity, ARIMA-style models, forecasting and time-domain diagnostics."),
    ],
    postgraduate: [
      course("STAT-PG-501", "Advanced Probability", "Measure-aware probability, convergence, conditional expectation and advanced stochastic reasoning.", "40–50"),
      course("STAT-PG-502", "Advanced Statistical Inference", "Likelihood theory, estimating equations, asymptotics, optimality and modern inferential principles.", "42–52"),
      course("STAT-PG-503", "Advanced Regression & Linear Models", "Linear model theory, estimability, misspecification, robust inference, numerical stability and advanced diagnostics.", "44–54"),
      course("STAT-PG-504", "Bayesian Statistics", "Bayesian modelling, prior construction, posterior computation, model checking and decision reasoning.", "40–50"),
      course("STAT-PG-505", "Computational Statistics", "Monte Carlo, optimisation, resampling, numerical linear algebra and reproducible computational inference."),
      course("STAT-PG-506", "Causal Inference", "Potential outcomes, DAGs, identification, adjustment, weighting, matching and sensitivity analysis.", "42–52"),
      course("STAT-PG-507", "Multivariate Statistics", "Multivariate distributions, dimension reduction, covariance structure and multivariate modelling."),
      course("STAT-PG-508", "High-Dimensional & Modern Statistics", "Regularisation, sparsity, high-dimensional inference and modern statistical learning theory."),
    ],
  },
  {
    key: "medical-statistics",
    name: "Medical Statistics",
    description:
      "Biostatistical methodology, clinical research design and health-data interpretation for tutors, AI teaching and future student delivery.",
    undergraduate: [
      course("MEDSTAT-UG-101", "Foundations of Medical Statistics", "Clinical data types, uncertainty, estimation, testing, effect measures and interpretation."),
      course("MEDSTAT-UG-102", "Epidemiology for Quantitative Health Science", "Measures of disease, study designs, bias, confounding and epidemiological reasoning."),
      course("MEDSTAT-UG-201", "Regression for Health Data", "Linear, logistic and count regression with health-focused interpretation and diagnostics.", "40–48"),
      course("MEDSTAT-UG-202", "Clinical Study Design", "Observational studies, trials, sampling, endpoints, power and protocol-aware statistical thinking."),
      course("MEDSTAT-UG-301", "Introduction to Survival Analysis", "Censoring, Kaplan–Meier methods, log-rank testing and Cox regression foundations."),
      course("MEDSTAT-UG-302", "Longitudinal & Repeated Measures Data", "Repeated observations, correlation structures, mixed-model foundations and interpretation."),
    ],
    postgraduate: [
      course("MEDSTAT-PG-501", "Clinical Trials", "Trial design, randomisation, estimands, sample size, analysis principles and reporting.", "44–54"),
      course("MEDSTAT-PG-502", "Advanced Survival Analysis", "Cox modelling, time-varying effects, competing risks, flexible survival models and diagnostics.", "42–52"),
      course("MEDSTAT-PG-503", "Longitudinal & Multilevel Models", "Mixed models, hierarchical data, repeated measures, missingness and model interpretation."),
      course("MEDSTAT-PG-504", "Evidence Synthesis & Meta-analysis", "Systematic evidence structures, fixed/random effects, heterogeneity, bias and advanced synthesis."),
      course("MEDSTAT-PG-505", "Genetic & Molecular Epidemiology", "Genetic association, high-dimensional omics, confounding, multiplicity and interpretation."),
      course("MEDSTAT-PG-506", "Pharmacoepidemiology & Real-World Evidence", "Target populations, exposure design, causal bias, longitudinal records and real-world inference."),
      course("MEDSTAT-PG-507", "Missing Data in Health Research", "Missingness mechanisms, multiple imputation, sensitivity analysis and reporting."),
      course("MEDSTAT-PG-508", "Advanced Health Data Science", "Prediction, validation, calibration, transportability and responsible modelling in clinical data."),
    ],
  },
  {
    key: "mathematics",
    name: "Mathematics",
    description:
      "Core pure and applied mathematics needed for rigorous quantitative teaching and advanced statistics/data science.",
    undergraduate: [
      course("MATH-UG-101", "Calculus I", "Limits, differentiation, integration and mathematical problem solving."),
      course("MATH-UG-102", "Linear Algebra", "Vector spaces, matrices, linear maps, eigenstructure and geometric reasoning.", "40–48"),
      course("MATH-UG-201", "Multivariable Calculus", "Partial derivatives, gradients, multiple integrals and vector calculus."),
      course("MATH-UG-202", "Real Analysis", "Rigorous limits, continuity, sequences, series, differentiation and integration.", "42–52"),
      course("MATH-UG-203", "Differential Equations", "Ordinary differential equations, systems, stability and modelling."),
      course("MATH-UG-301", "Numerical Methods", "Approximation, numerical linear algebra, root finding, integration and error analysis."),
      course("MATH-UG-302", "Optimisation", "Unconstrained and constrained optimisation, convexity and computational methods."),
      course("MATH-UG-303", "Discrete Mathematics", "Logic, combinatorics, graphs, recurrences and proof strategies."),
    ],
    postgraduate: [
      course("MATH-PG-501", "Measure Theory", "Measure, integration, convergence theorems and foundations for advanced probability."),
      course("MATH-PG-502", "Functional Analysis", "Normed spaces, Hilbert spaces, operators and infinite-dimensional reasoning."),
      course("MATH-PG-503", "Advanced Linear Algebra & Matrix Analysis", "Spectral theory, decompositions, matrix norms, perturbation and numerical consequences."),
      course("MATH-PG-504", "Convex Analysis & Optimisation", "Convex sets/functions, duality, KKT theory and modern optimisation algorithms."),
      course("MATH-PG-505", "Advanced Numerical Analysis", "Stability, conditioning, approximation theory and numerical algorithms."),
      course("MATH-PG-506", "Partial Differential Equations", "Classical PDEs, weak formulations, analytical techniques and applications."),
    ],
  },
  {
    key: "bioinformatics",
    name: "Bioinformatics",
    description:
      "Computational biology, omics analysis and reproducible biological data science from foundations to advanced research workflows.",
    undergraduate: [
      course("BIOINF-UG-101", "Molecular Biology for Bioinformatics", "DNA, RNA, proteins, gene expression and biological context for computational analysis."),
      course("BIOINF-UG-102", "Programming for Bioinformatics", "Python/R, data structures, scripting, reproducibility and biological data formats."),
      course("BIOINF-UG-201", "Sequence Analysis", "Alignment, scoring, homology, motif analysis and sequence databases."),
      course("BIOINF-UG-202", "Genomics", "Genome organisation, sequencing, variation and computational genomic analysis."),
      course("BIOINF-UG-203", "Transcriptomics", "Expression data, experimental structure, normalisation and differential expression foundations."),
      course("BIOINF-UG-301", "Statistics for Bioinformatics", "Probability, inference, multiple testing, high-dimensional data and biological interpretation."),
      course("BIOINF-UG-302", "Bioinformatics Algorithms", "Dynamic programming, graph-based methods and algorithmic reasoning for biological problems."),
    ],
    postgraduate: [
      course("BIOINF-PG-501", "Next-Generation Sequencing Analysis", "QC, alignment, variant workflows, reproducibility and interpretation of sequencing pipelines."),
      course("BIOINF-PG-502", "Advanced RNA-seq & Transcriptomics", "Count models, differential expression, batch effects, enrichment and advanced transcriptomic reasoning."),
      course("BIOINF-PG-503", "Statistical Genetics", "Association studies, population structure, linkage concepts, polygenic models and interpretation."),
      course("BIOINF-PG-504", "Single-Cell Bioinformatics", "Pre-processing, normalisation, dimensionality reduction, clustering and cell-state analysis."),
      course("BIOINF-PG-505", "Multi-omics Data Integration", "Integration of genomic, transcriptomic, epigenomic and other molecular layers."),
      course("BIOINF-PG-506", "Machine Learning for Bioinformatics", "Predictive modelling, representation, validation and biological generalisation."),
      course("BIOINF-PG-507", "Reproducible Bioinformatics Pipelines", "Workflow design, versioning, environments, scalable computation and research reproducibility."),
    ],
  },
  {
    key: "data-science",
    name: "Data Science",
    description:
      "Statistical computing, machine learning and data systems with an emphasis on principled modelling and effective teaching.",
    undergraduate: [
      course("DS-UG-101", "Programming for Data Science", "Python/R fundamentals, data structures, functions, testing and reproducible workflows."),
      course("DS-UG-102", "Data Wrangling & Visualisation", "Tidy data, transformation, exploratory graphics and communication."),
      course("DS-UG-201", "Mathematics for Data Science", "Linear algebra, calculus and optimisation for statistical and machine-learning methods."),
      course("DS-UG-202", "Probability & Statistics for Data Science", "Probability, inference, regression and uncertainty for data-driven decision making."),
      course("DS-UG-203", "Machine Learning", "Supervised/unsupervised learning, validation, regularisation and model assessment.", "42–52"),
      course("DS-UG-301", "Databases & Data Systems", "Relational data, SQL, data modelling, pipelines and data-quality principles."),
      course("DS-UG-302", "Applied Data Science Project", "End-to-end problem formulation, analysis, modelling, communication and reproducibility."),
      course("DS-UG-303", "Responsible Data Science", "Bias, fairness, privacy, transparency, uncertainty and responsible deployment."),
    ],
    postgraduate: [
      course("DS-PG-501", "Advanced Machine Learning", "Advanced predictive modelling, ensembles, representation and rigorous evaluation.", "44–54"),
      course("DS-PG-502", "Deep Learning", "Neural networks, optimisation, representation learning and critical evaluation.", "42–52"),
      course("DS-PG-503", "Bayesian Data Science", "Bayesian hierarchical modelling, computation, prediction and uncertainty."),
      course("DS-PG-504", "Causal Data Science", "Causal identification, observational data, policy evaluation and machine-learning interfaces."),
      course("DS-PG-505", "Natural Language Processing", "Text representation, language modelling, evaluation and modern NLP workflows."),
      course("DS-PG-506", "MLOps & Reproducible Machine Learning", "Pipelines, tracking, validation, monitoring, reproducibility and model lifecycle."),
      course("DS-PG-507", "Interpretable & Responsible AI", "Interpretability, calibration, bias, robustness and deployment governance."),
      course("DS-PG-508", "Data Science Research Project", "Research-grade question formulation, computational study design, evaluation and communication."),
    ],
  },
];

export const academicDeliveryTargets = [
  {
    key: "tutor_training",
    name: "Tutor training",
    description:
      "Full subject mastery plus teaching strategies, diagnostics, misconceptions and tutor competency.",
  },
  {
    key: "ai_tutor",
    name: "AI Tutor",
    description:
      "Approved canonical knowledge plus structured teaching intelligence and adaptive diagnostic guidance.",
  },
  {
    key: "student_learning",
    name: "Student learning",
    description:
      "Learner-facing lessons, examples, practice, assessments and mastery progression.",
  },
  {
    key: "public_learn",
    name: "Public Learn",
    description:
      "Selected approved educational content released openly through the public learning experience.",
  },
] as const;

export const plannedCourseCount =
  academicSubjectPlans.reduce(
    (total, subject) =>
      total +
      subject.undergraduate.length +
      subject.postgraduate.length,
    0,
  );

export const minimumPlannedLessons =
  academicSubjectPlans.reduce(
    (total, subject) =>
      total +
      [...subject.undergraduate, ...subject.postgraduate].reduce(
        (courseTotal, item) =>
          courseTotal + item.minimumLessons,
        0,
      ),
    0,
  );
