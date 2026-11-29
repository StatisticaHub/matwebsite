begin;

-- MAT QUESTION BANK V3 — STATISTICAL FOUNDATIONS
-- Adds new draft questions only. Existing questions and learning objectives are preserved.
-- Every question is mapped to one primary concept and one existing learning objective.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'data-types' or name = 'Data Types';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Data Types (data-types) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'data-types' or c.name = 'Data Types';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Data Types (data-types)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'levels-of-measurement' or name = 'Levels of Measurement';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Levels of Measurement (levels-of-measurement) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Levels of Measurement (levels-of-measurement)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'population-and-sample' or name = 'Population and Sample';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Population and Sample (population-and-sample) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'population-and-sample' or c.name = 'Population and Sample';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Population and Sample (population-and-sample)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'parameter-and-statistic' or name = 'Parameter and Statistic';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Parameter and Statistic (parameter-and-statistic) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Parameter and Statistic (parameter-and-statistic)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'confounding' or name = 'Confounding';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Confounding (confounding) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'confounding' or c.name = 'Confounding';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Confounding (confounding)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'bias' or name = 'Bias';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Bias (bias) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'bias' or c.name = 'Bias';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Bias (bias)';
  end if;

end
$preflight$;

-- ============================================================
-- QUESTIONS
-- ============================================================

insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBV3_QUESTION mat-qbv3-data-types-001
-- QBV3_QUESTION mat-qbv3-data-types-002
-- QBV3_QUESTION mat-qbv3-data-types-003
-- QBV3_QUESTION mat-qbv3-data-types-004
-- QBV3_QUESTION mat-qbv3-data-types-005
-- QBV3_QUESTION mat-qbv3-data-types-006
-- QBV3_QUESTION mat-qbv3-data-types-007
-- QBV3_QUESTION mat-qbv3-data-types-008
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-001
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-002
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-003
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-004
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-005
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-006
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-007
-- QBV3_QUESTION mat-qbv3-levels-of-measurement-008
-- QBV3_QUESTION mat-qbv3-population-and-sample-001
-- QBV3_QUESTION mat-qbv3-population-and-sample-002
-- QBV3_QUESTION mat-qbv3-population-and-sample-003
-- QBV3_QUESTION mat-qbv3-population-and-sample-004
-- QBV3_QUESTION mat-qbv3-population-and-sample-005
-- QBV3_QUESTION mat-qbv3-population-and-sample-006
-- QBV3_QUESTION mat-qbv3-population-and-sample-007
-- QBV3_QUESTION mat-qbv3-population-and-sample-008
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-001
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-002
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-003
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-004
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-005
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-006
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-007
-- QBV3_QUESTION mat-qbv3-parameter-and-statistic-008
-- QBV3_QUESTION mat-qbv3-confounding-001
-- QBV3_QUESTION mat-qbv3-confounding-002
-- QBV3_QUESTION mat-qbv3-confounding-003
-- QBV3_QUESTION mat-qbv3-confounding-004
-- QBV3_QUESTION mat-qbv3-confounding-005
-- QBV3_QUESTION mat-qbv3-confounding-006
-- QBV3_QUESTION mat-qbv3-confounding-007
-- QBV3_QUESTION mat-qbv3-confounding-008
-- QBV3_QUESTION mat-qbv3-bias-001
-- QBV3_QUESTION mat-qbv3-bias-002
-- QBV3_QUESTION mat-qbv3-bias-003
-- QBV3_QUESTION mat-qbv3-bias-004
-- QBV3_QUESTION mat-qbv3-bias-005
-- QBV3_QUESTION mat-qbv3-bias-006
-- QBV3_QUESTION mat-qbv3-bias-007
-- QBV3_QUESTION mat-qbv3-bias-008
  ('mat-qbv3-data-types-001', $title_mat_qbv3_data_types_001$Data Types · Misconception check$title_mat_qbv3_data_types_001$, $prompt_mat_qbv3_data_types_001$A dataset contains `patient_id = 10482`, disease stage coded 1–4, and `positive_tests / tests_total`. Which statement is most defensible?$prompt_mat_qbv3_data_types_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_data_types_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_001$),
  ('mat-qbv3-data-types-002', $title_mat_qbv3_data_types_002$Data Types · Conceptual distinction$title_mat_qbv3_data_types_002$, $prompt_mat_qbv3_data_types_002$Explain the central statistical meaning of **Data Types** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_data_types_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_data_types_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_002$),
  ('mat-qbv3-data-types-003', $title_mat_qbv3_data_types_003$Data Types · Applied problem$title_mat_qbv3_data_types_003$, $prompt_mat_qbv3_data_types_003$Classify the following variables and state one modelling implication for each: (i) number of admissions in 12 months, (ii) treatment arm, (iii) time from diagnosis to death or censoring, and (iv) percentage of cells expressing a marker based on 8 positive cells out of 10.$prompt_mat_qbv3_data_types_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_data_types_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_003$),
  ('mat-qbv3-data-types-004', $title_mat_qbv3_data_types_004$Data Types · Diagnose the analysis$title_mat_qbv3_data_types_004$, $prompt_mat_qbv3_data_types_004$A student treats 1,000 clinic visits from 100 patients as 1,000 independent observations because each row is a separate record. Diagnose the problem and explain one consequence for inference.$prompt_mat_qbv3_data_types_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_data_types_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_004$),
  ('mat-qbv3-data-types-005', $title_mat_qbv3_data_types_005$Data Types · Derivation and justification$title_mat_qbv3_data_types_005$, $prompt_mat_qbv3_data_types_005$Explain mathematically why modelling a binary outcome with an unconstrained linear mean can produce incoherent predictions, and show how the logistic transformation avoids that support problem.$prompt_mat_qbv3_data_types_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_data_types_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_005$),
  ('mat-qbv3-data-types-006', $title_mat_qbv3_data_types_006$Data Types · Code and computation$title_mat_qbv3_data_types_006$, $prompt_mat_qbv3_data_types_006$In R, `str(dat)` shows `stage` is integer and `patient_id` is integer. Explain why this output is insufficient to determine their statistical types and give code that would encode stage as an ordered factor.$prompt_mat_qbv3_data_types_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_data_types_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_006$),
  ('mat-qbv3-data-types-007', $title_mat_qbv3_data_types_007$Data Types · Critical evaluation$title_mat_qbv3_data_types_007$, $prompt_mat_qbv3_data_types_007$Critique the statement: “Once every column has been converted to the correct R or Python dtype, the dataset is statistically ready for analysis.”$prompt_mat_qbv3_data_types_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_data_types_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_007$),
  ('mat-qbv3-data-types-008', $title_mat_qbv3_data_types_008$Data Types · MSc/research extension$title_mat_qbv3_data_types_008$, $prompt_mat_qbv3_data_types_008$Explain how variable support and data-generating structure constrain likelihood choice, and give two examples where two variables with the same software dtype should nevertheless use very different statistical models.$prompt_mat_qbv3_data_types_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_data_types_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_data_types_008$),
  ('mat-qbv3-levels-of-measurement-001', $title_mat_qbv3_levels_of_measurement_001$Levels of Measurement · Misconception check$title_mat_qbv3_levels_of_measurement_001$, $prompt_mat_qbv3_levels_of_measurement_001$Which statement about measurement scales is correct?$prompt_mat_qbv3_levels_of_measurement_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_levels_of_measurement_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_001$),
  ('mat-qbv3-levels-of-measurement-002', $title_mat_qbv3_levels_of_measurement_002$Levels of Measurement · Conceptual distinction$title_mat_qbv3_levels_of_measurement_002$, $prompt_mat_qbv3_levels_of_measurement_002$Explain the central statistical meaning of **Levels of Measurement** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_levels_of_measurement_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_levels_of_measurement_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_002$),
  ('mat-qbv3-levels-of-measurement-003', $title_mat_qbv3_levels_of_measurement_003$Levels of Measurement · Applied problem$title_mat_qbv3_levels_of_measurement_003$, $prompt_mat_qbv3_levels_of_measurement_003$For each variable, identify the most defensible measurement scale and justify it briefly: blood group, tumour stage I–IV, Celsius temperature, and elapsed time in seconds.$prompt_mat_qbv3_levels_of_measurement_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_levels_of_measurement_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_003$),
  ('mat-qbv3-levels-of-measurement-004', $title_mat_qbv3_levels_of_measurement_004$Levels of Measurement · Diagnose the analysis$title_mat_qbv3_levels_of_measurement_004$, $prompt_mat_qbv3_levels_of_measurement_004$A researcher reports the mean of a single 5-point Likert item and concludes that the difference between scores 1 and 2 is exactly the same psychological distance as 4 and 5. Evaluate this claim.$prompt_mat_qbv3_levels_of_measurement_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_levels_of_measurement_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_004$),
  ('mat-qbv3-levels-of-measurement-005', $title_mat_qbv3_levels_of_measurement_005$Levels of Measurement · Derivation and justification$title_mat_qbv3_levels_of_measurement_005$, $prompt_mat_qbv3_levels_of_measurement_005$Show why a ratio statement such as “20°C is twice 10°C” is not invariant to a change from Celsius to Kelvin, while a difference statement is invariant up to scale.$prompt_mat_qbv3_levels_of_measurement_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_levels_of_measurement_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_005$),
  ('mat-qbv3-levels-of-measurement-006', $title_mat_qbv3_levels_of_measurement_006$Levels of Measurement · Code and computation$title_mat_qbv3_levels_of_measurement_006$, $prompt_mat_qbv3_levels_of_measurement_006$A Python dataframe stores tumour stage as integers 1,2,3,4. Give code that explicitly records the intended order and explain why that is preferable to leaving it as an unconstrained integer.$prompt_mat_qbv3_levels_of_measurement_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_levels_of_measurement_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_006$),
  ('mat-qbv3-levels-of-measurement-007', $title_mat_qbv3_levels_of_measurement_007$Levels of Measurement · Critical evaluation$title_mat_qbv3_levels_of_measurement_007$, $prompt_mat_qbv3_levels_of_measurement_007$Critique the rule: “Never calculate a mean for ordinal data.” Give a nuanced answer suitable for an MSc methods course.$prompt_mat_qbv3_levels_of_measurement_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_levels_of_measurement_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_007$),
  ('mat-qbv3-levels-of-measurement-008', $title_mat_qbv3_levels_of_measurement_008$Levels of Measurement · MSc/research extension$title_mat_qbv3_levels_of_measurement_008$, $prompt_mat_qbv3_levels_of_measurement_008$Explain why identifying a variable as interval or ratio scale does not establish measurement validity across groups, and connect this to measurement invariance or differential item functioning.$prompt_mat_qbv3_levels_of_measurement_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_levels_of_measurement_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_levels_of_measurement_008$),
  ('mat-qbv3-population-and-sample-001', $title_mat_qbv3_population_and_sample_001$Population and Sample · Misconception check$title_mat_qbv3_population_and_sample_001$, $prompt_mat_qbv3_population_and_sample_001$Which statement best distinguishes a target population from a sampling frame?$prompt_mat_qbv3_population_and_sample_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_population_and_sample_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_001$),
  ('mat-qbv3-population-and-sample-002', $title_mat_qbv3_population_and_sample_002$Population and Sample · Conceptual distinction$title_mat_qbv3_population_and_sample_002$, $prompt_mat_qbv3_population_and_sample_002$Explain the central statistical meaning of **Population and Sample** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_population_and_sample_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_population_and_sample_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_002$),
  ('mat-qbv3-population-and-sample-003', $title_mat_qbv3_population_and_sample_003$Population and Sample · Applied problem$title_mat_qbv3_population_and_sample_003$, $prompt_mat_qbv3_population_and_sample_003$A study aims to estimate 5-year cardiovascular risk among UK adults newly diagnosed with type 2 diabetes, but recruits only from one tertiary hospital. Define the target population, source population, and realised sample, and identify the main external-validity concern.$prompt_mat_qbv3_population_and_sample_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_population_and_sample_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_003$),
  ('mat-qbv3-population-and-sample-004', $title_mat_qbv3_population_and_sample_004$Population and Sample · Diagnose the analysis$title_mat_qbv3_population_and_sample_004$, $prompt_mat_qbv3_population_and_sample_004$An online poll receives 200,000 voluntary responses and reports a margin of error of ±0.2%, ignoring how respondents entered the poll. Critique the claim.$prompt_mat_qbv3_population_and_sample_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_population_and_sample_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_004$),
  ('mat-qbv3-population-and-sample-005', $title_mat_qbv3_population_and_sample_005$Population and Sample · Derivation and justification$title_mat_qbv3_population_and_sample_005$, $prompt_mat_qbv3_population_and_sample_005$Under simple random sampling without replacement, explain why the variance of the sample mean contains a finite-population correction and state its form.$prompt_mat_qbv3_population_and_sample_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_population_and_sample_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_005$),
  ('mat-qbv3-population-and-sample-006', $title_mat_qbv3_population_and_sample_006$Population and Sample · Code and computation$title_mat_qbv3_population_and_sample_006$, $prompt_mat_qbv3_population_and_sample_006$You have age-group proportions in a sample and known population proportions. Describe an R or Python workflow for diagnosing and partially correcting composition differences.$prompt_mat_qbv3_population_and_sample_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_population_and_sample_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_006$),
  ('mat-qbv3-population-and-sample-007', $title_mat_qbv3_population_and_sample_007$Population and Sample · Critical evaluation$title_mat_qbv3_population_and_sample_007$, $prompt_mat_qbv3_population_and_sample_007$Evaluate the statement: “A sample is representative if every demographic proportion matches the census.”$prompt_mat_qbv3_population_and_sample_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_population_and_sample_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_007$),
  ('mat-qbv3-population-and-sample-008', $title_mat_qbv3_population_and_sample_008$Population and Sample · MSc/research extension$title_mat_qbv3_population_and_sample_008$, $prompt_mat_qbv3_population_and_sample_008$Contrast design-based and model-based inference and explain when survey weights should enter a regression analysis.$prompt_mat_qbv3_population_and_sample_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_population_and_sample_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_population_and_sample_008$),
  ('mat-qbv3-parameter-and-statistic-001', $title_mat_qbv3_parameter_and_statistic_001$Parameter and Statistic · Misconception check$title_mat_qbv3_parameter_and_statistic_001$, $prompt_mat_qbv3_parameter_and_statistic_001$Which statement is correct in frequentist inference?$prompt_mat_qbv3_parameter_and_statistic_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_parameter_and_statistic_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_001$),
  ('mat-qbv3-parameter-and-statistic-002', $title_mat_qbv3_parameter_and_statistic_002$Parameter and Statistic · Conceptual distinction$title_mat_qbv3_parameter_and_statistic_002$, $prompt_mat_qbv3_parameter_and_statistic_002$Explain the central statistical meaning of **Parameter and Statistic** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_parameter_and_statistic_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_parameter_and_statistic_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_002$),
  ('mat-qbv3-parameter-and-statistic-003', $title_mat_qbv3_parameter_and_statistic_003$Parameter and Statistic · Applied problem$title_mat_qbv3_parameter_and_statistic_003$, $prompt_mat_qbv3_parameter_and_statistic_003$For a study estimating the population mean blood pressure using the sample mean, identify the estimand/parameter, estimator, and realised estimate if the observed sample mean is 128.4 mmHg.$prompt_mat_qbv3_parameter_and_statistic_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_parameter_and_statistic_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_003$),
  ('mat-qbv3-parameter-and-statistic-004', $title_mat_qbv3_parameter_and_statistic_004$Parameter and Statistic · Diagnose the analysis$title_mat_qbv3_parameter_and_statistic_004$, $prompt_mat_qbv3_parameter_and_statistic_004$A trial has treatment crossover. An analyst compares outcomes by treatment actually received and calls that statistic 'the causal treatment effect.' What is missing from the argument?$prompt_mat_qbv3_parameter_and_statistic_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_parameter_and_statistic_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_004$),
  ('mat-qbv3-parameter-and-statistic-005', $title_mat_qbv3_parameter_and_statistic_005$Parameter and Statistic · Derivation and justification$title_mat_qbv3_parameter_and_statistic_005$, $prompt_mat_qbv3_parameter_and_statistic_005$Let `\hat theta = T(X_1,...,X_n)`. Explain why a standard error is defined for the estimator rather than for the fixed parameter in the frequentist framework, and express bias mathematically.$prompt_mat_qbv3_parameter_and_statistic_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_parameter_and_statistic_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_005$),
  ('mat-qbv3-parameter-and-statistic-006', $title_mat_qbv3_parameter_and_statistic_006$Parameter and Statistic · Code and computation$title_mat_qbv3_parameter_and_statistic_006$, $prompt_mat_qbv3_parameter_and_statistic_006$A simulation fixes `mu=10`, repeatedly samples 20 Normal(mu,3) observations, and stores each sample mean. Explain what distribution is being approximated and what should remain fixed across replications.$prompt_mat_qbv3_parameter_and_statistic_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_parameter_and_statistic_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_006$),
  ('mat-qbv3-parameter-and-statistic-007', $title_mat_qbv3_parameter_and_statistic_007$Parameter and Statistic · Critical evaluation$title_mat_qbv3_parameter_and_statistic_007$, $prompt_mat_qbv3_parameter_and_statistic_007$Critique the sentence: “The regression software estimated β1=0.7, therefore the causal effect of X on Y is 0.7.”$prompt_mat_qbv3_parameter_and_statistic_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_parameter_and_statistic_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_007$),
  ('mat-qbv3-parameter-and-statistic-008', $title_mat_qbv3_parameter_and_statistic_008$Parameter and Statistic · MSc/research extension$title_mat_qbv3_parameter_and_statistic_008$, $prompt_mat_qbv3_parameter_and_statistic_008$Explain how modern causal-inference and clinical-trial estimand frameworks extend the elementary parameter/statistic distinction.$prompt_mat_qbv3_parameter_and_statistic_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_parameter_and_statistic_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_parameter_and_statistic_008$),
  ('mat-qbv3-confounding-001', $title_mat_qbv3_confounding_001$Confounding · Misconception check$title_mat_qbv3_confounding_001$, $prompt_mat_qbv3_confounding_001$Which variable should generally NOT be adjusted for when estimating the total effect of A on Y in the DAG `A -> M -> Y`, assuming M has no other relevant role?$prompt_mat_qbv3_confounding_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_confounding_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_001$),
  ('mat-qbv3-confounding-002', $title_mat_qbv3_confounding_002$Confounding · Conceptual distinction$title_mat_qbv3_confounding_002$, $prompt_mat_qbv3_confounding_002$Explain the central statistical meaning of **Confounding** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_confounding_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_confounding_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_002$),
  ('mat-qbv3-confounding-003', $title_mat_qbv3_confounding_003$Confounding · Applied problem$title_mat_qbv3_confounding_003$, $prompt_mat_qbv3_confounding_003$Suppose age affects both treatment choice and mortality. State a causal diagram and write the standardisation formula for the mean outcome under treatment a when age C is discrete.$prompt_mat_qbv3_confounding_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_confounding_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_003$),
  ('mat-qbv3-confounding-004', $title_mat_qbv3_confounding_004$Confounding · Diagnose the analysis$title_mat_qbv3_confounding_004$, $prompt_mat_qbv3_confounding_004$A researcher fits an observational outcome model and includes every available baseline and post-treatment variable 'to control all confounding.' Diagnose at least two ways this strategy can create bias.$prompt_mat_qbv3_confounding_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_confounding_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_004$),
  ('mat-qbv3-confounding-005', $title_mat_qbv3_confounding_005$Confounding · Derivation and justification$title_mat_qbv3_confounding_005$, $prompt_mat_qbv3_confounding_005$Show how Simpson's paradox can arise from different covariate distributions even when stratum-specific effects are stable. Use the law of total expectation in your explanation.$prompt_mat_qbv3_confounding_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_confounding_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_005$),
  ('mat-qbv3-confounding-006', $title_mat_qbv3_confounding_006$Confounding · Code and computation$title_mat_qbv3_confounding_006$, $prompt_mat_qbv3_confounding_006$An R model `glm(y ~ exposure + age + sex, family=binomial())` returns an adjusted exposure coefficient. State what additional checks/assumptions are needed before calling it a causal effect.$prompt_mat_qbv3_confounding_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_confounding_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_006$),
  ('mat-qbv3-confounding-007', $title_mat_qbv3_confounding_007$Confounding · Critical evaluation$title_mat_qbv3_confounding_007$, $prompt_mat_qbv3_confounding_007$Critique the rule: “If the adjusted exposure coefficient differs by more than 10% from the crude coefficient, confounding is present; otherwise it is absent.”$prompt_mat_qbv3_confounding_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_confounding_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_007$),
  ('mat-qbv3-confounding-008', $title_mat_qbv3_confounding_008$Confounding · MSc/research extension$title_mat_qbv3_confounding_008$, $prompt_mat_qbv3_confounding_008$Compare outcome-regression standardisation and inverse-probability weighting for measured confounding control, including one strength and one failure mode of each.$prompt_mat_qbv3_confounding_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_confounding_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confounding_008$),
  ('mat-qbv3-bias-001', $title_mat_qbv3_bias_001$Bias · Misconception check$title_mat_qbv3_bias_001$, $prompt_mat_qbv3_bias_001$Which statement about bias is most accurate?$prompt_mat_qbv3_bias_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_bias_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_001$),
  ('mat-qbv3-bias-002', $title_mat_qbv3_bias_002$Bias · Conceptual distinction$title_mat_qbv3_bias_002$, $prompt_mat_qbv3_bias_002$Explain the central statistical meaning of **Bias** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_bias_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_bias_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_002$),
  ('mat-qbv3-bias-003', $title_mat_qbv3_bias_003$Bias · Applied problem$title_mat_qbv3_bias_003$, $prompt_mat_qbv3_bias_003$A blood-pressure device records every value about 8 mmHg too high. Explain what happens to bias and standard error of the sample mean as sample size becomes extremely large.$prompt_mat_qbv3_bias_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_bias_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_003$),
  ('mat-qbv3-bias-004', $title_mat_qbv3_bias_004$Bias · Diagnose the analysis$title_mat_qbv3_bias_004$, $prompt_mat_qbv3_bias_004$Patients are classified as treated if they receive a drug at any time in the first 90 days after diagnosis, but follow-up for survival starts at diagnosis and treatment is analysed as a fixed baseline variable. Identify the bias and explain the mechanism.$prompt_mat_qbv3_bias_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_bias_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_004$),
  ('mat-qbv3-bias-005', $title_mat_qbv3_bias_005$Bias · Derivation and justification$title_mat_qbv3_bias_005$, $prompt_mat_qbv3_bias_005$In the classical measurement-error model `W=X+U`, with U independent of X and Y and `Y=alpha+beta X+epsilon`, derive the attenuation factor for the simple regression slope using covariance and variance.$prompt_mat_qbv3_bias_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_bias_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_005$),
  ('mat-qbv3-bias-006', $title_mat_qbv3_bias_006$Bias · Code and computation$title_mat_qbv3_bias_006$, $prompt_mat_qbv3_bias_006$A regression analysis switches from conventional to heteroskedasticity-robust standard errors and the exposure coefficient remains unchanged. Explain why this does not prove the estimate is unbiased.$prompt_mat_qbv3_bias_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_bias_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_006$),
  ('mat-qbv3-bias-007', $title_mat_qbv3_bias_007$Bias · Critical evaluation$title_mat_qbv3_bias_007$, $prompt_mat_qbv3_bias_007$A researcher removes all observations more than 3 SD from the mean because 'outliers cause bias.' Evaluate this procedure.$prompt_mat_qbv3_bias_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_bias_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_007$),
  ('mat-qbv3-bias-008', $title_mat_qbv3_bias_008$Bias · MSc/research extension$title_mat_qbv3_bias_008$, $prompt_mat_qbv3_bias_008$Describe a quantitative sensitivity analysis for one form of systematic bias and explain what it adds beyond a conventional confidence interval.$prompt_mat_qbv3_bias_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_bias_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bias_008$)
on conflict (slug) do nothing;

-- ============================================================
-- PRIMARY CONCEPT MAPPINGS
-- ============================================================

with mappings(question_slug, concept_slug, concept_name) as (
  values
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-001
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-002
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-003
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-004
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-005
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-006
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-007
-- QBV3_CONCEPT_MAP mat-qbv3-data-types-008
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-001
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-002
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-003
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-004
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-005
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-006
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-007
-- QBV3_CONCEPT_MAP mat-qbv3-levels-of-measurement-008
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-001
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-002
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-003
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-004
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-005
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-006
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-007
-- QBV3_CONCEPT_MAP mat-qbv3-population-and-sample-008
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-001
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-002
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-003
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-004
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-005
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-006
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-007
-- QBV3_CONCEPT_MAP mat-qbv3-parameter-and-statistic-008
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-001
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-002
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-003
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-004
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-005
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-006
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-007
-- QBV3_CONCEPT_MAP mat-qbv3-confounding-008
-- QBV3_CONCEPT_MAP mat-qbv3-bias-001
-- QBV3_CONCEPT_MAP mat-qbv3-bias-002
-- QBV3_CONCEPT_MAP mat-qbv3-bias-003
-- QBV3_CONCEPT_MAP mat-qbv3-bias-004
-- QBV3_CONCEPT_MAP mat-qbv3-bias-005
-- QBV3_CONCEPT_MAP mat-qbv3-bias-006
-- QBV3_CONCEPT_MAP mat-qbv3-bias-007
-- QBV3_CONCEPT_MAP mat-qbv3-bias-008
    ('mat-qbv3-data-types-001', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-002', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-003', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-004', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-005', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-006', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-007', 'data-types', 'Data Types'),
    ('mat-qbv3-data-types-008', 'data-types', 'Data Types'),
    ('mat-qbv3-levels-of-measurement-001', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-002', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-003', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-004', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-005', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-006', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-007', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-levels-of-measurement-008', 'levels-of-measurement', 'Levels of Measurement'),
    ('mat-qbv3-population-and-sample-001', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-002', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-003', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-004', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-005', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-006', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-007', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-population-and-sample-008', 'population-and-sample', 'Population and Sample'),
    ('mat-qbv3-parameter-and-statistic-001', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-002', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-003', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-004', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-005', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-006', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-007', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-parameter-and-statistic-008', 'parameter-and-statistic', 'Parameter and Statistic'),
    ('mat-qbv3-confounding-001', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-002', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-003', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-004', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-005', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-006', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-007', 'confounding', 'Confounding'),
    ('mat-qbv3-confounding-008', 'confounding', 'Confounding'),
    ('mat-qbv3-bias-001', 'bias', 'Bias'),
    ('mat-qbv3-bias-002', 'bias', 'Bias'),
    ('mat-qbv3-bias-003', 'bias', 'Bias'),
    ('mat-qbv3-bias-004', 'bias', 'Bias'),
    ('mat-qbv3-bias-005', 'bias', 'Bias'),
    ('mat-qbv3-bias-006', 'bias', 'Bias'),
    ('mat-qbv3-bias-007', 'bias', 'Bias'),
    ('mat-qbv3-bias-008', 'bias', 'Bias')
)
insert into public.academic_question_concepts (
  question_id, concept_id, is_primary, sort_order
)
select q.id, c.id, true, 0
from mappings m
join public.academic_questions q on q.slug = m.question_slug
join public.academic_concepts c
  on c.slug = m.concept_slug or c.name = m.concept_name
on conflict do nothing;

-- ============================================================
-- LEARNING OBJECTIVE MAPPINGS
-- Preferred objective type first; deterministic fallback by sort order.
-- ============================================================

with mappings(question_slug, concept_slug, concept_name, preferred_type) as (
  values
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-data-types-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-levels-of-measurement-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-population-and-sample-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-parameter-and-statistic-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-confounding-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-bias-008
    ('mat-qbv3-data-types-001', 'data-types', 'Data Types', 'understand'),
    ('mat-qbv3-data-types-002', 'data-types', 'Data Types', 'understand'),
    ('mat-qbv3-data-types-003', 'data-types', 'Data Types', 'apply'),
    ('mat-qbv3-data-types-004', 'data-types', 'Data Types', 'analyse'),
    ('mat-qbv3-data-types-005', 'data-types', 'Data Types', 'analyse'),
    ('mat-qbv3-data-types-006', 'data-types', 'Data Types', 'apply'),
    ('mat-qbv3-data-types-007', 'data-types', 'Data Types', 'evaluate'),
    ('mat-qbv3-data-types-008', 'data-types', 'Data Types', 'evaluate'),
    ('mat-qbv3-levels-of-measurement-001', 'levels-of-measurement', 'Levels of Measurement', 'understand'),
    ('mat-qbv3-levels-of-measurement-002', 'levels-of-measurement', 'Levels of Measurement', 'understand'),
    ('mat-qbv3-levels-of-measurement-003', 'levels-of-measurement', 'Levels of Measurement', 'apply'),
    ('mat-qbv3-levels-of-measurement-004', 'levels-of-measurement', 'Levels of Measurement', 'analyse'),
    ('mat-qbv3-levels-of-measurement-005', 'levels-of-measurement', 'Levels of Measurement', 'analyse'),
    ('mat-qbv3-levels-of-measurement-006', 'levels-of-measurement', 'Levels of Measurement', 'apply'),
    ('mat-qbv3-levels-of-measurement-007', 'levels-of-measurement', 'Levels of Measurement', 'evaluate'),
    ('mat-qbv3-levels-of-measurement-008', 'levels-of-measurement', 'Levels of Measurement', 'evaluate'),
    ('mat-qbv3-population-and-sample-001', 'population-and-sample', 'Population and Sample', 'understand'),
    ('mat-qbv3-population-and-sample-002', 'population-and-sample', 'Population and Sample', 'understand'),
    ('mat-qbv3-population-and-sample-003', 'population-and-sample', 'Population and Sample', 'apply'),
    ('mat-qbv3-population-and-sample-004', 'population-and-sample', 'Population and Sample', 'analyse'),
    ('mat-qbv3-population-and-sample-005', 'population-and-sample', 'Population and Sample', 'analyse'),
    ('mat-qbv3-population-and-sample-006', 'population-and-sample', 'Population and Sample', 'apply'),
    ('mat-qbv3-population-and-sample-007', 'population-and-sample', 'Population and Sample', 'evaluate'),
    ('mat-qbv3-population-and-sample-008', 'population-and-sample', 'Population and Sample', 'evaluate'),
    ('mat-qbv3-parameter-and-statistic-001', 'parameter-and-statistic', 'Parameter and Statistic', 'understand'),
    ('mat-qbv3-parameter-and-statistic-002', 'parameter-and-statistic', 'Parameter and Statistic', 'understand'),
    ('mat-qbv3-parameter-and-statistic-003', 'parameter-and-statistic', 'Parameter and Statistic', 'apply'),
    ('mat-qbv3-parameter-and-statistic-004', 'parameter-and-statistic', 'Parameter and Statistic', 'analyse'),
    ('mat-qbv3-parameter-and-statistic-005', 'parameter-and-statistic', 'Parameter and Statistic', 'analyse'),
    ('mat-qbv3-parameter-and-statistic-006', 'parameter-and-statistic', 'Parameter and Statistic', 'apply'),
    ('mat-qbv3-parameter-and-statistic-007', 'parameter-and-statistic', 'Parameter and Statistic', 'evaluate'),
    ('mat-qbv3-parameter-and-statistic-008', 'parameter-and-statistic', 'Parameter and Statistic', 'evaluate'),
    ('mat-qbv3-confounding-001', 'confounding', 'Confounding', 'understand'),
    ('mat-qbv3-confounding-002', 'confounding', 'Confounding', 'understand'),
    ('mat-qbv3-confounding-003', 'confounding', 'Confounding', 'apply'),
    ('mat-qbv3-confounding-004', 'confounding', 'Confounding', 'analyse'),
    ('mat-qbv3-confounding-005', 'confounding', 'Confounding', 'analyse'),
    ('mat-qbv3-confounding-006', 'confounding', 'Confounding', 'apply'),
    ('mat-qbv3-confounding-007', 'confounding', 'Confounding', 'evaluate'),
    ('mat-qbv3-confounding-008', 'confounding', 'Confounding', 'evaluate'),
    ('mat-qbv3-bias-001', 'bias', 'Bias', 'understand'),
    ('mat-qbv3-bias-002', 'bias', 'Bias', 'understand'),
    ('mat-qbv3-bias-003', 'bias', 'Bias', 'apply'),
    ('mat-qbv3-bias-004', 'bias', 'Bias', 'analyse'),
    ('mat-qbv3-bias-005', 'bias', 'Bias', 'analyse'),
    ('mat-qbv3-bias-006', 'bias', 'Bias', 'apply'),
    ('mat-qbv3-bias-007', 'bias', 'Bias', 'evaluate'),
    ('mat-qbv3-bias-008', 'bias', 'Bias', 'evaluate')
)
insert into public.academic_question_objectives (
  question_id, learning_objective_id
)
select q.id, objective.id
from mappings m
join public.academic_questions q on q.slug = m.question_slug
join public.academic_concepts c
  on c.slug = m.concept_slug or c.name = m.concept_name
join lateral (
  select alo.id
  from public.academic_learning_objectives alo
  where alo.concept_id = c.id
  order by
    case when alo.objective_type = m.preferred_type then 0 else 1 end,
    alo.sort_order,
    alo.id
  limit 1
) objective on true
on conflict do nothing;

-- ============================================================
-- MULTIPLE-CHOICE OPTIONS + EXPLANATIONS
-- ============================================================

with options(question_slug, option_key, option_text, is_correct, explanation, sort_order) as (
  values
-- QBV3_OPTION mat-qbv3-data-types-001 A
-- QBV3_OPTION mat-qbv3-data-types-001 B
-- QBV3_OPTION mat-qbv3-data-types-001 C
-- QBV3_OPTION mat-qbv3-data-types-001 D
-- QBV3_OPTION mat-qbv3-levels-of-measurement-001 A
-- QBV3_OPTION mat-qbv3-levels-of-measurement-001 B
-- QBV3_OPTION mat-qbv3-levels-of-measurement-001 C
-- QBV3_OPTION mat-qbv3-levels-of-measurement-001 D
-- QBV3_OPTION mat-qbv3-population-and-sample-001 A
-- QBV3_OPTION mat-qbv3-population-and-sample-001 B
-- QBV3_OPTION mat-qbv3-population-and-sample-001 C
-- QBV3_OPTION mat-qbv3-population-and-sample-001 D
-- QBV3_OPTION mat-qbv3-parameter-and-statistic-001 A
-- QBV3_OPTION mat-qbv3-parameter-and-statistic-001 B
-- QBV3_OPTION mat-qbv3-parameter-and-statistic-001 C
-- QBV3_OPTION mat-qbv3-parameter-and-statistic-001 D
-- QBV3_OPTION mat-qbv3-confounding-001 A
-- QBV3_OPTION mat-qbv3-confounding-001 B
-- QBV3_OPTION mat-qbv3-confounding-001 C
-- QBV3_OPTION mat-qbv3-confounding-001 D
-- QBV3_OPTION mat-qbv3-bias-001 A
-- QBV3_OPTION mat-qbv3-bias-001 B
-- QBV3_OPTION mat-qbv3-bias-001 C
-- QBV3_OPTION mat-qbv3-bias-001 D
    ('mat-qbv3-data-types-001', 'A', $opt_mat_qbv3_data_types_001_A$All three variables are quantitative because they are stored numerically.$opt_mat_qbv3_data_types_001_A$, false, $opexp_mat_qbv3_data_types_001_A$Incorrect. Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision. The option `All three variables are quantitative because they are stored numerically.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_data_types_001_A$, 10),
    ('mat-qbv3-data-types-001', 'B', $opt_mat_qbv3_data_types_001_B$`patient_id` is an identifier, disease stage is generally ordinal, and the test proportion should retain its denominator.$opt_mat_qbv3_data_types_001_B$, true, $opexp_mat_qbv3_data_types_001_B$Correct. Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_data_types_001_B$, 20),
    ('mat-qbv3-data-types-001', 'C', $opt_mat_qbv3_data_types_001_C$Disease stage is continuous because it has four ordered numeric values.$opt_mat_qbv3_data_types_001_C$, false, $opexp_mat_qbv3_data_types_001_C$Incorrect. Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision. The option `Disease stage is continuous because it has four ordered numeric values.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_data_types_001_C$, 30),
    ('mat-qbv3-data-types-001', 'D', $opt_mat_qbv3_data_types_001_D$The proportion alone contains all information needed for binomial precision.$opt_mat_qbv3_data_types_001_D$, false, $opexp_mat_qbv3_data_types_001_D$Incorrect. Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision. The option `The proportion alone contains all information needed for binomial precision.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_data_types_001_D$, 40),
    ('mat-qbv3-levels-of-measurement-001', 'A', $opt_mat_qbv3_levels_of_measurement_001_A$Any variable stored as a number is at least interval scale.$opt_mat_qbv3_levels_of_measurement_001_A$, false, $opexp_mat_qbv3_levels_of_measurement_001_A$Incorrect. Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding. The option `Any variable stored as a number is at least interval scale.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_levels_of_measurement_001_A$, 10),
    ('mat-qbv3-levels-of-measurement-001', 'B', $opt_mat_qbv3_levels_of_measurement_001_B$On an interval scale, ratios are invariant but differences are not.$opt_mat_qbv3_levels_of_measurement_001_B$, false, $opexp_mat_qbv3_levels_of_measurement_001_B$Incorrect. Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding. The option `On an interval scale, ratios are invariant but differences are not.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_levels_of_measurement_001_B$, 20),
    ('mat-qbv3-levels-of-measurement-001', 'C', $opt_mat_qbv3_levels_of_measurement_001_C$On an ordinal scale, order is meaningful but equal distances between adjacent categories are not guaranteed.$opt_mat_qbv3_levels_of_measurement_001_C$, true, $opexp_mat_qbv3_levels_of_measurement_001_C$Correct. Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_levels_of_measurement_001_C$, 30),
    ('mat-qbv3-levels-of-measurement-001', 'D', $opt_mat_qbv3_levels_of_measurement_001_D$A ratio-scale variable must be normally distributed.$opt_mat_qbv3_levels_of_measurement_001_D$, false, $opexp_mat_qbv3_levels_of_measurement_001_D$Incorrect. Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding. The option `A ratio-scale variable must be normally distributed.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_levels_of_measurement_001_D$, 40),
    ('mat-qbv3-population-and-sample-001', 'A', $opt_mat_qbv3_population_and_sample_001_A$They are always the same if the sample size is large.$opt_mat_qbv3_population_and_sample_001_A$, false, $opexp_mat_qbv3_population_and_sample_001_A$Incorrect. Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population. The option `They are always the same if the sample size is large.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_population_and_sample_001_A$, 10),
    ('mat-qbv3-population-and-sample-001', 'B', $opt_mat_qbv3_population_and_sample_001_B$The target population is the scientific population of inference; the sampling frame is the operational set or mechanism from which units can be selected.$opt_mat_qbv3_population_and_sample_001_B$, true, $opexp_mat_qbv3_population_and_sample_001_B$Correct. A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_population_and_sample_001_B$, 20),
    ('mat-qbv3-population-and-sample-001', 'C', $opt_mat_qbv3_population_and_sample_001_C$The sampling frame is the analysed sample after exclusions.$opt_mat_qbv3_population_and_sample_001_C$, false, $opexp_mat_qbv3_population_and_sample_001_C$Incorrect. Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population. The option `The sampling frame is the analysed sample after exclusions.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_population_and_sample_001_C$, 30),
    ('mat-qbv3-population-and-sample-001', 'D', $opt_mat_qbv3_population_and_sample_001_D$The target population contains only people who consented to participate.$opt_mat_qbv3_population_and_sample_001_D$, false, $opexp_mat_qbv3_population_and_sample_001_D$Incorrect. Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population. The option `The target population contains only people who consented to participate.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_population_and_sample_001_D$, 40),
    ('mat-qbv3-parameter-and-statistic-001', 'A', $opt_mat_qbv3_parameter_and_statistic_001_A$The population parameter changes from sample to sample, while the estimator is fixed.$opt_mat_qbv3_parameter_and_statistic_001_A$, false, $opexp_mat_qbv3_parameter_and_statistic_001_A$Incorrect. Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions. The option `The population parameter changes from sample to sample, while the estimator is fixed.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_parameter_and_statistic_001_A$, 10),
    ('mat-qbv3-parameter-and-statistic-001', 'B', $opt_mat_qbv3_parameter_and_statistic_001_B$An estimate is the random rule before data are observed.$opt_mat_qbv3_parameter_and_statistic_001_B$, false, $opexp_mat_qbv3_parameter_and_statistic_001_B$Incorrect. Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions. The option `An estimate is the random rule before data are observed.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_parameter_and_statistic_001_B$, 20),
    ('mat-qbv3-parameter-and-statistic-001', 'C', $opt_mat_qbv3_parameter_and_statistic_001_C$The parameter is treated as fixed, while an estimator has a sampling distribution across repeated samples.$opt_mat_qbv3_parameter_and_statistic_001_C$, true, $opexp_mat_qbv3_parameter_and_statistic_001_C$Correct. An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_parameter_and_statistic_001_C$, 30),
    ('mat-qbv3-parameter-and-statistic-001', 'D', $opt_mat_qbv3_parameter_and_statistic_001_D$Every statistic is automatically an unbiased estimator.$opt_mat_qbv3_parameter_and_statistic_001_D$, false, $opexp_mat_qbv3_parameter_and_statistic_001_D$Incorrect. Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions. The option `Every statistic is automatically an unbiased estimator.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_parameter_and_statistic_001_D$, 40),
    ('mat-qbv3-confounding-001', 'A', $opt_mat_qbv3_confounding_001_A$M, because it lies on the causal pathway and adjustment would block part of the total effect.$opt_mat_qbv3_confounding_001_A$, true, $opexp_mat_qbv3_confounding_001_A$Correct. Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_confounding_001_A$, 10),
    ('mat-qbv3-confounding-001', 'B', $opt_mat_qbv3_confounding_001_B$M, because every mediator is also a confounder.$opt_mat_qbv3_confounding_001_B$, false, $opexp_mat_qbv3_confounding_001_B$Incorrect. A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding. The option `M, because every mediator is also a confounder.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confounding_001_B$, 20),
    ('mat-qbv3-confounding-001', 'C', $opt_mat_qbv3_confounding_001_C$M should always be adjusted for to reduce residual variance.$opt_mat_qbv3_confounding_001_C$, false, $opexp_mat_qbv3_confounding_001_C$Incorrect. A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding. The option `M should always be adjusted for to reduce residual variance.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confounding_001_C$, 30),
    ('mat-qbv3-confounding-001', 'D', $opt_mat_qbv3_confounding_001_D$There is no distinction between total and direct effects.$opt_mat_qbv3_confounding_001_D$, false, $opexp_mat_qbv3_confounding_001_D$Incorrect. A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding. The option `There is no distinction between total and direct effects.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confounding_001_D$, 40),
    ('mat-qbv3-bias-001', 'A', $opt_mat_qbv3_bias_001_A$Increasing sample size always eliminates bias.$opt_mat_qbv3_bias_001_A$, false, $opexp_mat_qbv3_bias_001_A$Incorrect. Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error. The option `Increasing sample size always eliminates bias.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bias_001_A$, 10),
    ('mat-qbv3-bias-001', 'B', $opt_mat_qbv3_bias_001_B$Bias and random sampling error are the same phenomenon.$opt_mat_qbv3_bias_001_B$, false, $opexp_mat_qbv3_bias_001_B$Incorrect. Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error. The option `Bias and random sampling error are the same phenomenon.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bias_001_B$, 20),
    ('mat-qbv3-bias-001', 'C', $opt_mat_qbv3_bias_001_C$A study can be extremely precise and still systematically wrong.$opt_mat_qbv3_bias_001_C$, true, $opexp_mat_qbv3_bias_001_C$Correct. Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_bias_001_C$, 30),
    ('mat-qbv3-bias-001', 'D', $opt_mat_qbv3_bias_001_D$Robust standard errors remove all major forms of study bias.$opt_mat_qbv3_bias_001_D$, false, $opexp_mat_qbv3_bias_001_D$Incorrect. Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error. The option `Robust standard errors remove all major forms of study bias.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bias_001_D$, 40)
)
insert into public.academic_question_options (
  question_id, option_key, option_text, is_correct, explanation, sort_order
)
select q.id, o.option_key, o.option_text, o.is_correct, o.explanation, o.sort_order
from options o
join public.academic_questions q on q.slug = o.question_slug
on conflict (question_id, option_key) do nothing;

-- ============================================================
-- PROGRESSIVE HINTS
-- ============================================================

with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBV3_HINT mat-qbv3-data-types-001 1
-- QBV3_HINT mat-qbv3-data-types-001 2
-- QBV3_HINT mat-qbv3-data-types-002 1
-- QBV3_HINT mat-qbv3-data-types-002 2
-- QBV3_HINT mat-qbv3-data-types-003 1
-- QBV3_HINT mat-qbv3-data-types-003 2
-- QBV3_HINT mat-qbv3-data-types-004 1
-- QBV3_HINT mat-qbv3-data-types-004 2
-- QBV3_HINT mat-qbv3-data-types-005 1
-- QBV3_HINT mat-qbv3-data-types-005 2
-- QBV3_HINT mat-qbv3-data-types-006 1
-- QBV3_HINT mat-qbv3-data-types-006 2
-- QBV3_HINT mat-qbv3-data-types-007 1
-- QBV3_HINT mat-qbv3-data-types-007 2
-- QBV3_HINT mat-qbv3-data-types-008 1
-- QBV3_HINT mat-qbv3-data-types-008 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-001 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-001 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-002 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-002 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-003 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-003 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-004 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-004 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-005 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-005 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-006 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-006 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-007 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-007 2
-- QBV3_HINT mat-qbv3-levels-of-measurement-008 1
-- QBV3_HINT mat-qbv3-levels-of-measurement-008 2
-- QBV3_HINT mat-qbv3-population-and-sample-001 1
-- QBV3_HINT mat-qbv3-population-and-sample-001 2
-- QBV3_HINT mat-qbv3-population-and-sample-002 1
-- QBV3_HINT mat-qbv3-population-and-sample-002 2
-- QBV3_HINT mat-qbv3-population-and-sample-003 1
-- QBV3_HINT mat-qbv3-population-and-sample-003 2
-- QBV3_HINT mat-qbv3-population-and-sample-004 1
-- QBV3_HINT mat-qbv3-population-and-sample-004 2
-- QBV3_HINT mat-qbv3-population-and-sample-005 1
-- QBV3_HINT mat-qbv3-population-and-sample-005 2
-- QBV3_HINT mat-qbv3-population-and-sample-006 1
-- QBV3_HINT mat-qbv3-population-and-sample-006 2
-- QBV3_HINT mat-qbv3-population-and-sample-007 1
-- QBV3_HINT mat-qbv3-population-and-sample-007 2
-- QBV3_HINT mat-qbv3-population-and-sample-008 1
-- QBV3_HINT mat-qbv3-population-and-sample-008 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-001 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-001 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-002 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-002 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-003 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-003 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-004 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-004 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-005 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-005 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-006 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-006 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-007 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-007 2
-- QBV3_HINT mat-qbv3-parameter-and-statistic-008 1
-- QBV3_HINT mat-qbv3-parameter-and-statistic-008 2
-- QBV3_HINT mat-qbv3-confounding-001 1
-- QBV3_HINT mat-qbv3-confounding-001 2
-- QBV3_HINT mat-qbv3-confounding-002 1
-- QBV3_HINT mat-qbv3-confounding-002 2
-- QBV3_HINT mat-qbv3-confounding-003 1
-- QBV3_HINT mat-qbv3-confounding-003 2
-- QBV3_HINT mat-qbv3-confounding-004 1
-- QBV3_HINT mat-qbv3-confounding-004 2
-- QBV3_HINT mat-qbv3-confounding-005 1
-- QBV3_HINT mat-qbv3-confounding-005 2
-- QBV3_HINT mat-qbv3-confounding-006 1
-- QBV3_HINT mat-qbv3-confounding-006 2
-- QBV3_HINT mat-qbv3-confounding-007 1
-- QBV3_HINT mat-qbv3-confounding-007 2
-- QBV3_HINT mat-qbv3-confounding-008 1
-- QBV3_HINT mat-qbv3-confounding-008 2
-- QBV3_HINT mat-qbv3-bias-001 1
-- QBV3_HINT mat-qbv3-bias-001 2
-- QBV3_HINT mat-qbv3-bias-002 1
-- QBV3_HINT mat-qbv3-bias-002 2
-- QBV3_HINT mat-qbv3-bias-003 1
-- QBV3_HINT mat-qbv3-bias-003 2
-- QBV3_HINT mat-qbv3-bias-004 1
-- QBV3_HINT mat-qbv3-bias-004 2
-- QBV3_HINT mat-qbv3-bias-005 1
-- QBV3_HINT mat-qbv3-bias-005 2
-- QBV3_HINT mat-qbv3-bias-006 1
-- QBV3_HINT mat-qbv3-bias-006 2
-- QBV3_HINT mat-qbv3-bias-007 1
-- QBV3_HINT mat-qbv3-bias-007 2
-- QBV3_HINT mat-qbv3-bias-008 1
-- QBV3_HINT mat-qbv3-bias-008 2
    ('mat-qbv3-data-types-001', $hint_mat_qbv3_data_types_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_data_types_001_1$, 1, 10),
    ('mat-qbv3-data-types-001', $hint_mat_qbv3_data_types_001_2$Use this governing idea: Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.$hint_mat_qbv3_data_types_001_2$, 2, 20),
    ('mat-qbv3-data-types-002', $hint_mat_qbv3_data_types_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_data_types_002_1$, 1, 10),
    ('mat-qbv3-data-types-002', $hint_mat_qbv3_data_types_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.$hint_mat_qbv3_data_types_002_2$, 2, 20),
    ('mat-qbv3-data-types-003', $hint_mat_qbv3_data_types_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_data_types_003_1$, 1, 10),
    ('mat-qbv3-data-types-003', $hint_mat_qbv3_data_types_003_2$Use the principle: Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.$hint_mat_qbv3_data_types_003_2$, 2, 20),
    ('mat-qbv3-data-types-004', $hint_mat_qbv3_data_types_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_data_types_004_1$, 1, 10),
    ('mat-qbv3-data-types-004', $hint_mat_qbv3_data_types_004_2$Compare the case with this distinction: Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.$hint_mat_qbv3_data_types_004_2$, 2, 20),
    ('mat-qbv3-data-types-005', $hint_mat_qbv3_data_types_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_data_types_005_1$, 1, 10),
    ('mat-qbv3-data-types-005', $hint_mat_qbv3_data_types_005_2$The derivation should remain consistent with: Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.$hint_mat_qbv3_data_types_005_2$, 2, 20),
    ('mat-qbv3-data-types-006', $hint_mat_qbv3_data_types_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_data_types_006_1$, 1, 10),
    ('mat-qbv3-data-types-006', $hint_mat_qbv3_data_types_006_2$Check whether the code respects this principle: Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.$hint_mat_qbv3_data_types_006_2$, 2, 20),
    ('mat-qbv3-data-types-007', $hint_mat_qbv3_data_types_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_data_types_007_1$, 1, 10),
    ('mat-qbv3-data-types-007', $hint_mat_qbv3_data_types_007_2$A strong critique should use this contrast: Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.$hint_mat_qbv3_data_types_007_2$, 2, 20),
    ('mat-qbv3-data-types-008', $hint_mat_qbv3_data_types_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_data_types_008_1$, 1, 10),
    ('mat-qbv3-data-types-008', $hint_mat_qbv3_data_types_008_2$Keep the advanced argument anchored to: Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.$hint_mat_qbv3_data_types_008_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-001', $hint_mat_qbv3_levels_of_measurement_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_levels_of_measurement_001_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-001', $hint_mat_qbv3_levels_of_measurement_001_2$Use this governing idea: Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.$hint_mat_qbv3_levels_of_measurement_001_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-002', $hint_mat_qbv3_levels_of_measurement_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_levels_of_measurement_002_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-002', $hint_mat_qbv3_levels_of_measurement_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.$hint_mat_qbv3_levels_of_measurement_002_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-003', $hint_mat_qbv3_levels_of_measurement_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_levels_of_measurement_003_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-003', $hint_mat_qbv3_levels_of_measurement_003_2$Use the principle: Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.$hint_mat_qbv3_levels_of_measurement_003_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-004', $hint_mat_qbv3_levels_of_measurement_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_levels_of_measurement_004_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-004', $hint_mat_qbv3_levels_of_measurement_004_2$Compare the case with this distinction: Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.$hint_mat_qbv3_levels_of_measurement_004_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-005', $hint_mat_qbv3_levels_of_measurement_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_levels_of_measurement_005_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-005', $hint_mat_qbv3_levels_of_measurement_005_2$The derivation should remain consistent with: Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.$hint_mat_qbv3_levels_of_measurement_005_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-006', $hint_mat_qbv3_levels_of_measurement_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_levels_of_measurement_006_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-006', $hint_mat_qbv3_levels_of_measurement_006_2$Check whether the code respects this principle: Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.$hint_mat_qbv3_levels_of_measurement_006_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-007', $hint_mat_qbv3_levels_of_measurement_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_levels_of_measurement_007_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-007', $hint_mat_qbv3_levels_of_measurement_007_2$A strong critique should use this contrast: Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.$hint_mat_qbv3_levels_of_measurement_007_2$, 2, 20),
    ('mat-qbv3-levels-of-measurement-008', $hint_mat_qbv3_levels_of_measurement_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_levels_of_measurement_008_1$, 1, 10),
    ('mat-qbv3-levels-of-measurement-008', $hint_mat_qbv3_levels_of_measurement_008_2$Keep the advanced argument anchored to: Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.$hint_mat_qbv3_levels_of_measurement_008_2$, 2, 20),
    ('mat-qbv3-population-and-sample-001', $hint_mat_qbv3_population_and_sample_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_population_and_sample_001_1$, 1, 10),
    ('mat-qbv3-population-and-sample-001', $hint_mat_qbv3_population_and_sample_001_2$Use this governing idea: A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.$hint_mat_qbv3_population_and_sample_001_2$, 2, 20),
    ('mat-qbv3-population-and-sample-002', $hint_mat_qbv3_population_and_sample_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_population_and_sample_002_1$, 1, 10),
    ('mat-qbv3-population-and-sample-002', $hint_mat_qbv3_population_and_sample_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.$hint_mat_qbv3_population_and_sample_002_2$, 2, 20),
    ('mat-qbv3-population-and-sample-003', $hint_mat_qbv3_population_and_sample_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_population_and_sample_003_1$, 1, 10),
    ('mat-qbv3-population-and-sample-003', $hint_mat_qbv3_population_and_sample_003_2$Use the principle: A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.$hint_mat_qbv3_population_and_sample_003_2$, 2, 20),
    ('mat-qbv3-population-and-sample-004', $hint_mat_qbv3_population_and_sample_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_population_and_sample_004_1$, 1, 10),
    ('mat-qbv3-population-and-sample-004', $hint_mat_qbv3_population_and_sample_004_2$Compare the case with this distinction: Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.$hint_mat_qbv3_population_and_sample_004_2$, 2, 20),
    ('mat-qbv3-population-and-sample-005', $hint_mat_qbv3_population_and_sample_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_population_and_sample_005_1$, 1, 10),
    ('mat-qbv3-population-and-sample-005', $hint_mat_qbv3_population_and_sample_005_2$The derivation should remain consistent with: A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.$hint_mat_qbv3_population_and_sample_005_2$, 2, 20),
    ('mat-qbv3-population-and-sample-006', $hint_mat_qbv3_population_and_sample_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_population_and_sample_006_1$, 1, 10),
    ('mat-qbv3-population-and-sample-006', $hint_mat_qbv3_population_and_sample_006_2$Check whether the code respects this principle: A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.$hint_mat_qbv3_population_and_sample_006_2$, 2, 20),
    ('mat-qbv3-population-and-sample-007', $hint_mat_qbv3_population_and_sample_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_population_and_sample_007_1$, 1, 10),
    ('mat-qbv3-population-and-sample-007', $hint_mat_qbv3_population_and_sample_007_2$A strong critique should use this contrast: Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.$hint_mat_qbv3_population_and_sample_007_2$, 2, 20),
    ('mat-qbv3-population-and-sample-008', $hint_mat_qbv3_population_and_sample_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_population_and_sample_008_1$, 1, 10),
    ('mat-qbv3-population-and-sample-008', $hint_mat_qbv3_population_and_sample_008_2$Keep the advanced argument anchored to: A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.$hint_mat_qbv3_population_and_sample_008_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-001', $hint_mat_qbv3_parameter_and_statistic_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_parameter_and_statistic_001_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-001', $hint_mat_qbv3_parameter_and_statistic_001_2$Use this governing idea: An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.$hint_mat_qbv3_parameter_and_statistic_001_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-002', $hint_mat_qbv3_parameter_and_statistic_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_parameter_and_statistic_002_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-002', $hint_mat_qbv3_parameter_and_statistic_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.$hint_mat_qbv3_parameter_and_statistic_002_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-003', $hint_mat_qbv3_parameter_and_statistic_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_parameter_and_statistic_003_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-003', $hint_mat_qbv3_parameter_and_statistic_003_2$Use the principle: An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.$hint_mat_qbv3_parameter_and_statistic_003_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-004', $hint_mat_qbv3_parameter_and_statistic_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_parameter_and_statistic_004_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-004', $hint_mat_qbv3_parameter_and_statistic_004_2$Compare the case with this distinction: Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.$hint_mat_qbv3_parameter_and_statistic_004_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-005', $hint_mat_qbv3_parameter_and_statistic_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_parameter_and_statistic_005_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-005', $hint_mat_qbv3_parameter_and_statistic_005_2$The derivation should remain consistent with: An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.$hint_mat_qbv3_parameter_and_statistic_005_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-006', $hint_mat_qbv3_parameter_and_statistic_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_parameter_and_statistic_006_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-006', $hint_mat_qbv3_parameter_and_statistic_006_2$Check whether the code respects this principle: An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.$hint_mat_qbv3_parameter_and_statistic_006_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-007', $hint_mat_qbv3_parameter_and_statistic_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_parameter_and_statistic_007_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-007', $hint_mat_qbv3_parameter_and_statistic_007_2$A strong critique should use this contrast: Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.$hint_mat_qbv3_parameter_and_statistic_007_2$, 2, 20),
    ('mat-qbv3-parameter-and-statistic-008', $hint_mat_qbv3_parameter_and_statistic_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_parameter_and_statistic_008_1$, 1, 10),
    ('mat-qbv3-parameter-and-statistic-008', $hint_mat_qbv3_parameter_and_statistic_008_2$Keep the advanced argument anchored to: An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.$hint_mat_qbv3_parameter_and_statistic_008_2$, 2, 20),
    ('mat-qbv3-confounding-001', $hint_mat_qbv3_confounding_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_confounding_001_1$, 1, 10),
    ('mat-qbv3-confounding-001', $hint_mat_qbv3_confounding_001_2$Use this governing idea: Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.$hint_mat_qbv3_confounding_001_2$, 2, 20),
    ('mat-qbv3-confounding-002', $hint_mat_qbv3_confounding_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_confounding_002_1$, 1, 10),
    ('mat-qbv3-confounding-002', $hint_mat_qbv3_confounding_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.$hint_mat_qbv3_confounding_002_2$, 2, 20),
    ('mat-qbv3-confounding-003', $hint_mat_qbv3_confounding_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_confounding_003_1$, 1, 10),
    ('mat-qbv3-confounding-003', $hint_mat_qbv3_confounding_003_2$Use the principle: Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.$hint_mat_qbv3_confounding_003_2$, 2, 20),
    ('mat-qbv3-confounding-004', $hint_mat_qbv3_confounding_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_confounding_004_1$, 1, 10),
    ('mat-qbv3-confounding-004', $hint_mat_qbv3_confounding_004_2$Compare the case with this distinction: A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.$hint_mat_qbv3_confounding_004_2$, 2, 20),
    ('mat-qbv3-confounding-005', $hint_mat_qbv3_confounding_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_confounding_005_1$, 1, 10),
    ('mat-qbv3-confounding-005', $hint_mat_qbv3_confounding_005_2$The derivation should remain consistent with: Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.$hint_mat_qbv3_confounding_005_2$, 2, 20),
    ('mat-qbv3-confounding-006', $hint_mat_qbv3_confounding_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_confounding_006_1$, 1, 10),
    ('mat-qbv3-confounding-006', $hint_mat_qbv3_confounding_006_2$Check whether the code respects this principle: Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.$hint_mat_qbv3_confounding_006_2$, 2, 20),
    ('mat-qbv3-confounding-007', $hint_mat_qbv3_confounding_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_confounding_007_1$, 1, 10),
    ('mat-qbv3-confounding-007', $hint_mat_qbv3_confounding_007_2$A strong critique should use this contrast: A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.$hint_mat_qbv3_confounding_007_2$, 2, 20),
    ('mat-qbv3-confounding-008', $hint_mat_qbv3_confounding_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_confounding_008_1$, 1, 10),
    ('mat-qbv3-confounding-008', $hint_mat_qbv3_confounding_008_2$Keep the advanced argument anchored to: Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.$hint_mat_qbv3_confounding_008_2$, 2, 20),
    ('mat-qbv3-bias-001', $hint_mat_qbv3_bias_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_bias_001_1$, 1, 10),
    ('mat-qbv3-bias-001', $hint_mat_qbv3_bias_001_2$Use this governing idea: Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.$hint_mat_qbv3_bias_001_2$, 2, 20),
    ('mat-qbv3-bias-002', $hint_mat_qbv3_bias_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_bias_002_1$, 1, 10),
    ('mat-qbv3-bias-002', $hint_mat_qbv3_bias_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.$hint_mat_qbv3_bias_002_2$, 2, 20),
    ('mat-qbv3-bias-003', $hint_mat_qbv3_bias_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_bias_003_1$, 1, 10),
    ('mat-qbv3-bias-003', $hint_mat_qbv3_bias_003_2$Use the principle: Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.$hint_mat_qbv3_bias_003_2$, 2, 20),
    ('mat-qbv3-bias-004', $hint_mat_qbv3_bias_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_bias_004_1$, 1, 10),
    ('mat-qbv3-bias-004', $hint_mat_qbv3_bias_004_2$Compare the case with this distinction: Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.$hint_mat_qbv3_bias_004_2$, 2, 20),
    ('mat-qbv3-bias-005', $hint_mat_qbv3_bias_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_bias_005_1$, 1, 10),
    ('mat-qbv3-bias-005', $hint_mat_qbv3_bias_005_2$The derivation should remain consistent with: Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.$hint_mat_qbv3_bias_005_2$, 2, 20),
    ('mat-qbv3-bias-006', $hint_mat_qbv3_bias_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_bias_006_1$, 1, 10),
    ('mat-qbv3-bias-006', $hint_mat_qbv3_bias_006_2$Check whether the code respects this principle: Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.$hint_mat_qbv3_bias_006_2$, 2, 20),
    ('mat-qbv3-bias-007', $hint_mat_qbv3_bias_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_bias_007_1$, 1, 10),
    ('mat-qbv3-bias-007', $hint_mat_qbv3_bias_007_2$A strong critique should use this contrast: Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.$hint_mat_qbv3_bias_007_2$, 2, 20),
    ('mat-qbv3-bias-008', $hint_mat_qbv3_bias_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_bias_008_1$, 1, 10),
    ('mat-qbv3-bias-008', $hint_mat_qbv3_bias_008_2$Keep the advanced argument anchored to: Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.$hint_mat_qbv3_bias_008_2$, 2, 20)
)
insert into public.academic_question_hints (
  question_id, hint_text, hint_level, sort_order
)
select q.id, h.hint_text, h.hint_level, h.sort_order
from hints h
join public.academic_questions q on q.slug = h.question_slug
on conflict (question_id, sort_order) do nothing;

-- ============================================================
-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
-- ============================================================

with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBV3_SOLUTION mat-qbv3-data-types-001
-- QBV3_SOLUTION mat-qbv3-data-types-002
-- QBV3_SOLUTION mat-qbv3-data-types-003
-- QBV3_SOLUTION mat-qbv3-data-types-004
-- QBV3_SOLUTION mat-qbv3-data-types-005
-- QBV3_SOLUTION mat-qbv3-data-types-006
-- QBV3_SOLUTION mat-qbv3-data-types-007
-- QBV3_SOLUTION mat-qbv3-data-types-008
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-001
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-002
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-003
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-004
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-005
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-006
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-007
-- QBV3_SOLUTION mat-qbv3-levels-of-measurement-008
-- QBV3_SOLUTION mat-qbv3-population-and-sample-001
-- QBV3_SOLUTION mat-qbv3-population-and-sample-002
-- QBV3_SOLUTION mat-qbv3-population-and-sample-003
-- QBV3_SOLUTION mat-qbv3-population-and-sample-004
-- QBV3_SOLUTION mat-qbv3-population-and-sample-005
-- QBV3_SOLUTION mat-qbv3-population-and-sample-006
-- QBV3_SOLUTION mat-qbv3-population-and-sample-007
-- QBV3_SOLUTION mat-qbv3-population-and-sample-008
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-001
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-002
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-003
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-004
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-005
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-006
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-007
-- QBV3_SOLUTION mat-qbv3-parameter-and-statistic-008
-- QBV3_SOLUTION mat-qbv3-confounding-001
-- QBV3_SOLUTION mat-qbv3-confounding-002
-- QBV3_SOLUTION mat-qbv3-confounding-003
-- QBV3_SOLUTION mat-qbv3-confounding-004
-- QBV3_SOLUTION mat-qbv3-confounding-005
-- QBV3_SOLUTION mat-qbv3-confounding-006
-- QBV3_SOLUTION mat-qbv3-confounding-007
-- QBV3_SOLUTION mat-qbv3-confounding-008
-- QBV3_SOLUTION mat-qbv3-bias-001
-- QBV3_SOLUTION mat-qbv3-bias-002
-- QBV3_SOLUTION mat-qbv3-bias-003
-- QBV3_SOLUTION mat-qbv3-bias-004
-- QBV3_SOLUTION mat-qbv3-bias-005
-- QBV3_SOLUTION mat-qbv3-bias-006
-- QBV3_SOLUTION mat-qbv3-bias-007
-- QBV3_SOLUTION mat-qbv3-bias-008
    ('mat-qbv3-data-types-001', $final_mat_qbv3_data_types_001$B$final_mat_qbv3_data_types_001$, $solution_mat_qbv3_data_types_001$### Core reasoning

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Distinction that matters

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_data_types_001$, $marking_mat_qbv3_data_types_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_data_types_001$, $errors_mat_qbv3_data_types_001$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_data_types_001$),
    ('mat-qbv3-data-types-002', $final_mat_qbv3_data_types_002$Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.$final_mat_qbv3_data_types_002$, $solution_mat_qbv3_data_types_002$### Core reasoning

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Distinction that matters

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_data_types_002$, $marking_mat_qbv3_data_types_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_data_types_002$, $errors_mat_qbv3_data_types_002$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_data_types_002$),
    ('mat-qbv3-data-types-003', $final_mat_qbv3_data_types_003$Admissions are a count; a Poisson/negative-binomial-type model may be plausible after considering exposure and overdispersion. Treatment arm is categorical. Time to death/censoring is a time-to-event outcome requiring both duration and event status. The percentage is a binomial proportion with numerator 8 and denominator 10; the denominator must be retained because it determines uncertainty.$final_mat_qbv3_data_types_003$, $solution_mat_qbv3_data_types_003$### Worked answer

Admissions are a count; a Poisson/negative-binomial-type model may be plausible after considering exposure and overdispersion. Treatment arm is categorical. Time to death/censoring is a time-to-event outcome requiring both duration and event status. The percentage is a binomial proportion with numerator 8 and denominator 10; the denominator must be retained because it determines uncertainty.

### Why this is the correct route

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Check against a common shortcut

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_data_types_003$, $marking_mat_qbv3_data_types_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_data_types_003$, $errors_mat_qbv3_data_types_003$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_data_types_003$),
    ('mat-qbv3-data-types-004', $final_mat_qbv3_data_types_004$The row is a visit, but the independent sampling unit may be the patient. Repeated visits within a patient are correlated. Treating 1,000 rows as iid can understate standard errors and overstate effective sample size. The analysis should model within-patient dependence, for example using mixed models, GEE, cluster-robust methods, or an aggregation appropriate to the estimand.$final_mat_qbv3_data_types_004$, $solution_mat_qbv3_data_types_004$### Diagnosis

The row is a visit, but the independent sampling unit may be the patient. Repeated visits within a patient are correlated. Treating 1,000 rows as iid can understate standard errors and overstate effective sample size. The analysis should model within-patient dependence, for example using mixed models, GEE, cluster-robust methods, or an aggregation appropriate to the estimand.

### Statistical principle

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### What a weak answer would miss

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_data_types_004$, $marking_mat_qbv3_data_types_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_data_types_004$, $errors_mat_qbv3_data_types_004$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_data_types_004$),
    ('mat-qbv3-data-types-005', $final_mat_qbv3_data_types_005$For binary Y, E(Y|X)=P(Y=1|X)=p(X), so the conditional mean must lie in [0,1]. A linear model p(X)=Xβ can produce values below 0 or above 1. The logistic map p(X)=exp(η)/(1+exp(η)), η=Xβ, maps every real η into (0,1), respecting the Bernoulli support.$final_mat_qbv3_data_types_005$, $solution_mat_qbv3_data_types_005$### Derivation / justification

For binary Y, E(Y|X)=P(Y=1|X)=p(X), so the conditional mean must lie in [0,1]. A linear model p(X)=Xβ can produce values below 0 or above 1. The logistic map p(X)=exp(η)/(1+exp(η)), η=Xβ, maps every real η into (0,1), respecting the Bernoulli support.

### Interpretation

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Boundary of the result

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_data_types_005$, $marking_mat_qbv3_data_types_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_data_types_005$, $errors_mat_qbv3_data_types_005$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_data_types_005$),
    ('mat-qbv3-data-types-006', $final_mat_qbv3_data_types_006$`str()` reports storage classes, not measurement meaning. `patient_id` may be an identifier and stage an ordered category despite both being integers. In R one could use `dat$stage <- ordered(dat$stage, levels=c(1,2,3,4))` after confirming the clinical ordering and labels.$final_mat_qbv3_data_types_006$, $solution_mat_qbv3_data_types_006$### Code reasoning

`str()` reports storage classes, not measurement meaning. `patient_id` may be an identifier and stage an ordered category despite both being integers. In R one could use `dat$stage <- ordered(dat$stage, levels=c(1,2,3,4))` after confirming the clinical ordering and labels.

### Statistical interpretation

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Failure mode to avoid

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_data_types_006$, $marking_mat_qbv3_data_types_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_data_types_006$, $errors_mat_qbv3_data_types_006$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_data_types_006$),
    ('mat-qbv3-data-types-007', $final_mat_qbv3_data_types_007$Correct storage types are necessary but far from sufficient. One must establish the unit of analysis, scientific definitions, valid ranges, missing-value meanings, denominators/exposures, time structure, clustering/repeated measures, analytical roles, and data provenance. A technically correct dtype can still encode a scientifically wrong variable or omit essential structure such as censoring.$final_mat_qbv3_data_types_007$, $solution_mat_qbv3_data_types_007$### Evaluation

Correct storage types are necessary but far from sufficient. One must establish the unit of analysis, scientific definitions, valid ranges, missing-value meanings, denominators/exposures, time structure, clustering/repeated measures, analytical roles, and data provenance. A technically correct dtype can still encode a scientifically wrong variable or omit essential structure such as censoring.

### Governing principle

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Important qualification

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_data_types_007$, $marking_mat_qbv3_data_types_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_data_types_007$, $errors_mat_qbv3_data_types_007$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_data_types_007$),
    ('mat-qbv3-data-types-008', $final_mat_qbv3_data_types_008$A likelihood must assign probability only to scientifically possible values and reflect the observation mechanism. For example, integer-valued patient ID and integer-valued event count share a storage dtype but the ID should not be modelled probabilistically as a quantitative outcome, while the count may use Poisson/negative-binomial structure. Likewise, a floating-point proportion based on 2/4 and a continuous biomarker may both be floats, but the former carries a binomial denominator and bounded support while the latter may have a continuous density.$final_mat_qbv3_data_types_008$, $solution_mat_qbv3_data_types_008$### Research-level answer

A likelihood must assign probability only to scientifically possible values and reflect the observation mechanism. For example, integer-valued patient ID and integer-valued event count share a storage dtype but the ID should not be modelled probabilistically as a quantitative outcome, while the count may use Poisson/negative-binomial structure. Likewise, a floating-point proportion based on 2/4 and a continuous biomarker may both be floats, but the former carries a binomial denominator and bounded support while the latter may have a continuous density.

### Foundation

Data type is a scientific property of what a variable represents, not merely a software storage class. A rigorous classification separates unit of analysis, measurement structure, support, analytical role, and dependence structure.

### Contrast / limitation

Numerical coding does not imply quantitative measurement. A patient ID can be stored as an integer but is an identifier; a Likert item can be stored as 1–5 while remaining ordinal; a proportion should retain its denominator when that denominator determines precision.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_data_types_008$, $marking_mat_qbv3_data_types_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_data_types_008$, $errors_mat_qbv3_data_types_008$Equating storage type with statistical type; treating IDs as quantitative; ignoring denominators for proportions; treating repeated rows as independent units; assuming continuous means normal; coding missing values as ordinary numeric observations. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_data_types_008$),
    ('mat-qbv3-levels-of-measurement-001', $final_mat_qbv3_levels_of_measurement_001$C$final_mat_qbv3_levels_of_measurement_001$, $solution_mat_qbv3_levels_of_measurement_001$### Core reasoning

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Distinction that matters

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_levels_of_measurement_001$, $marking_mat_qbv3_levels_of_measurement_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_levels_of_measurement_001$, $errors_mat_qbv3_levels_of_measurement_001$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_levels_of_measurement_001$),
    ('mat-qbv3-levels-of-measurement-002', $final_mat_qbv3_levels_of_measurement_002$Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.$final_mat_qbv3_levels_of_measurement_002$, $solution_mat_qbv3_levels_of_measurement_002$### Core reasoning

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Distinction that matters

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_levels_of_measurement_002$, $marking_mat_qbv3_levels_of_measurement_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_levels_of_measurement_002$, $errors_mat_qbv3_levels_of_measurement_002$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_levels_of_measurement_002$),
    ('mat-qbv3-levels-of-measurement-003', $final_mat_qbv3_levels_of_measurement_003$Blood group is nominal; categories have identity but no order. Tumour stage is ordinal; order is meaningful but equal spacing is not guaranteed. Celsius is interval for ordinary measurement-theory purposes because differences are meaningful but zero is arbitrary. Elapsed time is ratio because zero represents no elapsed time and ratios are meaningful.$final_mat_qbv3_levels_of_measurement_003$, $solution_mat_qbv3_levels_of_measurement_003$### Worked answer

Blood group is nominal; categories have identity but no order. Tumour stage is ordinal; order is meaningful but equal spacing is not guaranteed. Celsius is interval for ordinary measurement-theory purposes because differences are meaningful but zero is arbitrary. Elapsed time is ratio because zero represents no elapsed time and ratios are meaningful.

### Why this is the correct route

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Check against a common shortcut

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_levels_of_measurement_003$, $marking_mat_qbv3_levels_of_measurement_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_levels_of_measurement_003$, $errors_mat_qbv3_levels_of_measurement_003$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_levels_of_measurement_003$),
    ('mat-qbv3-levels-of-measurement-004', $final_mat_qbv3_levels_of_measurement_004$The numerical coding is ordinal unless equal spacing is substantively or empirically justified. Reporting a mean may be a practical approximation in some contexts, but the exact-equal-distance conclusion is stronger than ordinal measurement supports. Frequencies, medians, cumulative probabilities, or ordinal models may better respect the scale.$final_mat_qbv3_levels_of_measurement_004$, $solution_mat_qbv3_levels_of_measurement_004$### Diagnosis

The numerical coding is ordinal unless equal spacing is substantively or empirically justified. Reporting a mean may be a practical approximation in some contexts, but the exact-equal-distance conclusion is stronger than ordinal measurement supports. Frequencies, medians, cumulative probabilities, or ordinal models may better respect the scale.

### Statistical principle

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### What a weak answer would miss

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_levels_of_measurement_004$, $marking_mat_qbv3_levels_of_measurement_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_levels_of_measurement_004$, $errors_mat_qbv3_levels_of_measurement_004$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_levels_of_measurement_004$),
    ('mat-qbv3-levels-of-measurement-005', $final_mat_qbv3_levels_of_measurement_005$Celsius-to-Kelvin is K=C+273.15. The ratio 20/10=2 becomes 293.15/283.15≈1.035, so the ratio changes. But the difference 20−10=10°C becomes 293.15−283.15=10 K. This is the affine-invariance property of an interval scale.$final_mat_qbv3_levels_of_measurement_005$, $solution_mat_qbv3_levels_of_measurement_005$### Derivation / justification

Celsius-to-Kelvin is K=C+273.15. The ratio 20/10=2 becomes 293.15/283.15≈1.035, so the ratio changes. But the difference 20−10=10°C becomes 293.15−283.15=10 K. This is the affine-invariance property of an interval scale.

### Interpretation

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Boundary of the result

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_levels_of_measurement_005$, $marking_mat_qbv3_levels_of_measurement_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_levels_of_measurement_005$, $errors_mat_qbv3_levels_of_measurement_005$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_levels_of_measurement_005$),
    ('mat-qbv3-levels-of-measurement-006', $final_mat_qbv3_levels_of_measurement_006$Use an ordered categorical dtype, e.g. `pd.CategoricalDtype(categories=[1,2,3,4], ordered=True)` and cast the column. This records rank information while avoiding the automatic assumption that one-unit numeric differences have equal metric meaning.$final_mat_qbv3_levels_of_measurement_006$, $solution_mat_qbv3_levels_of_measurement_006$### Code reasoning

Use an ordered categorical dtype, e.g. `pd.CategoricalDtype(categories=[1,2,3,4], ordered=True)` and cast the column. This records rank information while avoiding the automatic assumption that one-unit numeric differences have equal metric meaning.

### Statistical interpretation

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Failure mode to avoid

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_levels_of_measurement_006$, $marking_mat_qbv3_levels_of_measurement_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_levels_of_measurement_006$, $errors_mat_qbv3_levels_of_measurement_006$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_levels_of_measurement_006$),
    ('mat-qbv3-levels-of-measurement-007', $final_mat_qbv3_levels_of_measurement_007$The rule is too absolute. A single ordinal item does not guarantee equal spacing, so a mean can overstate the measurement structure. But validated multi-item scales may behave approximately interval-like and mean-based methods can be robust/useful. The justification should come from the measurement instrument, scientific interpretation, and sensitivity analysis rather than a label alone.$final_mat_qbv3_levels_of_measurement_007$, $solution_mat_qbv3_levels_of_measurement_007$### Evaluation

The rule is too absolute. A single ordinal item does not guarantee equal spacing, so a mean can overstate the measurement structure. But validated multi-item scales may behave approximately interval-like and mean-based methods can be robust/useful. The justification should come from the measurement instrument, scientific interpretation, and sensitivity analysis rather than a label alone.

### Governing principle

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Important qualification

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_levels_of_measurement_007$, $marking_mat_qbv3_levels_of_measurement_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_levels_of_measurement_007$, $errors_mat_qbv3_levels_of_measurement_007$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_levels_of_measurement_007$),
    ('mat-qbv3-levels-of-measurement-008', $final_mat_qbv3_levels_of_measurement_008$Scale level concerns permissible numerical transformations, whereas measurement invariance asks whether the instrument relates to the same latent construct in the same way across groups. If an item behaves differently by language or sex at equal latent severity, group score comparisons can be biased even though the numeric scale is unchanged. Latent-variable/IRT methods evaluate this comparability.$final_mat_qbv3_levels_of_measurement_008$, $solution_mat_qbv3_levels_of_measurement_008$### Research-level answer

Scale level concerns permissible numerical transformations, whereas measurement invariance asks whether the instrument relates to the same latent construct in the same way across groups. If an item behaves differently by language or sex at equal latent severity, group score comparisons can be biased even though the numeric scale is unchanged. Latent-variable/IRT methods evaluate this comparability.

### Foundation

Nominal, ordinal, interval and ratio scales are best understood through invariance: which statements remain meaningful under admissible transformations of the measurement representation.

### Contrast / limitation

Ordinal order does not guarantee equal spacing; interval scales support meaningful differences but not ratios; ratio scales have a meaningful zero. Scale level is separate from reliability, construct validity, distributional shape, and software coding.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_levels_of_measurement_008$, $marking_mat_qbv3_levels_of_measurement_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_levels_of_measurement_008$, $errors_mat_qbv3_levels_of_measurement_008$Inferring scale from numeric coding; assuming ordinal categories are equally spaced; saying Celsius ratios are meaningful; assuming ratio-scale implies normality; confusing scale level with reliability or construct validity. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_levels_of_measurement_008$),
    ('mat-qbv3-population-and-sample-001', $final_mat_qbv3_population_and_sample_001$B$final_mat_qbv3_population_and_sample_001$, $solution_mat_qbv3_population_and_sample_001$### Core reasoning

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Distinction that matters

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_population_and_sample_001$, $marking_mat_qbv3_population_and_sample_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_population_and_sample_001$, $errors_mat_qbv3_population_and_sample_001$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_population_and_sample_001$),
    ('mat-qbv3-population-and-sample-002', $final_mat_qbv3_population_and_sample_002$A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.$final_mat_qbv3_population_and_sample_002$, $solution_mat_qbv3_population_and_sample_002$### Core reasoning

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Distinction that matters

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_population_and_sample_002$, $marking_mat_qbv3_population_and_sample_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_population_and_sample_002$, $errors_mat_qbv3_population_and_sample_002$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_population_and_sample_002$),
    ('mat-qbv3-population-and-sample-003', $final_mat_qbv3_population_and_sample_003$The target is UK adults meeting the diagnosis/eligibility definition. The source population is patients who could be treated/referred through that tertiary hospital during recruitment. The realised sample is enrolled eligible patients. The concern is that referral/case mix may differ from the national target, so risk may not transport without adjustment or additional assumptions.$final_mat_qbv3_population_and_sample_003$, $solution_mat_qbv3_population_and_sample_003$### Worked answer

The target is UK adults meeting the diagnosis/eligibility definition. The source population is patients who could be treated/referred through that tertiary hospital during recruitment. The realised sample is enrolled eligible patients. The concern is that referral/case mix may differ from the national target, so risk may not transport without adjustment or additional assumptions.

### Why this is the correct route

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Check against a common shortcut

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_population_and_sample_003$, $marking_mat_qbv3_population_and_sample_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_population_and_sample_003$, $errors_mat_qbv3_population_and_sample_003$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_population_and_sample_003$),
    ('mat-qbv3-population-and-sample-004', $final_mat_qbv3_population_and_sample_004$The margin describes random error under a probability-sampling-like model, but voluntary participation has unknown inclusion probabilities and may be related to the outcome. The large n can make the selected-sample estimate very precise while selection bias for the target population remains large.$final_mat_qbv3_population_and_sample_004$, $solution_mat_qbv3_population_and_sample_004$### Diagnosis

The margin describes random error under a probability-sampling-like model, but voluntary participation has unknown inclusion probabilities and may be related to the outcome. The large n can make the selected-sample estimate very precise while selection bias for the target population remains large.

### Statistical principle

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### What a weak answer would miss

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_population_and_sample_004$, $marking_mat_qbv3_population_and_sample_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_population_and_sample_004$, $errors_mat_qbv3_population_and_sample_004$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_population_and_sample_004$),
    ('mat-qbv3-population-and-sample-005', $final_mat_qbv3_population_and_sample_005$Without replacement, sampled observations are negatively dependent because selecting one unit removes it from future selection. Under common finite-population notation, `Var(ar y)=(1-n/N)S^2/n` (or an algebraically equivalent convention). As n approaches N, uncertainty goes to zero because the full finite population is observed.$final_mat_qbv3_population_and_sample_005$, $solution_mat_qbv3_population_and_sample_005$### Derivation / justification

Without replacement, sampled observations are negatively dependent because selecting one unit removes it from future selection. Under common finite-population notation, `Var(ar y)=(1-n/N)S^2/n` (or an algebraically equivalent convention). As n approaches N, uncertainty goes to zero because the full finite population is observed.

### Interpretation

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Boundary of the result

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_population_and_sample_005$, $marking_mat_qbv3_population_and_sample_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_population_and_sample_005$, $errors_mat_qbv3_population_and_sample_005$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_population_and_sample_005$),
    ('mat-qbv3-population-and-sample-006', $final_mat_qbv3_population_and_sample_006$First compare unweighted distributions using `prop.table(table(sample$age_group))` or `value_counts(normalize=True)`. Then construct post-stratification/calibration weights from target-to-sample proportions where support overlaps, compute weighted estimates, and inspect weighted balance and weight variability. This requires a defensible assumption that adjustment variables capture relevant selection differences.$final_mat_qbv3_population_and_sample_006$, $solution_mat_qbv3_population_and_sample_006$### Code reasoning

First compare unweighted distributions using `prop.table(table(sample$age_group))` or `value_counts(normalize=True)`. Then construct post-stratification/calibration weights from target-to-sample proportions where support overlaps, compute weighted estimates, and inspect weighted balance and weight variability. This requires a defensible assumption that adjustment variables capture relevant selection differences.

### Statistical interpretation

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Failure mode to avoid

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_population_and_sample_006$, $marking_mat_qbv3_population_and_sample_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_population_and_sample_006$, $errors_mat_qbv3_population_and_sample_006$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_population_and_sample_006$),
    ('mat-qbv3-population-and-sample-007', $final_mat_qbv3_population_and_sample_007$Matching observed margins helps but does not prove representativeness for a particular estimand. Selection can depend on unmeasured factors related to the outcome, and representativeness is outcome/estimand-specific. A sample may match demographics yet differ in health status or behaviour. Generalisability relies on design or conditional transport assumptions.$final_mat_qbv3_population_and_sample_007$, $solution_mat_qbv3_population_and_sample_007$### Evaluation

Matching observed margins helps but does not prove representativeness for a particular estimand. Selection can depend on unmeasured factors related to the outcome, and representativeness is outcome/estimand-specific. A sample may match demographics yet differ in health status or behaviour. Generalisability relies on design or conditional transport assumptions.

### Governing principle

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Important qualification

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_population_and_sample_007$, $marking_mat_qbv3_population_and_sample_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_population_and_sample_007$, $errors_mat_qbv3_population_and_sample_007$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_population_and_sample_007$),
    ('mat-qbv3-population-and-sample-008', $final_mat_qbv3_population_and_sample_008$Design-based inference treats finite population values as fixed and randomness as arising from sample selection; estimators/variance reflect inclusion probabilities, strata, and clusters. Model-based inference specifies a stochastic superpopulation model. Survey-weighted regression is appropriate when population-representative estimands and informative sampling/design features matter; the exact method depends on target and model.$final_mat_qbv3_population_and_sample_008$, $solution_mat_qbv3_population_and_sample_008$### Research-level answer

Design-based inference treats finite population values as fixed and randomness as arising from sample selection; estimators/variance reflect inclusion probabilities, strata, and clusters. Model-based inference specifies a stochastic superpopulation model. Survey-weighted regression is appropriate when population-representative estimands and informative sampling/design features matter; the exact method depends on target and model.

### Foundation

A rigorous sampling description distinguishes target population, source population, sampling frame, realised sample, and analysed sample. Population inference depends on the selection mechanism, not sample size alone.

### Contrast / limitation

Precision is not representativeness. Probability sampling gives design-governed inclusion probabilities; convenience or self-selected sampling can be precise for the observed sample yet biased for the target population.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_population_and_sample_008$, $marking_mat_qbv3_population_and_sample_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_population_and_sample_008$, $errors_mat_qbv3_population_and_sample_008$Calling the observed sample the target population; equating large n with representativeness; ignoring nonresponse/attrition; using iid SEs for complex designs; applying weights without defining the target estimand or checking positivity. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_population_and_sample_008$),
    ('mat-qbv3-parameter-and-statistic-001', $final_mat_qbv3_parameter_and_statistic_001$C$final_mat_qbv3_parameter_and_statistic_001$, $solution_mat_qbv3_parameter_and_statistic_001$### Core reasoning

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Distinction that matters

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_parameter_and_statistic_001$, $marking_mat_qbv3_parameter_and_statistic_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_parameter_and_statistic_001$, $errors_mat_qbv3_parameter_and_statistic_001$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_parameter_and_statistic_001$),
    ('mat-qbv3-parameter-and-statistic-002', $final_mat_qbv3_parameter_and_statistic_002$An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.$final_mat_qbv3_parameter_and_statistic_002$, $solution_mat_qbv3_parameter_and_statistic_002$### Core reasoning

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Distinction that matters

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_parameter_and_statistic_002$, $marking_mat_qbv3_parameter_and_statistic_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_parameter_and_statistic_002$, $errors_mat_qbv3_parameter_and_statistic_002$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_parameter_and_statistic_002$),
    ('mat-qbv3-parameter-and-statistic-003', $final_mat_qbv3_parameter_and_statistic_003$The target parameter/estimand is the population mean μ for the explicitly defined population. The estimator is the random sample mean ̅X. The realised estimate is 128.4 mmHg.$final_mat_qbv3_parameter_and_statistic_003$, $solution_mat_qbv3_parameter_and_statistic_003$### Worked answer

The target parameter/estimand is the population mean μ for the explicitly defined population. The estimator is the random sample mean ̅X. The realised estimate is 128.4 mmHg.

### Why this is the correct route

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Check against a common shortcut

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_parameter_and_statistic_003$, $marking_mat_qbv3_parameter_and_statistic_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_parameter_and_statistic_003$, $errors_mat_qbv3_parameter_and_statistic_003$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_parameter_and_statistic_003$),
    ('mat-qbv3-parameter-and-statistic-004', $final_mat_qbv3_parameter_and_statistic_004$The statistic is well defined, but the causal estimand and identification assumptions are not. Treatment received may depend on prognosis, breaking randomised comparability. The intention-to-treat contrast targets assignment effect; per-protocol or treatment-received effects need additional causal methods and assumptions.$final_mat_qbv3_parameter_and_statistic_004$, $solution_mat_qbv3_parameter_and_statistic_004$### Diagnosis

The statistic is well defined, but the causal estimand and identification assumptions are not. Treatment received may depend on prognosis, breaking randomised comparability. The intention-to-treat contrast targets assignment effect; per-protocol or treatment-received effects need additional causal methods and assumptions.

### Statistical principle

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### What a weak answer would miss

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_parameter_and_statistic_004$, $marking_mat_qbv3_parameter_and_statistic_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_parameter_and_statistic_004$, $errors_mat_qbv3_parameter_and_statistic_004$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_parameter_and_statistic_004$),
    ('mat-qbv3-parameter-and-statistic-005', $final_mat_qbv3_parameter_and_statistic_005$Before observation, the data and therefore T are random under repeated sampling, while θ is fixed. The estimator has a sampling distribution and `SE(\hat θ)=sqrt(Var(\hat θ))`. Bias is `E_θ(\hat θ)-θ`. The parameter itself does not have a frequentist sampling SD.$final_mat_qbv3_parameter_and_statistic_005$, $solution_mat_qbv3_parameter_and_statistic_005$### Derivation / justification

Before observation, the data and therefore T are random under repeated sampling, while θ is fixed. The estimator has a sampling distribution and `SE(\hat θ)=sqrt(Var(\hat θ))`. Bias is `E_θ(\hat θ)-θ`. The parameter itself does not have a frequentist sampling SD.

### Interpretation

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Boundary of the result

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_parameter_and_statistic_005$, $marking_mat_qbv3_parameter_and_statistic_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_parameter_and_statistic_005$, $errors_mat_qbv3_parameter_and_statistic_005$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_parameter_and_statistic_005$),
    ('mat-qbv3-parameter-and-statistic-006', $final_mat_qbv3_parameter_and_statistic_006$The simulation approximates the sampling distribution of the sample mean. The population parameter μ=10 and data-generating SD=3 remain fixed; only the sample and therefore the estimator ̅X vary. The simulated mean of sample means should approach 10 and their SD approach 3/sqrt(20).$final_mat_qbv3_parameter_and_statistic_006$, $solution_mat_qbv3_parameter_and_statistic_006$### Code reasoning

The simulation approximates the sampling distribution of the sample mean. The population parameter μ=10 and data-generating SD=3 remain fixed; only the sample and therefore the estimator ̅X vary. The simulated mean of sample means should approach 10 and their SD approach 3/sqrt(20).

### Statistical interpretation

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Failure mode to avoid

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_parameter_and_statistic_006$, $marking_mat_qbv3_parameter_and_statistic_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_parameter_and_statistic_006$, $errors_mat_qbv3_parameter_and_statistic_006$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_parameter_and_statistic_006$),
    ('mat-qbv3-parameter-and-statistic-007', $final_mat_qbv3_parameter_and_statistic_007$A fitted coefficient is an estimate of a model parameter or projection. Causal interpretation requires a causal estimand, appropriate time ordering, sufficient adjustment/identification assumptions, positivity/consistency, and an adequate model. The numerical coefficient alone does not establish causality.$final_mat_qbv3_parameter_and_statistic_007$, $solution_mat_qbv3_parameter_and_statistic_007$### Evaluation

A fitted coefficient is an estimate of a model parameter or projection. Causal interpretation requires a causal estimand, appropriate time ordering, sufficient adjustment/identification assumptions, positivity/consistency, and an adequate model. The numerical coefficient alone does not establish causality.

### Governing principle

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Important qualification

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_parameter_and_statistic_007$, $marking_mat_qbv3_parameter_and_statistic_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_parameter_and_statistic_007$, $errors_mat_qbv3_parameter_and_statistic_007$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_parameter_and_statistic_007$),
    ('mat-qbv3-parameter-and-statistic-008', $final_mat_qbv3_parameter_and_statistic_008$They force the target to be specified before estimation: population, treatment strategies, outcome, time horizon, summary measure, and handling of intercurrent events. An observed-data estimator is then justified as identifying/estimating that target under explicit assumptions. This prevents post hoc interpretation of convenient model coefficients as if they were the scientific effect.$final_mat_qbv3_parameter_and_statistic_008$, $solution_mat_qbv3_parameter_and_statistic_008$### Research-level answer

They force the target to be specified before estimation: population, treatment strategies, outcome, time horizon, summary measure, and handling of intercurrent events. An observed-data estimator is then justified as identifying/estimating that target under explicit assumptions. This prevents post hoc interpretation of convenient model coefficients as if they were the scientific effect.

### Foundation

An estimand defines the target, a parameter is a population/model quantity, an estimator is a random rule based on data, a statistic is any data-only function, and an estimate is the realised numerical value.

### Contrast / limitation

Parameter uncertainty is not the same as individual outcome variability or prediction uncertainty. The same statistic can have different scientific interpretations under different estimands and assumptions.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_parameter_and_statistic_008$, $marking_mat_qbv3_parameter_and_statistic_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_parameter_and_statistic_008$, $errors_mat_qbv3_parameter_and_statistic_008$Calling an estimate an estimator; treating parameters as random in frequentist sampling language; equating model coefficients with causal effects; confusing individual variability with parameter uncertainty; defining the method before the estimand. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_parameter_and_statistic_008$),
    ('mat-qbv3-confounding-001', $final_mat_qbv3_confounding_001$A$final_mat_qbv3_confounding_001$, $solution_mat_qbv3_confounding_001$### Core reasoning

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Distinction that matters

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_confounding_001$, $marking_mat_qbv3_confounding_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_confounding_001$, $errors_mat_qbv3_confounding_001$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_confounding_001$),
    ('mat-qbv3-confounding-002', $final_mat_qbv3_confounding_002$Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.$final_mat_qbv3_confounding_002$, $solution_mat_qbv3_confounding_002$### Core reasoning

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Distinction that matters

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_confounding_002$, $marking_mat_qbv3_confounding_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_confounding_002$, $errors_mat_qbv3_confounding_002$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_confounding_002$),
    ('mat-qbv3-confounding-003', $final_mat_qbv3_confounding_003$The confounding structure is `C -> A` and `C -> Y`, with a possible `A -> Y` causal arrow. Under consistency, conditional exchangeability and positivity, `E(Y^a)=sum_c E(Y|A=a,C=c)P(C=c)`.$final_mat_qbv3_confounding_003$, $solution_mat_qbv3_confounding_003$### Worked answer

The confounding structure is `C -> A` and `C -> Y`, with a possible `A -> Y` causal arrow. Under consistency, conditional exchangeability and positivity, `E(Y^a)=sum_c E(Y|A=a,C=c)P(C=c)`.

### Why this is the correct route

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Check against a common shortcut

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_confounding_003$, $marking_mat_qbv3_confounding_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_confounding_003$, $errors_mat_qbv3_confounding_003$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_confounding_003$),
    ('mat-qbv3-confounding-004', $final_mat_qbv3_confounding_004$Post-treatment mediators can block parts of the total effect, while colliders can open noncausal paths. Baseline variables can also be colliders or instruments that increase variance. Covariate selection should follow a causal graph/estimand, not blanket inclusion.$final_mat_qbv3_confounding_004$, $solution_mat_qbv3_confounding_004$### Diagnosis

Post-treatment mediators can block parts of the total effect, while colliders can open noncausal paths. Baseline variables can also be colliders or instruments that increase variance. Covariate selection should follow a causal graph/estimand, not blanket inclusion.

### Statistical principle

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### What a weak answer would miss

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_confounding_004$, $marking_mat_qbv3_confounding_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_confounding_004$, $errors_mat_qbv3_confounding_004$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_confounding_004$),
    ('mat-qbv3-confounding-005', $final_mat_qbv3_confounding_005$Marginal outcome under exposure a is `E(Y|A=a)=sum_c E(Y|A=a,C=c)P(C=c|A=a)`. If `P(C|A=1)` differs from `P(C|A=0)`, the crude comparison mixes within-stratum outcomes with different weights. Standardising both exposure groups to a common `P(C)` removes this compositional component under identification assumptions.$final_mat_qbv3_confounding_005$, $solution_mat_qbv3_confounding_005$### Derivation / justification

Marginal outcome under exposure a is `E(Y|A=a)=sum_c E(Y|A=a,C=c)P(C=c|A=a)`. If `P(C|A=1)` differs from `P(C|A=0)`, the crude comparison mixes within-stratum outcomes with different weights. Standardising both exposure groups to a common `P(C)` removes this compositional component under identification assumptions.

### Interpretation

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Boundary of the result

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_confounding_005$, $marking_mat_qbv3_confounding_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_confounding_005$, $errors_mat_qbv3_confounding_005$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_confounding_005$),
    ('mat-qbv3-confounding-006', $final_mat_qbv3_confounding_006$One needs a justified adjustment set, consistency, conditional exchangeability, positivity, adequate functional form/interactions, correct time ordering, and no problematic selection/measurement mechanisms. Balance/overlap diagnostics and sensitivity to unmeasured confounding are useful. Regression syntax alone does not confer causal validity.$final_mat_qbv3_confounding_006$, $solution_mat_qbv3_confounding_006$### Code reasoning

One needs a justified adjustment set, consistency, conditional exchangeability, positivity, adequate functional form/interactions, correct time ordering, and no problematic selection/measurement mechanisms. Balance/overlap diagnostics and sensitivity to unmeasured confounding are useful. Regression syntax alone does not confer causal validity.

### Statistical interpretation

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Failure mode to avoid

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_confounding_006$, $marking_mat_qbv3_confounding_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_confounding_006$, $errors_mat_qbv3_confounding_006$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_confounding_006$),
    ('mat-qbv3-confounding-007', $final_mat_qbv3_confounding_007$The change-in-estimate rule is not a definition. Differences can arise from non-collapsibility, model scale, interactions, or conditioning choices, while real confounding can remain with a small coefficient change. Confounding is determined by causal structure and identification assumptions.$final_mat_qbv3_confounding_007$, $solution_mat_qbv3_confounding_007$### Evaluation

The change-in-estimate rule is not a definition. Differences can arise from non-collapsibility, model scale, interactions, or conditioning choices, while real confounding can remain with a small coefficient change. Confounding is determined by causal structure and identification assumptions.

### Governing principle

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Important qualification

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_confounding_007$, $marking_mat_qbv3_confounding_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_confounding_007$, $errors_mat_qbv3_confounding_007$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_confounding_007$),
    ('mat-qbv3-confounding-008', $final_mat_qbv3_confounding_008$Outcome standardisation models `E(Y|A,C)` then averages predictions over a target C distribution; it can be efficient but sensitive to outcome-model misspecification/extrapolation. IPW models treatment propensity and creates a weighted pseudo-population; it can target marginal effects but is unstable with poor positivity/extreme weights. Doubly robust methods combine both.$final_mat_qbv3_confounding_008$, $solution_mat_qbv3_confounding_008$### Research-level answer

Outcome standardisation models `E(Y|A,C)` then averages predictions over a target C distribution; it can be efficient but sensitive to outcome-model misspecification/extrapolation. IPW models treatment propensity and creates a weighted pseudo-population; it can target marginal effects but is unstable with poor positivity/extreme weights. Doubly robust methods combine both.

### Foundation

Confounding is a causal identification problem created by noncausal pathways between exposure and outcome, often through common causes. Adjustment should be chosen using causal structure, not variable significance.

### Contrast / limitation

A confounder differs from a mediator and a collider. Adjusting for a mediator can change the estimand; conditioning on a collider can introduce bias. Coefficient change alone is not a universal definition of confounding.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_confounding_008$, $marking_mat_qbv3_confounding_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_confounding_008$, $errors_mat_qbv3_confounding_008$Selecting confounders by p-value; adjusting for mediators/colliders; believing regression automatically removes confounding; using coefficient change as the definition; ignoring positivity and unmeasured confounding. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_confounding_008$),
    ('mat-qbv3-bias-001', $final_mat_qbv3_bias_001$C$final_mat_qbv3_bias_001$, $solution_mat_qbv3_bias_001$### Core reasoning

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Distinction that matters

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_bias_001$, $marking_mat_qbv3_bias_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_bias_001$, $errors_mat_qbv3_bias_001$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_bias_001$),
    ('mat-qbv3-bias-002', $final_mat_qbv3_bias_002$Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.$final_mat_qbv3_bias_002$, $solution_mat_qbv3_bias_002$### Core reasoning

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Distinction that matters

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_bias_002$, $marking_mat_qbv3_bias_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_bias_002$, $errors_mat_qbv3_bias_002$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_bias_002$),
    ('mat-qbv3-bias-003', $final_mat_qbv3_bias_003$The systematic measurement bias remains about +8 mmHg. The standard error of the mean shrinks roughly as 1/sqrt(n) under independence, so the estimate can become extremely precise around a biased value. Larger n does not correct the calibration error.$final_mat_qbv3_bias_003$, $solution_mat_qbv3_bias_003$### Worked answer

The systematic measurement bias remains about +8 mmHg. The standard error of the mean shrinks roughly as 1/sqrt(n) under independence, so the estimate can become extremely precise around a biased value. Larger n does not correct the calibration error.

### Why this is the correct route

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Check against a common shortcut

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_bias_003$, $marking_mat_qbv3_bias_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_bias_003$, $errors_mat_qbv3_bias_003$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_bias_003$),
    ('mat-qbv3-bias-004', $final_mat_qbv3_bias_004$This creates immortal-time bias. To be classified treated, a patient must survive until treatment initiation, so pre-treatment survival time is guaranteed in the treated group. Align time zero and eligibility/assignment, or treat exposure as time-varying/target-trial strategies.$final_mat_qbv3_bias_004$, $solution_mat_qbv3_bias_004$### Diagnosis

This creates immortal-time bias. To be classified treated, a patient must survive until treatment initiation, so pre-treatment survival time is guaranteed in the treated group. Align time zero and eligibility/assignment, or treat exposure as time-varying/target-trial strategies.

### Statistical principle

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### What a weak answer would miss

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_bias_004$, $marking_mat_qbv3_bias_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_bias_004$, $errors_mat_qbv3_bias_004$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_bias_004$),
    ('mat-qbv3-bias-005', $final_mat_qbv3_bias_005$The naive slope using W is `Cov(W,Y)/Var(W)`. Since `Cov(X+U, beta X+epsilon)=beta Var(X)` under independence and `Var(W)=Var(X)+Var(U)`, the slope is `beta * Var(X)/(Var(X)+Var(U))`, attenuated toward zero under the classical assumptions.$final_mat_qbv3_bias_005$, $solution_mat_qbv3_bias_005$### Derivation / justification

The naive slope using W is `Cov(W,Y)/Var(W)`. Since `Cov(X+U, beta X+epsilon)=beta Var(X)` under independence and `Var(W)=Var(X)+Var(U)`, the slope is `beta * Var(X)/(Var(X)+Var(U))`, attenuated toward zero under the classical assumptions.

### Interpretation

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Boundary of the result

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_bias_005$, $marking_mat_qbv3_bias_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_bias_005$, $errors_mat_qbv3_bias_005$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_bias_005$),
    ('mat-qbv3-bias-006', $final_mat_qbv3_bias_006$Robust SEs change the estimated covariance of the estimator, not the point estimate or causal identification. Confounding, selection, measurement error, wrong functional form, or omitted variables can still bias the coefficient.$final_mat_qbv3_bias_006$, $solution_mat_qbv3_bias_006$### Code reasoning

Robust SEs change the estimated covariance of the estimator, not the point estimate or causal identification. Confounding, selection, measurement error, wrong functional form, or omitted variables can still bias the coefficient.

### Statistical interpretation

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Failure mode to avoid

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_bias_006$, $marking_mat_qbv3_bias_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_bias_006$, $errors_mat_qbv3_bias_006$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_bias_006$),
    ('mat-qbv3-bias-007', $final_mat_qbv3_bias_007$Extreme values are not automatically errors or sources of bias. Blanket deletion can itself bias the sample and distort the estimand. Investigate provenance, use robust/sensitivity analyses, pre-specify exclusion rules where possible, and correct confirmed data errors rather than deleting valid observations based on outcome-dependent thresholds.$final_mat_qbv3_bias_007$, $solution_mat_qbv3_bias_007$### Evaluation

Extreme values are not automatically errors or sources of bias. Blanket deletion can itself bias the sample and distort the estimand. Investigate provenance, use robust/sensitivity analyses, pre-specify exclusion rules where possible, and correct confirmed data errors rather than deleting valid observations based on outcome-dependent thresholds.

### Governing principle

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Important qualification

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_bias_007$, $marking_mat_qbv3_bias_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_bias_007$, $errors_mat_qbv3_bias_007$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_bias_007$),
    ('mat-qbv3-bias-008', $final_mat_qbv3_bias_008$For outcome misclassification, specify plausible sensitivity/specificity ranges and recalculate corrected prevalence/effect estimates across them; for unmeasured confounding, vary confounder-outcome/exposure associations. This examines uncertainty from validity assumptions that sampling-based CIs typically do not capture.$final_mat_qbv3_bias_008$, $solution_mat_qbv3_bias_008$### Research-level answer

For outcome misclassification, specify plausible sensitivity/specificity ranges and recalculate corrected prevalence/effect estimates across them; for unmeasured confounding, vary confounder-outcome/exposure associations. This examines uncertainty from validity assumptions that sampling-based CIs typically do not capture.

### Foundation

Bias is systematic deviation from the intended target. It can arise from sampling/selection, measurement, confounding, missingness, time alignment, model specification, or selective reporting. Large samples do not remove systematic bias.

### Contrast / limitation

Study-design bias differs from estimator bias. Robust standard errors address some variance misspecification but do not repair confounding, selection bias, or measurement error.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_bias_008$, $marking_mat_qbv3_bias_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_bias_008$, $errors_mat_qbv3_bias_008$Believing large n removes bias; calling every extreme observation biased; assuming robust SEs fix causal bias; conflating estimator bias with selection/measurement bias; deleting observations post hoc to improve results. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_bias_008$)
)
insert into public.academic_question_solutions (
  question_id, final_answer, solution_text, marking_guidance, common_errors
)
select q.id, s.final_answer, s.solution_text, s.marking_guidance, s.common_errors
from solutions s
join public.academic_questions q on q.slug = s.question_slug
on conflict (question_id) do nothing;

-- ============================================================
-- TRANSACTIONAL VERIFICATION
-- ============================================================

do $verify$
declare
  v_questions integer;
  v_concepts integer;
  v_objectives integer;
  v_options integer;
  v_hints integer;
  v_solutions integer;
  v_bad_mcq integer;
  v_not_ready integer;
begin
  select count(distinct q.id) into v_questions
  from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    );

  select count(*) into v_concepts
  from public.academic_question_concepts aqc
  join public.academic_questions q on q.id = aqc.question_id
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and aqc.is_primary
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    );

  select count(*) into v_objectives
  from public.academic_question_objectives aqo
  join public.academic_questions q on q.id = aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    );

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id = o.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    );

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id = h.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    );

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id = s.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    );

  select count(*) into v_bad_mcq
  from (
    select q.id
    from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
    join public.academic_concepts c on c.id = aqc.concept_id
    left join public.academic_question_options o on o.question_id = q.id
    where q.slug like 'mat-qbv3-%'
      and q.question_type = 'multiple_choice'
      and (
        (c.slug = 'data-types' or c.name = 'Data Types')
        or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
        or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
        or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
        or (c.slug = 'confounding' or c.name = 'Confounding')
        or (c.slug = 'bias' or c.name = 'Bias')
      )
    group by q.id
    having count(o.id) <> 4 or count(o.id) filter (where o.is_correct) <> 1
  ) bad;

  select count(*) into v_not_ready
  from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'data-types' or c.name = 'Data Types')
      or (c.slug = 'levels-of-measurement' or c.name = 'Levels of Measurement')
      or (c.slug = 'population-and-sample' or c.name = 'Population and Sample')
      or (c.slug = 'parameter-and-statistic' or c.name = 'Parameter and Statistic')
      or (c.slug = 'confounding' or c.name = 'Confounding')
      or (c.slug = 'bias' or c.name = 'Bias')
    )
    and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean, false) = false;

  if v_questions <> 48 then raise exception 'MAT QB v3: expected 48 questions, found %', v_questions; end if;
  if v_concepts <> 48 then raise exception 'MAT QB v3: expected 48 concept mappings, found %', v_concepts; end if;
  if v_objectives <> 48 then raise exception 'MAT QB v3: expected 48 objective mappings, found %', v_objectives; end if;
  if v_options <> 24 then raise exception 'MAT QB v3: expected 24 options, found %', v_options; end if;
  if v_hints <> 96 then raise exception 'MAT QB v3: expected 96 hints, found %', v_hints; end if;
  if v_solutions <> 48 then raise exception 'MAT QB v3: expected 48 solutions, found %', v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT QB v3: % malformed multiple-choice questions', v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT QB v3: % questions fail the existing academic quality gate', v_not_ready; end if;
end
$verify$;

commit;
