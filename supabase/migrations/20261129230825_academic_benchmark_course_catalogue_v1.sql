-- ============================================================
-- MAT BENCHMARK-DRIVEN COURSE CATALOGUE v1
-- 100 planned courses:
-- 5 subjects x (10 undergraduate + 10 postgraduate)
--
-- Benchmark institutions:
-- Stanford University
-- Harvard University
-- University of Oxford
-- University of Cambridge
--
-- University offerings are used only as curriculum breadth/depth
-- benchmarks. MAT course titles, sequencing and authored content
-- remain independent. No affiliation or equivalence is claimed.
--
-- All inserted courses remain DRAFT pending MAT academic review.
-- ============================================================

begin;

with course_seed (
  subject_slug,
  code,
  slug,
  title,
  description,
  academic_level,
  minimum_lessons,
  target_min_lessons,
  target_max_lessons,
  prerequisites_note,
  benchmark_note,
  sort_order
) as (
  values
    ('statistics', 'STAT-UG-101', 'probability-random-variables', 'Probability & Random Variables', 'Probability foundations, random variables, distributions, expectation, conditioning, transformations and limit ideas.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Harvard STAT 110, Stanford STATS 118, Oxford A8 Probability, and Cambridge Probability.', 10),
    ('statistics', 'STAT-UG-102', 'statistical-inference', 'Statistical Inference', 'Estimation, likelihood, confidence intervals, hypothesis testing, decision ideas and introductory asymptotics.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Harvard STAT 111, Stanford STATS 200, Oxford Foundations of Statistical Inference, and Cambridge Principles of Statistics.', 20),
    ('statistics', 'STAT-UG-201', 'linear-models-regression', 'Linear Models & Regression', 'Least squares, multiple regression, ANOVA, inference, diagnostics, prediction and model criticism.', 'undergraduate', 30, 44, 54, null, 'Benchmarked against Harvard STAT 139, Stanford STATS 203, Oxford Applied Statistics, and Cambridge Statistical Modelling.', 30),
    ('statistics', 'STAT-UG-202', 'applied-statistics-data-analysis', 'Applied Statistics & Data Analysis', 'End-to-end statistical analysis, exploratory reasoning, model choice, interpretation, communication and case studies.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford STATS 191, Oxford Applied Statistics, Harvard applied-statistics offerings, and Cambridge Principles of Statistics.', 40),
    ('statistics', 'STAT-UG-203', 'statistical-computing-simulation', 'Statistical Computing & Simulation', 'R/Python statistical workflows, Monte Carlo simulation, resampling, reproducibility and numerical diagnostics.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Stanford STATS 290, Oxford Simulation and Statistical Programming / Statistical Programming, and Cambridge computational project practice.', 50),
    ('statistics', 'STAT-UG-301', 'experimental-design-sampling', 'Experimental Design & Sampling', 'Randomisation, blocking, factorial designs, sampling designs, power and design-based reasoning.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford STATS 263 and STATS 204, with statistical-design strands at Oxford and Cambridge.', 60),
    ('statistics', 'STAT-UG-302', 'statistical-learning', 'Statistical Learning', 'Supervised and unsupervised learning, regularisation, resampling, trees, ensembles and principled model assessment.', 'undergraduate', 30, 42, 52, null, 'Benchmarked against Stanford STATS 202 / CS 229, Oxford Statistical Machine Learning, Harvard machine-learning track courses, and Cambridge Mathematics of Machine Learning.', 70),
    ('statistics', 'STAT-UG-303', 'time-series', 'Time Series Analysis', 'Dependence, stationarity, ARMA/ARIMA models, forecasting, spectral ideas and time-series diagnostics.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford STATS 207 and advanced statistical-modelling strands at Oxford and Cambridge.', 80),
    ('statistics', 'STAT-UG-304', 'multivariate-statistics', 'Multivariate Statistics', 'Multivariate distributions, covariance structure, PCA, discriminant methods, clustering and multivariate inference.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford STATS 206 and multivariate/statistical-learning strands at Harvard, Oxford and Cambridge.', 90),
    ('statistics', 'STAT-UG-305', 'stochastic-processes', 'Stochastic Processes', 'Markov chains, Poisson processes, renewal ideas, martingale intuition and stochastic modelling.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford STATS 217, Oxford Applied Probability, and Cambridge Markov Chains / Applied Probability.', 100),
    ('statistics', 'STAT-PG-501', 'advanced-probability', 'Advanced Probability', 'Measure-aware probability, convergence, conditional expectation, martingales and advanced stochastic reasoning.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard STAT 210, Stanford STATS 310A, Oxford Probability/Measure/Martingales, and Cambridge Probability and Measure.', 510),
    ('statistics', 'STAT-PG-502', 'advanced-statistical-inference', 'Advanced Statistical Inference', 'Likelihood theory, decision theory, asymptotics, estimating equations, optimality and modern inferential principles.', 'postgraduate', 30, 42, 54, null, 'Benchmarked against Harvard STAT 211, Stanford STATS 300A, Oxford Foundations of Statistical Inference, and Cambridge Topics in Statistical Theory.', 520),
    ('statistics', 'STAT-PG-503', 'advanced-regression-glms', 'Advanced Regression, GLMs & Linear Models', 'Advanced linear model theory, GLMs, estimability, robust inference, misspecification and numerical stability.', 'postgraduate', 30, 44, 54, null, 'Benchmarked against Harvard STAT 244, Stanford STATS 305A, Oxford Applied Statistics, and Cambridge Modern Statistical Methods.', 530),
    ('statistics', 'STAT-PG-504', 'bayesian-statistics', 'Bayesian Statistics', 'Prior construction, hierarchical modelling, posterior computation, model checking and Bayesian decision reasoning.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford STATS 270/271, Oxford Bayes Methods, Harvard Bayesian offerings, and Cambridge advanced statistics.', 540),
    ('statistics', 'STAT-PG-505', 'computational-statistics', 'Computational Statistics', 'Monte Carlo, bootstrap, optimisation, numerical linear algebra, hidden-state methods and computational inference.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Oxford Computational Statistics, Stanford computing/statistical methods, and Harvard/Cambridge computational-statistics strands.', 550),
    ('statistics', 'STAT-PG-506', 'causal-inference', 'Causal Inference', 'Potential outcomes, DAGs, identification, adjustment, matching, weighting, instrumental variables and sensitivity analysis.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford STATS 209, Harvard STAT 286, and Cambridge Causal Inference and Statistical Designs.', 560),
    ('statistics', 'STAT-PG-507', 'advanced-statistical-learning', 'Advanced Statistical Learning & High-Dimensional Methods', 'Modern statistical learning, regularisation, sparsity, high-dimensional inference and advanced predictive modelling.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Stanford STATS 315A/B, Oxford Advanced Topics in Statistical Machine Learning, and Harvard/Cambridge advanced learning courses.', 570),
    ('statistics', 'STAT-PG-508', 'robust-nonparametric-statistics', 'Robust & Nonparametric Statistics', 'Robust estimation, rank methods, smoothing, bootstrap ideas, influence, contamination and distribution-light inference.', 'postgraduate', 30, 36, 46, null, 'Benchmarked against Cambridge Robust Statistics and Stanford STATS 205/208.', 580),
    ('statistics', 'STAT-PG-509', 'graphical-models-networks', 'Graphical Models & Network Statistics', 'Graphical models, probabilistic networks, network data, latent structure and inference on complex relational systems.', 'postgraduate', 30, 38, 48, null, 'Benchmarked against Stanford CS 228, Harvard STAT 236, and Oxford Probability and Statistics for Network Analysis / Graphical Models.', 590),
    ('statistics', 'STAT-PG-510', 'advanced-simulation-monte-carlo', 'Advanced Simulation & Monte Carlo', 'MCMC, importance sampling, sequential Monte Carlo, variance reduction and simulation-based inference.', 'postgraduate', 30, 38, 48, null, 'Benchmarked against Oxford Advanced Simulation Methods and advanced computational-statistics practice across Stanford, Harvard and Cambridge.', 600),
    ('medical-statistics', 'MEDSTAT-UG-101', 'foundations-medical-statistics', 'Foundations of Medical Statistics', 'Health-data types, effect measures, uncertainty, estimation, testing and interpretation in biomedical contexts.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford STATS 141, Harvard STAT 102/117, Oxford Essential Medical Statistics, and Cambridge Principles of Biostatistics.', 10),
    ('medical-statistics', 'MEDSTAT-UG-102', 'epidemiology-quantitative-health', 'Epidemiology for Quantitative Health Science', 'Disease frequency, association measures, study designs, bias, confounding, effect modification and causal thinking.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Cambridge Principles of Epidemiology, Harvard epidemiology core competencies, and Oxford population-health training.', 20),
    ('medical-statistics', 'MEDSTAT-UG-201', 'regression-health-data', 'Regression for Health Data', 'Linear, logistic and count regression for clinical and epidemiological data with interpretation and diagnostics.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Harvard BST 220, Cambridge health-data statistics, and Oxford medical-statistics regression content.', 30),
    ('medical-statistics', 'MEDSTAT-UG-202', 'clinical-study-design', 'Clinical Study Design', 'Observational studies, trials, sampling, endpoints, sample-size principles and protocol-aware statistical reasoning.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Harvard clinical-research training, Oxford study-design modules, and Cambridge population-health research methods.', 40),
    ('medical-statistics', 'MEDSTAT-UG-203', 'intro-clinical-trials', 'Introduction to Clinical Trials', 'Randomisation, allocation, blinding, trial estimands, analysis principles and interpretation.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Oxford Statistics for Clinical Trials / Randomised Controlled Trials and Harvard trial-design offerings.', 50),
    ('medical-statistics', 'MEDSTAT-UG-301', 'intro-survival-analysis', 'Introduction to Survival Analysis', 'Censoring, Kaplan-Meier methods, log-rank tests, Cox regression and time-to-event interpretation.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Harvard BST 223, Cambridge Statistics in Medicine: Survival Data, and Oxford medical-statistics training.', 60),
    ('medical-statistics', 'MEDSTAT-UG-302', 'longitudinal-repeated-measures', 'Longitudinal & Repeated Measures Data', 'Repeated observations, within-subject correlation, mixed-model foundations and longitudinal interpretation.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Harvard BST 226 and advanced longitudinal strands in Oxford/Cambridge health statistics.', 70),
    ('medical-statistics', 'MEDSTAT-UG-303', 'r-health-research', 'R for Reproducible Health Research', 'Data import, cleaning, analysis, graphics, reporting and reproducible workflows for biomedical research.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Cambridge Conducting Research using R and Oxford Statistical Computing for Healthcare Research.', 80),
    ('medical-statistics', 'MEDSTAT-UG-304', 'intro-statistical-genetics', 'Introduction to Statistical Genetics', 'Genetic variation, association, population structure, multiple testing and statistical reasoning for genomic data.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Harvard BST 227 / STAT 114, Oxford genomic statistics, and Cambridge Genetic Epidemiology.', 90),
    ('medical-statistics', 'MEDSTAT-UG-305', 'evidence-synthesis-foundations', 'Evidence Synthesis Foundations', 'Systematic review logic, effect-size extraction, fixed/random effects, heterogeneity and critical appraisal.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Oxford Meta-analysis/Systematic Reviews and Harvard systematic-review methods.', 100),
    ('medical-statistics', 'MEDSTAT-PG-501', 'advanced-clinical-trials', 'Advanced Clinical Trials', 'Estimands, complex randomisation, adaptive/group-sequential ideas, multiplicity, missing data, monitoring and regulatory interpretation.', 'postgraduate', 30, 44, 54, null, 'Benchmarked against Oxford MSc Clinical Trials / Statistics for Clinical Trials, Harvard trial-design research, and advanced biostatistics practice.', 510),
    ('medical-statistics', 'MEDSTAT-PG-502', 'advanced-survival-analysis', 'Advanced Survival Analysis', 'Time-varying effects, parametric/flexible models, competing risks, multi-state models, causal survival analysis and diagnostics.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard BST 223 and Cambridge Statistics in Medicine: Analysis of Survival Data.', 520),
    ('medical-statistics', 'MEDSTAT-PG-503', 'longitudinal-multilevel-models', 'Longitudinal & Multilevel Models', 'Mixed models, hierarchical data, repeated measures, covariance structures, marginal models and longitudinal missingness.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard BST 226 and advanced biostatistics strands at Cambridge and Oxford.', 530),
    ('medical-statistics', 'MEDSTAT-PG-504', 'missing-data-health-research', 'Missing Data in Health Research', 'Missingness mechanisms, multiple imputation, weighting, sensitivity analysis and transparent reporting.', 'postgraduate', 30, 36, 46, null, 'Benchmarked against Harvard biostatistical research areas and advanced health-statistics curricula at Oxford/Cambridge.', 540),
    ('medical-statistics', 'MEDSTAT-PG-505', 'causal-inference-health', 'Causal Inference in Health Research', 'Target estimands, DAGs, confounding control, propensity methods, g-methods, mediation and sensitivity analysis.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Cambridge Causal Inference in Practice, Harvard causal inference, and Oxford epidemiologic methods.', 550),
    ('medical-statistics', 'MEDSTAT-PG-506', 'bayesian-biostatistics', 'Bayesian Biostatistics', 'Hierarchical clinical models, prior elicitation, Bayesian computation, trial applications and biomedical decision making.', 'postgraduate', 30, 38, 48, null, 'Benchmarked against Harvard BST 228, Oxford Bayes Methods, and Cambridge Bayesian Statistics.', 560),
    ('medical-statistics', 'MEDSTAT-PG-507', 'genetic-molecular-epidemiology', 'Genetic & Molecular Epidemiology', 'GWAS, population structure, polygenic models, omics multiplicity, Mendelian-randomisation concepts and molecular interpretation.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Harvard BST 227, Oxford genomic medicine, and Cambridge Genetic Epidemiology.', 570),
    ('medical-statistics', 'MEDSTAT-PG-508', 'pharmacoepidemiology-rwe', 'Pharmacoepidemiology & Real-World Evidence', 'Longitudinal healthcare data, exposure design, confounding, target-trial thinking, comparative effectiveness and safety studies.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Harvard EPI 253 and leading real-world-evidence methods in population-health programmes.', 580),
    ('medical-statistics', 'MEDSTAT-PG-509', 'meta-analysis-evidence-synthesis', 'Meta-analysis & Evidence Synthesis', 'Pairwise and advanced meta-analysis, heterogeneity, publication bias, diagnostic evidence and reproducible evidence synthesis.', 'postgraduate', 30, 38, 48, null, 'Benchmarked against Oxford Meta-analysis/Systematic Reviews and Harvard evidence-synthesis methodology.', 590),
    ('medical-statistics', 'MEDSTAT-PG-510', 'health-data-science-ml', 'Health Data Science & Machine Learning', 'Clinical prediction, validation, calibration, machine learning, transportability, fairness and responsible use of health data.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Cambridge Health Data Science modules, Harvard BST 235, and Stanford Data Science for Medicine.', 600),
    ('mathematics', 'MATH-UG-101', 'calculus-analysis-foundations', 'Calculus & Analysis Foundations', 'Limits, differentiation, integration, series and rigorous transition from computational calculus to proof.', 'undergraduate', 30, 42, 52, null, 'Benchmarked against Stanford MATH 19/20/21, Harvard Math 21/22/25/55 pathways, Oxford Analysis, and Cambridge Analysis I.', 10),
    ('mathematics', 'MATH-UG-102', 'linear-algebra', 'Linear Algebra', 'Vector spaces, matrices, linear maps, eigenstructure, inner products and applications.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford MATH 51, Harvard Math 21b/121, Oxford Linear Algebra, and Cambridge Vectors and Matrices / Linear Algebra.', 20),
    ('mathematics', 'MATH-UG-103', 'proofs-modern-mathematics', 'Proofs & Modern Mathematics', 'Logic, sets, proof techniques, abstraction and transition to university-level mathematical reasoning.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford MATH 56, Harvard Math 101, and proof-based foundations in Oxford/Cambridge mathematics.', 30),
    ('mathematics', 'MATH-UG-201', 'multivariable-vector-calculus', 'Multivariable & Vector Calculus', 'Partial derivatives, gradients, multiple integrals, line/surface integrals and vector calculus.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford MATH 51/52, Harvard Math 21a, Oxford Multivariable Calculus, and Cambridge Vector Calculus.', 40),
    ('mathematics', 'MATH-UG-202', 'differential-equations', 'Differential Equations', 'First/second-order ODEs, systems, phase planes, linear methods, Fourier methods and modelling.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford MATH 53, Oxford Differential Equations, and Cambridge Differential Equations.', 50),
    ('mathematics', 'MATH-UG-203', 'real-complex-analysis', 'Real & Complex Analysis', 'Rigorous real analysis followed by complex functions, contour integration and analytic methods.', 'undergraduate', 30, 44, 54, null, 'Benchmarked against Harvard Math 112/113 and Math 55B, Oxford Analysis/Complex Analysis, and Cambridge Analysis/Complex Analysis.', 60),
    ('mathematics', 'MATH-UG-301', 'abstract-algebra', 'Abstract Algebra', 'Groups, rings, fields, modules and structural algebraic reasoning.', 'undergraduate', 30, 42, 52, null, 'Benchmarked against Harvard Math 122/123 and Math 55A, Oxford Algebra, and Cambridge Groups/Rings/Modules.', 70),
    ('mathematics', 'MATH-UG-302', 'probability-mathematical', 'Mathematical Probability', 'Combinatorial probability, random variables, conditioning, convergence and probabilistic proof techniques.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Cambridge Probability, Oxford Probability, Harvard probability pathways, and Stanford probability courses.', 80),
    ('mathematics', 'MATH-UG-303', 'numerical-analysis', 'Numerical Analysis', 'Floating-point reasoning, root finding, interpolation, numerical integration, linear systems and stability.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Oxford Numerical Analysis, Cambridge Numerical Analysis, and Stanford scientific-computing pathways.', 90),
    ('mathematics', 'MATH-UG-304', 'topology-geometry', 'Topology & Geometry', 'Metric/topological spaces, continuity, compactness, fundamental-group intuition and geometric structures.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Harvard Math 131/132, Oxford Topology/Geometry, and Cambridge Analysis and Topology / Geometry.', 100),
    ('mathematics', 'MATH-PG-501', 'measure-theory', 'Measure Theory & Integration', 'Sigma-algebras, measures, Lebesgue integration, convergence theorems and Lp spaces.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard Math 114, Oxford measure/integration pathways, and Cambridge Probability and Measure / advanced analysis.', 510),
    ('mathematics', 'MATH-PG-502', 'functional-analysis', 'Functional Analysis', 'Banach and Hilbert spaces, bounded operators, duality, spectral ideas and applications.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard Math 114, Oxford Functional Analysis I/II, and Cambridge Linear Analysis / Part III analysis.', 520),
    ('mathematics', 'MATH-PG-503', 'advanced-algebra', 'Advanced Algebra', 'Advanced group, ring, module, field and Galois theory with structural viewpoints.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Harvard Math 123, Oxford advanced algebra/Galois theory, and Cambridge Part III algebra.', 530),
    ('mathematics', 'MATH-PG-504', 'differential-geometry', 'Differential Geometry', 'Smooth manifolds, tangent structures, differential forms, Riemannian geometry and curvature.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Harvard Math 132/136, Oxford differential geometry, and Cambridge Differential Geometry.', 540),
    ('mathematics', 'MATH-PG-505', 'algebraic-geometry', 'Algebraic Geometry', 'Affine/projective varieties, schemes-level motivation, divisors, curves and geometric algebra.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Harvard Math 137, Oxford Algebraic Geometry, and Cambridge Algebraic Geometry.', 550),
    ('mathematics', 'MATH-PG-506', 'algebraic-topology', 'Algebraic Topology', 'Homotopy, homology, cohomology and topological invariants with rigorous applications.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Harvard Math 131/132, Oxford Algebraic/Analytic Topology, and Cambridge Algebraic Topology.', 560),
    ('mathematics', 'MATH-PG-507', 'partial-differential-equations', 'Partial Differential Equations', 'Classical PDEs, weak formulations, elliptic/parabolic/hyperbolic equations and analytical techniques.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Oxford Applied PDE, Cambridge Analysis of PDEs, and Stanford graduate applied mathematics.', 570),
    ('mathematics', 'MATH-PG-508', 'convex-analysis-optimization', 'Convex Analysis & Optimisation', 'Convex sets/functions, duality, KKT theory, first/second-order methods and modern optimisation.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Oxford Optimisation for Data Science, Cambridge Optimisation and Control, and Stanford optimisation-oriented mathematics.', 580),
    ('mathematics', 'MATH-PG-509', 'advanced-probability-stochastic-analysis', 'Advanced Probability & Stochastic Analysis', 'Martingales, Brownian motion, stochastic calculus and advanced probabilistic analysis.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Oxford Probability/Measure/Martingales and Continuous Martingales/Stochastic Calculus, Cambridge advanced probability, and Stanford graduate probability.', 590),
    ('mathematics', 'MATH-PG-510', 'advanced-numerical-analysis', 'Advanced Numerical Analysis', 'Conditioning, stability, approximation, iterative methods, numerical PDE ideas and modern scientific computing.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Oxford advanced numerical analysis/Numerical Solution of PDEs and Cambridge Part III numerical methods.', 600),
    ('bioinformatics', 'BIOINF-UG-101', 'molecular-biology-bioinformatics', 'Molecular Biology for Bioinformatics', 'DNA, RNA, proteins, gene expression, regulation and biological context for computational analysis.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against foundational genomics/biology requirements in Stanford, Harvard, Oxford and Cambridge computational-biomedicine curricula.', 10),
    ('bioinformatics', 'BIOINF-UG-102', 'programming-bioinformatics', 'Programming for Bioinformatics', 'Python/R, scripting, data structures, biological file formats, testing and reproducible computation.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Harvard biomedical-computing preparation, Stanford computational biology, and Oxford/Cambridge bioinformatics workflows.', 20),
    ('bioinformatics', 'BIOINF-UG-201', 'algorithms-computational-biology', 'Algorithms for Computational Biology', 'Dynamic programming, graph algorithms, indexing, sequence algorithms and biological problem formulation.', 'undergraduate', 30, 42, 52, null, 'Benchmarked against Stanford BMDS 214 / CS 274 and computational-biology algorithm courses across the benchmark universities.', 30),
    ('bioinformatics', 'BIOINF-UG-202', 'sequence-analysis', 'Sequence Analysis', 'Pairwise/multiple alignment, scoring, homology, motifs, phylogenetic reasoning and sequence databases.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford computational molecular biology and Harvard/Oxford/Cambridge bioinformatics foundations.', 40),
    ('bioinformatics', 'BIOINF-UG-203', 'genomics', 'Genomics', 'Genome structure, sequencing, assembly, variation, annotation and computational genomic analysis.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Oxford Genomic Medicine, Cambridge Genomic Medicine, Stanford human-genomics courses, and Harvard biomedical informatics.', 50),
    ('bioinformatics', 'BIOINF-UG-301', 'transcriptomics', 'Transcriptomics', 'Expression data, RNA-seq foundations, normalisation, differential expression and biological interpretation.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Harvard biological data analysis, Oxford omics training, Cambridge genomics, and Stanford computational genomics.', 60),
    ('bioinformatics', 'BIOINF-UG-302', 'statistical-genetics', 'Statistical Genetics', 'Genetic association, population structure, linkage ideas, multiple testing and quantitative genomic reasoning.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Harvard STAT 114, Oxford genomic statistics, Cambridge Genetic Epidemiology, and Stanford population-genetics/computational genomics.', 70),
    ('bioinformatics', 'BIOINF-UG-303', 'biological-data-analysis', 'Biological Data Analysis', 'Exploratory analysis, high-dimensional biological data, visualisation, statistical modelling and reproducibility.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Harvard MCB 112, Oxford bioinformatics/statistics training, and Cambridge/Stanford biomedical data science.', 80),
    ('bioinformatics', 'BIOINF-UG-304', 'structural-bioinformatics', 'Structural Bioinformatics', 'Protein structure, molecular representations, sequence-structure relationships and computational structural analysis.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford computational biomolecular courses and Harvard structural-biology computation.', 90),
    ('bioinformatics', 'BIOINF-UG-305', 'reproducible-bioinformatics', 'Reproducible Bioinformatics Workflows', 'Workflow design, environments, version control, containers, scalable pipelines and provenance.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against modern workflow-oriented bioinformatics practice in Oxford, Cambridge, Stanford and Harvard.', 100),
    ('bioinformatics', 'BIOINF-PG-501', 'next-generation-sequencing', 'Next-Generation Sequencing Analysis', 'QC, alignment, assembly/variant workflows, reproducibility and interpretation of sequencing pipelines.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Oxford Genomic Medicine bioinformatics workflows, Cambridge Genomic Medicine, Harvard biomedical informatics, and Stanford computational genomics.', 510),
    ('bioinformatics', 'BIOINF-PG-502', 'advanced-rnaseq-transcriptomics', 'Advanced RNA-seq & Transcriptomics', 'Count models, differential expression, batch effects, enrichment, isoforms and advanced transcriptomic inference.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against advanced omics training across Oxford, Cambridge, Harvard and Stanford.', 520),
    ('bioinformatics', 'BIOINF-PG-503', 'gwas-statistical-genetics', 'GWAS & Advanced Statistical Genetics', 'Genome-wide association, mixed models, polygenic scores, fine mapping, population structure and interpretation.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard statistical genetics, Cambridge Genetic Epidemiology, Oxford genomics, and Stanford human genomics.', 530),
    ('bioinformatics', 'BIOINF-PG-504', 'single-cell-bioinformatics', 'Single-Cell Bioinformatics', 'Single-cell QC, normalisation, dimensionality reduction, clustering, annotation, trajectories and differential analysis.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Harvard BMI 710 and Oxford Single-cell and Spatial Omics for Precision Medicine.', 540),
    ('bioinformatics', 'BIOINF-PG-505', 'spatial-omics', 'Spatial Omics', 'Spatial transcriptomics, image-linked molecular data, neighbourhood analysis and spatial biological inference.', 'postgraduate', 30, 36, 46, null, 'Benchmarked against Oxford Single-cell and Spatial Omics and emerging advanced genomics curricula at Harvard/Cambridge/Stanford.', 550),
    ('bioinformatics', 'BIOINF-PG-506', 'multiomics-integration', 'Multi-omics Data Integration', 'Integration of genomic, transcriptomic, epigenomic, proteomic and clinical layers using statistical and ML approaches.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Oxford omics/genomic medicine and integrative biomedical-informatics training at Harvard, Stanford and Cambridge.', 560),
    ('bioinformatics', 'BIOINF-PG-507', 'machine-learning-bioinformatics', 'Machine Learning for Bioinformatics', 'Predictive modelling, representation learning, feature selection, validation and biological generalisation.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Cambridge Applied Machine Learning in Bioinformatics, Stanford CS 273B, and Harvard/Oxford biomedical AI.', 570),
    ('bioinformatics', 'BIOINF-PG-508', 'variant-interpretation-computational-genomics', 'Variant Interpretation & Computational Genomics', 'Variant annotation, pathogenicity evidence, rare-disease analysis, genome interpretation and reproducible genomic reasoning.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Cambridge Variant Interpretation, Oxford genomics of inherited disease, and Harvard/Stanford biomedical informatics.', 580),
    ('bioinformatics', 'BIOINF-PG-509', 'pathogen-genomics', 'Pathogen Genomics', 'Microbial genomic epidemiology, phylogenetics, transmission inference, surveillance and infectious-disease applications.', 'postgraduate', 30, 38, 48, null, 'Benchmarked against Cambridge Pathogen Genomics and genomic-medicine/infectious-disease offerings at Oxford and Harvard.', 590),
    ('bioinformatics', 'BIOINF-PG-510', 'translational-bioinformatics', 'Translational Bioinformatics', 'Integration of molecular and clinical data for precision medicine, biomarkers, diagnostics and therapeutic translation.', 'postgraduate', 30, 38, 48, null, 'Benchmarked against Stanford BMI 217, Harvard biomedical informatics, Oxford precision medicine, and Cambridge genomic medicine.', 600),
    ('data-science', 'DS-UG-101', 'programming-data-science', 'Programming for Data Science', 'Python/R programming, data structures, functions, testing, notebooks and reproducible computational workflows.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Harvard Data Science 1, Stanford data-science computing requirements, and Oxford/Cambridge computational foundations.', 10),
    ('data-science', 'DS-UG-102', 'data-wrangling-visualisation', 'Data Wrangling & Visualisation', 'Cleaning, transformation, tidy data, exploratory graphics, communication and data-quality reasoning.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Harvard STAT/CS 109A, Stanford data science, and statistical-programming practice at Oxford/Cambridge.', 20),
    ('data-science', 'DS-UG-201', 'mathematics-data-science', 'Mathematics for Data Science', 'Linear algebra, multivariable calculus, optimisation and probability foundations for modern data science.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford MATH 51/CS foundations, Harvard Math/Stat prerequisites, Oxford mathematics/statistics, and Cambridge mathematical foundations.', 30),
    ('data-science', 'DS-UG-202', 'probability-statistics-data-science', 'Probability & Statistics for Data Science', 'Uncertainty, estimation, regression, validation and statistical reasoning for data-driven decision making.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Harvard STAT 110/111, Stanford probability/statistics requirements, Oxford Probability/Statistics, and Cambridge Probability/Statistics.', 40),
    ('data-science', 'DS-UG-203', 'databases-data-systems', 'Databases & Data Systems', 'Relational modelling, SQL, indexing, transactions, data pipelines and data-intensive system fundamentals.', 'undergraduate', 30, 40, 50, null, 'Benchmarked against Stanford CS 145/245 and Harvard CS 1650, with modern data-engineering practice.', 50),
    ('data-science', 'DS-UG-204', 'machine-learning', 'Machine Learning', 'Supervised and unsupervised learning, model selection, regularisation, ensembles and evaluation.', 'undergraduate', 30, 44, 54, null, 'Benchmarked against Stanford CS 229/STATS 202, Harvard CS 1810, Oxford Machine Learning/Statistical ML, and Cambridge Mathematics of Machine Learning.', 60),
    ('data-science', 'DS-UG-301', 'data-mining-large-scale-learning', 'Data Mining & Large-Scale Learning', 'Pattern discovery, scalable algorithms, recommendation, clustering, dimensionality reduction and large-data workflows.', 'undergraduate', 30, 38, 48, null, 'Benchmarked against Stanford CS 246 and advanced data-science offerings at Harvard, Oxford and Cambridge.', 70),
    ('data-science', 'DS-UG-302', 'time-series-forecasting', 'Time Series & Forecasting', 'Temporal data, forecasting models, validation, state-space intuition and applications.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Stanford STATS 207 and statistical-modelling curricula at Oxford/Cambridge.', 80),
    ('data-science', 'DS-UG-303', 'responsible-data-science', 'Responsible Data Science', 'Bias, fairness, privacy, transparency, uncertainty, interpretability and responsible deployment.', 'undergraduate', 30, 36, 46, null, 'Benchmarked against Harvard Critical Thinking in Data Science / privacy offerings, Stanford fairness courses, and responsible-AI themes at Oxford/Cambridge.', 90),
    ('data-science', 'DS-UG-304', 'applied-data-science-capstone', 'Applied Data Science Capstone', 'End-to-end problem formulation, data acquisition, modelling, validation, communication, reproducibility and stakeholder reasoning.', 'undergraduate', 30, 30, 40, null, 'Benchmarked against project/case-study components in Stanford, Harvard, Oxford and Cambridge data-science programmes.', 100),
    ('data-science', 'DS-PG-501', 'advanced-machine-learning', 'Advanced Machine Learning', 'Advanced predictive modelling, kernels, ensembles, representation learning, theory and rigorous evaluation.', 'postgraduate', 30, 44, 54, null, 'Benchmarked against Stanford CS 229M/STATS 315, Harvard advanced data science, Oxford Advanced Topics in Statistical Machine Learning, and Cambridge Statistical Learning in Practice.', 510),
    ('data-science', 'DS-PG-502', 'deep-learning', 'Deep Learning', 'Neural-network foundations, optimisation, CNNs, sequence models, representation learning and modern architectures.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Stanford CS 230, Oxford deep-learning offerings, Cambridge Deep Learning Theory, and Harvard advanced ML.', 520),
    ('data-science', 'DS-PG-503', 'probabilistic-graphical-models', 'Probabilistic Graphical Models', 'Bayesian networks, Markov random fields, latent-variable models, exact/approximate inference and learning.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford CS 228, Oxford Graphical Models, and probabilistic-modelling strands at Harvard/Cambridge.', 530),
    ('data-science', 'DS-PG-504', 'natural-language-processing', 'Natural Language Processing', 'Text representation, sequence modelling, transformers, evaluation and modern NLP systems.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Stanford CS 224N and Harvard computational-linguistics/NLP offerings.', 540),
    ('data-science', 'DS-PG-505', 'computer-vision', 'Computer Vision', 'Image formation, representation, convolutional models, detection, segmentation and visual learning.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Stanford CS 231N/231A and Oxford Computer Vision.', 550),
    ('data-science', 'DS-PG-506', 'reinforcement-learning', 'Reinforcement Learning', 'Markov decision processes, value/policy methods, function approximation, deep RL and evaluation.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford CS 234 and Harvard CS 1840.', 560),
    ('data-science', 'DS-PG-507', 'causal-data-science', 'Causal Data Science', 'Causal identification, observational data, experiments, heterogeneous effects and ML-assisted causal estimation.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford causal-data-science courses, Harvard STAT 286 and Cambridge causal-inference training.', 570),
    ('data-science', 'DS-PG-508', 'bayesian-data-science', 'Bayesian Data Science', 'Bayesian hierarchical models, posterior computation, uncertainty quantification, prediction and model checking.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford Bayesian statistics, Oxford Bayes Methods and advanced Bayesian curricula at Harvard/Cambridge.', 580),
    ('data-science', 'DS-PG-509', 'data-intensive-systems-mlops', 'Data-Intensive Systems & MLOps', 'Scalable data systems, pipelines, experiment tracking, deployment, monitoring, reproducibility and model lifecycle.', 'postgraduate', 30, 40, 50, null, 'Benchmarked against Stanford CS 245/229S, Harvard Advanced Practical Data Science, and production-oriented data-science programmes.', 590),
    ('data-science', 'DS-PG-510', 'generative-models-llms', 'Generative Models & Large Language Models', 'Generative modelling, transformers, foundation models, retrieval, evaluation, safety and applied LLM systems.', 'postgraduate', 30, 42, 52, null, 'Benchmarked against Stanford CS 236/224N/224V and emerging advanced AI offerings at Harvard and Oxford.', 600)
)
insert into public.academic_courses (
  subject_id,
  code,
  slug,
  title,
  description,
  academic_level,
  minimum_lessons,
  target_min_lessons,
  target_max_lessons,
  prerequisites_note,
  benchmark_note,
  lifecycle_status,
  sort_order
)
select
  subject.id,
  seed.code,
  seed.slug,
  seed.title,
  seed.description,
  seed.academic_level,
  seed.minimum_lessons,
  seed.target_min_lessons,
  seed.target_max_lessons,
  seed.prerequisites_note,
  seed.benchmark_note,
  'draft',
  seed.sort_order
from course_seed seed
join public.academic_subjects subject
  on subject.slug = seed.subject_slug
on conflict (code) do update
set
  subject_id = excluded.subject_id,
  slug = excluded.slug,
  title = excluded.title,
  description = excluded.description,
  academic_level = excluded.academic_level,
  minimum_lessons = excluded.minimum_lessons,
  target_min_lessons = excluded.target_min_lessons,
  target_max_lessons = excluded.target_max_lessons,
  prerequisites_note = excluded.prerequisites_note,
  benchmark_note = excluded.benchmark_note,
  sort_order = excluded.sort_order,
  updated_at = now();

do $verify$
declare
  v_total integer;
  v_subjects integer;
  v_bad_min integer;
  v_bad_split integer;
begin
  select count(*)
  into v_total
  from public.academic_courses
  where code ~ '^(STAT|MEDSTAT|MATH|BIOINF|DS)-(UG|PG)-';

  if v_total <> 100 then
    raise exception
      'Benchmark course seed failed: expected 100 MAT benchmark courses, found %.',
      v_total;
  end if;

  select count(distinct subject.slug)
  into v_subjects
  from public.academic_courses course
  join public.academic_subjects subject
    on subject.id = course.subject_id
  where course.code ~ '^(STAT|MEDSTAT|MATH|BIOINF|DS)-(UG|PG)-';

  if v_subjects <> 5 then
    raise exception
      'Benchmark course seed failed: expected 5 subject families, found %.',
      v_subjects;
  end if;

  select count(*)
  into v_bad_min
  from public.academic_courses
  where code ~ '^(STAT|MEDSTAT|MATH|BIOINF|DS)-(UG|PG)-'
    and minimum_lessons < 30;

  if v_bad_min <> 0 then
    raise exception
      'Benchmark course seed failed: % courses violate the >=30 lesson standard.',
      v_bad_min;
  end if;

  select count(*)
  into v_bad_split
  from (
    select
      subject.slug,
      course.academic_level,
      count(*) as n
    from public.academic_courses course
    join public.academic_subjects subject
      on subject.id = course.subject_id
    where course.code ~ '^(STAT|MEDSTAT|MATH|BIOINF|DS)-(UG|PG)-'
    group by subject.slug, course.academic_level
    having count(*) <> 10
  ) bad;

  if v_bad_split <> 0 then
    raise exception
      'Benchmark course seed failed: expected exactly 10 UG and 10 PG courses per subject.';
  end if;
end;
$verify$;

commit;
