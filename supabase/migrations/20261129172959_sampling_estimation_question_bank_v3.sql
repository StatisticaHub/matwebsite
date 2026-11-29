begin;

-- MAT QUESTION BANK V3 — SAMPLING & ESTIMATION
-- Adds new draft questions only. Existing questions and learning objectives are preserved.
-- Every question is mapped to one primary concept and one existing learning objective.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'sampling-distribution' or name = 'Sampling Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Sampling Distribution (sampling-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Sampling Distribution (sampling-distribution)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'central-limit-theorem' or name = 'Central Limit Theorem';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Central Limit Theorem (central-limit-theorem) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Central Limit Theorem (central-limit-theorem)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'standard-error' or name = 'Standard Error';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Standard Error (standard-error) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'standard-error' or c.name = 'Standard Error';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Standard Error (standard-error)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'estimator-bias' or name = 'Bias of an Estimator';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Bias of an Estimator (estimator-bias) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Bias of an Estimator (estimator-bias)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'estimator-consistency' or name = 'Consistency';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Consistency (estimator-consistency) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'estimator-consistency' or c.name = 'Consistency';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Consistency (estimator-consistency)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'confidence-interval-mean' or name = 'Confidence Interval for a Mean';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Confidence Interval for a Mean (confidence-interval-mean) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Confidence Interval for a Mean (confidence-interval-mean)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'confidence-interval-proportion' or name = 'Confidence Interval for a Proportion';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Confidence Interval for a Proportion (confidence-interval-proportion) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Confidence Interval for a Proportion (confidence-interval-proportion)';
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
-- QBV3_QUESTION mat-qbv3-sampling-distribution-001
-- QBV3_QUESTION mat-qbv3-sampling-distribution-002
-- QBV3_QUESTION mat-qbv3-sampling-distribution-003
-- QBV3_QUESTION mat-qbv3-sampling-distribution-004
-- QBV3_QUESTION mat-qbv3-sampling-distribution-005
-- QBV3_QUESTION mat-qbv3-sampling-distribution-006
-- QBV3_QUESTION mat-qbv3-sampling-distribution-007
-- QBV3_QUESTION mat-qbv3-sampling-distribution-008
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-001
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-002
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-003
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-004
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-005
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-006
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-007
-- QBV3_QUESTION mat-qbv3-central-limit-theorem-008
-- QBV3_QUESTION mat-qbv3-standard-error-001
-- QBV3_QUESTION mat-qbv3-standard-error-002
-- QBV3_QUESTION mat-qbv3-standard-error-003
-- QBV3_QUESTION mat-qbv3-standard-error-004
-- QBV3_QUESTION mat-qbv3-standard-error-005
-- QBV3_QUESTION mat-qbv3-standard-error-006
-- QBV3_QUESTION mat-qbv3-standard-error-007
-- QBV3_QUESTION mat-qbv3-standard-error-008
-- QBV3_QUESTION mat-qbv3-estimator-bias-001
-- QBV3_QUESTION mat-qbv3-estimator-bias-002
-- QBV3_QUESTION mat-qbv3-estimator-bias-003
-- QBV3_QUESTION mat-qbv3-estimator-bias-004
-- QBV3_QUESTION mat-qbv3-estimator-bias-005
-- QBV3_QUESTION mat-qbv3-estimator-bias-006
-- QBV3_QUESTION mat-qbv3-estimator-bias-007
-- QBV3_QUESTION mat-qbv3-estimator-bias-008
-- QBV3_QUESTION mat-qbv3-estimator-consistency-001
-- QBV3_QUESTION mat-qbv3-estimator-consistency-002
-- QBV3_QUESTION mat-qbv3-estimator-consistency-003
-- QBV3_QUESTION mat-qbv3-estimator-consistency-004
-- QBV3_QUESTION mat-qbv3-estimator-consistency-005
-- QBV3_QUESTION mat-qbv3-estimator-consistency-006
-- QBV3_QUESTION mat-qbv3-estimator-consistency-007
-- QBV3_QUESTION mat-qbv3-estimator-consistency-008
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-001
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-002
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-003
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-004
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-005
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-006
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-007
-- QBV3_QUESTION mat-qbv3-confidence-interval-mean-008
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-001
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-002
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-003
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-004
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-005
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-006
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-007
-- QBV3_QUESTION mat-qbv3-confidence-interval-proportion-008
  ('mat-qbv3-sampling-distribution-001', $title_mat_qbv3_sampling_distribution_001$Sampling Distribution · Misconception check$title_mat_qbv3_sampling_distribution_001$, $prompt_mat_qbv3_sampling_distribution_001$Which statement best defines the sampling distribution of the sample mean?$prompt_mat_qbv3_sampling_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_sampling_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_001$),
  ('mat-qbv3-sampling-distribution-002', $title_mat_qbv3_sampling_distribution_002$Sampling Distribution · Conceptual distinction$title_mat_qbv3_sampling_distribution_002$, $prompt_mat_qbv3_sampling_distribution_002$Explain the central statistical meaning of **Sampling Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_sampling_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_sampling_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_002$),
  ('mat-qbv3-sampling-distribution-003', $title_mat_qbv3_sampling_distribution_003$Sampling Distribution · Applied problem$title_mat_qbv3_sampling_distribution_003$, $prompt_mat_qbv3_sampling_distribution_003$A population has mean 50 and SD 12. For iid samples of size 36, state E(̅X) and SD(̅X). If the population is normal, state the exact distribution.$prompt_mat_qbv3_sampling_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_sampling_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_003$),
  ('mat-qbv3-sampling-distribution-004', $title_mat_qbv3_sampling_distribution_004$Sampling Distribution · Diagnose the analysis$title_mat_qbv3_sampling_distribution_004$, $prompt_mat_qbv3_sampling_distribution_004$A student sees a strongly right-skewed histogram of raw observations and concludes the sampling distribution of the mean must also be strongly right-skewed for n=500. Evaluate.$prompt_mat_qbv3_sampling_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_sampling_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_004$),
  ('mat-qbv3-sampling-distribution-005', $title_mat_qbv3_sampling_distribution_005$Sampling Distribution · Derivation and justification$title_mat_qbv3_sampling_distribution_005$, $prompt_mat_qbv3_sampling_distribution_005$Derive `Var(̅X)=σ²/n` under iid sampling and identify exactly where independence is used.$prompt_mat_qbv3_sampling_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_sampling_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_005$),
  ('mat-qbv3-sampling-distribution-006', $title_mat_qbv3_sampling_distribution_006$Sampling Distribution · Code and computation$title_mat_qbv3_sampling_distribution_006$, $prompt_mat_qbv3_sampling_distribution_006$Describe a simulation that empirically estimates the sampling distribution of a median or regression coefficient, and state what should be repeated in each iteration.$prompt_mat_qbv3_sampling_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_sampling_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_006$),
  ('mat-qbv3-sampling-distribution-007', $title_mat_qbv3_sampling_distribution_007$Sampling Distribution · Critical evaluation$title_mat_qbv3_sampling_distribution_007$, $prompt_mat_qbv3_sampling_distribution_007$Why can a naive row-level bootstrap be invalid for clustered observations, and what resampling alternative is more appropriate?$prompt_mat_qbv3_sampling_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_sampling_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_007$),
  ('mat-qbv3-sampling-distribution-008', $title_mat_qbv3_sampling_distribution_008$Sampling Distribution · MSc/research extension$title_mat_qbv3_sampling_distribution_008$, $prompt_mat_qbv3_sampling_distribution_008$State an asymptotically linear representation of an estimator and explain how it reduces a complex sampling-distribution problem to a central-limit problem.$prompt_mat_qbv3_sampling_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_sampling_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_sampling_distribution_008$),
  ('mat-qbv3-central-limit-theorem-001', $title_mat_qbv3_central_limit_theorem_001$Central Limit Theorem · Misconception check$title_mat_qbv3_central_limit_theorem_001$, $prompt_mat_qbv3_central_limit_theorem_001$Which statement is a correct interpretation of the classical iid CLT?$prompt_mat_qbv3_central_limit_theorem_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_central_limit_theorem_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_001$),
  ('mat-qbv3-central-limit-theorem-002', $title_mat_qbv3_central_limit_theorem_002$Central Limit Theorem · Conceptual distinction$title_mat_qbv3_central_limit_theorem_002$, $prompt_mat_qbv3_central_limit_theorem_002$Explain the central statistical meaning of **Central Limit Theorem** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_central_limit_theorem_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_central_limit_theorem_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_002$),
  ('mat-qbv3-central-limit-theorem-003', $title_mat_qbv3_central_limit_theorem_003$Central Limit Theorem · Applied problem$title_mat_qbv3_central_limit_theorem_003$, $prompt_mat_qbv3_central_limit_theorem_003$Suppose iid X has mean 100, SD 15. For n=100, approximate P(̅X>103) using the CLT.$prompt_mat_qbv3_central_limit_theorem_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_central_limit_theorem_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_003$),
  ('mat-qbv3-central-limit-theorem-004', $title_mat_qbv3_central_limit_theorem_004$Central Limit Theorem · Diagnose the analysis$title_mat_qbv3_central_limit_theorem_004$, $prompt_mat_qbv3_central_limit_theorem_004$A population has extremely heavy tails with infinite variance. A researcher invokes the ordinary CLT for the mean because n=100,000. Critique.$prompt_mat_qbv3_central_limit_theorem_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_central_limit_theorem_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_004$),
  ('mat-qbv3-central-limit-theorem-005', $title_mat_qbv3_central_limit_theorem_005$Central Limit Theorem · Derivation and justification$title_mat_qbv3_central_limit_theorem_005$, $prompt_mat_qbv3_central_limit_theorem_005$Explain why the classical CLT centres a sum by nμ and scales by σ√n rather than by nσ.$prompt_mat_qbv3_central_limit_theorem_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_central_limit_theorem_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_005$),
  ('mat-qbv3-central-limit-theorem-006', $title_mat_qbv3_central_limit_theorem_006$Central Limit Theorem · Code and computation$title_mat_qbv3_central_limit_theorem_006$, $prompt_mat_qbv3_central_limit_theorem_006$Describe a simulation comparing CLT convergence for a symmetric light-tailed distribution and a strongly skewed/heavy-tailed finite-variance distribution.$prompt_mat_qbv3_central_limit_theorem_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_central_limit_theorem_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_006$),
  ('mat-qbv3-central-limit-theorem-007', $title_mat_qbv3_central_limit_theorem_007$Central Limit Theorem · Critical evaluation$title_mat_qbv3_central_limit_theorem_007$, $prompt_mat_qbv3_central_limit_theorem_007$Critique the rule 'n≥30 means normal methods are valid.' What factors determine approximation quality?$prompt_mat_qbv3_central_limit_theorem_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_central_limit_theorem_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_007$),
  ('mat-qbv3-central-limit-theorem-008', $title_mat_qbv3_central_limit_theorem_008$Central Limit Theorem · MSc/research extension$title_mat_qbv3_central_limit_theorem_008$, $prompt_mat_qbv3_central_limit_theorem_008$State the role of Berry–Esseen or Lindeberg-Feller theory in going beyond the elementary iid CLT.$prompt_mat_qbv3_central_limit_theorem_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_central_limit_theorem_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_central_limit_theorem_008$),
  ('mat-qbv3-standard-error-001', $title_mat_qbv3_standard_error_001$Standard Error · Misconception check$title_mat_qbv3_standard_error_001$, $prompt_mat_qbv3_standard_error_001$A sample has SD=15 and n=25 independent observations. What is the estimated SE of the mean?$prompt_mat_qbv3_standard_error_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_standard_error_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_001$),
  ('mat-qbv3-standard-error-002', $title_mat_qbv3_standard_error_002$Standard Error · Conceptual distinction$title_mat_qbv3_standard_error_002$, $prompt_mat_qbv3_standard_error_002$Explain the central statistical meaning of **Standard Error** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_standard_error_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_standard_error_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_002$),
  ('mat-qbv3-standard-error-003', $title_mat_qbv3_standard_error_003$Standard Error · Applied problem$title_mat_qbv3_standard_error_003$, $prompt_mat_qbv3_standard_error_003$How much must iid sample size increase to halve the standard error of a mean, assuming the population SD is unchanged?$prompt_mat_qbv3_standard_error_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_standard_error_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_003$),
  ('mat-qbv3-standard-error-004', $title_mat_qbv3_standard_error_004$Standard Error · Diagnose the analysis$title_mat_qbv3_standard_error_004$, $prompt_mat_qbv3_standard_error_004$A cluster-randomised study has 2,000 pupils but only 20 schools. A naive row-level SE is extremely small. Explain why the number of schools matters.$prompt_mat_qbv3_standard_error_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_standard_error_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_004$),
  ('mat-qbv3-standard-error-005', $title_mat_qbv3_standard_error_005$Standard Error · Derivation and justification$title_mat_qbv3_standard_error_005$, $prompt_mat_qbv3_standard_error_005$For two independent sample means, derive `Var(̅X1-̅X2)=σ1²/n1+σ2²/n2`.$prompt_mat_qbv3_standard_error_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_standard_error_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_005$),
  ('mat-qbv3-standard-error-006', $title_mat_qbv3_standard_error_006$Standard Error · Code and computation$title_mat_qbv3_standard_error_006$, $prompt_mat_qbv3_standard_error_006$A regression coefficient is unchanged after switching to HC3 robust standard errors, but its p-value changes. Explain exactly why.$prompt_mat_qbv3_standard_error_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_standard_error_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_006$),
  ('mat-qbv3-standard-error-007', $title_mat_qbv3_standard_error_007$Standard Error · Critical evaluation$title_mat_qbv3_standard_error_007$, $prompt_mat_qbv3_standard_error_007$Compare model-based, sandwich and bootstrap standard errors. What assumptions differ?$prompt_mat_qbv3_standard_error_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_standard_error_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_007$),
  ('mat-qbv3-standard-error-008', $title_mat_qbv3_standard_error_008$Standard Error · MSc/research extension$title_mat_qbv3_standard_error_008$, $prompt_mat_qbv3_standard_error_008$State the sandwich covariance `A^{-1}BA^{-T}` for an estimating-equation estimator and interpret A and B.$prompt_mat_qbv3_standard_error_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_standard_error_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_error_008$),
  ('mat-qbv3-estimator-bias-001', $title_mat_qbv3_estimator_bias_001$Bias of an Estimator · Misconception check$title_mat_qbv3_estimator_bias_001$, $prompt_mat_qbv3_estimator_bias_001$Estimator A has bias 0 and variance 10. Estimator B has bias 1 and variance 4. Which has smaller MSE?$prompt_mat_qbv3_estimator_bias_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_estimator_bias_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_001$),
  ('mat-qbv3-estimator-bias-002', $title_mat_qbv3_estimator_bias_002$Bias of an Estimator · Conceptual distinction$title_mat_qbv3_estimator_bias_002$, $prompt_mat_qbv3_estimator_bias_002$Explain the central statistical meaning of **Bias of an Estimator** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_estimator_bias_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_estimator_bias_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_002$),
  ('mat-qbv3-estimator-bias-003', $title_mat_qbv3_estimator_bias_003$Bias of an Estimator · Applied problem$title_mat_qbv3_estimator_bias_003$, $prompt_mat_qbv3_estimator_bias_003$For the normal variance MLE `\hatσ²=(1/n)Σ(X_i-̅X)²`, state its expectation and the standard unbiased correction.$prompt_mat_qbv3_estimator_bias_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_estimator_bias_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_003$),
  ('mat-qbv3-estimator-bias-004', $title_mat_qbv3_estimator_bias_004$Bias of an Estimator · Diagnose the analysis$title_mat_qbv3_estimator_bias_004$, $prompt_mat_qbv3_estimator_bias_004$A ridge-regression estimate is biased toward zero but predicts new observations better than ordinary least squares. Does this contradict statistical theory?$prompt_mat_qbv3_estimator_bias_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_estimator_bias_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_004$),
  ('mat-qbv3-estimator-bias-005', $title_mat_qbv3_estimator_bias_005$Bias of an Estimator · Derivation and justification$title_mat_qbv3_estimator_bias_005$, $prompt_mat_qbv3_estimator_bias_005$Use a second-order Taylor expansion to explain why a nonlinear transformation g(\hatθ) can be biased even when \hatθ is unbiased.$prompt_mat_qbv3_estimator_bias_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_estimator_bias_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_005$),
  ('mat-qbv3-estimator-bias-006', $title_mat_qbv3_estimator_bias_006$Bias of an Estimator · Code and computation$title_mat_qbv3_estimator_bias_006$, $prompt_mat_qbv3_estimator_bias_006$Describe how a parametric or nonparametric bootstrap can estimate estimator bias and state why subtracting the estimated bias is not automatically beneficial.$prompt_mat_qbv3_estimator_bias_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_estimator_bias_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_006$),
  ('mat-qbv3-estimator-bias-007', $title_mat_qbv3_estimator_bias_007$Bias of an Estimator · Critical evaluation$title_mat_qbv3_estimator_bias_007$, $prompt_mat_qbv3_estimator_bias_007$Critique: “This estimator is unbiased, therefore the study result is unbiased.”$prompt_mat_qbv3_estimator_bias_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_estimator_bias_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_007$),
  ('mat-qbv3-estimator-bias-008', $title_mat_qbv3_estimator_bias_008$Bias of an Estimator · MSc/research extension$title_mat_qbv3_estimator_bias_008$, $prompt_mat_qbv3_estimator_bias_008$Explain the James–Stein insight and why it changed the view that unbiased estimators are automatically desirable.$prompt_mat_qbv3_estimator_bias_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_estimator_bias_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_bias_008$),
  ('mat-qbv3-estimator-consistency-001', $title_mat_qbv3_estimator_consistency_001$Consistency · Misconception check$title_mat_qbv3_estimator_consistency_001$, $prompt_mat_qbv3_estimator_consistency_001$Which estimator is unbiased for μ but generally inconsistent as n grows?$prompt_mat_qbv3_estimator_consistency_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_estimator_consistency_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_001$),
  ('mat-qbv3-estimator-consistency-002', $title_mat_qbv3_estimator_consistency_002$Consistency · Conceptual distinction$title_mat_qbv3_estimator_consistency_002$, $prompt_mat_qbv3_estimator_consistency_002$Explain the central statistical meaning of **Consistency** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_estimator_consistency_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_estimator_consistency_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_002$),
  ('mat-qbv3-estimator-consistency-003', $title_mat_qbv3_estimator_consistency_003$Consistency · Applied problem$title_mat_qbv3_estimator_consistency_003$, $prompt_mat_qbv3_estimator_consistency_003$Show using Chebyshev's inequality that the iid sample mean with finite variance is consistent for μ.$prompt_mat_qbv3_estimator_consistency_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_estimator_consistency_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_003$),
  ('mat-qbv3-estimator-consistency-004', $title_mat_qbv3_estimator_consistency_004$Consistency · Diagnose the analysis$title_mat_qbv3_estimator_consistency_004$, $prompt_mat_qbv3_estimator_consistency_004$An MLE from a misspecified model converges very tightly as n grows. Can it still be inconsistent for the scientific parameter of interest?$prompt_mat_qbv3_estimator_consistency_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_estimator_consistency_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_004$),
  ('mat-qbv3-estimator-consistency-005', $title_mat_qbv3_estimator_consistency_005$Consistency · Derivation and justification$title_mat_qbv3_estimator_consistency_005$, $prompt_mat_qbv3_estimator_consistency_005$Explain how mean-square convergence implies convergence in probability.$prompt_mat_qbv3_estimator_consistency_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_estimator_consistency_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_005$),
  ('mat-qbv3-estimator-consistency-006', $title_mat_qbv3_estimator_consistency_006$Consistency · Code and computation$title_mat_qbv3_estimator_consistency_006$, $prompt_mat_qbv3_estimator_consistency_006$A simulation plots estimator RMSE against n and shows it stabilising at a nonzero value. What does this suggest about consistency, and what further decomposition would you inspect?$prompt_mat_qbv3_estimator_consistency_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_estimator_consistency_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_006$),
  ('mat-qbv3-estimator-consistency-007', $title_mat_qbv3_estimator_consistency_007$Consistency · Critical evaluation$title_mat_qbv3_estimator_consistency_007$, $prompt_mat_qbv3_estimator_consistency_007$Why is identification a prerequisite for consistency?$prompt_mat_qbv3_estimator_consistency_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_estimator_consistency_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_007$),
  ('mat-qbv3-estimator-consistency-008', $title_mat_qbv3_estimator_consistency_008$Consistency · MSc/research extension$title_mat_qbv3_estimator_consistency_008$, $prompt_mat_qbv3_estimator_consistency_008$Describe a generic argmin-consistency argument for M-estimators.$prompt_mat_qbv3_estimator_consistency_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_estimator_consistency_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_estimator_consistency_008$),
  ('mat-qbv3-confidence-interval-mean-001', $title_mat_qbv3_confidence_interval_mean_001$Confidence Interval for a Mean · Misconception check$title_mat_qbv3_confidence_interval_mean_001$, $prompt_mat_qbv3_confidence_interval_mean_001$For n=25, sample mean 50 and sample SD 10, what is the estimated SE of the mean?$prompt_mat_qbv3_confidence_interval_mean_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_confidence_interval_mean_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_001$),
  ('mat-qbv3-confidence-interval-mean-002', $title_mat_qbv3_confidence_interval_mean_002$Confidence Interval for a Mean · Conceptual distinction$title_mat_qbv3_confidence_interval_mean_002$, $prompt_mat_qbv3_confidence_interval_mean_002$Explain the central statistical meaning of **Confidence Interval for a Mean** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_confidence_interval_mean_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_confidence_interval_mean_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_002$),
  ('mat-qbv3-confidence-interval-mean-003', $title_mat_qbv3_confidence_interval_mean_003$Confidence Interval for a Mean · Applied problem$title_mat_qbv3_confidence_interval_mean_003$, $prompt_mat_qbv3_confidence_interval_mean_003$Using t*≈2.064 for 24 df, construct the 95% one-sample t interval for n=25, mean=50, SD=10.$prompt_mat_qbv3_confidence_interval_mean_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_confidence_interval_mean_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_003$),
  ('mat-qbv3-confidence-interval-mean-004', $title_mat_qbv3_confidence_interval_mean_004$Confidence Interval for a Mean · Diagnose the analysis$title_mat_qbv3_confidence_interval_mean_004$, $prompt_mat_qbv3_confidence_interval_mean_004$A 95% CI for a population mean is extremely narrow, but the data came from a nonrepresentative volunteer sample. Does the narrow interval guarantee accuracy for the target population?$prompt_mat_qbv3_confidence_interval_mean_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_confidence_interval_mean_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_004$),
  ('mat-qbv3-confidence-interval-mean-005', $title_mat_qbv3_confidence_interval_mean_005$Confidence Interval for a Mean · Derivation and justification$title_mat_qbv3_confidence_interval_mean_005$, $prompt_mat_qbv3_confidence_interval_mean_005$Derive the one-sample z confidence interval for μ from the pivot `Z=(̅X-μ)/(σ/√n)` with known σ.$prompt_mat_qbv3_confidence_interval_mean_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_confidence_interval_mean_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_005$),
  ('mat-qbv3-confidence-interval-mean-006', $title_mat_qbv3_confidence_interval_mean_006$Confidence Interval for a Mean · Code and computation$title_mat_qbv3_confidence_interval_mean_006$, $prompt_mat_qbv3_confidence_interval_mean_006$A paired study has before/after measurements. Explain how code should construct the CI and why treating groups as independent can be inefficient or wrong.$prompt_mat_qbv3_confidence_interval_mean_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_confidence_interval_mean_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_006$),
  ('mat-qbv3-confidence-interval-mean-007', $title_mat_qbv3_confidence_interval_mean_007$Confidence Interval for a Mean · Critical evaluation$title_mat_qbv3_confidence_interval_mean_007$, $prompt_mat_qbv3_confidence_interval_mean_007$Compare Welch and pooled-variance two-sample t intervals. Why is Welch often a safer default?$prompt_mat_qbv3_confidence_interval_mean_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_confidence_interval_mean_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_007$),
  ('mat-qbv3-confidence-interval-mean-008', $title_mat_qbv3_confidence_interval_mean_008$Confidence Interval for a Mean · MSc/research extension$title_mat_qbv3_confidence_interval_mean_008$, $prompt_mat_qbv3_confidence_interval_mean_008$Explain why repeatedly inspecting fixed-sample 95% confidence intervals and stopping when zero is excluded can invalidate nominal coverage, and name a sequential alternative.$prompt_mat_qbv3_confidence_interval_mean_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_confidence_interval_mean_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_mean_008$),
  ('mat-qbv3-confidence-interval-proportion-001', $title_mat_qbv3_confidence_interval_proportion_001$Confidence Interval for a Proportion · Misconception check$title_mat_qbv3_confidence_interval_proportion_001$, $prompt_mat_qbv3_confidence_interval_proportion_001$For x=0 successes out of n=10, what is the main problem with the ordinary Wald interval?$prompt_mat_qbv3_confidence_interval_proportion_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_confidence_interval_proportion_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_001$),
  ('mat-qbv3-confidence-interval-proportion-002', $title_mat_qbv3_confidence_interval_proportion_002$Confidence Interval for a Proportion · Conceptual distinction$title_mat_qbv3_confidence_interval_proportion_002$, $prompt_mat_qbv3_confidence_interval_proportion_002$Explain the central statistical meaning of **Confidence Interval for a Proportion** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_confidence_interval_proportion_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_confidence_interval_proportion_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_002$),
  ('mat-qbv3-confidence-interval-proportion-003', $title_mat_qbv3_confidence_interval_proportion_003$Confidence Interval for a Proportion · Applied problem$title_mat_qbv3_confidence_interval_proportion_003$, $prompt_mat_qbv3_confidence_interval_proportion_003$Two studies observe 25% success: 1/4 and 250/1000. Explain why the point estimates are identical but uncertainty differs.$prompt_mat_qbv3_confidence_interval_proportion_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_confidence_interval_proportion_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_003$),
  ('mat-qbv3-confidence-interval-proportion-004', $title_mat_qbv3_confidence_interval_proportion_004$Confidence Interval for a Proportion · Diagnose the analysis$title_mat_qbv3_confidence_interval_proportion_004$, $prompt_mat_qbv3_confidence_interval_proportion_004$A survey estimates a 40% prevalence from 2,000 respondents sampled in 20 clusters. Is an ordinary binomial CI automatically valid?$prompt_mat_qbv3_confidence_interval_proportion_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_confidence_interval_proportion_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_004$),
  ('mat-qbv3-confidence-interval-proportion-005', $title_mat_qbv3_confidence_interval_proportion_005$Confidence Interval for a Proportion · Derivation and justification$title_mat_qbv3_confidence_interval_proportion_005$, $prompt_mat_qbv3_confidence_interval_proportion_005$Explain how the Wilson interval arises by inverting the score test for candidate p0 rather than plugging \hatp into the SE.$prompt_mat_qbv3_confidence_interval_proportion_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_confidence_interval_proportion_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_005$),
  ('mat-qbv3-confidence-interval-proportion-006', $title_mat_qbv3_confidence_interval_proportion_006$Confidence Interval for a Proportion · Code and computation$title_mat_qbv3_confidence_interval_proportion_006$, $prompt_mat_qbv3_confidence_interval_proportion_006$Describe how you would compute a Wilson interval in R/Python and verify it stays within [0,1] for x=0,n=10.$prompt_mat_qbv3_confidence_interval_proportion_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_confidence_interval_proportion_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_006$),
  ('mat-qbv3-confidence-interval-proportion-007', $title_mat_qbv3_confidence_interval_proportion_007$Confidence Interval for a Proportion · Critical evaluation$title_mat_qbv3_confidence_interval_proportion_007$, $prompt_mat_qbv3_confidence_interval_proportion_007$Compare Wilson and Clopper–Pearson intervals in terms of coverage and conservatism.$prompt_mat_qbv3_confidence_interval_proportion_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_confidence_interval_proportion_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_007$),
  ('mat-qbv3-confidence-interval-proportion-008', $title_mat_qbv3_confidence_interval_proportion_008$Confidence Interval for a Proportion · MSc/research extension$title_mat_qbv3_confidence_interval_proportion_008$, $prompt_mat_qbv3_confidence_interval_proportion_008$Explain test–interval duality for a binomial proportion and how likelihood-ratio intervals differ from Wald intervals.$prompt_mat_qbv3_confidence_interval_proportion_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_confidence_interval_proportion_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_confidence_interval_proportion_008$)
on conflict (slug) do nothing;

-- ============================================================
-- PRIMARY CONCEPT MAPPINGS
-- ============================================================

with mappings(question_slug, concept_slug, concept_name) as (
  values
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-sampling-distribution-008
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-001
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-002
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-003
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-004
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-005
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-006
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-007
-- QBV3_CONCEPT_MAP mat-qbv3-central-limit-theorem-008
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-001
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-002
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-003
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-004
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-005
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-006
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-007
-- QBV3_CONCEPT_MAP mat-qbv3-standard-error-008
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-001
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-002
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-003
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-004
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-005
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-006
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-007
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-bias-008
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-001
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-002
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-003
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-004
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-005
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-006
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-007
-- QBV3_CONCEPT_MAP mat-qbv3-estimator-consistency-008
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-001
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-002
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-003
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-004
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-005
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-006
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-007
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-mean-008
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-001
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-002
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-003
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-004
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-005
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-006
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-007
-- QBV3_CONCEPT_MAP mat-qbv3-confidence-interval-proportion-008
    ('mat-qbv3-sampling-distribution-001', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-002', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-003', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-004', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-005', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-006', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-007', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-sampling-distribution-008', 'sampling-distribution', 'Sampling Distribution'),
    ('mat-qbv3-central-limit-theorem-001', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-002', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-003', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-004', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-005', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-006', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-007', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-central-limit-theorem-008', 'central-limit-theorem', 'Central Limit Theorem'),
    ('mat-qbv3-standard-error-001', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-002', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-003', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-004', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-005', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-006', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-007', 'standard-error', 'Standard Error'),
    ('mat-qbv3-standard-error-008', 'standard-error', 'Standard Error'),
    ('mat-qbv3-estimator-bias-001', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-002', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-003', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-004', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-005', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-006', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-007', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-bias-008', 'estimator-bias', 'Bias of an Estimator'),
    ('mat-qbv3-estimator-consistency-001', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-002', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-003', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-004', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-005', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-006', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-007', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-estimator-consistency-008', 'estimator-consistency', 'Consistency'),
    ('mat-qbv3-confidence-interval-mean-001', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-002', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-003', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-004', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-005', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-006', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-007', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-mean-008', 'confidence-interval-mean', 'Confidence Interval for a Mean'),
    ('mat-qbv3-confidence-interval-proportion-001', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-002', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-003', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-004', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-005', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-006', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-007', 'confidence-interval-proportion', 'Confidence Interval for a Proportion'),
    ('mat-qbv3-confidence-interval-proportion-008', 'confidence-interval-proportion', 'Confidence Interval for a Proportion')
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
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-sampling-distribution-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-central-limit-theorem-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-error-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-bias-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-estimator-consistency-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-mean-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-confidence-interval-proportion-008
    ('mat-qbv3-sampling-distribution-001', 'sampling-distribution', 'Sampling Distribution', 'understand'),
    ('mat-qbv3-sampling-distribution-002', 'sampling-distribution', 'Sampling Distribution', 'understand'),
    ('mat-qbv3-sampling-distribution-003', 'sampling-distribution', 'Sampling Distribution', 'apply'),
    ('mat-qbv3-sampling-distribution-004', 'sampling-distribution', 'Sampling Distribution', 'analyse'),
    ('mat-qbv3-sampling-distribution-005', 'sampling-distribution', 'Sampling Distribution', 'analyse'),
    ('mat-qbv3-sampling-distribution-006', 'sampling-distribution', 'Sampling Distribution', 'apply'),
    ('mat-qbv3-sampling-distribution-007', 'sampling-distribution', 'Sampling Distribution', 'evaluate'),
    ('mat-qbv3-sampling-distribution-008', 'sampling-distribution', 'Sampling Distribution', 'evaluate'),
    ('mat-qbv3-central-limit-theorem-001', 'central-limit-theorem', 'Central Limit Theorem', 'understand'),
    ('mat-qbv3-central-limit-theorem-002', 'central-limit-theorem', 'Central Limit Theorem', 'understand'),
    ('mat-qbv3-central-limit-theorem-003', 'central-limit-theorem', 'Central Limit Theorem', 'apply'),
    ('mat-qbv3-central-limit-theorem-004', 'central-limit-theorem', 'Central Limit Theorem', 'analyse'),
    ('mat-qbv3-central-limit-theorem-005', 'central-limit-theorem', 'Central Limit Theorem', 'analyse'),
    ('mat-qbv3-central-limit-theorem-006', 'central-limit-theorem', 'Central Limit Theorem', 'apply'),
    ('mat-qbv3-central-limit-theorem-007', 'central-limit-theorem', 'Central Limit Theorem', 'evaluate'),
    ('mat-qbv3-central-limit-theorem-008', 'central-limit-theorem', 'Central Limit Theorem', 'evaluate'),
    ('mat-qbv3-standard-error-001', 'standard-error', 'Standard Error', 'understand'),
    ('mat-qbv3-standard-error-002', 'standard-error', 'Standard Error', 'understand'),
    ('mat-qbv3-standard-error-003', 'standard-error', 'Standard Error', 'apply'),
    ('mat-qbv3-standard-error-004', 'standard-error', 'Standard Error', 'analyse'),
    ('mat-qbv3-standard-error-005', 'standard-error', 'Standard Error', 'analyse'),
    ('mat-qbv3-standard-error-006', 'standard-error', 'Standard Error', 'apply'),
    ('mat-qbv3-standard-error-007', 'standard-error', 'Standard Error', 'evaluate'),
    ('mat-qbv3-standard-error-008', 'standard-error', 'Standard Error', 'evaluate'),
    ('mat-qbv3-estimator-bias-001', 'estimator-bias', 'Bias of an Estimator', 'understand'),
    ('mat-qbv3-estimator-bias-002', 'estimator-bias', 'Bias of an Estimator', 'understand'),
    ('mat-qbv3-estimator-bias-003', 'estimator-bias', 'Bias of an Estimator', 'apply'),
    ('mat-qbv3-estimator-bias-004', 'estimator-bias', 'Bias of an Estimator', 'analyse'),
    ('mat-qbv3-estimator-bias-005', 'estimator-bias', 'Bias of an Estimator', 'analyse'),
    ('mat-qbv3-estimator-bias-006', 'estimator-bias', 'Bias of an Estimator', 'apply'),
    ('mat-qbv3-estimator-bias-007', 'estimator-bias', 'Bias of an Estimator', 'evaluate'),
    ('mat-qbv3-estimator-bias-008', 'estimator-bias', 'Bias of an Estimator', 'evaluate'),
    ('mat-qbv3-estimator-consistency-001', 'estimator-consistency', 'Consistency', 'understand'),
    ('mat-qbv3-estimator-consistency-002', 'estimator-consistency', 'Consistency', 'understand'),
    ('mat-qbv3-estimator-consistency-003', 'estimator-consistency', 'Consistency', 'apply'),
    ('mat-qbv3-estimator-consistency-004', 'estimator-consistency', 'Consistency', 'analyse'),
    ('mat-qbv3-estimator-consistency-005', 'estimator-consistency', 'Consistency', 'analyse'),
    ('mat-qbv3-estimator-consistency-006', 'estimator-consistency', 'Consistency', 'apply'),
    ('mat-qbv3-estimator-consistency-007', 'estimator-consistency', 'Consistency', 'evaluate'),
    ('mat-qbv3-estimator-consistency-008', 'estimator-consistency', 'Consistency', 'evaluate'),
    ('mat-qbv3-confidence-interval-mean-001', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'understand'),
    ('mat-qbv3-confidence-interval-mean-002', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'understand'),
    ('mat-qbv3-confidence-interval-mean-003', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'apply'),
    ('mat-qbv3-confidence-interval-mean-004', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'analyse'),
    ('mat-qbv3-confidence-interval-mean-005', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'analyse'),
    ('mat-qbv3-confidence-interval-mean-006', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'apply'),
    ('mat-qbv3-confidence-interval-mean-007', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'evaluate'),
    ('mat-qbv3-confidence-interval-mean-008', 'confidence-interval-mean', 'Confidence Interval for a Mean', 'evaluate'),
    ('mat-qbv3-confidence-interval-proportion-001', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'understand'),
    ('mat-qbv3-confidence-interval-proportion-002', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'understand'),
    ('mat-qbv3-confidence-interval-proportion-003', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'apply'),
    ('mat-qbv3-confidence-interval-proportion-004', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'analyse'),
    ('mat-qbv3-confidence-interval-proportion-005', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'analyse'),
    ('mat-qbv3-confidence-interval-proportion-006', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'apply'),
    ('mat-qbv3-confidence-interval-proportion-007', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'evaluate'),
    ('mat-qbv3-confidence-interval-proportion-008', 'confidence-interval-proportion', 'Confidence Interval for a Proportion', 'evaluate')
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
-- QBV3_OPTION mat-qbv3-sampling-distribution-001 A
-- QBV3_OPTION mat-qbv3-sampling-distribution-001 B
-- QBV3_OPTION mat-qbv3-sampling-distribution-001 C
-- QBV3_OPTION mat-qbv3-sampling-distribution-001 D
-- QBV3_OPTION mat-qbv3-central-limit-theorem-001 A
-- QBV3_OPTION mat-qbv3-central-limit-theorem-001 B
-- QBV3_OPTION mat-qbv3-central-limit-theorem-001 C
-- QBV3_OPTION mat-qbv3-central-limit-theorem-001 D
-- QBV3_OPTION mat-qbv3-standard-error-001 A
-- QBV3_OPTION mat-qbv3-standard-error-001 B
-- QBV3_OPTION mat-qbv3-standard-error-001 C
-- QBV3_OPTION mat-qbv3-standard-error-001 D
-- QBV3_OPTION mat-qbv3-estimator-bias-001 A
-- QBV3_OPTION mat-qbv3-estimator-bias-001 B
-- QBV3_OPTION mat-qbv3-estimator-bias-001 C
-- QBV3_OPTION mat-qbv3-estimator-bias-001 D
-- QBV3_OPTION mat-qbv3-estimator-consistency-001 A
-- QBV3_OPTION mat-qbv3-estimator-consistency-001 B
-- QBV3_OPTION mat-qbv3-estimator-consistency-001 C
-- QBV3_OPTION mat-qbv3-estimator-consistency-001 D
-- QBV3_OPTION mat-qbv3-confidence-interval-mean-001 A
-- QBV3_OPTION mat-qbv3-confidence-interval-mean-001 B
-- QBV3_OPTION mat-qbv3-confidence-interval-mean-001 C
-- QBV3_OPTION mat-qbv3-confidence-interval-mean-001 D
-- QBV3_OPTION mat-qbv3-confidence-interval-proportion-001 A
-- QBV3_OPTION mat-qbv3-confidence-interval-proportion-001 B
-- QBV3_OPTION mat-qbv3-confidence-interval-proportion-001 C
-- QBV3_OPTION mat-qbv3-confidence-interval-proportion-001 D
    ('mat-qbv3-sampling-distribution-001', 'A', $opt_mat_qbv3_sampling_distribution_001_A$The histogram of all individual observations in one sample.$opt_mat_qbv3_sampling_distribution_001_A$, false, $opexp_mat_qbv3_sampling_distribution_001_A$Incorrect. The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic. The option `The histogram of all individual observations in one sample.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_sampling_distribution_001_A$, 10),
    ('mat-qbv3-sampling-distribution-001', 'B', $opt_mat_qbv3_sampling_distribution_001_B$The distribution of the population mean across populations.$opt_mat_qbv3_sampling_distribution_001_B$, false, $opexp_mat_qbv3_sampling_distribution_001_B$Incorrect. The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic. The option `The distribution of the population mean across populations.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_sampling_distribution_001_B$, 20),
    ('mat-qbv3-sampling-distribution-001', 'C', $opt_mat_qbv3_sampling_distribution_001_C$The distribution of sample means across repeated samples generated under a specified design.$opt_mat_qbv3_sampling_distribution_001_C$, true, $opexp_mat_qbv3_sampling_distribution_001_C$Correct. A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_sampling_distribution_001_C$, 30),
    ('mat-qbv3-sampling-distribution-001', 'D', $opt_mat_qbv3_sampling_distribution_001_D$The distribution obtained after z-scoring the raw data.$opt_mat_qbv3_sampling_distribution_001_D$, false, $opexp_mat_qbv3_sampling_distribution_001_D$Incorrect. The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic. The option `The distribution obtained after z-scoring the raw data.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_sampling_distribution_001_D$, 40),
    ('mat-qbv3-central-limit-theorem-001', 'A', $opt_mat_qbv3_central_limit_theorem_001_A$Any population becomes normal when n exceeds 30.$opt_mat_qbv3_central_limit_theorem_001_A$, false, $opexp_mat_qbv3_central_limit_theorem_001_A$Incorrect. The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient. The option `Any population becomes normal when n exceeds 30.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_central_limit_theorem_001_A$, 10),
    ('mat-qbv3-central-limit-theorem-001', 'B', $opt_mat_qbv3_central_limit_theorem_001_B$The standardised sample mean converges in distribution to normal under appropriate finite-variance iid conditions.$opt_mat_qbv3_central_limit_theorem_001_B$, true, $opexp_mat_qbv3_central_limit_theorem_001_B$Correct. The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_central_limit_theorem_001_B$, 20),
    ('mat-qbv3-central-limit-theorem-001', 'C', $opt_mat_qbv3_central_limit_theorem_001_C$Every individual observation becomes closer to μ as n grows.$opt_mat_qbv3_central_limit_theorem_001_C$, false, $opexp_mat_qbv3_central_limit_theorem_001_C$Incorrect. The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient. The option `Every individual observation becomes closer to μ as n grows.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_central_limit_theorem_001_C$, 30),
    ('mat-qbv3-central-limit-theorem-001', 'D', $opt_mat_qbv3_central_limit_theorem_001_D$The CLT requires the original population to be normal.$opt_mat_qbv3_central_limit_theorem_001_D$, false, $opexp_mat_qbv3_central_limit_theorem_001_D$Incorrect. The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient. The option `The CLT requires the original population to be normal.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_central_limit_theorem_001_D$, 40),
    ('mat-qbv3-standard-error-001', 'A', $opt_mat_qbv3_standard_error_001_A$0.6$opt_mat_qbv3_standard_error_001_A$, false, $opexp_mat_qbv3_standard_error_001_A$Incorrect. SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate. The option `0.6` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_standard_error_001_A$, 10),
    ('mat-qbv3-standard-error-001', 'B', $opt_mat_qbv3_standard_error_001_B$3$opt_mat_qbv3_standard_error_001_B$, true, $opexp_mat_qbv3_standard_error_001_B$Correct. A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_standard_error_001_B$, 20),
    ('mat-qbv3-standard-error-001', 'C', $opt_mat_qbv3_standard_error_001_C$15$opt_mat_qbv3_standard_error_001_C$, false, $opexp_mat_qbv3_standard_error_001_C$Incorrect. SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate. The option `15` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_standard_error_001_C$, 30),
    ('mat-qbv3-standard-error-001', 'D', $opt_mat_qbv3_standard_error_001_D$75$opt_mat_qbv3_standard_error_001_D$, false, $opexp_mat_qbv3_standard_error_001_D$Incorrect. SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate. The option `75` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_standard_error_001_D$, 40),
    ('mat-qbv3-estimator-bias-001', 'A', $opt_mat_qbv3_estimator_bias_001_A$A, because unbiased is always best$opt_mat_qbv3_estimator_bias_001_A$, false, $opexp_mat_qbv3_estimator_bias_001_A$Incorrect. Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target. The option `A, because unbiased is always best` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_estimator_bias_001_A$, 10),
    ('mat-qbv3-estimator-bias-001', 'B', $opt_mat_qbv3_estimator_bias_001_B$A, MSE=10 versus 16$opt_mat_qbv3_estimator_bias_001_B$, false, $opexp_mat_qbv3_estimator_bias_001_B$Incorrect. Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target. The option `A, MSE=10 versus 16` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_estimator_bias_001_B$, 20),
    ('mat-qbv3-estimator-bias-001', 'C', $opt_mat_qbv3_estimator_bias_001_C$B, MSE=5 versus 10$opt_mat_qbv3_estimator_bias_001_C$, true, $opexp_mat_qbv3_estimator_bias_001_C$Correct. Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_estimator_bias_001_C$, 30),
    ('mat-qbv3-estimator-bias-001', 'D', $opt_mat_qbv3_estimator_bias_001_D$They have equal MSE$opt_mat_qbv3_estimator_bias_001_D$, false, $opexp_mat_qbv3_estimator_bias_001_D$Incorrect. Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target. The option `They have equal MSE` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_estimator_bias_001_D$, 40),
    ('mat-qbv3-estimator-consistency-001', 'A', $opt_mat_qbv3_estimator_consistency_001_A$The sample mean ̅X under iid finite variance$opt_mat_qbv3_estimator_consistency_001_A$, false, $opexp_mat_qbv3_estimator_consistency_001_A$Incorrect. An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target. The option `The sample mean ̅X under iid finite variance` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_estimator_consistency_001_A$, 10),
    ('mat-qbv3-estimator-consistency-001', 'B', $opt_mat_qbv3_estimator_consistency_001_B$The first observation X1 used as the estimator for every n$opt_mat_qbv3_estimator_consistency_001_B$, true, $opexp_mat_qbv3_estimator_consistency_001_B$Correct. Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_estimator_consistency_001_B$, 20),
    ('mat-qbv3-estimator-consistency-001', 'C', $opt_mat_qbv3_estimator_consistency_001_C$A consistent MLE under regularity$opt_mat_qbv3_estimator_consistency_001_C$, false, $opexp_mat_qbv3_estimator_consistency_001_C$Incorrect. An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target. The option `A consistent MLE under regularity` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_estimator_consistency_001_C$, 30),
    ('mat-qbv3-estimator-consistency-001', 'D', $opt_mat_qbv3_estimator_consistency_001_D$The average of all n observations$opt_mat_qbv3_estimator_consistency_001_D$, false, $opexp_mat_qbv3_estimator_consistency_001_D$Incorrect. An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target. The option `The average of all n observations` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_estimator_consistency_001_D$, 40),
    ('mat-qbv3-confidence-interval-mean-001', 'A', $opt_mat_qbv3_confidence_interval_mean_001_A$0.4$opt_mat_qbv3_confidence_interval_mean_001_A$, false, $opexp_mat_qbv3_confidence_interval_mean_001_A$Incorrect. A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread. The option `0.4` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confidence_interval_mean_001_A$, 10),
    ('mat-qbv3-confidence-interval-mean-001', 'B', $opt_mat_qbv3_confidence_interval_mean_001_B$2$opt_mat_qbv3_confidence_interval_mean_001_B$, true, $opexp_mat_qbv3_confidence_interval_mean_001_B$Correct. A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_confidence_interval_mean_001_B$, 20),
    ('mat-qbv3-confidence-interval-mean-001', 'C', $opt_mat_qbv3_confidence_interval_mean_001_C$10$opt_mat_qbv3_confidence_interval_mean_001_C$, false, $opexp_mat_qbv3_confidence_interval_mean_001_C$Incorrect. A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread. The option `10` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confidence_interval_mean_001_C$, 30),
    ('mat-qbv3-confidence-interval-mean-001', 'D', $opt_mat_qbv3_confidence_interval_mean_001_D$50$opt_mat_qbv3_confidence_interval_mean_001_D$, false, $opexp_mat_qbv3_confidence_interval_mean_001_D$Incorrect. A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread. The option `50` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confidence_interval_mean_001_D$, 40),
    ('mat-qbv3-confidence-interval-proportion-001', 'A', $opt_mat_qbv3_confidence_interval_proportion_001_A$It is always too wide.$opt_mat_qbv3_confidence_interval_proportion_001_A$, false, $opexp_mat_qbv3_confidence_interval_proportion_001_A$Incorrect. Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance. The option `It is always too wide.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confidence_interval_proportion_001_A$, 10),
    ('mat-qbv3-confidence-interval-proportion-001', 'B', $opt_mat_qbv3_confidence_interval_proportion_001_B$It gives estimated SE 0 and can collapse to [0,0].$opt_mat_qbv3_confidence_interval_proportion_001_B$, true, $opexp_mat_qbv3_confidence_interval_proportion_001_B$Correct. A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_confidence_interval_proportion_001_B$, 20),
    ('mat-qbv3-confidence-interval-proportion-001', 'C', $opt_mat_qbv3_confidence_interval_proportion_001_C$It requires a Poisson model.$opt_mat_qbv3_confidence_interval_proportion_001_C$, false, $opexp_mat_qbv3_confidence_interval_proportion_001_C$Incorrect. Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance. The option `It requires a Poisson model.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confidence_interval_proportion_001_C$, 30),
    ('mat-qbv3-confidence-interval-proportion-001', 'D', $opt_mat_qbv3_confidence_interval_proportion_001_D$It cannot be calculated because \hatp is undefined.$opt_mat_qbv3_confidence_interval_proportion_001_D$, false, $opexp_mat_qbv3_confidence_interval_proportion_001_D$Incorrect. Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance. The option `It cannot be calculated because \hatp is undefined.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_confidence_interval_proportion_001_D$, 40)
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
-- QBV3_HINT mat-qbv3-sampling-distribution-001 1
-- QBV3_HINT mat-qbv3-sampling-distribution-001 2
-- QBV3_HINT mat-qbv3-sampling-distribution-002 1
-- QBV3_HINT mat-qbv3-sampling-distribution-002 2
-- QBV3_HINT mat-qbv3-sampling-distribution-003 1
-- QBV3_HINT mat-qbv3-sampling-distribution-003 2
-- QBV3_HINT mat-qbv3-sampling-distribution-004 1
-- QBV3_HINT mat-qbv3-sampling-distribution-004 2
-- QBV3_HINT mat-qbv3-sampling-distribution-005 1
-- QBV3_HINT mat-qbv3-sampling-distribution-005 2
-- QBV3_HINT mat-qbv3-sampling-distribution-006 1
-- QBV3_HINT mat-qbv3-sampling-distribution-006 2
-- QBV3_HINT mat-qbv3-sampling-distribution-007 1
-- QBV3_HINT mat-qbv3-sampling-distribution-007 2
-- QBV3_HINT mat-qbv3-sampling-distribution-008 1
-- QBV3_HINT mat-qbv3-sampling-distribution-008 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-001 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-001 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-002 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-002 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-003 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-003 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-004 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-004 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-005 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-005 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-006 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-006 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-007 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-007 2
-- QBV3_HINT mat-qbv3-central-limit-theorem-008 1
-- QBV3_HINT mat-qbv3-central-limit-theorem-008 2
-- QBV3_HINT mat-qbv3-standard-error-001 1
-- QBV3_HINT mat-qbv3-standard-error-001 2
-- QBV3_HINT mat-qbv3-standard-error-002 1
-- QBV3_HINT mat-qbv3-standard-error-002 2
-- QBV3_HINT mat-qbv3-standard-error-003 1
-- QBV3_HINT mat-qbv3-standard-error-003 2
-- QBV3_HINT mat-qbv3-standard-error-004 1
-- QBV3_HINT mat-qbv3-standard-error-004 2
-- QBV3_HINT mat-qbv3-standard-error-005 1
-- QBV3_HINT mat-qbv3-standard-error-005 2
-- QBV3_HINT mat-qbv3-standard-error-006 1
-- QBV3_HINT mat-qbv3-standard-error-006 2
-- QBV3_HINT mat-qbv3-standard-error-007 1
-- QBV3_HINT mat-qbv3-standard-error-007 2
-- QBV3_HINT mat-qbv3-standard-error-008 1
-- QBV3_HINT mat-qbv3-standard-error-008 2
-- QBV3_HINT mat-qbv3-estimator-bias-001 1
-- QBV3_HINT mat-qbv3-estimator-bias-001 2
-- QBV3_HINT mat-qbv3-estimator-bias-002 1
-- QBV3_HINT mat-qbv3-estimator-bias-002 2
-- QBV3_HINT mat-qbv3-estimator-bias-003 1
-- QBV3_HINT mat-qbv3-estimator-bias-003 2
-- QBV3_HINT mat-qbv3-estimator-bias-004 1
-- QBV3_HINT mat-qbv3-estimator-bias-004 2
-- QBV3_HINT mat-qbv3-estimator-bias-005 1
-- QBV3_HINT mat-qbv3-estimator-bias-005 2
-- QBV3_HINT mat-qbv3-estimator-bias-006 1
-- QBV3_HINT mat-qbv3-estimator-bias-006 2
-- QBV3_HINT mat-qbv3-estimator-bias-007 1
-- QBV3_HINT mat-qbv3-estimator-bias-007 2
-- QBV3_HINT mat-qbv3-estimator-bias-008 1
-- QBV3_HINT mat-qbv3-estimator-bias-008 2
-- QBV3_HINT mat-qbv3-estimator-consistency-001 1
-- QBV3_HINT mat-qbv3-estimator-consistency-001 2
-- QBV3_HINT mat-qbv3-estimator-consistency-002 1
-- QBV3_HINT mat-qbv3-estimator-consistency-002 2
-- QBV3_HINT mat-qbv3-estimator-consistency-003 1
-- QBV3_HINT mat-qbv3-estimator-consistency-003 2
-- QBV3_HINT mat-qbv3-estimator-consistency-004 1
-- QBV3_HINT mat-qbv3-estimator-consistency-004 2
-- QBV3_HINT mat-qbv3-estimator-consistency-005 1
-- QBV3_HINT mat-qbv3-estimator-consistency-005 2
-- QBV3_HINT mat-qbv3-estimator-consistency-006 1
-- QBV3_HINT mat-qbv3-estimator-consistency-006 2
-- QBV3_HINT mat-qbv3-estimator-consistency-007 1
-- QBV3_HINT mat-qbv3-estimator-consistency-007 2
-- QBV3_HINT mat-qbv3-estimator-consistency-008 1
-- QBV3_HINT mat-qbv3-estimator-consistency-008 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-001 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-001 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-002 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-002 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-003 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-003 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-004 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-004 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-005 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-005 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-006 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-006 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-007 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-007 2
-- QBV3_HINT mat-qbv3-confidence-interval-mean-008 1
-- QBV3_HINT mat-qbv3-confidence-interval-mean-008 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-001 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-001 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-002 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-002 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-003 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-003 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-004 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-004 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-005 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-005 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-006 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-006 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-007 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-007 2
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-008 1
-- QBV3_HINT mat-qbv3-confidence-interval-proportion-008 2
    ('mat-qbv3-sampling-distribution-001', $hint_mat_qbv3_sampling_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_sampling_distribution_001_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-001', $hint_mat_qbv3_sampling_distribution_001_2$Use this governing idea: A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.$hint_mat_qbv3_sampling_distribution_001_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-002', $hint_mat_qbv3_sampling_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_sampling_distribution_002_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-002', $hint_mat_qbv3_sampling_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.$hint_mat_qbv3_sampling_distribution_002_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-003', $hint_mat_qbv3_sampling_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_sampling_distribution_003_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-003', $hint_mat_qbv3_sampling_distribution_003_2$Use the principle: A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.$hint_mat_qbv3_sampling_distribution_003_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-004', $hint_mat_qbv3_sampling_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_sampling_distribution_004_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-004', $hint_mat_qbv3_sampling_distribution_004_2$Compare the case with this distinction: The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.$hint_mat_qbv3_sampling_distribution_004_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-005', $hint_mat_qbv3_sampling_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_sampling_distribution_005_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-005', $hint_mat_qbv3_sampling_distribution_005_2$The derivation should remain consistent with: A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.$hint_mat_qbv3_sampling_distribution_005_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-006', $hint_mat_qbv3_sampling_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_sampling_distribution_006_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-006', $hint_mat_qbv3_sampling_distribution_006_2$Check whether the code respects this principle: A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.$hint_mat_qbv3_sampling_distribution_006_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-007', $hint_mat_qbv3_sampling_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_sampling_distribution_007_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-007', $hint_mat_qbv3_sampling_distribution_007_2$A strong critique should use this contrast: The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.$hint_mat_qbv3_sampling_distribution_007_2$, 2, 20),
    ('mat-qbv3-sampling-distribution-008', $hint_mat_qbv3_sampling_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_sampling_distribution_008_1$, 1, 10),
    ('mat-qbv3-sampling-distribution-008', $hint_mat_qbv3_sampling_distribution_008_2$Keep the advanced argument anchored to: A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.$hint_mat_qbv3_sampling_distribution_008_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-001', $hint_mat_qbv3_central_limit_theorem_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_central_limit_theorem_001_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-001', $hint_mat_qbv3_central_limit_theorem_001_2$Use this governing idea: The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.$hint_mat_qbv3_central_limit_theorem_001_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-002', $hint_mat_qbv3_central_limit_theorem_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_central_limit_theorem_002_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-002', $hint_mat_qbv3_central_limit_theorem_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.$hint_mat_qbv3_central_limit_theorem_002_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-003', $hint_mat_qbv3_central_limit_theorem_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_central_limit_theorem_003_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-003', $hint_mat_qbv3_central_limit_theorem_003_2$Use the principle: The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.$hint_mat_qbv3_central_limit_theorem_003_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-004', $hint_mat_qbv3_central_limit_theorem_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_central_limit_theorem_004_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-004', $hint_mat_qbv3_central_limit_theorem_004_2$Compare the case with this distinction: The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.$hint_mat_qbv3_central_limit_theorem_004_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-005', $hint_mat_qbv3_central_limit_theorem_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_central_limit_theorem_005_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-005', $hint_mat_qbv3_central_limit_theorem_005_2$The derivation should remain consistent with: The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.$hint_mat_qbv3_central_limit_theorem_005_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-006', $hint_mat_qbv3_central_limit_theorem_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_central_limit_theorem_006_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-006', $hint_mat_qbv3_central_limit_theorem_006_2$Check whether the code respects this principle: The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.$hint_mat_qbv3_central_limit_theorem_006_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-007', $hint_mat_qbv3_central_limit_theorem_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_central_limit_theorem_007_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-007', $hint_mat_qbv3_central_limit_theorem_007_2$A strong critique should use this contrast: The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.$hint_mat_qbv3_central_limit_theorem_007_2$, 2, 20),
    ('mat-qbv3-central-limit-theorem-008', $hint_mat_qbv3_central_limit_theorem_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_central_limit_theorem_008_1$, 1, 10),
    ('mat-qbv3-central-limit-theorem-008', $hint_mat_qbv3_central_limit_theorem_008_2$Keep the advanced argument anchored to: The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.$hint_mat_qbv3_central_limit_theorem_008_2$, 2, 20),
    ('mat-qbv3-standard-error-001', $hint_mat_qbv3_standard_error_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_standard_error_001_1$, 1, 10),
    ('mat-qbv3-standard-error-001', $hint_mat_qbv3_standard_error_001_2$Use this governing idea: A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.$hint_mat_qbv3_standard_error_001_2$, 2, 20),
    ('mat-qbv3-standard-error-002', $hint_mat_qbv3_standard_error_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_standard_error_002_1$, 1, 10),
    ('mat-qbv3-standard-error-002', $hint_mat_qbv3_standard_error_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.$hint_mat_qbv3_standard_error_002_2$, 2, 20),
    ('mat-qbv3-standard-error-003', $hint_mat_qbv3_standard_error_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_standard_error_003_1$, 1, 10),
    ('mat-qbv3-standard-error-003', $hint_mat_qbv3_standard_error_003_2$Use the principle: A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.$hint_mat_qbv3_standard_error_003_2$, 2, 20),
    ('mat-qbv3-standard-error-004', $hint_mat_qbv3_standard_error_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_standard_error_004_1$, 1, 10),
    ('mat-qbv3-standard-error-004', $hint_mat_qbv3_standard_error_004_2$Compare the case with this distinction: SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.$hint_mat_qbv3_standard_error_004_2$, 2, 20),
    ('mat-qbv3-standard-error-005', $hint_mat_qbv3_standard_error_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_standard_error_005_1$, 1, 10),
    ('mat-qbv3-standard-error-005', $hint_mat_qbv3_standard_error_005_2$The derivation should remain consistent with: A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.$hint_mat_qbv3_standard_error_005_2$, 2, 20),
    ('mat-qbv3-standard-error-006', $hint_mat_qbv3_standard_error_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_standard_error_006_1$, 1, 10),
    ('mat-qbv3-standard-error-006', $hint_mat_qbv3_standard_error_006_2$Check whether the code respects this principle: A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.$hint_mat_qbv3_standard_error_006_2$, 2, 20),
    ('mat-qbv3-standard-error-007', $hint_mat_qbv3_standard_error_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_standard_error_007_1$, 1, 10),
    ('mat-qbv3-standard-error-007', $hint_mat_qbv3_standard_error_007_2$A strong critique should use this contrast: SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.$hint_mat_qbv3_standard_error_007_2$, 2, 20),
    ('mat-qbv3-standard-error-008', $hint_mat_qbv3_standard_error_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_standard_error_008_1$, 1, 10),
    ('mat-qbv3-standard-error-008', $hint_mat_qbv3_standard_error_008_2$Keep the advanced argument anchored to: A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.$hint_mat_qbv3_standard_error_008_2$, 2, 20),
    ('mat-qbv3-estimator-bias-001', $hint_mat_qbv3_estimator_bias_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_estimator_bias_001_1$, 1, 10),
    ('mat-qbv3-estimator-bias-001', $hint_mat_qbv3_estimator_bias_001_2$Use this governing idea: Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.$hint_mat_qbv3_estimator_bias_001_2$, 2, 20),
    ('mat-qbv3-estimator-bias-002', $hint_mat_qbv3_estimator_bias_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_estimator_bias_002_1$, 1, 10),
    ('mat-qbv3-estimator-bias-002', $hint_mat_qbv3_estimator_bias_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.$hint_mat_qbv3_estimator_bias_002_2$, 2, 20),
    ('mat-qbv3-estimator-bias-003', $hint_mat_qbv3_estimator_bias_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_estimator_bias_003_1$, 1, 10),
    ('mat-qbv3-estimator-bias-003', $hint_mat_qbv3_estimator_bias_003_2$Use the principle: Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.$hint_mat_qbv3_estimator_bias_003_2$, 2, 20),
    ('mat-qbv3-estimator-bias-004', $hint_mat_qbv3_estimator_bias_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_estimator_bias_004_1$, 1, 10),
    ('mat-qbv3-estimator-bias-004', $hint_mat_qbv3_estimator_bias_004_2$Compare the case with this distinction: Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.$hint_mat_qbv3_estimator_bias_004_2$, 2, 20),
    ('mat-qbv3-estimator-bias-005', $hint_mat_qbv3_estimator_bias_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_estimator_bias_005_1$, 1, 10),
    ('mat-qbv3-estimator-bias-005', $hint_mat_qbv3_estimator_bias_005_2$The derivation should remain consistent with: Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.$hint_mat_qbv3_estimator_bias_005_2$, 2, 20),
    ('mat-qbv3-estimator-bias-006', $hint_mat_qbv3_estimator_bias_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_estimator_bias_006_1$, 1, 10),
    ('mat-qbv3-estimator-bias-006', $hint_mat_qbv3_estimator_bias_006_2$Check whether the code respects this principle: Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.$hint_mat_qbv3_estimator_bias_006_2$, 2, 20),
    ('mat-qbv3-estimator-bias-007', $hint_mat_qbv3_estimator_bias_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_estimator_bias_007_1$, 1, 10),
    ('mat-qbv3-estimator-bias-007', $hint_mat_qbv3_estimator_bias_007_2$A strong critique should use this contrast: Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.$hint_mat_qbv3_estimator_bias_007_2$, 2, 20),
    ('mat-qbv3-estimator-bias-008', $hint_mat_qbv3_estimator_bias_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_estimator_bias_008_1$, 1, 10),
    ('mat-qbv3-estimator-bias-008', $hint_mat_qbv3_estimator_bias_008_2$Keep the advanced argument anchored to: Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.$hint_mat_qbv3_estimator_bias_008_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-001', $hint_mat_qbv3_estimator_consistency_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_estimator_consistency_001_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-001', $hint_mat_qbv3_estimator_consistency_001_2$Use this governing idea: Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.$hint_mat_qbv3_estimator_consistency_001_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-002', $hint_mat_qbv3_estimator_consistency_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_estimator_consistency_002_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-002', $hint_mat_qbv3_estimator_consistency_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.$hint_mat_qbv3_estimator_consistency_002_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-003', $hint_mat_qbv3_estimator_consistency_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_estimator_consistency_003_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-003', $hint_mat_qbv3_estimator_consistency_003_2$Use the principle: Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.$hint_mat_qbv3_estimator_consistency_003_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-004', $hint_mat_qbv3_estimator_consistency_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_estimator_consistency_004_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-004', $hint_mat_qbv3_estimator_consistency_004_2$Compare the case with this distinction: An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.$hint_mat_qbv3_estimator_consistency_004_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-005', $hint_mat_qbv3_estimator_consistency_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_estimator_consistency_005_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-005', $hint_mat_qbv3_estimator_consistency_005_2$The derivation should remain consistent with: Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.$hint_mat_qbv3_estimator_consistency_005_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-006', $hint_mat_qbv3_estimator_consistency_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_estimator_consistency_006_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-006', $hint_mat_qbv3_estimator_consistency_006_2$Check whether the code respects this principle: Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.$hint_mat_qbv3_estimator_consistency_006_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-007', $hint_mat_qbv3_estimator_consistency_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_estimator_consistency_007_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-007', $hint_mat_qbv3_estimator_consistency_007_2$A strong critique should use this contrast: An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.$hint_mat_qbv3_estimator_consistency_007_2$, 2, 20),
    ('mat-qbv3-estimator-consistency-008', $hint_mat_qbv3_estimator_consistency_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_estimator_consistency_008_1$, 1, 10),
    ('mat-qbv3-estimator-consistency-008', $hint_mat_qbv3_estimator_consistency_008_2$Keep the advanced argument anchored to: Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.$hint_mat_qbv3_estimator_consistency_008_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-001', $hint_mat_qbv3_confidence_interval_mean_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_confidence_interval_mean_001_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-001', $hint_mat_qbv3_confidence_interval_mean_001_2$Use this governing idea: A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.$hint_mat_qbv3_confidence_interval_mean_001_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-002', $hint_mat_qbv3_confidence_interval_mean_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_confidence_interval_mean_002_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-002', $hint_mat_qbv3_confidence_interval_mean_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.$hint_mat_qbv3_confidence_interval_mean_002_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-003', $hint_mat_qbv3_confidence_interval_mean_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_confidence_interval_mean_003_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-003', $hint_mat_qbv3_confidence_interval_mean_003_2$Use the principle: A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.$hint_mat_qbv3_confidence_interval_mean_003_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-004', $hint_mat_qbv3_confidence_interval_mean_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_confidence_interval_mean_004_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-004', $hint_mat_qbv3_confidence_interval_mean_004_2$Compare the case with this distinction: A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.$hint_mat_qbv3_confidence_interval_mean_004_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-005', $hint_mat_qbv3_confidence_interval_mean_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_confidence_interval_mean_005_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-005', $hint_mat_qbv3_confidence_interval_mean_005_2$The derivation should remain consistent with: A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.$hint_mat_qbv3_confidence_interval_mean_005_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-006', $hint_mat_qbv3_confidence_interval_mean_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_confidence_interval_mean_006_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-006', $hint_mat_qbv3_confidence_interval_mean_006_2$Check whether the code respects this principle: A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.$hint_mat_qbv3_confidence_interval_mean_006_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-007', $hint_mat_qbv3_confidence_interval_mean_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_confidence_interval_mean_007_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-007', $hint_mat_qbv3_confidence_interval_mean_007_2$A strong critique should use this contrast: A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.$hint_mat_qbv3_confidence_interval_mean_007_2$, 2, 20),
    ('mat-qbv3-confidence-interval-mean-008', $hint_mat_qbv3_confidence_interval_mean_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_confidence_interval_mean_008_1$, 1, 10),
    ('mat-qbv3-confidence-interval-mean-008', $hint_mat_qbv3_confidence_interval_mean_008_2$Keep the advanced argument anchored to: A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.$hint_mat_qbv3_confidence_interval_mean_008_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-001', $hint_mat_qbv3_confidence_interval_proportion_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_confidence_interval_proportion_001_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-001', $hint_mat_qbv3_confidence_interval_proportion_001_2$Use this governing idea: A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.$hint_mat_qbv3_confidence_interval_proportion_001_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-002', $hint_mat_qbv3_confidence_interval_proportion_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_confidence_interval_proportion_002_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-002', $hint_mat_qbv3_confidence_interval_proportion_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.$hint_mat_qbv3_confidence_interval_proportion_002_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-003', $hint_mat_qbv3_confidence_interval_proportion_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_confidence_interval_proportion_003_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-003', $hint_mat_qbv3_confidence_interval_proportion_003_2$Use the principle: A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.$hint_mat_qbv3_confidence_interval_proportion_003_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-004', $hint_mat_qbv3_confidence_interval_proportion_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_confidence_interval_proportion_004_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-004', $hint_mat_qbv3_confidence_interval_proportion_004_2$Compare the case with this distinction: Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.$hint_mat_qbv3_confidence_interval_proportion_004_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-005', $hint_mat_qbv3_confidence_interval_proportion_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_confidence_interval_proportion_005_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-005', $hint_mat_qbv3_confidence_interval_proportion_005_2$The derivation should remain consistent with: A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.$hint_mat_qbv3_confidence_interval_proportion_005_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-006', $hint_mat_qbv3_confidence_interval_proportion_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_confidence_interval_proportion_006_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-006', $hint_mat_qbv3_confidence_interval_proportion_006_2$Check whether the code respects this principle: A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.$hint_mat_qbv3_confidence_interval_proportion_006_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-007', $hint_mat_qbv3_confidence_interval_proportion_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_confidence_interval_proportion_007_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-007', $hint_mat_qbv3_confidence_interval_proportion_007_2$A strong critique should use this contrast: Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.$hint_mat_qbv3_confidence_interval_proportion_007_2$, 2, 20),
    ('mat-qbv3-confidence-interval-proportion-008', $hint_mat_qbv3_confidence_interval_proportion_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_confidence_interval_proportion_008_1$, 1, 10),
    ('mat-qbv3-confidence-interval-proportion-008', $hint_mat_qbv3_confidence_interval_proportion_008_2$Keep the advanced argument anchored to: A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.$hint_mat_qbv3_confidence_interval_proportion_008_2$, 2, 20)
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
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-001
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-002
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-003
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-004
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-005
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-006
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-007
-- QBV3_SOLUTION mat-qbv3-sampling-distribution-008
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-001
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-002
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-003
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-004
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-005
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-006
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-007
-- QBV3_SOLUTION mat-qbv3-central-limit-theorem-008
-- QBV3_SOLUTION mat-qbv3-standard-error-001
-- QBV3_SOLUTION mat-qbv3-standard-error-002
-- QBV3_SOLUTION mat-qbv3-standard-error-003
-- QBV3_SOLUTION mat-qbv3-standard-error-004
-- QBV3_SOLUTION mat-qbv3-standard-error-005
-- QBV3_SOLUTION mat-qbv3-standard-error-006
-- QBV3_SOLUTION mat-qbv3-standard-error-007
-- QBV3_SOLUTION mat-qbv3-standard-error-008
-- QBV3_SOLUTION mat-qbv3-estimator-bias-001
-- QBV3_SOLUTION mat-qbv3-estimator-bias-002
-- QBV3_SOLUTION mat-qbv3-estimator-bias-003
-- QBV3_SOLUTION mat-qbv3-estimator-bias-004
-- QBV3_SOLUTION mat-qbv3-estimator-bias-005
-- QBV3_SOLUTION mat-qbv3-estimator-bias-006
-- QBV3_SOLUTION mat-qbv3-estimator-bias-007
-- QBV3_SOLUTION mat-qbv3-estimator-bias-008
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-001
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-002
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-003
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-004
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-005
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-006
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-007
-- QBV3_SOLUTION mat-qbv3-estimator-consistency-008
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-001
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-002
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-003
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-004
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-005
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-006
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-007
-- QBV3_SOLUTION mat-qbv3-confidence-interval-mean-008
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-001
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-002
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-003
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-004
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-005
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-006
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-007
-- QBV3_SOLUTION mat-qbv3-confidence-interval-proportion-008
    ('mat-qbv3-sampling-distribution-001', $final_mat_qbv3_sampling_distribution_001$C$final_mat_qbv3_sampling_distribution_001$, $solution_mat_qbv3_sampling_distribution_001$### Core reasoning

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Distinction that matters

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_sampling_distribution_001$, $marking_mat_qbv3_sampling_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_sampling_distribution_001$, $errors_mat_qbv3_sampling_distribution_001$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_sampling_distribution_001$),
    ('mat-qbv3-sampling-distribution-002', $final_mat_qbv3_sampling_distribution_002$A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.$final_mat_qbv3_sampling_distribution_002$, $solution_mat_qbv3_sampling_distribution_002$### Core reasoning

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Distinction that matters

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_sampling_distribution_002$, $marking_mat_qbv3_sampling_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_sampling_distribution_002$, $errors_mat_qbv3_sampling_distribution_002$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_sampling_distribution_002$),
    ('mat-qbv3-sampling-distribution-003', $final_mat_qbv3_sampling_distribution_003$`E(̅X)=50`; `SD(̅X)=12/sqrt(36)=2`. Under normal population sampling, `̅X~N(50,4)` where 4 is the variance.$final_mat_qbv3_sampling_distribution_003$, $solution_mat_qbv3_sampling_distribution_003$### Worked answer

`E(̅X)=50`; `SD(̅X)=12/sqrt(36)=2`. Under normal population sampling, `̅X~N(50,4)` where 4 is the variance.

### Why this is the correct route

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Check against a common shortcut

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_sampling_distribution_003$, $marking_mat_qbv3_sampling_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_sampling_distribution_003$, $errors_mat_qbv3_sampling_distribution_003$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_sampling_distribution_003$),
    ('mat-qbv3-sampling-distribution-004', $final_mat_qbv3_sampling_distribution_004$Raw and sampling distributions are different objects. With iid finite-variance data and sufficiently large n, the CLT often makes the mean approximately normal even when individuals are skewed. Tail severity and dependence still matter.$final_mat_qbv3_sampling_distribution_004$, $solution_mat_qbv3_sampling_distribution_004$### Diagnosis

Raw and sampling distributions are different objects. With iid finite-variance data and sufficiently large n, the CLT often makes the mean approximately normal even when individuals are skewed. Tail severity and dependence still matter.

### Statistical principle

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### What a weak answer would miss

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_sampling_distribution_004$, $marking_mat_qbv3_sampling_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_sampling_distribution_004$, $errors_mat_qbv3_sampling_distribution_004$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_sampling_distribution_004$),
    ('mat-qbv3-sampling-distribution-005', $final_mat_qbv3_sampling_distribution_005$`̅X=(1/n)ΣX_i`, so `Var(̅X)=(1/n²)Var(ΣX_i)`. Independence makes all covariance terms zero, giving `(1/n²)*nσ²=σ²/n`. Without independence, covariance terms remain.$final_mat_qbv3_sampling_distribution_005$, $solution_mat_qbv3_sampling_distribution_005$### Derivation / justification

`̅X=(1/n)ΣX_i`, so `Var(̅X)=(1/n²)Var(ΣX_i)`. Independence makes all covariance terms zero, giving `(1/n²)*nσ²=σ²/n`. Without independence, covariance terms remain.

### Interpretation

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Boundary of the result

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_sampling_distribution_005$, $marking_mat_qbv3_sampling_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_sampling_distribution_005$, $errors_mat_qbv3_sampling_distribution_005$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_sampling_distribution_005$),
    ('mat-qbv3-sampling-distribution-006', $final_mat_qbv3_sampling_distribution_006$Generate a fresh sample from the data-generating model/design each iteration, compute the statistic, store it, then inspect its empirical distribution. The repetition must recreate the intended sampling/assignment mechanism, not merely re-run the statistic on identical data.$final_mat_qbv3_sampling_distribution_006$, $solution_mat_qbv3_sampling_distribution_006$### Code reasoning

Generate a fresh sample from the data-generating model/design each iteration, compute the statistic, store it, then inspect its empirical distribution. The repetition must recreate the intended sampling/assignment mechanism, not merely re-run the statistic on identical data.

### Statistical interpretation

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Failure mode to avoid

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_sampling_distribution_006$, $marking_mat_qbv3_sampling_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_sampling_distribution_006$, $errors_mat_qbv3_sampling_distribution_006$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_sampling_distribution_006$),
    ('mat-qbv3-sampling-distribution-007', $final_mat_qbv3_sampling_distribution_007$Row resampling breaks within-cluster dependence and treats correlated units as independent. If clusters are independent sampling units, resample whole clusters (or use a cluster bootstrap/wild cluster method appropriate to the estimator).$final_mat_qbv3_sampling_distribution_007$, $solution_mat_qbv3_sampling_distribution_007$### Evaluation

Row resampling breaks within-cluster dependence and treats correlated units as independent. If clusters are independent sampling units, resample whole clusters (or use a cluster bootstrap/wild cluster method appropriate to the estimator).

### Governing principle

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Important qualification

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_sampling_distribution_007$, $marking_mat_qbv3_sampling_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_sampling_distribution_007$, $errors_mat_qbv3_sampling_distribution_007$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_sampling_distribution_007$),
    ('mat-qbv3-sampling-distribution-008', $final_mat_qbv3_sampling_distribution_008$Many regular estimators satisfy `\hatθ-θ = n^{-1}Σψ(X_i)+o_p(n^{-1/2})` with Eψ=0. Multiplying by √n yields a scaled sample mean of influence values plus a negligible remainder, so a CLT gives asymptotic normality with variance Var(ψ).$final_mat_qbv3_sampling_distribution_008$, $solution_mat_qbv3_sampling_distribution_008$### Research-level answer

Many regular estimators satisfy `\hatθ-θ = n^{-1}Σψ(X_i)+o_p(n^{-1/2})` with Eψ=0. Multiplying by √n yields a scaled sample mean of influence values plus a negligible remainder, so a CLT gives asymptotic normality with variance Var(ψ).

### Foundation

A sampling distribution is the distribution of a statistic across repeated realisations of a specified sampling/design mechanism. It is distinct from the distribution of individual observations.

### Contrast / limitation

The repetition scheme matters: iid sampling, finite-population sampling, cluster sampling, randomisation, time-series paths and bootstrap resampling can yield different sampling distributions for the same algebraic statistic.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_sampling_distribution_008$, $marking_mat_qbv3_sampling_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_sampling_distribution_008$, $errors_mat_qbv3_sampling_distribution_008$Confusing data and sampling distributions; forgetting the repetition scheme; using iid bootstrap for clustered/time-series data; assuming every statistic has an exact normal distribution; treating one observed SE as a raw-data SD. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_sampling_distribution_008$),
    ('mat-qbv3-central-limit-theorem-001', $final_mat_qbv3_central_limit_theorem_001$B$final_mat_qbv3_central_limit_theorem_001$, $solution_mat_qbv3_central_limit_theorem_001$### Core reasoning

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Distinction that matters

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_central_limit_theorem_001$, $marking_mat_qbv3_central_limit_theorem_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_central_limit_theorem_001$, $errors_mat_qbv3_central_limit_theorem_001$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_central_limit_theorem_001$),
    ('mat-qbv3-central-limit-theorem-002', $final_mat_qbv3_central_limit_theorem_002$The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.$final_mat_qbv3_central_limit_theorem_002$, $solution_mat_qbv3_central_limit_theorem_002$### Core reasoning

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Distinction that matters

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_central_limit_theorem_002$, $marking_mat_qbv3_central_limit_theorem_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_central_limit_theorem_002$, $errors_mat_qbv3_central_limit_theorem_002$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_central_limit_theorem_002$),
    ('mat-qbv3-central-limit-theorem-003', $final_mat_qbv3_central_limit_theorem_003$`SE=15/10=1.5`; z=`(103-100)/1.5=2`. Approximate probability `P(Z>2)≈0.0228`.$final_mat_qbv3_central_limit_theorem_003$, $solution_mat_qbv3_central_limit_theorem_003$### Worked answer

`SE=15/10=1.5`; z=`(103-100)/1.5=2`. Approximate probability `P(Z>2)≈0.0228`.

### Why this is the correct route

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Check against a common shortcut

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_central_limit_theorem_003$, $marking_mat_qbv3_central_limit_theorem_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_central_limit_theorem_003$, $errors_mat_qbv3_central_limit_theorem_003$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_central_limit_theorem_003$),
    ('mat-qbv3-central-limit-theorem-004', $final_mat_qbv3_central_limit_theorem_004$The finite-variance assumption can fail, so classical √n Gaussian convergence may not hold no matter how large n is. Heavy-tailed stable limits or robust estimators may be more appropriate. Sample size alone cannot rescue a violated moment condition.$final_mat_qbv3_central_limit_theorem_004$, $solution_mat_qbv3_central_limit_theorem_004$### Diagnosis

The finite-variance assumption can fail, so classical √n Gaussian convergence may not hold no matter how large n is. Heavy-tailed stable limits or robust estimators may be more appropriate. Sample size alone cannot rescue a violated moment condition.

### Statistical principle

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### What a weak answer would miss

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_central_limit_theorem_004$, $marking_mat_qbv3_central_limit_theorem_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_central_limit_theorem_004$, $errors_mat_qbv3_central_limit_theorem_004$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_central_limit_theorem_004$),
    ('mat-qbv3-central-limit-theorem-005', $final_mat_qbv3_central_limit_theorem_005$`E(ΣX_i)=nμ`, so subtract nμ to centre. Under independence `Var(ΣX_i)=nσ²`, hence SD is σ√n. Dividing by this natural fluctuation scale yields variance 1 and a nondegenerate limit.$final_mat_qbv3_central_limit_theorem_005$, $solution_mat_qbv3_central_limit_theorem_005$### Derivation / justification

`E(ΣX_i)=nμ`, so subtract nμ to centre. Under independence `Var(ΣX_i)=nσ²`, hence SD is σ√n. Dividing by this natural fluctuation scale yields variance 1 and a nondegenerate limit.

### Interpretation

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Boundary of the result

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_central_limit_theorem_005$, $marking_mat_qbv3_central_limit_theorem_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_central_limit_theorem_005$, $errors_mat_qbv3_central_limit_theorem_005$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_central_limit_theorem_005$),
    ('mat-qbv3-central-limit-theorem-006', $final_mat_qbv3_central_limit_theorem_006$For several n values, repeatedly sample, compute standardised means, and compare histograms/QQ plots to N(0,1). The light-tailed distribution should converge faster; skew/heavy-tail cases may show substantial finite-n tail deviations even though the CLT eventually applies.$final_mat_qbv3_central_limit_theorem_006$, $solution_mat_qbv3_central_limit_theorem_006$### Code reasoning

For several n values, repeatedly sample, compute standardised means, and compare histograms/QQ plots to N(0,1). The light-tailed distribution should converge faster; skew/heavy-tail cases may show substantial finite-n tail deviations even though the CLT eventually applies.

### Statistical interpretation

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Failure mode to avoid

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_central_limit_theorem_006$, $marking_mat_qbv3_central_limit_theorem_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_central_limit_theorem_006$, $errors_mat_qbv3_central_limit_theorem_006$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_central_limit_theorem_006$),
    ('mat-qbv3-central-limit-theorem-007', $final_mat_qbv3_central_limit_theorem_007$There is no universal threshold. Skewness, tail thickness, discreteness, dependence, estimator smoothness, and whether inference concerns central or extreme tails all matter. Diagnostics/simulation and robust methods may be needed.$final_mat_qbv3_central_limit_theorem_007$, $solution_mat_qbv3_central_limit_theorem_007$### Evaluation

There is no universal threshold. Skewness, tail thickness, discreteness, dependence, estimator smoothness, and whether inference concerns central or extreme tails all matter. Diagnostics/simulation and robust methods may be needed.

### Governing principle

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Important qualification

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_central_limit_theorem_007$, $marking_mat_qbv3_central_limit_theorem_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_central_limit_theorem_007$, $errors_mat_qbv3_central_limit_theorem_007$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_central_limit_theorem_007$),
    ('mat-qbv3-central-limit-theorem-008', $final_mat_qbv3_central_limit_theorem_008$Berry–Esseen bounds finite-sample approximation error at order 1/√n under a finite third absolute moment, exposing dependence on skew/tails. Lindeberg-Feller permits independent non-identical arrays when no term dominates total variance, formalising the 'many small contributions' principle.$final_mat_qbv3_central_limit_theorem_008$, $solution_mat_qbv3_central_limit_theorem_008$### Research-level answer

Berry–Esseen bounds finite-sample approximation error at order 1/√n under a finite third absolute moment, exposing dependence on skew/tails. Lindeberg-Feller permits independent non-identical arrays when no term dominates total variance, formalising the 'many small contributions' principle.

### Foundation

The CLT states that suitably centred and scaled sums/means often approach a Gaussian distribution under conditions such as independence and finite variance. It is an asymptotic statement, not a universal normality rule.

### Contrast / limitation

The law of large numbers establishes convergence of ̅X to μ; the CLT characterises the scaled fluctuation around μ. No theorem says n=30 is universally sufficient.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_central_limit_theorem_008$, $marking_mat_qbv3_central_limit_theorem_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_central_limit_theorem_008$, $errors_mat_qbv3_central_limit_theorem_008$Believing n=30 is a theorem; saying raw data become normal; confusing LLN and CLT; ignoring dependence/infinite variance; applying CLT to a non-smooth estimator without further justification. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_central_limit_theorem_008$),
    ('mat-qbv3-standard-error-001', $final_mat_qbv3_standard_error_001$B$final_mat_qbv3_standard_error_001$, $solution_mat_qbv3_standard_error_001$### Core reasoning

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Distinction that matters

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_standard_error_001$, $marking_mat_qbv3_standard_error_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_standard_error_001$, $errors_mat_qbv3_standard_error_001$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_standard_error_001$),
    ('mat-qbv3-standard-error-002', $final_mat_qbv3_standard_error_002$A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.$final_mat_qbv3_standard_error_002$, $solution_mat_qbv3_standard_error_002$### Core reasoning

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Distinction that matters

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_standard_error_002$, $marking_mat_qbv3_standard_error_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_standard_error_002$, $errors_mat_qbv3_standard_error_002$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_standard_error_002$),
    ('mat-qbv3-standard-error-003', $final_mat_qbv3_standard_error_003$SE scales as `1/sqrt(n)`. To multiply SE by 1/2, n must be multiplied by 4.$final_mat_qbv3_standard_error_003$, $solution_mat_qbv3_standard_error_003$### Worked answer

SE scales as `1/sqrt(n)`. To multiply SE by 1/2, n must be multiplied by 4.

### Why this is the correct route

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Check against a common shortcut

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_standard_error_003$, $marking_mat_qbv3_standard_error_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_standard_error_003$, $errors_mat_qbv3_standard_error_003$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_standard_error_003$),
    ('mat-qbv3-standard-error-004', $final_mat_qbv3_standard_error_004$Pupils in a school share exposures/context and are correlated. Independent information is primarily across clusters. Cluster-level score covariance and small number of clusters can make the true SE much larger than iid row-level formulas.$final_mat_qbv3_standard_error_004$, $solution_mat_qbv3_standard_error_004$### Diagnosis

Pupils in a school share exposures/context and are correlated. Independent information is primarily across clusters. Cluster-level score covariance and small number of clusters can make the true SE much larger than iid row-level formulas.

### Statistical principle

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### What a weak answer would miss

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_standard_error_004$, $marking_mat_qbv3_standard_error_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_standard_error_004$, $errors_mat_qbv3_standard_error_004$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_standard_error_004$),
    ('mat-qbv3-standard-error-005', $final_mat_qbv3_standard_error_005$Variance of a difference is sum of variances minus twice covariance. Independence makes covariance zero. Each mean has variance `σ_j²/n_j`, so the stated result follows.$final_mat_qbv3_standard_error_005$, $solution_mat_qbv3_standard_error_005$### Derivation / justification

Variance of a difference is sum of variances minus twice covariance. Independence makes covariance zero. Each mean has variance `σ_j²/n_j`, so the stated result follows.

### Interpretation

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Boundary of the result

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_standard_error_005$, $marking_mat_qbv3_standard_error_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_standard_error_005$, $errors_mat_qbv3_standard_error_005$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_standard_error_005$),
    ('mat-qbv3-standard-error-006', $final_mat_qbv3_standard_error_006$The coefficient estimator is the same; only its estimated covariance matrix changes. HC3 adjusts the estimated sampling variance for heteroskedasticity/leverage, changing SE, test statistic and p-value without changing the point estimate.$final_mat_qbv3_standard_error_006$, $solution_mat_qbv3_standard_error_006$### Code reasoning

The coefficient estimator is the same; only its estimated covariance matrix changes. HC3 adjusts the estimated sampling variance for heteroskedasticity/leverage, changing SE, test statistic and p-value without changing the point estimate.

### Statistical interpretation

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Failure mode to avoid

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_standard_error_006$, $marking_mat_qbv3_standard_error_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_standard_error_006$, $errors_mat_qbv3_standard_error_006$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_standard_error_006$),
    ('mat-qbv3-standard-error-007', $final_mat_qbv3_standard_error_007$Model-based SEs use the fitted probability model's variance structure; sandwich SEs retain the estimating equation/mean model but estimate score variability more robustly; bootstrap SEs approximate repeated-sample variability by resampling under a chosen scheme. Each requires the design/resampling unit to be appropriate.$final_mat_qbv3_standard_error_007$, $solution_mat_qbv3_standard_error_007$### Evaluation

Model-based SEs use the fitted probability model's variance structure; sandwich SEs retain the estimating equation/mean model but estimate score variability more robustly; bootstrap SEs approximate repeated-sample variability by resampling under a chosen scheme. Each requires the design/resampling unit to be appropriate.

### Governing principle

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Important qualification

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_standard_error_007$, $marking_mat_qbv3_standard_error_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_standard_error_007$, $errors_mat_qbv3_standard_error_007$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_standard_error_007$),
    ('mat-qbv3-standard-error-008', $final_mat_qbv3_standard_error_008$A is the expected sensitivity/Jacobian of estimating equations to parameters ('bread'), while B is the variance of score/estimating contributions ('meat'). The formula propagates score variability through the local inverse map from estimating equations to parameter estimates.$final_mat_qbv3_standard_error_008$, $solution_mat_qbv3_standard_error_008$### Research-level answer

A is the expected sensitivity/Jacobian of estimating equations to parameters ('bread'), while B is the variance of score/estimating contributions ('meat'). The formula propagates score variability through the local inverse map from estimating equations to parameter estimates.

### Foundation

A standard error estimates the sampling SD of an estimator. It depends on estimator, design and dependence structure, and can be derived from exact formulas, Fisher information, sandwich covariance or resampling.

### Contrast / limitation

SE is not raw-data SD, bias, prediction error or a guarantee of model validity. Robust SEs can repair some covariance misspecification without fixing a biased point estimate.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_standard_error_008$, $marking_mat_qbv3_standard_error_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_standard_error_008$, $errors_mat_qbv3_standard_error_008$Confusing SD and SE; using row count under clustering; believing robust SE fixes confounding or misspecification; assuming smaller SE means less individual heterogeneity; bootstrapping the wrong sampling unit. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_standard_error_008$),
    ('mat-qbv3-estimator-bias-001', $final_mat_qbv3_estimator_bias_001$C$final_mat_qbv3_estimator_bias_001$, $solution_mat_qbv3_estimator_bias_001$### Core reasoning

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Distinction that matters

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_estimator_bias_001$, $marking_mat_qbv3_estimator_bias_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_estimator_bias_001$, $errors_mat_qbv3_estimator_bias_001$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_estimator_bias_001$),
    ('mat-qbv3-estimator-bias-002', $final_mat_qbv3_estimator_bias_002$Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.$final_mat_qbv3_estimator_bias_002$, $solution_mat_qbv3_estimator_bias_002$### Core reasoning

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Distinction that matters

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_estimator_bias_002$, $marking_mat_qbv3_estimator_bias_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_estimator_bias_002$, $errors_mat_qbv3_estimator_bias_002$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_estimator_bias_002$),
    ('mat-qbv3-estimator-bias-003', $final_mat_qbv3_estimator_bias_003$`E(\hatσ²)=((n-1)/n)σ²`, so it is biased downward. Multiplying by `n/(n-1)` gives `S²=(1/(n-1))Σ(X_i-̅X)²`, unbiased for σ² under iid sampling.$final_mat_qbv3_estimator_bias_003$, $solution_mat_qbv3_estimator_bias_003$### Worked answer

`E(\hatσ²)=((n-1)/n)σ²`, so it is biased downward. Multiplying by `n/(n-1)` gives `S²=(1/(n-1))Σ(X_i-̅X)²`, unbiased for σ² under iid sampling.

### Why this is the correct route

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Check against a common shortcut

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_estimator_bias_003$, $marking_mat_qbv3_estimator_bias_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_estimator_bias_003$, $errors_mat_qbv3_estimator_bias_003$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_estimator_bias_003$),
    ('mat-qbv3-estimator-bias-004', $final_mat_qbv3_estimator_bias_004$No. Ridge intentionally trades bias for reduced variance. Under squared prediction risk/MSE, a biased estimator can outperform an unbiased high-variance estimator. Unbiasedness is not the sole optimality criterion.$final_mat_qbv3_estimator_bias_004$, $solution_mat_qbv3_estimator_bias_004$### Diagnosis

No. Ridge intentionally trades bias for reduced variance. Under squared prediction risk/MSE, a biased estimator can outperform an unbiased high-variance estimator. Unbiasedness is not the sole optimality criterion.

### Statistical principle

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### What a weak answer would miss

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_estimator_bias_004$, $marking_mat_qbv3_estimator_bias_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_estimator_bias_004$, $errors_mat_qbv3_estimator_bias_004$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_estimator_bias_004$),
    ('mat-qbv3-estimator-bias-005', $final_mat_qbv3_estimator_bias_005$Expand around θ: `g(\hatθ)≈g(θ)+g'(θ)(\hatθ-θ)+0.5 g''(θ)(\hatθ-θ)²`. Taking expectation with zero first-order bias leaves approximately `g(θ)+0.5g''(θ)Var(\hatθ)`, so curvature induces transformation bias.$final_mat_qbv3_estimator_bias_005$, $solution_mat_qbv3_estimator_bias_005$### Derivation / justification

Expand around θ: `g(\hatθ)≈g(θ)+g'(θ)(\hatθ-θ)+0.5 g''(θ)(\hatθ-θ)²`. Taking expectation with zero first-order bias leaves approximately `g(θ)+0.5g''(θ)Var(\hatθ)`, so curvature induces transformation bias.

### Interpretation

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Boundary of the result

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_estimator_bias_005$, $marking_mat_qbv3_estimator_bias_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_estimator_bias_005$, $errors_mat_qbv3_estimator_bias_005$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_estimator_bias_005$),
    ('mat-qbv3-estimator-bias-006', $final_mat_qbv3_estimator_bias_006$Compute many bootstrap estimates, estimate bias as `mean(\hatθ*)-\hatθ`, and corrected estimate as roughly `2\hatθ-mean(\hatθ*)`. The correction itself is noisy and can increase variance, so MSE may not improve.$final_mat_qbv3_estimator_bias_006$, $solution_mat_qbv3_estimator_bias_006$### Code reasoning

Compute many bootstrap estimates, estimate bias as `mean(\hatθ*)-\hatθ`, and corrected estimate as roughly `2\hatθ-mean(\hatθ*)`. The correction itself is noisy and can increase variance, so MSE may not improve.

### Statistical interpretation

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Failure mode to avoid

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_estimator_bias_006$, $marking_mat_qbv3_estimator_bias_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_estimator_bias_006$, $errors_mat_qbv3_estimator_bias_006$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_estimator_bias_006$),
    ('mat-qbv3-estimator-bias-007', $final_mat_qbv3_estimator_bias_007$Unbiasedness is defined relative to a statistical sampling/model target. The study can still suffer confounding, selection, measurement error or target-population mismatch. An unbiased estimator of the wrong/biased observed-data parameter does not guarantee scientific validity.$final_mat_qbv3_estimator_bias_007$, $solution_mat_qbv3_estimator_bias_007$### Evaluation

Unbiasedness is defined relative to a statistical sampling/model target. The study can still suffer confounding, selection, measurement error or target-population mismatch. An unbiased estimator of the wrong/biased observed-data parameter does not guarantee scientific validity.

### Governing principle

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Important qualification

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_estimator_bias_007$, $marking_mat_qbv3_estimator_bias_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_estimator_bias_007$, $errors_mat_qbv3_estimator_bias_007$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_estimator_bias_007$),
    ('mat-qbv3-estimator-bias-008', $final_mat_qbv3_estimator_bias_008$For multivariate normal mean estimation in dimension ≥3 under total squared-error loss, shrinkage estimators can dominate the usual componentwise unbiased sample mean estimator. Introducing bias can reduce variance enough to lower overall risk, demonstrating that optimality depends on loss and dimension.$final_mat_qbv3_estimator_bias_008$, $solution_mat_qbv3_estimator_bias_008$### Research-level answer

For multivariate normal mean estimation in dimension ≥3 under total squared-error loss, shrinkage estimators can dominate the usual componentwise unbiased sample mean estimator. Introducing bias can reduce variance enough to lower overall risk, demonstrating that optimality depends on loss and dimension.

### Foundation

Estimator bias is `E(\hatθ)-θ`. Unbiasedness is only one quality criterion; MSE, variance, robustness and consistency can make deliberately biased estimators preferable.

### Contrast / limitation

Estimator bias under a probability model is different from study-design bias due to confounding, selection or measurement error. A mathematically unbiased estimator can estimate the wrong scientific target.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_estimator_bias_008$, $marking_mat_qbv3_estimator_bias_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_estimator_bias_008$, $errors_mat_qbv3_estimator_bias_008$Assuming unbiased means low MSE; conflating estimator and study bias; forgetting nonlinear transformation bias; correcting bias without checking variance; treating regularisation bias as automatically undesirable. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_estimator_bias_008$),
    ('mat-qbv3-estimator-consistency-001', $final_mat_qbv3_estimator_consistency_001$B$final_mat_qbv3_estimator_consistency_001$, $solution_mat_qbv3_estimator_consistency_001$### Core reasoning

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Distinction that matters

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_estimator_consistency_001$, $marking_mat_qbv3_estimator_consistency_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_estimator_consistency_001$, $errors_mat_qbv3_estimator_consistency_001$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_estimator_consistency_001$),
    ('mat-qbv3-estimator-consistency-002', $final_mat_qbv3_estimator_consistency_002$Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.$final_mat_qbv3_estimator_consistency_002$, $solution_mat_qbv3_estimator_consistency_002$### Core reasoning

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Distinction that matters

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_estimator_consistency_002$, $marking_mat_qbv3_estimator_consistency_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_estimator_consistency_002$, $errors_mat_qbv3_estimator_consistency_002$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_estimator_consistency_002$),
    ('mat-qbv3-estimator-consistency-003', $final_mat_qbv3_estimator_consistency_003$`P(|̅X-μ|≥ε) ≤ Var(̅X)/ε² = σ²/(nε²) -> 0`. Hence ̅X converges in probability to μ.$final_mat_qbv3_estimator_consistency_003$, $solution_mat_qbv3_estimator_consistency_003$### Worked answer

`P(|̅X-μ|≥ε) ≤ Var(̅X)/ε² = σ²/(nε²) -> 0`. Hence ̅X converges in probability to μ.

### Why this is the correct route

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Check against a common shortcut

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_estimator_consistency_003$, $marking_mat_qbv3_estimator_consistency_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_estimator_consistency_003$, $errors_mat_qbv3_estimator_consistency_003$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_estimator_consistency_003$),
    ('mat-qbv3-estimator-consistency-004', $final_mat_qbv3_estimator_consistency_004$Yes. Under misspecification an MLE can converge to a pseudo-true parameter minimising KL discrepancy within the wrong model. It may be consistent for that projection but not for the intended scientific quantity.$final_mat_qbv3_estimator_consistency_004$, $solution_mat_qbv3_estimator_consistency_004$### Diagnosis

Yes. Under misspecification an MLE can converge to a pseudo-true parameter minimising KL discrepancy within the wrong model. It may be consistent for that projection but not for the intended scientific quantity.

### Statistical principle

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### What a weak answer would miss

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_estimator_consistency_004$, $marking_mat_qbv3_estimator_consistency_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_estimator_consistency_004$, $errors_mat_qbv3_estimator_consistency_004$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_estimator_consistency_004$),
    ('mat-qbv3-estimator-consistency-005', $final_mat_qbv3_estimator_consistency_005$If `E[(\hatθ-θ)²]->0`, Markov/Chebyshev gives `P(|\hatθ-θ|≥ε) ≤ E[(\hatθ-θ)²]/ε² ->0`. Therefore mean-square consistency implies weak consistency.$final_mat_qbv3_estimator_consistency_005$, $solution_mat_qbv3_estimator_consistency_005$### Derivation / justification

If `E[(\hatθ-θ)²]->0`, Markov/Chebyshev gives `P(|\hatθ-θ|≥ε) ≤ E[(\hatθ-θ)²]/ε² ->0`. Therefore mean-square consistency implies weak consistency.

### Interpretation

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Boundary of the result

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_estimator_consistency_005$, $marking_mat_qbv3_estimator_consistency_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_estimator_consistency_005$, $errors_mat_qbv3_estimator_consistency_005$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_estimator_consistency_005$),
    ('mat-qbv3-estimator-consistency-006', $final_mat_qbv3_estimator_consistency_006$Nonzero limiting RMSE suggests the estimator may not converge to the target. Inspect bias and variance separately across n; persistent bias or nonvanishing variance can explain the plateau. Also verify the simulation target and identification/model.$final_mat_qbv3_estimator_consistency_006$, $solution_mat_qbv3_estimator_consistency_006$### Code reasoning

Nonzero limiting RMSE suggests the estimator may not converge to the target. Inspect bias and variance separately across n; persistent bias or nonvanishing variance can explain the plateau. Also verify the simulation target and identification/model.

### Statistical interpretation

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Failure mode to avoid

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_estimator_consistency_006$, $marking_mat_qbv3_estimator_consistency_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_estimator_consistency_006$, $errors_mat_qbv3_estimator_consistency_006$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_estimator_consistency_006$),
    ('mat-qbv3-estimator-consistency-007', $final_mat_qbv3_estimator_consistency_007$If different parameter values produce the same observed-data distribution, no amount of data can distinguish them. There is no unique population target recoverable from observations, so an estimator cannot converge to the intended parameter without additional assumptions/information.$final_mat_qbv3_estimator_consistency_007$, $solution_mat_qbv3_estimator_consistency_007$### Evaluation

If different parameter values produce the same observed-data distribution, no amount of data can distinguish them. There is no unique population target recoverable from observations, so an estimator cannot converge to the intended parameter without additional assumptions/information.

### Governing principle

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Important qualification

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_estimator_consistency_007$, $marking_mat_qbv3_estimator_consistency_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_estimator_consistency_007$, $errors_mat_qbv3_estimator_consistency_007$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_estimator_consistency_007$),
    ('mat-qbv3-estimator-consistency-008', $final_mat_qbv3_estimator_consistency_008$If empirical criteria `M_n(θ)` converge uniformly in probability to `M(θ)`, the parameter space is controlled, and M has a unique well-separated minimiser θ0, then the random minimiser `\hatθ_n=argmin M_n` converges to θ0. Uniform—not merely pointwise—convergence prevents spurious minima.$final_mat_qbv3_estimator_consistency_008$, $solution_mat_qbv3_estimator_consistency_008$### Research-level answer

If empirical criteria `M_n(θ)` converge uniformly in probability to `M(θ)`, the parameter space is controlled, and M has a unique well-separated minimiser θ0, then the random minimiser `\hatθ_n=argmin M_n` converges to θ0. Uniform—not merely pointwise—convergence prevents spurious minima.

### Foundation

Consistency means an estimator converges to its target as sample information grows. It is an asymptotic learning property distinct from unbiasedness and finite-sample efficiency.

### Contrast / limitation

An estimator can be unbiased but inconsistent, biased but consistent, or consistent for a pseudo-true parameter under model misspecification. Identification is logically required before consistency for the intended target.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_estimator_consistency_008$, $marking_mat_qbv3_estimator_consistency_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_estimator_consistency_008$, $errors_mat_qbv3_estimator_consistency_008$Equating unbiasedness with consistency; believing large n fixes non-identification; ignoring pseudo-true limits under misspecification; judging consistency from one sample; confusing convergence in probability with exact equality. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_estimator_consistency_008$),
    ('mat-qbv3-confidence-interval-mean-001', $final_mat_qbv3_confidence_interval_mean_001$B$final_mat_qbv3_confidence_interval_mean_001$, $solution_mat_qbv3_confidence_interval_mean_001$### Core reasoning

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Distinction that matters

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_confidence_interval_mean_001$, $marking_mat_qbv3_confidence_interval_mean_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_confidence_interval_mean_001$, $errors_mat_qbv3_confidence_interval_mean_001$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_confidence_interval_mean_001$),
    ('mat-qbv3-confidence-interval-mean-002', $final_mat_qbv3_confidence_interval_mean_002$A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.$final_mat_qbv3_confidence_interval_mean_002$, $solution_mat_qbv3_confidence_interval_mean_002$### Core reasoning

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Distinction that matters

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_confidence_interval_mean_002$, $marking_mat_qbv3_confidence_interval_mean_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_confidence_interval_mean_002$, $errors_mat_qbv3_confidence_interval_mean_002$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_confidence_interval_mean_002$),
    ('mat-qbv3-confidence-interval-mean-003', $final_mat_qbv3_confidence_interval_mean_003$SE=2; margin=`2.064*2=4.128`; interval `[45.872,54.128]`.$final_mat_qbv3_confidence_interval_mean_003$, $solution_mat_qbv3_confidence_interval_mean_003$### Worked answer

SE=2; margin=`2.064*2=4.128`; interval `[45.872,54.128]`.

### Why this is the correct route

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Check against a common shortcut

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_confidence_interval_mean_003$, $marking_mat_qbv3_confidence_interval_mean_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_confidence_interval_mean_003$, $errors_mat_qbv3_confidence_interval_mean_003$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_confidence_interval_mean_003$),
    ('mat-qbv3-confidence-interval-mean-004', $final_mat_qbv3_confidence_interval_mean_004$No. The CI quantifies sampling uncertainty under the assumed design/model; it does not automatically include selection bias. A narrow interval can be precisely centred on the wrong target if the sample is systematically unrepresentative.$final_mat_qbv3_confidence_interval_mean_004$, $solution_mat_qbv3_confidence_interval_mean_004$### Diagnosis

No. The CI quantifies sampling uncertainty under the assumed design/model; it does not automatically include selection bias. A narrow interval can be precisely centred on the wrong target if the sample is systematically unrepresentative.

### Statistical principle

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### What a weak answer would miss

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_confidence_interval_mean_004$, $marking_mat_qbv3_confidence_interval_mean_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_confidence_interval_mean_004$, $errors_mat_qbv3_confidence_interval_mean_004$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_confidence_interval_mean_004$),
    ('mat-qbv3-confidence-interval-mean-005', $final_mat_qbv3_confidence_interval_mean_005$Start from `P(-z*≤Z≤z*)=1-α`. Substitute Z and multiply by σ/√n, then rearrange inequalities to `P(̅X-z*σ/√n ≤ μ ≤ ̅X+z*σ/√n)=1-α`. The random endpoints define the CI.$final_mat_qbv3_confidence_interval_mean_005$, $solution_mat_qbv3_confidence_interval_mean_005$### Derivation / justification

Start from `P(-z*≤Z≤z*)=1-α`. Substitute Z and multiply by σ/√n, then rearrange inequalities to `P(̅X-z*σ/√n ≤ μ ≤ ̅X+z*σ/√n)=1-α`. The random endpoints define the CI.

### Interpretation

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Boundary of the result

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_confidence_interval_mean_005$, $marking_mat_qbv3_confidence_interval_mean_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_confidence_interval_mean_005$, $errors_mat_qbv3_confidence_interval_mean_005$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_confidence_interval_mean_005$),
    ('mat-qbv3-confidence-interval-mean-006', $final_mat_qbv3_confidence_interval_mean_006$Compute subject-level differences and construct a one-sample CI for their mean (`t.test(after,before,paired=TRUE)` or equivalent). Pairing uses within-subject correlation; independent-group formulas ignore it and misstate the variance.$final_mat_qbv3_confidence_interval_mean_006$, $solution_mat_qbv3_confidence_interval_mean_006$### Code reasoning

Compute subject-level differences and construct a one-sample CI for their mean (`t.test(after,before,paired=TRUE)` or equivalent). Pairing uses within-subject correlation; independent-group formulas ignore it and misstate the variance.

### Statistical interpretation

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Failure mode to avoid

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_confidence_interval_mean_006$, $marking_mat_qbv3_confidence_interval_mean_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_confidence_interval_mean_006$, $errors_mat_qbv3_confidence_interval_mean_006$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_confidence_interval_mean_006$),
    ('mat-qbv3-confidence-interval-mean-007', $final_mat_qbv3_confidence_interval_mean_007$Welch uses separate variance estimates and Satterthwaite df, not requiring equal population variances. Pooled t can be more efficient when equal-variance assumptions truly hold but can miscalibrate under unequal variances, especially with unequal sample sizes.$final_mat_qbv3_confidence_interval_mean_007$, $solution_mat_qbv3_confidence_interval_mean_007$### Evaluation

Welch uses separate variance estimates and Satterthwaite df, not requiring equal population variances. Pooled t can be more efficient when equal-variance assumptions truly hold but can miscalibrate under unequal variances, especially with unequal sample sizes.

### Governing principle

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Important qualification

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_confidence_interval_mean_007$, $marking_mat_qbv3_confidence_interval_mean_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_confidence_interval_mean_007$, $errors_mat_qbv3_confidence_interval_mean_007$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_confidence_interval_mean_007$),
    ('mat-qbv3-confidence-interval-mean-008', $final_mat_qbv3_confidence_interval_mean_008$The procedure creates multiple data-dependent opportunities for exclusion; fixed-time coverage is not time-uniform. Confidence sequences or group-sequential methods provide simultaneous/sequential calibration under a pre-specified monitoring rule.$final_mat_qbv3_confidence_interval_mean_008$, $solution_mat_qbv3_confidence_interval_mean_008$### Research-level answer

The procedure creates multiple data-dependent opportunities for exclusion; fixed-time coverage is not time-uniform. Confidence sequences or group-sequential methods provide simultaneous/sequential calibration under a pre-specified monitoring rule.

### Foundation

A confidence interval for a mean is a random procedure calibrated through a sampling distribution. Exact t intervals require normal sampling; large-sample or robust alternatives depend on design and moment conditions.

### Contrast / limitation

A frequentist 95% CI is not ordinarily a 95% posterior probability statement about a fixed parameter. CI width reflects estimator precision, not individual outcome spread.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_confidence_interval_mean_008$, $marking_mat_qbv3_confidence_interval_mean_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_confidence_interval_mean_008$, $errors_mat_qbv3_confidence_interval_mean_008$Interpreting frequentist CI as posterior probability; confusing SD with SE; using pooled variance automatically; ignoring pairing/clustering/selection; repeatedly peeking without sequential adjustment. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_confidence_interval_mean_008$),
    ('mat-qbv3-confidence-interval-proportion-001', $final_mat_qbv3_confidence_interval_proportion_001$B$final_mat_qbv3_confidence_interval_proportion_001$, $solution_mat_qbv3_confidence_interval_proportion_001$### Core reasoning

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Distinction that matters

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_confidence_interval_proportion_001$, $marking_mat_qbv3_confidence_interval_proportion_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_confidence_interval_proportion_001$, $errors_mat_qbv3_confidence_interval_proportion_001$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_confidence_interval_proportion_001$),
    ('mat-qbv3-confidence-interval-proportion-002', $final_mat_qbv3_confidence_interval_proportion_002$A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.$final_mat_qbv3_confidence_interval_proportion_002$, $solution_mat_qbv3_confidence_interval_proportion_002$### Core reasoning

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Distinction that matters

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_confidence_interval_proportion_002$, $marking_mat_qbv3_confidence_interval_proportion_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_confidence_interval_proportion_002$, $errors_mat_qbv3_confidence_interval_proportion_002$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_confidence_interval_proportion_002$),
    ('mat-qbv3-confidence-interval-proportion-003', $final_mat_qbv3_confidence_interval_proportion_003$Both \hatp=0.25, but `Var(\hatp)=p(1-p)/n` under binomial sampling. The n=1000 study has much larger information and far smaller SE; the denominator is essential.$final_mat_qbv3_confidence_interval_proportion_003$, $solution_mat_qbv3_confidence_interval_proportion_003$### Worked answer

Both \hatp=0.25, but `Var(\hatp)=p(1-p)/n` under binomial sampling. The n=1000 study has much larger information and far smaller SE; the denominator is essential.

### Why this is the correct route

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Check against a common shortcut

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_confidence_interval_proportion_003$, $marking_mat_qbv3_confidence_interval_proportion_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_confidence_interval_proportion_003$, $errors_mat_qbv3_confidence_interval_proportion_003$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_confidence_interval_proportion_003$),
    ('mat-qbv3-confidence-interval-proportion-004', $final_mat_qbv3_confidence_interval_proportion_004$No. Within-cluster correlation can inflate variance relative to independent Bernoulli trials. Survey/cluster-robust methods must account for the design; nominal n=2000 overstates independent information.$final_mat_qbv3_confidence_interval_proportion_004$, $solution_mat_qbv3_confidence_interval_proportion_004$### Diagnosis

No. Within-cluster correlation can inflate variance relative to independent Bernoulli trials. Survey/cluster-robust methods must account for the design; nominal n=2000 overstates independent information.

### Statistical principle

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### What a weak answer would miss

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_confidence_interval_proportion_004$, $marking_mat_qbv3_confidence_interval_proportion_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_confidence_interval_proportion_004$, $errors_mat_qbv3_confidence_interval_proportion_004$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_confidence_interval_proportion_004$),
    ('mat-qbv3-confidence-interval-proportion-005', $final_mat_qbv3_confidence_interval_proportion_005$Retain p0 values satisfying `|(\hatp-p0)/sqrt[p0(1-p0)/n]|≤z*`. Squaring yields a quadratic inequality in p0. Solving gives the Wilson bounds, which respect the parameter scale and use null/candidate variance.$final_mat_qbv3_confidence_interval_proportion_005$, $solution_mat_qbv3_confidence_interval_proportion_005$### Derivation / justification

Retain p0 values satisfying `|(\hatp-p0)/sqrt[p0(1-p0)/n]|≤z*`. Squaring yields a quadratic inequality in p0. Solving gives the Wilson bounds, which respect the parameter scale and use null/candidate variance.

### Interpretation

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Boundary of the result

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_confidence_interval_proportion_005$, $marking_mat_qbv3_confidence_interval_proportion_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_confidence_interval_proportion_005$, $errors_mat_qbv3_confidence_interval_proportion_005$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_confidence_interval_proportion_005$),
    ('mat-qbv3-confidence-interval-proportion-006', $final_mat_qbv3_confidence_interval_proportion_006$Use a score/Wilson implementation (`prop.test` without continuity details, binom packages, or `statsmodels.stats.proportion.proportion_confint(..., method='wilson')`). The lower bound is 0 and the upper bound positive, unlike degenerate Wald [0,0].$final_mat_qbv3_confidence_interval_proportion_006$, $solution_mat_qbv3_confidence_interval_proportion_006$### Code reasoning

Use a score/Wilson implementation (`prop.test` without continuity details, binom packages, or `statsmodels.stats.proportion.proportion_confint(..., method='wilson')`). The lower bound is 0 and the upper bound positive, unlike degenerate Wald [0,0].

### Statistical interpretation

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Failure mode to avoid

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_confidence_interval_proportion_006$, $marking_mat_qbv3_confidence_interval_proportion_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_confidence_interval_proportion_006$, $errors_mat_qbv3_confidence_interval_proportion_006$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_confidence_interval_proportion_006$),
    ('mat-qbv3-confidence-interval-proportion-007', $final_mat_qbv3_confidence_interval_proportion_007$Wilson has strong approximate coverage and generally good length. Clopper–Pearson inverts exact binomial tails and guarantees at least nominal coverage but is conservative because discreteness forces overcoverage for many p values.$final_mat_qbv3_confidence_interval_proportion_007$, $solution_mat_qbv3_confidence_interval_proportion_007$### Evaluation

Wilson has strong approximate coverage and generally good length. Clopper–Pearson inverts exact binomial tails and guarantees at least nominal coverage but is conservative because discreteness forces overcoverage for many p values.

### Governing principle

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Important qualification

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_confidence_interval_proportion_007$, $marking_mat_qbv3_confidence_interval_proportion_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_confidence_interval_proportion_007$, $errors_mat_qbv3_confidence_interval_proportion_007$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_confidence_interval_proportion_007$),
    ('mat-qbv3-confidence-interval-proportion-008', $final_mat_qbv3_confidence_interval_proportion_008$A 1−α confidence set can be formed from parameter values not rejected by corresponding level-α tests. LR intervals retain p0 for which `2[ℓ(\hatp)-ℓ(p0)]` is below a χ² threshold, following likelihood curvature and yielding natural asymmetry near boundaries.$final_mat_qbv3_confidence_interval_proportion_008$, $solution_mat_qbv3_confidence_interval_proportion_008$### Research-level answer

A 1−α confidence set can be formed from parameter values not rejected by corresponding level-α tests. LR intervals retain p0 for which `2[ℓ(\hatp)-ℓ(p0)]` is below a χ² threshold, following likelihood curvature and yielding natural asymmetry near boundaries.

### Foundation

A proportion CI must respect a bounded, discrete binomial parameter. Wald intervals can have poor coverage near boundaries; Wilson/score, likelihood and exact methods handle the geometry better.

### Contrast / limitation

Same observed proportion with different denominators has different precision. Simple binomial intervals assume independent Bernoulli trials; clustered/survey data require design-aware variance.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_confidence_interval_proportion_008$, $marking_mat_qbv3_confidence_interval_proportion_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_confidence_interval_proportion_008$, $errors_mat_qbv3_confidence_interval_proportion_008$Using Wald near 0/1; omitting denominator; using iid binomial CI for clustered data; interpreting exact as shortest; comparing overlap of two one-sample CIs as a formal test of difference. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_confidence_interval_proportion_008$)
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
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
    );

  select count(*) into v_concepts
  from public.academic_question_concepts aqc
  join public.academic_questions q on q.id = aqc.question_id
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and aqc.is_primary
    and (
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
    );

  select count(*) into v_objectives
  from public.academic_question_objectives aqo
  join public.academic_questions q on q.id = aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
    );

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id = o.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
    );

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id = h.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
    );

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id = s.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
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
        (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
        or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
        or (c.slug = 'standard-error' or c.name = 'Standard Error')
        or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
        or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
        or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
        or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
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
      (c.slug = 'sampling-distribution' or c.name = 'Sampling Distribution')
      or (c.slug = 'central-limit-theorem' or c.name = 'Central Limit Theorem')
      or (c.slug = 'standard-error' or c.name = 'Standard Error')
      or (c.slug = 'estimator-bias' or c.name = 'Bias of an Estimator')
      or (c.slug = 'estimator-consistency' or c.name = 'Consistency')
      or (c.slug = 'confidence-interval-mean' or c.name = 'Confidence Interval for a Mean')
      or (c.slug = 'confidence-interval-proportion' or c.name = 'Confidence Interval for a Proportion')
    )
    and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean, false) = false;

  if v_questions <> 56 then raise exception 'MAT QB v3: expected 56 questions, found %', v_questions; end if;
  if v_concepts <> 56 then raise exception 'MAT QB v3: expected 56 concept mappings, found %', v_concepts; end if;
  if v_objectives <> 56 then raise exception 'MAT QB v3: expected 56 objective mappings, found %', v_objectives; end if;
  if v_options <> 28 then raise exception 'MAT QB v3: expected 28 options, found %', v_options; end if;
  if v_hints <> 112 then raise exception 'MAT QB v3: expected 112 hints, found %', v_hints; end if;
  if v_solutions <> 56 then raise exception 'MAT QB v3: expected 56 solutions, found %', v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT QB v3: % malformed multiple-choice questions', v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT QB v3: % questions fail the existing academic quality gate', v_not_ready; end if;
end
$verify$;

commit;
