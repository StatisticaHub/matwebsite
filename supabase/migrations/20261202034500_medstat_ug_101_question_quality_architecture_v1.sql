begin;

-- ============================================================
-- MEDSTAT-UG-101
-- Question quality architecture completion
--
-- Adds only genuinely missing canonical concepts.
-- Reuses existing approved Statistics concepts wherever possible.
--
-- Then:
--   1. maps all 76 MEDSTAT questions to exactly one primary concept
--   2. maps each question to one canonical learning objective
--   3. adds two progressive hints per question
--   4. verifies all 76 pass the canonical quality evaluator
-- ============================================================


-- ============================================================
-- 0. PRECONDITION GUARD
-- ============================================================

do $guard$
declare
  v_course_id uuid;
  v_questions integer;
  v_concepts integer;
  v_objectives integer;
  v_hints integer;
begin

  select id
  into v_course_id
  from public.academic_courses
  where code = 'MEDSTAT-UG-101';

  if v_course_id is null then
    raise exception
      'MEDSTAT-UG-101 course not found.';
  end if;

  if v_course_id <>
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  then
    raise exception
      'MEDSTAT-UG-101 course ID mismatch.';
  end if;

  select count(distinct aq.question_id)
  into v_questions
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  where a.course_id = v_course_id;

  if v_questions <> 76 then
    raise exception
      'MEDSTAT-UG-101 expected 76 questions, found %.',
      v_questions;
  end if;

  select count(*)
  into v_concepts
  from public.academic_question_concepts qc
  join public.academic_course_assessment_questions aq
    on aq.question_id = qc.question_id
  join public.academic_course_assessments a
    on a.id = aq.assessment_id
  where a.course_id = v_course_id;

  select count(*)
  into v_objectives
  from public.academic_question_objectives qo
  join public.academic_course_assessment_questions aq
    on aq.question_id = qo.question_id
  join public.academic_course_assessments a
    on a.id = aq.assessment_id
  where a.course_id = v_course_id;

  select count(*)
  into v_hints
  from public.academic_question_hints h
  join public.academic_course_assessment_questions aq
    on aq.question_id = h.question_id
  join public.academic_course_assessments a
    on a.id = aq.assessment_id
  where a.course_id = v_course_id;

  if v_concepts <> 0
     or v_objectives <> 0
     or v_hints <> 0
  then
    raise exception
      'Expected MEDSTAT question architecture to be empty before completion. Concepts %, objectives %, hints %.',
      v_concepts,
      v_objectives,
      v_hints;
  end if;

end;
$guard$;


-- ============================================================
-- 1. ADD MISSING CANONICAL MEDSTAT CONCEPTS
--
-- Existing Statistics topics are intentionally reused.
-- ============================================================


-- Data & Variables
insert into public.academic_concepts (
  topic_id,
  slug,
  name,
  summary,
  difficulty,
  estimated_learning_minutes,
  lifecycle_status,
  sort_order,
  reviewed_at,
  review_notes
)
values
(
  '455b1440-1776-426b-b2cc-9657482d0d15'::uuid,
  'clinical-data-quality',
  'Clinical Data Quality',
  'Validation, coding, missingness, impossible values, duplicates, measurement problems and data-quality checks in health datasets.',
  3,
  45,
  'approved',
  200,
  now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Study Design Foundations
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '4c47fa30-10fe-4cc9-8087-ba743953b240'::uuid,
  'incidence-rates',
  'Incidence Rates & Person-Time',
  'Event rates expressed relative to person-time, including interpretation and distinction from risks and proportions.',
  3, 45, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
),
(
  '4c47fa30-10fe-4cc9-8087-ba743953b240'::uuid,
  'clustering-in-health-data',
  'Clustering in Health Data',
  'Dependence induced when observations are grouped within patients, centres, households or other analytical clusters.',
  4, 50, 'approved', 220, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
),
(
  '4c47fa30-10fe-4cc9-8087-ba743953b240'::uuid,
  'missing-data-mechanisms',
  'Missing Data Mechanisms',
  'MCAR, MAR and MNAR mechanisms, their assumptions and implications for statistical analysis and sensitivity analysis.',
  4, 60, 'approved', 230, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
),
(
  '4c47fa30-10fe-4cc9-8087-ba743953b240'::uuid,
  'immortal-time-bias',
  'Immortal-Time Bias',
  'Bias arising when exposure classification creates a period during which the outcome could not have occurred for an individual classified as exposed.',
  5, 50, 'approved', 240, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Contingency Tables
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '932f8d85-fe49-4308-9400-8b6f5bc0f0f4'::uuid,
  'clinical-effect-measures',
  'Clinical Effect Measures',
  'Absolute and relative effect measures including risk difference, risk ratio, relative risk reduction and number needed to treat.',
  4, 60, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
),
(
  '932f8d85-fe49-4308-9400-8b6f5bc0f0f4'::uuid,
  'diagnostic-accuracy',
  'Diagnostic Accuracy',
  'Sensitivity, specificity and classification accuracy of diagnostic and screening tests using two-by-two tables.',
  4, 60, 'approved', 220, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Conditional Probability
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  'e20ea691-4c80-4eea-92f0-e411d74f2e1e'::uuid,
  'predictive-values',
  'Predictive Values',
  'Positive and negative predictive values and their dependence on prevalence and pre-test probability.',
  4, 50, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
),
(
  'e20ea691-4c80-4eea-92f0-e411d74f2e1e'::uuid,
  'diagnostic-likelihood-ratios',
  'Diagnostic Likelihood Ratios',
  'Positive and negative likelihood ratios and their role in updating pre-test odds to post-test odds.',
  4, 55, 'approved', 220, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Logistic Regression
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '9e1613d4-151e-4a2a-97a9-945461e889e1'::uuid,
  'roc-analysis',
  'ROC Curves & AUC',
  'Receiver-operating-characteristic curves, classification thresholds, sensitivity-specificity trade-offs and area under the curve.',
  4, 60, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- P-values & Statistical Significance
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '6f0bdae3-ac53-4f10-95da-699f78b4aae4'::uuid,
  'multiple-testing-holm',
  'Multiple Testing & Holm Procedure',
  'Multiplicity, family-wise error control and sequential Holm adjustment for multiple hypothesis tests.',
  4, 55, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Confidence Intervals
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '473b43c4-f8fb-44ea-9095-b78ea766245c'::uuid,
  'paired-data-inference',
  'Paired Data Inference',
  'Inference based on within-unit differences when observations are naturally paired or repeatedly measured.',
  4, 55, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
),
(
  '473b43c4-f8fb-44ea-9095-b78ea766245c'::uuid,
  'welch-t-inference',
  'Welch t Inference',
  'Inference for differences in independent means allowing unequal variances and unequal effective precision.',
  4, 55, 'approved', 220, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Multiple Linear Regression
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '91fe5429-3865-41b2-aa23-56a1af76b605'::uuid,
  'interaction-effect-modification',
  'Interaction & Effect Modification',
  'How the association between an exposure and outcome can vary across levels of another variable, including regression interaction terms.',
  4, 60, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Survival Data & Censoring
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  '9e675274-93b0-4750-88fc-7679d07dbbeb'::uuid,
  'competing-risks',
  'Competing Risks',
  'Time-to-event settings in which occurrence of one event type prevents or alters observation of another event type.',
  5, 65, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- Statistical Interpretation
insert into public.academic_concepts (
  topic_id, slug, name, summary,
  difficulty, estimated_learning_minutes,
  lifecycle_status, sort_order,
  reviewed_at, review_notes
)
values
(
  'fad38584-a05a-4576-abc3-8d57c17494a9'::uuid,
  'model-family-selection',
  'Statistical Model Family Selection',
  'Choosing statistical model families according to outcome type, dependence structure, estimand, distributional assumptions and scientific objective.',
  4, 60, 'approved', 210, now(),
  'Approved as canonical MEDSTAT concept for MEDSTAT-UG-101 assessment alignment.'
)
on conflict (topic_id, slug) do nothing;


-- ============================================================
-- 2. LEARNING OBJECTIVES FOR NEW CONCEPTS
-- ============================================================

with objective_seed(
  concept_slug,
  objective,
  objective_type,
  sort_order
) as (
  values

  ('clinical-data-quality',
   'Identify coding errors, impossible values, duplication, missingness and measurement problems in health datasets.',
   'apply', 10),
  ('clinical-data-quality',
   'Analyse whether unusual observations represent data errors or genuine clinical variation.',
   'analyse', 20),
  ('clinical-data-quality',
   'Evaluate a reproducible data-validation strategy before statistical modelling.',
   'evaluate', 30),

  ('incidence-rates',
   'Distinguish risks, proportions and incidence rates based on their denominators and time scales.',
   'understand', 10),
  ('incidence-rates',
   'Calculate incidence rates using events and person-time at risk.',
   'apply', 20),
  ('incidence-rates',
   'Evaluate the interpretation of rate ratios and person-time comparisons.',
   'evaluate', 30),

  ('clustering-in-health-data',
   'Recognise dependence created by repeated or clustered observations.',
   'understand', 10),
  ('clustering-in-health-data',
   'Analyse how clustering affects standard errors and effective information.',
   'analyse', 20),
  ('clustering-in-health-data',
   'Evaluate whether an analysis appropriately accounts for the unit of analysis and dependence structure.',
   'evaluate', 30),

  ('missing-data-mechanisms',
   'Distinguish MCAR, MAR and MNAR assumptions.',
   'understand', 10),
  ('missing-data-mechanisms',
   'Analyse how missing-data mechanisms affect estimation and interpretation.',
   'analyse', 20),
  ('missing-data-mechanisms',
   'Evaluate sensitivity analyses for departures from MAR assumptions.',
   'evaluate', 30),

  ('immortal-time-bias',
   'Define immortal-time bias and identify the time interval responsible for the bias.',
   'understand', 10),
  ('immortal-time-bias',
   'Analyse how time-dependent exposure classification can generate immortal-time bias.',
   'analyse', 20),
  ('immortal-time-bias',
   'Evaluate study-design and modelling strategies that avoid immortal-time bias.',
   'evaluate', 30),

  ('clinical-effect-measures',
   'Distinguish absolute and relative clinical treatment-effect measures.',
   'understand', 10),
  ('clinical-effect-measures',
   'Calculate risk difference, risk ratio, relative risk reduction and number needed to treat.',
   'apply', 20),
  ('clinical-effect-measures',
   'Evaluate clinical effect measures together with uncertainty and baseline risk.',
   'evaluate', 30),

  ('diagnostic-accuracy',
   'Define sensitivity and specificity using disease-status and test-result conditioning.',
   'understand', 10),
  ('diagnostic-accuracy',
   'Calculate sensitivity and specificity from a diagnostic two-by-two table.',
   'apply', 20),
  ('diagnostic-accuracy',
   'Evaluate diagnostic accuracy in relation to thresholds, spectrum and intended clinical use.',
   'evaluate', 30),

  ('predictive-values',
   'Define positive and negative predictive values.',
   'understand', 10),
  ('predictive-values',
   'Calculate predictive values using prevalence and diagnostic-test characteristics.',
   'apply', 20),
  ('predictive-values',
   'Evaluate how predictive values change when disease prevalence changes.',
   'evaluate', 30),

  ('diagnostic-likelihood-ratios',
   'Define positive and negative diagnostic likelihood ratios.',
   'understand', 10),
  ('diagnostic-likelihood-ratios',
   'Use likelihood ratios to update pre-test odds to post-test odds.',
   'apply', 20),
  ('diagnostic-likelihood-ratios',
   'Evaluate diagnostic evidence using likelihood ratios rather than predictive values alone.',
   'evaluate', 30),

  ('roc-analysis',
   'Explain ROC curves as sensitivity-specificity trade-offs across thresholds.',
   'understand', 10),
  ('roc-analysis',
   'Analyse threshold changes using ROC coordinates and classification consequences.',
   'analyse', 20),
  ('roc-analysis',
   'Evaluate AUC as a discrimination measure and distinguish it from predictive value.',
   'evaluate', 30),

  ('multiple-testing-holm',
   'Explain why multiple testing inflates family-wise Type I error.',
   'understand', 10),
  ('multiple-testing-holm',
   'Apply the Holm sequential adjustment procedure to ordered p-values.',
   'apply', 20),
  ('multiple-testing-holm',
   'Evaluate multiplicity control together with power and scientific interpretation.',
   'evaluate', 30),

  ('paired-data-inference',
   'Recognise when observations form paired or within-unit comparisons.',
   'understand', 10),
  ('paired-data-inference',
   'Construct inference using the distribution of within-pair differences.',
   'apply', 20),
  ('paired-data-inference',
   'Evaluate the consequences of incorrectly treating paired data as independent.',
   'evaluate', 30),

  ('welch-t-inference',
   'Explain why Welch inference does not require equal population variances.',
   'understand', 10),
  ('welch-t-inference',
   'Construct a Welch confidence interval or test for a difference in independent means.',
   'apply', 20),
  ('welch-t-inference',
   'Evaluate when Welch inference is preferable to pooled-variance methods.',
   'evaluate', 30),

  ('interaction-effect-modification',
   'Interpret regression interaction terms as modification of an association across another variable.',
   'understand', 10),
  ('interaction-effect-modification',
   'Analyse predicted effects from regression models containing interactions.',
   'analyse', 20),
  ('interaction-effect-modification',
   'Evaluate interaction estimates without confusing statistical interaction with causality.',
   'evaluate', 30),

  ('competing-risks',
   'Define competing events in time-to-event analysis.',
   'understand', 10),
  ('competing-risks',
   'Distinguish cause-specific hazards from cumulative incidence.',
   'analyse', 20),
  ('competing-risks',
   'Evaluate interpretation of event probabilities when competing risks are present.',
   'evaluate', 30),

  ('model-family-selection',
   'Identify statistical model families appropriate to common outcome types and study structures.',
   'understand', 10),
  ('model-family-selection',
   'Select a model family using outcome support, estimand and dependence structure.',
   'apply', 20),
  ('model-family-selection',
   'Evaluate whether a modelling choice answers the scientific question and respects key assumptions.',
   'evaluate', 30)
)
insert into public.academic_learning_objectives (
  concept_id,
  objective,
  objective_type,
  sort_order
)
select
  c.id,
  os.objective,
  os.objective_type,
  os.sort_order
from objective_seed os
join public.academic_concepts c
  on c.slug = os.concept_slug
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- 3. EXACT MEDSTAT QUESTION -> PRIMARY CONCEPT MAP
-- ============================================================

create temporary table medstat_question_map (
  question_slug text primary key,
  concept_slug text not null
) on commit drop;


insert into medstat_question_map
(question_slug, concept_slug)
values

-- Problem Set 1
('medstat-ug-101-ps1-q01','clinical-data-quality'),
('medstat-ug-101-ps1-q02','arithmetic-mean'),
('medstat-ug-101-ps1-q03','standard-deviation'),
('medstat-ug-101-ps1-q04','bayes-theorem'),
('medstat-ug-101-ps1-q05','poisson-distribution'),
('medstat-ug-101-ps1-q06','incidence-rates'),
('medstat-ug-101-ps1-q07','normal-distribution'),
('medstat-ug-101-ps1-q08','sampling-distribution'),
('medstat-ug-101-ps1-q09','central-limit-theorem'),
('medstat-ug-101-ps1-q10','reproducible-workflow'),

-- Problem Set 2
('medstat-ug-101-ps2-q01','estimator-bias'),
('medstat-ug-101-ps2-q02','confidence-interval-mean'),
('medstat-ug-101-ps2-q03','confidence-interval-proportion'),
('medstat-ug-101-ps2-q04','welch-t-inference'),
('medstat-ug-101-ps2-q05','paired-data-inference'),
('medstat-ug-101-ps2-q06','clinical-effect-measures'),
('medstat-ug-101-ps2-q07','confidence-interval-mean'),
('medstat-ug-101-ps2-q08','chi-square-independence'),
('medstat-ug-101-ps2-q09','mann-whitney-u'),
('medstat-ug-101-ps2-q10','multiple-testing-holm'),

-- Computational lab
('medstat-ug-101-lab-q01','clinical-data-quality'),
('medstat-ug-101-lab-q02','reproducible-workflow'),
('medstat-ug-101-lab-q03','reproducible-workflow'),
('medstat-ug-101-lab-q04','paired-data-inference'),
('medstat-ug-101-lab-q05','clinical-effect-measures'),
('medstat-ug-101-lab-q06','reproducible-workflow'),

-- Midterm
('medstat-ug-101-mid-q01','clustering-in-health-data'),
('medstat-ug-101-mid-q02','median'),
('medstat-ug-101-mid-q03','bayes-theorem'),
('medstat-ug-101-mid-q04','sampling-distribution'),
('medstat-ug-101-mid-q05','confidence-interval-mean'),
('medstat-ug-101-mid-q06','welch-t-inference'),
('medstat-ug-101-mid-q07','paired-data-inference'),
('medstat-ug-101-mid-q08','clinical-effect-measures'),
('medstat-ug-101-mid-q09','statistical-practical-significance'),
('medstat-ug-101-mid-q10','mann-whitney-u'),
('medstat-ug-101-mid-q11','statistical-power'),
('medstat-ug-101-mid-q12','multiple-testing-holm'),

-- Clinical case study
('medstat-ug-101-case-q01','clinical-effect-measures'),
('medstat-ug-101-case-q02','incidence-rates'),
('medstat-ug-101-case-q03','clinical-effect-measures'),
('medstat-ug-101-case-q04','diagnostic-accuracy'),
('medstat-ug-101-case-q05','predictive-values'),
('medstat-ug-101-case-q06','diagnostic-likelihood-ratios'),
('medstat-ug-101-case-q07','roc-analysis'),
('medstat-ug-101-case-q08','roc-analysis'),

-- Final examination
('medstat-ug-101-final-q01','least-squares'),
('medstat-ug-101-final-q02','confounding'),
('medstat-ug-101-final-q03','interaction-effect-modification'),
('medstat-ug-101-final-q04','residual-analysis'),
('medstat-ug-101-final-q05','logistic-regression-coefficient'),
('medstat-ug-101-final-q06','immortal-time-bias'),
('medstat-ug-101-final-q07','missing-data-mechanisms'),
('medstat-ug-101-final-q08','kaplan-meier-estimator'),
('medstat-ug-101-final-q09','competing-risks'),
('medstat-ug-101-final-q10','model-family-selection'),

-- Oral viva
('medstat-ug-101-viva-q01','standard-error'),
('medstat-ug-101-viva-q02','confidence-interval-mean'),
('medstat-ug-101-viva-q03','statistical-practical-significance'),
('medstat-ug-101-viva-q04','adjusted-coefficient'),
('medstat-ug-101-viva-q05','residual-analysis'),
('medstat-ug-101-viva-q06','predictive-values'),
('medstat-ug-101-viva-q07','hazard-function'),
('medstat-ug-101-viva-q08','confounding'),

-- Diagnostic
('medstat-ug-101-diag-q01','data-types'),
('medstat-ug-101-diag-q02','median'),
('medstat-ug-101-diag-q03','incidence-rates'),
('medstat-ug-101-diag-q04','standard-error'),
('medstat-ug-101-diag-q05','confidence-interval-mean'),
('medstat-ug-101-diag-q06','p-value'),
('medstat-ug-101-diag-q07','clinical-effect-measures'),
('medstat-ug-101-diag-q08','diagnostic-accuracy'),
('medstat-ug-101-diag-q09','confounding'),
('medstat-ug-101-diag-q10','pearson-correlation'),
('medstat-ug-101-diag-q11','right-censoring'),
('medstat-ug-101-diag-q12','model-family-selection');


-- ============================================================
-- 4. VALIDATE MAP BEFORE WRITING RELATIONSHIPS
-- ============================================================

do $map_guard$
declare
  v_map_count integer;
  v_missing_questions integer;
  v_missing_concepts integer;
begin

  select count(*)
  into v_map_count
  from medstat_question_map;

  if v_map_count <> 76 then
    raise exception
      'Expected 76 MEDSTAT question mappings, found %.',
      v_map_count;
  end if;

  select count(*)
  into v_missing_questions
  from medstat_question_map m
  left join public.academic_questions q
    on q.slug = m.question_slug
  where q.id is null;

  if v_missing_questions <> 0 then
    raise exception
      'MEDSTAT mapping references % missing questions.',
      v_missing_questions;
  end if;

  select count(*)
  into v_missing_concepts
  from medstat_question_map m
  left join public.academic_concepts c
    on c.slug = m.concept_slug
  where c.id is null;

  if v_missing_concepts <> 0 then
    raise exception
      'MEDSTAT mapping references % missing concepts.',
      v_missing_concepts;
  end if;

end;
$map_guard$;


-- ============================================================
-- 5. PRIMARY CONCEPT MAPPINGS
-- ============================================================

insert into public.academic_question_concepts (
  question_id,
  concept_id,
  is_primary,
  sort_order
)
select
  q.id,
  c.id,
  true,
  10
from medstat_question_map m
join public.academic_questions q
  on q.slug = m.question_slug
join public.academic_concepts c
  on c.slug = m.concept_slug
on conflict (question_id, concept_id) do nothing;


-- ============================================================
-- 6. LEARNING OBJECTIVE MAPPINGS
--
-- Prefer an objective matching the question's cognitive level.
-- Fall back deterministically to the best available objective
-- within the mapped concept.
-- ============================================================

insert into public.academic_question_objectives (
  question_id,
  learning_objective_id
)
select
  q.id,
  chosen.id
from medstat_question_map m
join public.academic_questions q
  on q.slug = m.question_slug
join public.academic_concepts c
  on c.slug = m.concept_slug
cross join lateral (
  select alo.id
  from public.academic_learning_objectives alo
  where alo.concept_id = c.id
  order by
    case
      when alo.objective_type =
           q.cognitive_level
      then 0
      else 1
    end,
    alo.sort_order,
    alo.objective
  limit 1
) chosen
on conflict (
  question_id,
  learning_objective_id
) do nothing;


-- ============================================================
-- 7. PROGRESSIVE HINTS
--
-- Two staged hints are generated from the canonical concept
-- and the objective actually mapped to each question.
-- ============================================================

with mapped as (
  select
    q.id as question_id,
    q.title,
    c.name as concept_name,
    alo.objective
  from medstat_question_map m
  join public.academic_questions q
    on q.slug = m.question_slug
  join public.academic_question_concepts qc
    on qc.question_id = q.id
   and qc.is_primary = true
  join public.academic_concepts c
    on c.id = qc.concept_id
  join public.academic_question_objectives qo
    on qo.question_id = q.id
  join public.academic_learning_objectives alo
    on alo.id = qo.learning_objective_id
)
insert into public.academic_question_hints (
  question_id,
  hint_text,
  hint_level,
  sort_order
)
select
  question_id,
  format(
    'Start by framing "%s" using the core idea of %s. Identify the estimand, conditioning statement, comparison, model feature or source of uncertainty before calculating.',
    title,
    concept_name
  ),
  1,
  10
from mapped

union all

select
  question_id,
  format(
    'Use the linked learning objective as your second step: %s Work through that objective explicitly, then check that your numerical or verbal conclusion is interpreted in the medical-study context.',
    objective
  ),
  2,
  20
from mapped

on conflict (
  question_id,
  sort_order
) do nothing;


-- ============================================================
-- 8. STRUCTURAL VERIFICATION
-- ============================================================

do $structure_verify$
declare
  v_question_count integer;
  v_concept_count integer;
  v_primary_count integer;
  v_objective_count integer;
  v_hint_count integer;
begin

  select count(distinct aq.question_id)
  into v_question_count
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  where a.course_id =
    '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid;

  select count(*)
  into v_concept_count
  from public.academic_question_concepts qc
  where qc.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  );

  select count(*)
  into v_primary_count
  from public.academic_question_concepts qc
  where qc.is_primary = true
    and qc.question_id in (
      select aq.question_id
      from public.academic_course_assessments a
      join public.academic_course_assessment_questions aq
        on aq.assessment_id = a.id
      where a.course_id =
        '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    );

  select count(*)
  into v_objective_count
  from public.academic_question_objectives qo
  where qo.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  );

  select count(*)
  into v_hint_count
  from public.academic_question_hints h
  where h.question_id in (
    select aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id =
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
  );

  if v_question_count <> 76 then
    raise exception
      'Expected 76 questions, found %.',
      v_question_count;
  end if;

  if v_concept_count <> 76 then
    raise exception
      'Expected exactly 76 question-concept mappings, found %.',
      v_concept_count;
  end if;

  if v_primary_count <> 76 then
    raise exception
      'Expected exactly 76 primary concepts, found %.',
      v_primary_count;
  end if;

  if v_objective_count <> 76 then
    raise exception
      'Expected exactly 76 objective mappings, found %.',
      v_objective_count;
  end if;

  if v_hint_count <> 152 then
    raise exception
      'Expected 152 progressive hints, found %.',
      v_hint_count;
  end if;

end;
$structure_verify$;


-- ============================================================
-- 9. CANONICAL QUALITY-GATE VERIFICATION
-- ============================================================

do $quality_verify$
declare
  v_question record;
  v_report jsonb;
  v_ready integer := 0;
  v_blocked integer := 0;
begin

  for v_question in
    select distinct
      q.id,
      q.slug
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    join public.academic_questions q
      on q.id = aq.question_id
    where a.course_id =
      '45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    order by q.slug
  loop

    v_report :=
      public.mat_academic_question_quality_report(
        v_question.id
      );

    if coalesce(
      (v_report ->> 'ready')::boolean,
      false
    ) then
      v_ready := v_ready + 1;
    else
      v_blocked := v_blocked + 1;

      raise exception
        'Quality gate still blocked for %: %',
        v_question.slug,
        v_report -> 'errors';
    end if;

  end loop;

  if v_ready <> 76 or v_blocked <> 0 then
    raise exception
      'MEDSTAT quality completion failed: ready %, blocked %.',
      v_ready,
      v_blocked;
  end if;

end;
$quality_verify$;


commit;
