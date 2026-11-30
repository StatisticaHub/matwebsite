
-- MAT MEDSTAT-UG-101
-- Foundations of Medical Statistics
-- Architecture v1
--
-- 12 course outcomes
-- 9 modules
-- 48 lessons
-- 8 assessment containers
--
-- All academic objects remain DRAFT.
-- No delivery channel is enabled by this migration.

begin;

-- ============================================================
-- 1. IDENTITY / CLEAN-SLATE GATE
-- ============================================================

do $identity$
declare
  v_course_count integer;
  v_status text;
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
begin
  select count(*), max(lifecycle_status)
  into v_course_count, v_status
  from public.academic_courses
  where id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and code = 'MEDSTAT-UG-101';

  if v_course_count <> 1 then
    raise exception
      'MEDSTAT identity gate failed: expected exactly one course, found %.',
      v_course_count;
  end if;

  if v_status <> 'draft' then
    raise exception
      'MEDSTAT architecture can only be installed while course is draft; found %.',
      v_status;
  end if;

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  if v_outcomes <> 0
     or v_modules <> 0
     or v_lessons <> 0
     or v_assessments <> 0 then
    raise exception
      'MEDSTAT clean-slate gate failed: outcomes %, modules %, lessons %, assessments %.',
      v_outcomes,
      v_modules,
      v_lessons,
      v_assessments;
  end if;
end;
$identity$;


-- ============================================================
-- 2. COURSE METADATA
-- ============================================================

update public.academic_courses
set
  description =
    'Health-data types, descriptive statistics, sampling uncertainty, estimation, testing, clinical effect measures, diagnostic accuracy, regression, survival analysis and interpretation in biomedical contexts.',
  minimum_lessons = 36,
  target_min_lessons = 48,
  target_max_lessons = 48,
  prerequisites_note =
    'Introductory algebra and numerical literacy are recommended. No prior formal medical-statistics course is required.',
  audience_note =
    'Designed for undergraduate learners in medicine, health sciences, biomedical sciences, epidemiology, public health and related quantitative disciplines, and as a rigorous foundation for postgraduate study.',
  benchmark_note =
    'The curriculum has been developed using established undergraduate medical-statistics and biostatistics teaching standards as reference points for breadth, depth, clinical interpretation, mathematical rigor and progression.',
  authoring_standard =
    'MAT Medical Statistics Course Standard v1',
  updated_at = now()
where id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;


-- ============================================================
-- 3. VALID OUTCOME TYPE
-- ============================================================

create temporary table medstat_outcome_type
on commit drop
as
select o.outcome_type
from public.academic_course_learning_outcomes o
join public.academic_courses c
  on c.id = o.course_id
where c.code = 'STAT-UG-101'
order by o.sort_order
limit 1;

do $outcome_type_gate$
declare
  v_count integer;
begin
  select count(*)
  into v_count
  from medstat_outcome_type;

  if v_count <> 1 then
    raise exception
      'Could not derive a valid academic_course_learning_outcomes.outcome_type from STAT-UG-101.';
  end if;
end;
$outcome_type_gate$;


-- ============================================================
-- 4. COURSE OUTCOMES
-- ============================================================

insert into public.academic_course_learning_outcomes
(
  course_id,
  outcome,
  outcome_type,
  sort_order
)
select
  '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,
  v.outcome,
  t.outcome_type,
  v.sort_order
from (
  values
('Classify biomedical variables, measurement scales, observational units and study data structures correctly.',10),
('Summarise and visualise health data using methods appropriate to distribution, scale and clinical context.',20),
('Apply probability models and common biomedical distributions to quantify uncertainty in health-data settings.',30),
('Explain sampling variability, sampling distributions, standard errors and repeated-sampling reasoning.',40),
('Construct and interpret point estimates and confidence intervals for common medical-statistical estimands.',50),
('Formulate, conduct and critically interpret hypothesis tests while distinguishing statistical evidence from scientific importance.',60),
('Calculate and interpret absolute and relative clinical effect measures including risks, rates, risk differences, risk ratios, odds ratios and numbers needed to treat.',70),
('Evaluate diagnostic and screening tests using sensitivity, specificity, predictive values, likelihood ratios, ROC curves and threshold trade-offs.',80),
('Interpret correlation, linear regression and logistic regression in biomedical applications, including adjustment and interaction.',90),
('Recognise major study designs and identify confounding, selection bias, information bias and other threats to valid inference.',100),
('Interpret censored time-to-event data using Kaplan-Meier estimation, log-rank comparisons and introductory Cox regression.',110),
('Plan, analyse, report and critically appraise medical-statistical work using reproducible workflows and clinically meaningful interpretation.',120)
) as v(outcome,sort_order)
cross join medstat_outcome_type t;


-- ============================================================
-- 5. MODULES
-- ============================================================

insert into public.academic_course_modules
(
  course_id,
  module_key,
  title,
  description,
  learning_purpose,
  prerequisites_note,
  lifecycle_status,
  sort_order
)
values
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M01','Medical Data & Statistical Thinking','Establish the language of medical statistics, biomedical research questions, observational units, variables, measurement scales and data quality.','Build the conceptual framework needed to translate clinical and population-health questions into statistically well-defined quantities.','Basic numerical literacy and introductory algebra.','draft',10),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M02','Describing & Visualising Health Data','Develop rigorous descriptive summaries and graphical displays for continuous, categorical and skewed biomedical data.','Teach learners to describe distributions before modelling them and to choose summaries that retain clinical meaning.','M01: Medical Data & Statistical Thinking.','draft',20),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M03','Probability, Distributions & Sampling Uncertainty','Develop probability reasoning, common biomedical probability models, sampling distributions and standard-error intuition.','Connect random variation in individuals and samples to statistical uncertainty in health research.','M01-M02 and basic algebra.','draft',30),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M04','Estimation & Confidence Intervals','Develop point estimation, precision, bias, standard errors, confidence intervals and coverage for medical estimands.','Move learners from descriptive analysis to formal quantification of uncertainty around clinically relevant effects.','M03: Probability, Distributions & Sampling Uncertainty.','draft',40),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M05','Hypothesis Testing & Comparing Groups','Develop formal testing, comparison of means and proportions, categorical methods, rank-based methods, power and multiplicity.','Teach hypothesis testing as an inferential framework rather than a mechanical p-value procedure.','M04: Estimation & Confidence Intervals.','draft',50),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M06','Clinical Effect Measures & Diagnostic Accuracy','Develop epidemiological effect measures, absolute and relative effects, diagnostic accuracy and clinical decision measures.','Translate statistical quantities into measures directly used in medicine, epidemiology and diagnostic research.','M03-M05.','draft',60),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M07','Association & Regression in Health Research','Develop correlation, linear regression, multiple regression, logistic regression, interaction and model diagnostics.','Introduce modelling as a unified framework for association, prediction and confounder adjustment in biomedical studies.','M03-M06.','draft',70),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M08','Study Design, Bias & Time-to-Event Data','Develop comparative study designs, bias and confounding, censoring, survival functions, Kaplan-Meier methods and Cox-model foundations.','Connect statistical methods to the design features that determine whether medical evidence is credible.','M01-M07.','draft',80),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,'M09','Applied Medical Statistics & Reproducible Interpretation','Integrate missing-data reasoning, sample-size planning, analysis plans, reproducibility, reporting and critical appraisal.','Synthesize the course into defensible end-to-end medical-statistical practice.','M01-M08.','draft',90);


-- ============================================================
-- 6. LESSONS
-- ============================================================

insert into public.academic_lessons
(
  module_id,
  slug,
  lesson_number,
  title,
  summary,
  lesson_role,
  rigor_level,
  estimated_minutes,
  prerequisites_note,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  lifecycle_status,
  sort_order
)
select
  m.id,
  l.slug,
  l.lesson_number,
  l.title,
  l.summary,
  l.lesson_role,
  l.rigor_level,
  l.estimated_minutes,
  l.prerequisites_note,
  l.tutor_focus,
  l.student_focus,
  l.ai_teaching_note,
  l.lifecycle_status,
  l.sort_order
from (
  values
('M01','medstat-ug-101-l01',1,'Medical Statistics in Clinical & Population Health Research','Introduce the role of statistics in clinical medicine, epidemiology, public health, trials and biomedical research.','core',3,120,'No prior formal statistics required.','Distinguish scientific questions, statistical questions and clinical decisions.','Explain why statistical reasoning is necessary whenever health data vary.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',10),
('M01','medstat-ug-101-l02',2,'Populations, Samples, Units of Analysis & Study Variables','Develop populations, target populations, samples, observational units, variables and levels of analysis.','core',3,120,'Lesson 1.','Prevent confusion between participant, observation, measurement and analytical unit.','Identify the population, sample, unit and variables in biomedical examples.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',20),
('M01','medstat-ug-101-l03',3,'Types of Health Data & Measurement Scales','Classify binary, nominal, ordinal, count, continuous and time-to-event variables and their measurement scales.','core',4,130,'Lessons 1-2.','Link data type to valid summaries and later modelling choices.','Classify variables correctly and justify the classification.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',30),
('M01','medstat-ug-101-l04',4,'Data Quality, Coding, Missingness & Outliers','Introduce data dictionaries, coding conventions, impossible values, missingness, duplicates and outlier investigation.','core',4,130,'Lessons 1-3.','Separate data-quality problems from genuine extreme biological observations.','Audit a small health dataset conceptually before analysis.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',40),
('M01','medstat-ug-101-l05',5,'From Clinical Question to Statistical Estimand','Translate clinical research questions into outcomes, exposures, comparison groups, time horizons and estimands.','problem_class',4,135,'Lessons 1-4.','Frame every method around the quantity the study is trying to estimate.','Rewrite medical questions as precise statistical targets.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',50),
('M02','medstat-ug-101-l06',6,'Frequencies, Proportions & Contingency Tables','Summarise categorical health data with counts, proportions, percentages and cross-tabulations.','core',3,120,'M01.','Emphasise denominators and transparent presentation of missing categories.','Construct and interpret frequency and contingency tables.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',60),
('M02','medstat-ug-101-l07',7,'Mean, Median, Quantiles & Robust Location','Develop measures of centre and positional summaries with biomedical interpretation.','core',4,130,'Lesson 6 and basic arithmetic.','Contrast sensitivity of mean and median to skewness and extreme observations.','Choose and interpret location summaries for realistic health variables.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',70),
('M02','medstat-ug-101-l08',8,'Variance, Standard Deviation, IQR & Distributional Spread','Develop variance, standard deviation, range, IQR and robust measures of dispersion.','core',4,135,'Lesson 7.','Connect mathematical spread to clinical heterogeneity.','Calculate and interpret common measures of variability.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',80),
('M02','medstat-ug-101-l09',9,'Distribution Shape, Skewness, Transformations & Outliers','Analyse symmetry, skewness, multimodality, tails, transformations and unusual observations.','core',4,135,'Lessons 7-8.','Avoid automatic normality assumptions and automatic deletion of outliers.','Describe distributional shape and choose defensible summaries.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',90),
('M02','medstat-ug-101-l10',10,'Biomedical Tables, Graphs & Exploratory Data Analysis','Integrate histograms, boxplots, density displays, bar charts, scatterplots and publication-oriented descriptive tables.','lab',4,150,'Lessons 6-9.','Teach graphical choices that reveal rather than obscure clinical data structure.','Produce and critique a compact exploratory analysis.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',100),
('M03','medstat-ug-101-l11',11,'Probability for Medical Decision-Making','Develop probability rules, conditional probability and Bayes reasoning through medical examples.','core',4,135,'M01-M02.','Use clinical risk and diagnostic reasoning to motivate probability laws.','Calculate and interpret conditional probabilities in health settings.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',110),
('M03','medstat-ug-101-l12',12,'Random Variables & Biomedical Probability Models','Introduce random variables, probability distributions, expectation and variance.','core',4,140,'Lesson 11.','Connect mathematical distributions to mechanisms generating biomedical observations.','Interpret distributional parameters and moments.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',120),
('M03','medstat-ug-101-l13',13,'Binomial, Poisson & Normal Models in Health Data','Develop Binomial, Poisson and Normal models with biomedical applications and model-selection reasoning.','core',5,150,'Lesson 12.','Emphasise mechanism, support and assumptions rather than formula matching.','Select and apply common probability models appropriately.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',130),
('M03','medstat-ug-101-l14',14,'Sampling Distributions, Standard Errors & Repeated Sampling','Develop the distribution of statistics across repeated samples and the meaning of standard error.','core',5,150,'Lessons 11-13.','Separate population variability, sample variability and estimator uncertainty.','Explain and compute standard errors for common estimators.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',140),
('M03','medstat-ug-101-l15',15,'LLN, CLT & Simulation-Based Sampling Intuition','Develop Law of Large Numbers and Central Limit Theorem intuition using analytical and simulation perspectives.','lab',5,155,'Lesson 14.','Use simulation to make asymptotic reasoning visible.','Explain why many estimators become stable and approximately normal.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',150),
('M04','medstat-ug-101-l16',16,'Point Estimation, Bias, Precision & Mean Squared Error','Develop estimators, estimates, bias, variance, precision, consistency and mean squared error.','core',5,150,'M03.','Separate properties of an estimator from the realised numerical estimate.','Evaluate competing estimators conceptually and mathematically.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',160),
('M04','medstat-ug-101-l17',17,'Confidence Intervals for Means','Construct and interpret confidence intervals for means using Normal and t-based reasoning.','core',5,150,'Lesson 16.','Emphasise repeated-sampling coverage and correct interpretation.','Calculate and interpret confidence intervals for population means.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',170),
('M04','medstat-ug-101-l18',18,'Confidence Intervals for Proportions','Develop uncertainty intervals for proportions and discuss limitations of simple Wald intervals.','core',5,150,'Lesson 16 and Binomial models.','Show why interval methods can behave differently for small samples and extreme proportions.','Construct and critique proportion confidence intervals.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',180),
('M04','medstat-ug-101-l19',19,'Confidence Intervals for Differences, Ratios & Paired Effects','Extend interval estimation to mean differences, proportion differences, ratios and paired designs.','core',5,155,'Lessons 17-18.','Make the estimand and design structure explicit before calculation.','Interpret comparative confidence intervals clinically and statistically.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',190),
('M04','medstat-ug-101-l20',20,'Coverage, Bootstrap Intervals & Interpretation of Uncertainty','Develop coverage, confidence level, bootstrap intuition and common confidence-interval misconceptions.','problem_class',5,155,'Lessons 16-19.','Use simulation and counterexamples to correct misinterpretations.','Explain what a confidence interval does and does not claim.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',200),
('M05','medstat-ug-101-l21',21,'Statistical Hypotheses, Test Statistics & P-values','Develop null and alternative hypotheses, test statistics, reference distributions and p-values.','core',5,150,'M04.','Frame tests as evidence about models and estimands rather than binary truth machines.','Formulate hypotheses and interpret p-values correctly.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',210),
('M05','medstat-ug-101-l22',22,'One-Sample & Two-Sample t Methods','Develop one-sample and independent two-sample t procedures, assumptions and confidence-interval connections.','core',5,155,'Lesson 21.','Link testing directly to estimation and effect size.','Perform and interpret t-based comparisons.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',220),
('M05','medstat-ug-101-l23',23,'Paired Data & Repeated Measurements','Develop paired analysis, within-person differences and dependence created by repeated measurements.','core',5,150,'Lesson 22.','Prevent inappropriate treatment of paired observations as independent.','Recognise paired designs and analyse within-unit differences.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',230),
('M05','medstat-ug-101-l24',24,'Categorical Comparisons: Chi-Square & Fisher’s Exact Tests','Develop tests of independence and homogeneity for contingency tables and exact testing for sparse data.','core',5,150,'Lesson 21 and M02 categorical summaries.','Connect observed and expected counts to the null model.','Choose and interpret categorical comparison methods.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',240),
('M05','medstat-ug-101-l25',25,'Non-Parametric Rank-Based Methods','Develop Wilcoxon, Mann-Whitney and rank-based reasoning for non-Gaussian or ordinal outcomes.','core',5,150,'Lessons 21-23.','Avoid presenting non-parametric methods as assumption-free substitutes.','Choose and interpret rank-based methods with their estimands.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',250),
('M05','medstat-ug-101-l26',26,'Type I/II Error, Power, Multiplicity & Testing Strategy','Integrate error rates, power, multiple testing, selective inference and coherent testing strategy.','problem_class',5,160,'Lessons 21-25.','Connect decision thresholds to false-positive and false-negative consequences.','Critically evaluate testing strategies rather than isolated p-values.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',260),
('M06','medstat-ug-101-l27',27,'Risks, Rates, Odds & Person-Time','Develop risks, incidence rates, odds, person-time and denominator selection.','core',5,145,'M03-M05.','Use epidemiological data structures to distinguish risk from rate and odds.','Calculate and interpret core frequency measures.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',270),
('M06','medstat-ug-101-l28',28,'Risk Difference, Risk Ratio & Odds Ratio','Develop absolute and relative comparative effect measures and their interpretation.','core',5,155,'Lesson 27.','Prevent interchange of odds ratios and risk ratios.','Calculate and interpret RD, RR and OR.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',280),
('M06','medstat-ug-101-l29',29,'NNT, NNH, Absolute vs Relative Effects & Clinical Relevance','Develop number needed to treat/harm and compare statistical and clinical importance.','core',5,150,'Lesson 28.','Show how baseline risk changes the meaning of relative effects.','Translate treatment effects into clinically interpretable absolute measures.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',290),
('M06','medstat-ug-101-l30',30,'Sensitivity, Specificity & Diagnostic Test Tables','Develop diagnostic 2x2 tables, sensitivity, specificity and classification errors.','core',5,150,'M03 probability and Lesson 27.','Keep disease status and test status axes conceptually clear.','Calculate and interpret sensitivity and specificity.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',300),
('M06','medstat-ug-101-l31',31,'Predictive Values, Likelihood Ratios & Bayes in Diagnosis','Develop prevalence-dependent predictive values, likelihood ratios and Bayesian updating.','core',5,160,'Lesson 30 and conditional probability.','Make explicit why predictive values depend on prevalence.','Update diagnostic probabilities from pre-test to post-test evidence.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',310),
('M06','medstat-ug-101-l32',32,'ROC Curves, AUC, Thresholds & Diagnostic Performance','Develop continuous diagnostic markers, sensitivity-specificity trade-offs, ROC curves and AUC.','problem_class',5,160,'Lessons 30-31.','Emphasise that threshold selection is a clinical decision problem as well as a statistical one.','Interpret ROC curves and critique diagnostic-performance claims.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',320),
('M07','medstat-ug-101-l33',33,'Correlation & Association in Biomedical Data','Develop covariance, Pearson and Spearman correlation and limitations of association summaries.','core',4,140,'M02-M05.','Separate association from causation and correlation from agreement.','Calculate and interpret common association measures.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',330),
('M07','medstat-ug-101-l34',34,'Simple Linear Regression','Develop the linear model, least squares, coefficients, residuals and inference for a continuous outcome.','core',5,160,'Lesson 33 and M03-M05.','Tie slope interpretation to units and scientific context.','Fit and interpret a simple linear regression conceptually and computationally.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',340),
('M07','medstat-ug-101-l35',35,'Multiple Linear Regression & Confounding Adjustment','Extend linear regression to multiple predictors and introduce adjusted associations and confounding.','core',5,165,'Lesson 34.','Explain coefficient interpretation conditional on included covariates.','Interpret adjusted regression coefficients and confounding patterns.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',350),
('M07','medstat-ug-101-l36',36,'Logistic Regression for Binary Outcomes','Develop logistic regression, log-odds, odds ratios, predicted probabilities and binary outcomes.','core',5,170,'M06 and Lessons 34-35.','Translate model coefficients back into clinically meaningful quantities.','Interpret logistic coefficients, odds ratios and predictions.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',360),
('M07','medstat-ug-101-l37',37,'Interaction, Effect Modification & Nonlinearity','Develop interaction terms, subgroup effects and introductory nonlinear functional forms.','core',5,165,'Lessons 35-36.','Distinguish effect modification from confounding.','Interpret interaction on the scale used by the model.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',370),
('M07','medstat-ug-101-l38',38,'Model Diagnostics, Assumptions & Interpretation','Integrate residual diagnostics, influential observations, calibration, discrimination and responsible model interpretation.','problem_class',5,170,'Lessons 34-37.','Treat diagnostics as part of inference rather than an optional afterthought.','Critique model assumptions and communicate limitations.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',380),
('M08','medstat-ug-101-l39',39,'Randomised Trials & Principles of Comparative Study Design','Develop randomisation, allocation, blinding, control groups, intention-to-treat reasoning and trial estimands.','core',5,155,'M01-M07.','Link design decisions to bias control and causal interpretation.','Explain why randomisation changes the inferential problem.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',390),
('M08','medstat-ug-101-l40',40,'Cohort, Case-Control & Cross-Sectional Studies','Compare major observational study designs, sampling mechanisms and natural effect measures.','core',5,155,'Lesson 39.','Use the sampling design to determine what can be estimated directly.','Identify design type and appropriate measures from study descriptions.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',400),
('M08','medstat-ug-101-l41',41,'Selection Bias, Information Bias & Confounding','Develop major bias structures and confounding with biomedical examples and causal interpretation.','core',5,165,'Lessons 39-40.','Separate random error from systematic error.','Identify likely bias pathways and consequences for interpretation.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',410),
('M08','medstat-ug-101-l42',42,'Survival Data, Censoring & Kaplan-Meier Estimation','Introduce time-to-event outcomes, censoring, survival functions, hazards and Kaplan-Meier estimation.','core',5,170,'M03-M07.','Make risk sets and censoring visible before introducing formulas.','Interpret Kaplan-Meier curves and survival probabilities.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',420),
('M08','medstat-ug-101-l43',43,'Log-Rank Testing & Cox Regression Foundations','Develop group comparison by log-rank test and introductory proportional-hazards regression.','core',5,175,'Lesson 42.','Distinguish survival probabilities, hazards and hazard ratios.','Interpret log-rank comparisons and introductory Cox-model output.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',430),
('M09','medstat-ug-101-l44',44,'Missing Data Mechanisms & Practical Strategies','Develop MCAR, MAR and MNAR concepts, complete-case analysis and introductory imputation principles.','core',5,155,'M01-M08.','Treat missingness as part of the data-generating process rather than data cleaning.','Identify missing-data mechanisms and critique simple handling strategies.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',440),
('M09','medstat-ug-101-l45',45,'Sample Size, Power & Precision Planning','Develop sample-size reasoning from precision, effect size, variability, event rates and power.','core',5,160,'M04-M06.','Emphasise assumptions behind sample-size calculations.','Explain how design parameters determine required sample size.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',450),
('M09','medstat-ug-101-l46',46,'Analysis Plans, Subgroups, Multiplicity & Research Transparency','Develop prespecification, primary outcomes, subgroup analysis, multiplicity and transparent analysis planning.','core',5,160,'M05-M08.','Show how undisclosed analytic flexibility can distort evidence.','Distinguish confirmatory from exploratory analysis.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',460),
('M09','medstat-ug-101-l47',47,'Reproducible Medical Statistical Analysis & Reporting','Integrate reproducible workflows, tables, figures, methods, effect estimates, uncertainty and reporting standards.','lab',5,170,'M01-M08.','Require traceable analysis decisions and reproducible outputs.','Produce a defensible medical-statistical analysis narrative.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',470),
('M09','medstat-ug-101-l48',48,'Integrated Medical Statistics Case Study & Critical Appraisal','Synthesize design, data description, uncertainty, effect measures, modelling and interpretation in a complete biomedical case.','problem_class',5,180,'Lessons 1-47.','Use an end-to-end case to diagnose gaps in statistical reasoning.','Defend method selection, calculations, interpretation and limitations.','Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.','draft',480)
) as l(
  module_key,
  slug,
  lesson_number,
  title,
  summary,
  lesson_role,
  rigor_level,
  estimated_minutes,
  prerequisites_note,
  tutor_focus,
  student_focus,
  ai_teaching_note,
  lifecycle_status,
  sort_order
)
join public.academic_course_modules m
  on m.course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
 and m.module_key = l.module_key;


-- ============================================================
-- 7. ASSESSMENT CONTAINERS
-- ============================================================

insert into public.academic_course_assessments
(
  course_id,
  module_id,
  slug,
  title,
  assessment_type,
  description,
  marks,
  estimated_minutes,
  lifecycle_status,
  sort_order
)
values
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'medical-statistics-foundations-diagnostic','Medical Statistics Foundations Diagnostic','diagnostic','Diagnostic assessment covering health-data types, descriptive summaries, probability, uncertainty and interpretation.',null,40,'draft',10),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'problem-set-1-data-description-sampling','Problem Set 1: Health Data, Description & Sampling','problem_set','Structured problems covering data types, descriptive statistics, probability models, sampling distributions and standard errors.',60,150,'draft',20),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'problem-set-2-estimation-testing','Problem Set 2: Estimation & Statistical Testing','problem_set','Problems covering point estimation, confidence intervals, hypothesis testing, paired and independent comparisons, categorical methods and power.',70,180,'draft',30),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'computational-medical-statistics-lab','Computational Medical Statistics Lab','coding_lab','Reproducible analysis of a biomedical dataset including descriptive analysis, interval estimation, testing and graphical interpretation.',50,180,'draft',40),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'midterm-examination','Midterm Examination','midterm','Integrated examination covering Modules M01-M05.',100,120,'draft',50),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'clinical-effect-diagnostic-case-study','Clinical Effect Measures & Diagnostic Accuracy Case Study','case_study','Applied clinical interpretation of risks, rates, treatment effects, diagnostic accuracy, likelihood ratios and ROC analysis.',70,180,'draft',60),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'final-examination','Final Examination','final_exam','Comprehensive examination integrating medical-statistical reasoning across the full course.',100,180,'draft',70),
('45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,null,'tutor-mastery-oral-viva','Tutor Mastery Oral Viva','oral_viva','Oral defence of core medical-statistical concepts, assumptions, interpretation and teaching decisions.',40,45,'draft',80);


-- ============================================================
-- 8. RELEASE CHECK FOUNDATION
-- ============================================================

insert into public.academic_course_release_checks
(
  course_id,
  check_key,
  check_label,
  status,
  note
)
values
(
  '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,
  'academic_qa',
  'Academic QA',
  'pending',
  'Complete academic review after lesson content, teaching intelligence and assessment questions are authored.'
),
(
  '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid,
  'mobile_rendering',
  'Mobile rendering',
  'pending',
  'Verify course, lessons, equations, tables, assessments and review pages across supported mobile widths.'
)
on conflict (course_id,check_key)
do nothing;


-- ============================================================
-- 9. VERIFICATION GATES
-- ============================================================

do $verify$
declare
  v_outcomes integer;
  v_modules integer;
  v_lessons integer;
  v_assessments integer;
  v_distinct_lesson_numbers integer;
  v_min_lesson integer;
  v_max_lesson integer;
  v_non_draft_modules integer;
  v_non_draft_lessons integer;
  v_non_draft_assessments integer;
  v_bad_module_counts integer;
  v_named_benchmark integer;
  v_checks integer;
begin

  select count(*)
  into v_outcomes
  from public.academic_course_learning_outcomes
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  if v_outcomes <> 12 then
    raise exception
      'MEDSTAT expected 12 course outcomes, found %.',
      v_outcomes;
  end if;


  select count(*)
  into v_modules
  from public.academic_course_modules
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  if v_modules <> 9 then
    raise exception
      'MEDSTAT expected 9 modules, found %.',
      v_modules;
  end if;


  select
    count(*),
    count(distinct l.lesson_number),
    min(l.lesson_number),
    max(l.lesson_number)
  into
    v_lessons,
    v_distinct_lesson_numbers,
    v_min_lesson,
    v_max_lesson
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  if v_lessons <> 48
     or v_distinct_lesson_numbers <> 48
     or v_min_lesson <> 1
     or v_max_lesson <> 48 then
    raise exception
      'MEDSTAT lesson sequence gate failed: total %, distinct %, min %, max %.',
      v_lessons,
      v_distinct_lesson_numbers,
      v_min_lesson,
      v_max_lesson;
  end if;


  select count(*)
  into v_bad_module_counts
  from (
    values
      ('M01',5),
      ('M02',5),
      ('M03',5),
      ('M04',5),
      ('M05',6),
      ('M06',6),
      ('M07',6),
      ('M08',5),
      ('M09',5)
  ) expected(module_key,expected_lessons)
  left join (
    select
      m.module_key,
      count(l.id)::integer as lessons
    from public.academic_course_modules m
    left join public.academic_lessons l
      on l.module_id = m.id
    where m.course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    group by m.module_key
  ) actual
    on actual.module_key = expected.module_key
  where coalesce(actual.lessons,0) <> expected.expected_lessons;

  if v_bad_module_counts <> 0 then
    raise exception
      'MEDSTAT module lesson-count gate failed for % module(s).',
      v_bad_module_counts;
  end if;


  select count(*)
  into v_assessments
  from public.academic_course_assessments
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  if v_assessments <> 8 then
    raise exception
      'MEDSTAT expected 8 assessments, found %.',
      v_assessments;
  end if;


  select count(*)
  into v_non_draft_modules
  from public.academic_course_modules
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and lifecycle_status <> 'draft';

  select count(*)
  into v_non_draft_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and l.lifecycle_status <> 'draft';

  select count(*)
  into v_non_draft_assessments
  from public.academic_course_assessments
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and lifecycle_status <> 'draft';

  if v_non_draft_modules <> 0
     or v_non_draft_lessons <> 0
     or v_non_draft_assessments <> 0 then
    raise exception
      'MEDSTAT lifecycle gate failed: modules %, lessons %, assessments % outside draft.',
      v_non_draft_modules,
      v_non_draft_lessons,
      v_non_draft_assessments;
  end if;


  select count(*)
  into v_named_benchmark
  from public.academic_courses
  where id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and (
      benchmark_note ilike '%Stanford%'
      or benchmark_note ilike '%Harvard%'
      or benchmark_note ilike '%Oxford%'
      or benchmark_note ilike '%Cambridge%'
    );

  if v_named_benchmark <> 0 then
    raise exception
      'Named university references remain in MEDSTAT benchmark note.';
  end if;


  select count(*)
  into v_checks
  from public.academic_course_release_checks
  where course_id = '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and check_key in (
      'academic_qa',
      'mobile_rendering'
    );

  if v_checks <> 2 then
    raise exception
      'MEDSTAT expected 2 manual release checks, found %.',
      v_checks;
  end if;

end;
$verify$;

commit;
