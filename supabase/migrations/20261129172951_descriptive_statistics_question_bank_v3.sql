begin;

-- MAT QUESTION BANK V3 — DESCRIPTIVE STATISTICS
-- Adds new draft questions only. Existing questions and learning objectives are preserved.
-- Every question is mapped to one primary concept and one existing learning objective.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'arithmetic-mean' or name = 'Arithmetic Mean';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Arithmetic Mean (arithmetic-mean) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Arithmetic Mean (arithmetic-mean)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'median' or name = 'Median';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Median (median) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'median' or c.name = 'Median';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Median (median)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'variance' or name = 'Variance';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Variance (variance) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'variance' or c.name = 'Variance';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Variance (variance)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'standard-deviation' or name = 'Standard Deviation';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Standard Deviation (standard-deviation) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'standard-deviation' or c.name = 'Standard Deviation';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Standard Deviation (standard-deviation)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'interquartile-range' or name = 'Interquartile Range';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Interquartile Range (interquartile-range) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'interquartile-range' or c.name = 'Interquartile Range';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Interquartile Range (interquartile-range)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'skewness' or name = 'Skewness';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Skewness (skewness) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'skewness' or c.name = 'Skewness';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Skewness (skewness)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'outliers' or name = 'Outliers';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Outliers (outliers) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'outliers' or c.name = 'Outliers';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Outliers (outliers)';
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
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-001
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-002
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-003
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-004
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-005
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-006
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-007
-- QBV3_QUESTION mat-qbv3-arithmetic-mean-008
-- QBV3_QUESTION mat-qbv3-median-001
-- QBV3_QUESTION mat-qbv3-median-002
-- QBV3_QUESTION mat-qbv3-median-003
-- QBV3_QUESTION mat-qbv3-median-004
-- QBV3_QUESTION mat-qbv3-median-005
-- QBV3_QUESTION mat-qbv3-median-006
-- QBV3_QUESTION mat-qbv3-median-007
-- QBV3_QUESTION mat-qbv3-median-008
-- QBV3_QUESTION mat-qbv3-variance-001
-- QBV3_QUESTION mat-qbv3-variance-002
-- QBV3_QUESTION mat-qbv3-variance-003
-- QBV3_QUESTION mat-qbv3-variance-004
-- QBV3_QUESTION mat-qbv3-variance-005
-- QBV3_QUESTION mat-qbv3-variance-006
-- QBV3_QUESTION mat-qbv3-variance-007
-- QBV3_QUESTION mat-qbv3-variance-008
-- QBV3_QUESTION mat-qbv3-standard-deviation-001
-- QBV3_QUESTION mat-qbv3-standard-deviation-002
-- QBV3_QUESTION mat-qbv3-standard-deviation-003
-- QBV3_QUESTION mat-qbv3-standard-deviation-004
-- QBV3_QUESTION mat-qbv3-standard-deviation-005
-- QBV3_QUESTION mat-qbv3-standard-deviation-006
-- QBV3_QUESTION mat-qbv3-standard-deviation-007
-- QBV3_QUESTION mat-qbv3-standard-deviation-008
-- QBV3_QUESTION mat-qbv3-interquartile-range-001
-- QBV3_QUESTION mat-qbv3-interquartile-range-002
-- QBV3_QUESTION mat-qbv3-interquartile-range-003
-- QBV3_QUESTION mat-qbv3-interquartile-range-004
-- QBV3_QUESTION mat-qbv3-interquartile-range-005
-- QBV3_QUESTION mat-qbv3-interquartile-range-006
-- QBV3_QUESTION mat-qbv3-interquartile-range-007
-- QBV3_QUESTION mat-qbv3-interquartile-range-008
-- QBV3_QUESTION mat-qbv3-skewness-001
-- QBV3_QUESTION mat-qbv3-skewness-002
-- QBV3_QUESTION mat-qbv3-skewness-003
-- QBV3_QUESTION mat-qbv3-skewness-004
-- QBV3_QUESTION mat-qbv3-skewness-005
-- QBV3_QUESTION mat-qbv3-skewness-006
-- QBV3_QUESTION mat-qbv3-skewness-007
-- QBV3_QUESTION mat-qbv3-skewness-008
-- QBV3_QUESTION mat-qbv3-outliers-001
-- QBV3_QUESTION mat-qbv3-outliers-002
-- QBV3_QUESTION mat-qbv3-outliers-003
-- QBV3_QUESTION mat-qbv3-outliers-004
-- QBV3_QUESTION mat-qbv3-outliers-005
-- QBV3_QUESTION mat-qbv3-outliers-006
-- QBV3_QUESTION mat-qbv3-outliers-007
-- QBV3_QUESTION mat-qbv3-outliers-008
  ('mat-qbv3-arithmetic-mean-001', $title_mat_qbv3_arithmetic_mean_001$Arithmetic Mean · Misconception check$title_mat_qbv3_arithmetic_mean_001$, $prompt_mat_qbv3_arithmetic_mean_001$Which property uniquely characterises the sample mean among constant centres under squared-error loss?$prompt_mat_qbv3_arithmetic_mean_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_arithmetic_mean_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_001$),
  ('mat-qbv3-arithmetic-mean-002', $title_mat_qbv3_arithmetic_mean_002$Arithmetic Mean · Conceptual distinction$title_mat_qbv3_arithmetic_mean_002$, $prompt_mat_qbv3_arithmetic_mean_002$Explain the central statistical meaning of **Arithmetic Mean** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_arithmetic_mean_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_arithmetic_mean_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_002$),
  ('mat-qbv3-arithmetic-mean-003', $title_mat_qbv3_arithmetic_mean_003$Arithmetic Mean · Applied problem$title_mat_qbv3_arithmetic_mean_003$, $prompt_mat_qbv3_arithmetic_mean_003$For values 4, 7, 8, 11 and 20, compute the arithmetic mean and verify that signed deviations from the mean sum to zero.$prompt_mat_qbv3_arithmetic_mean_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_arithmetic_mean_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_003$),
  ('mat-qbv3-arithmetic-mean-004', $title_mat_qbv3_arithmetic_mean_004$Arithmetic Mean · Diagnose the analysis$title_mat_qbv3_arithmetic_mean_004$, $prompt_mat_qbv3_arithmetic_mean_004$Two classes have means 80 and 60 with sample sizes 10 and 90. A report states that the overall mean is 70 because it averaged the two class means. Diagnose and correct the calculation.$prompt_mat_qbv3_arithmetic_mean_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_arithmetic_mean_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_004$),
  ('mat-qbv3-arithmetic-mean-005', $title_mat_qbv3_arithmetic_mean_005$Arithmetic Mean · Derivation and justification$title_mat_qbv3_arithmetic_mean_005$, $prompt_mat_qbv3_arithmetic_mean_005$Prove that the arithmetic mean uniquely minimises `Q(c)=sum_i (x_i-c)^2`.$prompt_mat_qbv3_arithmetic_mean_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_arithmetic_mean_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_005$),
  ('mat-qbv3-arithmetic-mean-006', $title_mat_qbv3_arithmetic_mean_006$Arithmetic Mean · Code and computation$title_mat_qbv3_arithmetic_mean_006$, $prompt_mat_qbv3_arithmetic_mean_006$Write or describe R/Python code to compare how the sample mean and median change when the final observation in `[5,5,6,6,7]` is replaced by 1,000, and interpret the result.$prompt_mat_qbv3_arithmetic_mean_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_arithmetic_mean_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_006$),
  ('mat-qbv3-arithmetic-mean-007', $title_mat_qbv3_arithmetic_mean_007$Arithmetic Mean · Critical evaluation$title_mat_qbv3_arithmetic_mean_007$, $prompt_mat_qbv3_arithmetic_mean_007$Evaluate whether a heavily right-skewed cost distribution should automatically be summarised by the median instead of the mean.$prompt_mat_qbv3_arithmetic_mean_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_arithmetic_mean_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_007$),
  ('mat-qbv3-arithmetic-mean-008', $title_mat_qbv3_arithmetic_mean_008$Arithmetic Mean · MSc/research extension$title_mat_qbv3_arithmetic_mean_008$, $prompt_mat_qbv3_arithmetic_mean_008$Explain the connection between the arithmetic mean, conditional expectation, and least-squares regression.$prompt_mat_qbv3_arithmetic_mean_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_arithmetic_mean_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_arithmetic_mean_008$),
  ('mat-qbv3-median-001', $title_mat_qbv3_median_001$Median · Misconception check$title_mat_qbv3_median_001$, $prompt_mat_qbv3_median_001$Which statement about the median is correct?$prompt_mat_qbv3_median_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_median_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_001$),
  ('mat-qbv3-median-002', $title_mat_qbv3_median_002$Median · Conceptual distinction$title_mat_qbv3_median_002$, $prompt_mat_qbv3_median_002$Explain the central statistical meaning of **Median** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_median_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_median_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_002$),
  ('mat-qbv3-median-003', $title_mat_qbv3_median_003$Median · Applied problem$title_mat_qbv3_median_003$, $prompt_mat_qbv3_median_003$Find the conventional median of the sorted samples (i) 2,3,5,11,30 and (ii) 2,3,5,11. Explain the even-sample convention.$prompt_mat_qbv3_median_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_median_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_003$),
  ('mat-qbv3-median-004', $title_mat_qbv3_median_004$Median · Diagnose the analysis$title_mat_qbv3_median_004$, $prompt_mat_qbv3_median_004$Two income samples have values A: 20,21,22,23,24 and B: 20,21,22,23,1000. They have the same median. What does this demonstrate about median as a summary?$prompt_mat_qbv3_median_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_median_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_004$),
  ('mat-qbv3-median-005', $title_mat_qbv3_median_005$Median · Derivation and justification$title_mat_qbv3_median_005$, $prompt_mat_qbv3_median_005$Give a subgradient/slope argument showing why a median minimises `sum_i |x_i-c|`.$prompt_mat_qbv3_median_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_median_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_005$),
  ('mat-qbv3-median-006', $title_mat_qbv3_median_006$Median · Code and computation$title_mat_qbv3_median_006$, $prompt_mat_qbv3_median_006$Describe how to bootstrap a median in R or Python and name one limitation of the ordinary nonparametric bootstrap for very small samples.$prompt_mat_qbv3_median_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_median_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_006$),
  ('mat-qbv3-median-007', $title_mat_qbv3_median_007$Median · Critical evaluation$title_mat_qbv3_median_007$, $prompt_mat_qbv3_median_007$Compare mean and median as estimands for household income, including robustness, policy interpretation, and effect of monotone transformation.$prompt_mat_qbv3_median_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_median_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_007$),
  ('mat-qbv3-median-008', $title_mat_qbv3_median_008$Median · MSc/research extension$title_mat_qbv3_median_008$, $prompt_mat_qbv3_median_008$State the asymptotic variance of the sample median under a smooth density and explain what feature of the population controls precision.$prompt_mat_qbv3_median_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_median_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_median_008$),
  ('mat-qbv3-variance-001', $title_mat_qbv3_variance_001$Variance · Misconception check$title_mat_qbv3_variance_001$, $prompt_mat_qbv3_variance_001$For any random variable X with finite variance and constants a,b, which identity is correct?$prompt_mat_qbv3_variance_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_variance_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_001$),
  ('mat-qbv3-variance-002', $title_mat_qbv3_variance_002$Variance · Conceptual distinction$title_mat_qbv3_variance_002$, $prompt_mat_qbv3_variance_002$Explain the central statistical meaning of **Variance** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_variance_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_variance_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_002$),
  ('mat-qbv3-variance-003', $title_mat_qbv3_variance_003$Variance · Applied problem$title_mat_qbv3_variance_003$, $prompt_mat_qbv3_variance_003$For data 2,4,6, compute the mean, centred sum of squares, population variance if these are the full population, and unbiased sample variance if they are an iid sample.$prompt_mat_qbv3_variance_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_variance_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_003$),
  ('mat-qbv3-variance-004', $title_mat_qbv3_variance_004$Variance · Diagnose the analysis$title_mat_qbv3_variance_004$, $prompt_mat_qbv3_variance_004$Ten measurements have individual variance 25 and equal pairwise correlation 0.2. Compare the variance of their mean with the value obtained under a false independence assumption.$prompt_mat_qbv3_variance_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_variance_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_004$),
  ('mat-qbv3-variance-005', $title_mat_qbv3_variance_005$Variance · Derivation and justification$title_mat_qbv3_variance_005$, $prompt_mat_qbv3_variance_005$Derive `Var(X+Y)=Var(X)+Var(Y)+2Cov(X,Y)` from the definition of variance.$prompt_mat_qbv3_variance_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_variance_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_005$),
  ('mat-qbv3-variance-006', $title_mat_qbv3_variance_006$Variance · Code and computation$title_mat_qbv3_variance_006$, $prompt_mat_qbv3_variance_006$A simulation from a Cauchy distribution produces a finite sample variance each run. Explain why this does not imply the population variance exists or that the sample variance stabilises to a finite target.$prompt_mat_qbv3_variance_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_variance_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_006$),
  ('mat-qbv3-variance-007', $title_mat_qbv3_variance_007$Variance · Critical evaluation$title_mat_qbv3_variance_007$, $prompt_mat_qbv3_variance_007$Evaluate the use of variance as the sole measure of uncertainty for a contaminated heavy-tailed dataset.$prompt_mat_qbv3_variance_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_variance_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_007$),
  ('mat-qbv3-variance-008', $title_mat_qbv3_variance_008$Variance · MSc/research extension$title_mat_qbv3_variance_008$, $prompt_mat_qbv3_variance_008$Explain how the covariance matrix turns variance into multivariate geometry and connect this to principal components.$prompt_mat_qbv3_variance_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_variance_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_008$),
  ('mat-qbv3-standard-deviation-001', $title_mat_qbv3_standard_deviation_001$Standard Deviation · Misconception check$title_mat_qbv3_standard_deviation_001$, $prompt_mat_qbv3_standard_deviation_001$Which statement is correct?$prompt_mat_qbv3_standard_deviation_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_standard_deviation_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_001$),
  ('mat-qbv3-standard-deviation-002', $title_mat_qbv3_standard_deviation_002$Standard Deviation · Conceptual distinction$title_mat_qbv3_standard_deviation_002$, $prompt_mat_qbv3_standard_deviation_002$Explain the central statistical meaning of **Standard Deviation** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_standard_deviation_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_standard_deviation_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_002$),
  ('mat-qbv3-standard-deviation-003', $title_mat_qbv3_standard_deviation_003$Standard Deviation · Applied problem$title_mat_qbv3_standard_deviation_003$, $prompt_mat_qbv3_standard_deviation_003$A variable has sample SD 20 and n=100 independent observations. Compute the estimated SE of the sample mean and explain the difference in interpretation between 20 and 2.$prompt_mat_qbv3_standard_deviation_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_standard_deviation_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_003$),
  ('mat-qbv3-standard-deviation-004', $title_mat_qbv3_standard_deviation_004$Standard Deviation · Diagnose the analysis$title_mat_qbv3_standard_deviation_004$, $prompt_mat_qbv3_standard_deviation_004$A paper says “95% of observations lie within two SD of the mean” for a strongly skewed distribution. Evaluate the statement.$prompt_mat_qbv3_standard_deviation_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_standard_deviation_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_004$),
  ('mat-qbv3-standard-deviation-005', $title_mat_qbv3_standard_deviation_005$Standard Deviation · Derivation and justification$title_mat_qbv3_standard_deviation_005$, $prompt_mat_qbv3_standard_deviation_005$Show that if `Y=a+bX`, then `SD(Y)=|b| SD(X)`.$prompt_mat_qbv3_standard_deviation_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_standard_deviation_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_005$),
  ('mat-qbv3-standard-deviation-006', $title_mat_qbv3_standard_deviation_006$Standard Deviation · Code and computation$title_mat_qbv3_standard_deviation_006$, $prompt_mat_qbv3_standard_deviation_006$A student z-scores a heavily right-skewed variable and says the transformation made it normally distributed because the transformed data now have mean 0 and SD 1. Diagnose the error.$prompt_mat_qbv3_standard_deviation_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_standard_deviation_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_006$),
  ('mat-qbv3-standard-deviation-007', $title_mat_qbv3_standard_deviation_007$Standard Deviation · Critical evaluation$title_mat_qbv3_standard_deviation_007$, $prompt_mat_qbv3_standard_deviation_007$When would coefficient of variation be useful, and when would it be misleading?$prompt_mat_qbv3_standard_deviation_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_standard_deviation_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_007$),
  ('mat-qbv3-standard-deviation-008', $title_mat_qbv3_standard_deviation_008$Standard Deviation · MSc/research extension$title_mat_qbv3_standard_deviation_008$, $prompt_mat_qbv3_standard_deviation_008$Explain why `S²` can be unbiased for `σ²` while `S` is generally biased for `σ`, and name the exact-normal correction concept.$prompt_mat_qbv3_standard_deviation_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_standard_deviation_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_standard_deviation_008$),
  ('mat-qbv3-interquartile-range-001', $title_mat_qbv3_interquartile_range_001$Interquartile Range · Misconception check$title_mat_qbv3_interquartile_range_001$, $prompt_mat_qbv3_interquartile_range_001$Which statement about the IQR is correct?$prompt_mat_qbv3_interquartile_range_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_interquartile_range_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_001$),
  ('mat-qbv3-interquartile-range-002', $title_mat_qbv3_interquartile_range_002$Interquartile Range · Conceptual distinction$title_mat_qbv3_interquartile_range_002$, $prompt_mat_qbv3_interquartile_range_002$Explain the central statistical meaning of **Interquartile Range** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_interquartile_range_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_interquartile_range_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_002$),
  ('mat-qbv3-interquartile-range-003', $title_mat_qbv3_interquartile_range_003$Interquartile Range · Applied problem$title_mat_qbv3_interquartile_range_003$, $prompt_mat_qbv3_interquartile_range_003$If Q1=12 and Q3=20, compute the IQR and Tukey's usual lower and upper fences.$prompt_mat_qbv3_interquartile_range_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_interquartile_range_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_003$),
  ('mat-qbv3-interquartile-range-004', $title_mat_qbv3_interquartile_range_004$Interquartile Range · Diagnose the analysis$title_mat_qbv3_interquartile_range_004$, $prompt_mat_qbv3_interquartile_range_004$Software A and B return slightly different quartiles for a sample of 8 values. Is one necessarily wrong? Explain.$prompt_mat_qbv3_interquartile_range_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_interquartile_range_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_004$),
  ('mat-qbv3-interquartile-range-005', $title_mat_qbv3_interquartile_range_005$Interquartile Range · Derivation and justification$title_mat_qbv3_interquartile_range_005$, $prompt_mat_qbv3_interquartile_range_005$For a standard normal variable, Q0.75≈0.67449. Derive the normal calibration `IQR≈1.34898σ` and the corresponding robust estimator of σ.$prompt_mat_qbv3_interquartile_range_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_interquartile_range_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_005$),
  ('mat-qbv3-interquartile-range-006', $title_mat_qbv3_interquartile_range_006$Interquartile Range · Code and computation$title_mat_qbv3_interquartile_range_006$, $prompt_mat_qbv3_interquartile_range_006$Explain how you would verify in R or Python that replacing the largest value in a dataset by a much larger number leaves the IQR unchanged when quartile positions are unaffected.$prompt_mat_qbv3_interquartile_range_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_interquartile_range_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_006$),
  ('mat-qbv3-interquartile-range-007', $title_mat_qbv3_interquartile_range_007$Interquartile Range · Critical evaluation$title_mat_qbv3_interquartile_range_007$, $prompt_mat_qbv3_interquartile_range_007$Critique the statement: “The 1.5×IQR rule identifies observations that are statistically impossible.”$prompt_mat_qbv3_interquartile_range_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_interquartile_range_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_007$),
  ('mat-qbv3-interquartile-range-008', $title_mat_qbv3_interquartile_range_008$Interquartile Range · MSc/research extension$title_mat_qbv3_interquartile_range_008$, $prompt_mat_qbv3_interquartile_range_008$State the large-sample variance of an estimated quantile and explain why IQR uncertainty depends on density near both quartiles.$prompt_mat_qbv3_interquartile_range_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_interquartile_range_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_interquartile_range_008$),
  ('mat-qbv3-skewness-001', $title_mat_qbv3_skewness_001$Skewness · Misconception check$title_mat_qbv3_skewness_001$, $prompt_mat_qbv3_skewness_001$Which statement is mathematically correct?$prompt_mat_qbv3_skewness_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_skewness_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_001$),
  ('mat-qbv3-skewness-002', $title_mat_qbv3_skewness_002$Skewness · Conceptual distinction$title_mat_qbv3_skewness_002$, $prompt_mat_qbv3_skewness_002$Explain the central statistical meaning of **Skewness** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_skewness_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_skewness_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_002$),
  ('mat-qbv3-skewness-003', $title_mat_qbv3_skewness_003$Skewness · Applied problem$title_mat_qbv3_skewness_003$, $prompt_mat_qbv3_skewness_003$Explain qualitatively what happens to moment skewness when one observation far in the upper tail becomes even larger, and why.$prompt_mat_qbv3_skewness_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_skewness_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_003$),
  ('mat-qbv3-skewness-004', $title_mat_qbv3_skewness_004$Skewness · Diagnose the analysis$title_mat_qbv3_skewness_004$, $prompt_mat_qbv3_skewness_004$A sample is bimodal with one large subgroup at low values and another at high values. Its numerical skewness is near zero. Can the researcher conclude the distribution is symmetric and approximately normal?$prompt_mat_qbv3_skewness_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_skewness_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_004$),
  ('mat-qbv3-skewness-005', $title_mat_qbv3_skewness_005$Skewness · Derivation and justification$title_mat_qbv3_skewness_005$, $prompt_mat_qbv3_skewness_005$For iid variables with finite third cumulant, show why the standardised skewness of their sum decreases at rate `1/sqrt(n)`.$prompt_mat_qbv3_skewness_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_skewness_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_005$),
  ('mat-qbv3-skewness-006', $title_mat_qbv3_skewness_006$Skewness · Code and computation$title_mat_qbv3_skewness_006$, $prompt_mat_qbv3_skewness_006$A student log-transforms a positive outcome solely because sample skewness is large and then interprets the regression coefficient as an additive effect on the original outcome. Diagnose the interpretation problem.$prompt_mat_qbv3_skewness_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_skewness_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_006$),
  ('mat-qbv3-skewness-007', $title_mat_qbv3_skewness_007$Skewness · Critical evaluation$title_mat_qbv3_skewness_007$, $prompt_mat_qbv3_skewness_007$Compare moment skewness with a quartile-based skewness measure for contaminated data.$prompt_mat_qbv3_skewness_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_skewness_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_007$),
  ('mat-qbv3-skewness-008', $title_mat_qbv3_skewness_008$Skewness · MSc/research extension$title_mat_qbv3_skewness_008$, $prompt_mat_qbv3_skewness_008$Explain how skewness influences finite-sample normal approximation even when the CLT is valid.$prompt_mat_qbv3_skewness_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_skewness_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_skewness_008$),
  ('mat-qbv3-outliers-001', $title_mat_qbv3_outliers_001$Outliers · Misconception check$title_mat_qbv3_outliers_001$, $prompt_mat_qbv3_outliers_001$Which statement best distinguishes leverage from a large residual in regression?$prompt_mat_qbv3_outliers_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_outliers_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_001$),
  ('mat-qbv3-outliers-002', $title_mat_qbv3_outliers_002$Outliers · Conceptual distinction$title_mat_qbv3_outliers_002$, $prompt_mat_qbv3_outliers_002$Explain the central statistical meaning of **Outliers** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_outliers_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_outliers_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_002$),
  ('mat-qbv3-outliers-003', $title_mat_qbv3_outliers_003$Outliers · Applied problem$title_mat_qbv3_outliers_003$, $prompt_mat_qbv3_outliers_003$Under a multivariate normal reference model with known mean and covariance, write the squared Mahalanobis distance of observation x and state its reference distribution.$prompt_mat_qbv3_outliers_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_outliers_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_003$),
  ('mat-qbv3-outliers-004', $title_mat_qbv3_outliers_004$Outliers · Diagnose the analysis$title_mat_qbv3_outliers_004$, $prompt_mat_qbv3_outliers_004$A dataset has 100,000 observations from an approximately normal process and 280 values have |z|>3. A researcher labels all 280 as data errors. Evaluate.$prompt_mat_qbv3_outliers_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_outliers_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_004$),
  ('mat-qbv3-outliers-005', $title_mat_qbv3_outliers_005$Outliers · Derivation and justification$title_mat_qbv3_outliers_005$, $prompt_mat_qbv3_outliers_005$Explain why the sample mean has unbounded influence while the median has bounded influence, and connect this to outlier sensitivity.$prompt_mat_qbv3_outliers_005$, 'extended_response', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_outliers_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_005$),
  ('mat-qbv3-outliers-006', $title_mat_qbv3_outliers_006$Outliers · Code and computation$title_mat_qbv3_outliers_006$, $prompt_mat_qbv3_outliers_006$A high-leverage observation lies almost exactly on the fitted regression line. What would you expect for its residual, leverage, and potential influence? How would you diagnose it in software?$prompt_mat_qbv3_outliers_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_outliers_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_006$),
  ('mat-qbv3-outliers-007', $title_mat_qbv3_outliers_007$Outliers · Critical evaluation$title_mat_qbv3_outliers_007$, $prompt_mat_qbv3_outliers_007$Design a defensible workflow for handling an extreme laboratory measurement discovered during analysis.$prompt_mat_qbv3_outliers_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_outliers_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_007$),
  ('mat-qbv3-outliers-008', $title_mat_qbv3_outliers_008$Outliers · MSc/research extension$title_mat_qbv3_outliers_008$, $prompt_mat_qbv3_outliers_008$Why can classical Mahalanobis distance mask a cluster of multivariate outliers, and what is the role of robust covariance estimation?$prompt_mat_qbv3_outliers_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_outliers_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_outliers_008$)
on conflict (slug) do nothing;

-- ============================================================
-- PRIMARY CONCEPT MAPPINGS
-- ============================================================

with mappings(question_slug, concept_slug, concept_name) as (
  values
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-001
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-002
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-003
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-004
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-005
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-006
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-007
-- QBV3_CONCEPT_MAP mat-qbv3-arithmetic-mean-008
-- QBV3_CONCEPT_MAP mat-qbv3-median-001
-- QBV3_CONCEPT_MAP mat-qbv3-median-002
-- QBV3_CONCEPT_MAP mat-qbv3-median-003
-- QBV3_CONCEPT_MAP mat-qbv3-median-004
-- QBV3_CONCEPT_MAP mat-qbv3-median-005
-- QBV3_CONCEPT_MAP mat-qbv3-median-006
-- QBV3_CONCEPT_MAP mat-qbv3-median-007
-- QBV3_CONCEPT_MAP mat-qbv3-median-008
-- QBV3_CONCEPT_MAP mat-qbv3-variance-001
-- QBV3_CONCEPT_MAP mat-qbv3-variance-002
-- QBV3_CONCEPT_MAP mat-qbv3-variance-003
-- QBV3_CONCEPT_MAP mat-qbv3-variance-004
-- QBV3_CONCEPT_MAP mat-qbv3-variance-005
-- QBV3_CONCEPT_MAP mat-qbv3-variance-006
-- QBV3_CONCEPT_MAP mat-qbv3-variance-007
-- QBV3_CONCEPT_MAP mat-qbv3-variance-008
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-001
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-002
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-003
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-004
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-005
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-006
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-007
-- QBV3_CONCEPT_MAP mat-qbv3-standard-deviation-008
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-001
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-002
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-003
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-004
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-005
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-006
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-007
-- QBV3_CONCEPT_MAP mat-qbv3-interquartile-range-008
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-001
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-002
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-003
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-004
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-005
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-006
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-007
-- QBV3_CONCEPT_MAP mat-qbv3-skewness-008
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-001
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-002
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-003
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-004
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-005
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-006
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-007
-- QBV3_CONCEPT_MAP mat-qbv3-outliers-008
    ('mat-qbv3-arithmetic-mean-001', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-002', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-003', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-004', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-005', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-006', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-007', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-arithmetic-mean-008', 'arithmetic-mean', 'Arithmetic Mean'),
    ('mat-qbv3-median-001', 'median', 'Median'),
    ('mat-qbv3-median-002', 'median', 'Median'),
    ('mat-qbv3-median-003', 'median', 'Median'),
    ('mat-qbv3-median-004', 'median', 'Median'),
    ('mat-qbv3-median-005', 'median', 'Median'),
    ('mat-qbv3-median-006', 'median', 'Median'),
    ('mat-qbv3-median-007', 'median', 'Median'),
    ('mat-qbv3-median-008', 'median', 'Median'),
    ('mat-qbv3-variance-001', 'variance', 'Variance'),
    ('mat-qbv3-variance-002', 'variance', 'Variance'),
    ('mat-qbv3-variance-003', 'variance', 'Variance'),
    ('mat-qbv3-variance-004', 'variance', 'Variance'),
    ('mat-qbv3-variance-005', 'variance', 'Variance'),
    ('mat-qbv3-variance-006', 'variance', 'Variance'),
    ('mat-qbv3-variance-007', 'variance', 'Variance'),
    ('mat-qbv3-variance-008', 'variance', 'Variance'),
    ('mat-qbv3-standard-deviation-001', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-002', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-003', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-004', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-005', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-006', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-007', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-standard-deviation-008', 'standard-deviation', 'Standard Deviation'),
    ('mat-qbv3-interquartile-range-001', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-002', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-003', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-004', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-005', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-006', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-007', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-interquartile-range-008', 'interquartile-range', 'Interquartile Range'),
    ('mat-qbv3-skewness-001', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-002', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-003', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-004', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-005', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-006', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-007', 'skewness', 'Skewness'),
    ('mat-qbv3-skewness-008', 'skewness', 'Skewness'),
    ('mat-qbv3-outliers-001', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-002', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-003', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-004', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-005', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-006', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-007', 'outliers', 'Outliers'),
    ('mat-qbv3-outliers-008', 'outliers', 'Outliers')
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
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-arithmetic-mean-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-median-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-standard-deviation-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-interquartile-range-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-skewness-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-outliers-008
    ('mat-qbv3-arithmetic-mean-001', 'arithmetic-mean', 'Arithmetic Mean', 'understand'),
    ('mat-qbv3-arithmetic-mean-002', 'arithmetic-mean', 'Arithmetic Mean', 'understand'),
    ('mat-qbv3-arithmetic-mean-003', 'arithmetic-mean', 'Arithmetic Mean', 'apply'),
    ('mat-qbv3-arithmetic-mean-004', 'arithmetic-mean', 'Arithmetic Mean', 'analyse'),
    ('mat-qbv3-arithmetic-mean-005', 'arithmetic-mean', 'Arithmetic Mean', 'analyse'),
    ('mat-qbv3-arithmetic-mean-006', 'arithmetic-mean', 'Arithmetic Mean', 'apply'),
    ('mat-qbv3-arithmetic-mean-007', 'arithmetic-mean', 'Arithmetic Mean', 'evaluate'),
    ('mat-qbv3-arithmetic-mean-008', 'arithmetic-mean', 'Arithmetic Mean', 'evaluate'),
    ('mat-qbv3-median-001', 'median', 'Median', 'understand'),
    ('mat-qbv3-median-002', 'median', 'Median', 'understand'),
    ('mat-qbv3-median-003', 'median', 'Median', 'apply'),
    ('mat-qbv3-median-004', 'median', 'Median', 'analyse'),
    ('mat-qbv3-median-005', 'median', 'Median', 'analyse'),
    ('mat-qbv3-median-006', 'median', 'Median', 'apply'),
    ('mat-qbv3-median-007', 'median', 'Median', 'evaluate'),
    ('mat-qbv3-median-008', 'median', 'Median', 'evaluate'),
    ('mat-qbv3-variance-001', 'variance', 'Variance', 'understand'),
    ('mat-qbv3-variance-002', 'variance', 'Variance', 'understand'),
    ('mat-qbv3-variance-003', 'variance', 'Variance', 'apply'),
    ('mat-qbv3-variance-004', 'variance', 'Variance', 'analyse'),
    ('mat-qbv3-variance-005', 'variance', 'Variance', 'analyse'),
    ('mat-qbv3-variance-006', 'variance', 'Variance', 'apply'),
    ('mat-qbv3-variance-007', 'variance', 'Variance', 'evaluate'),
    ('mat-qbv3-variance-008', 'variance', 'Variance', 'evaluate'),
    ('mat-qbv3-standard-deviation-001', 'standard-deviation', 'Standard Deviation', 'understand'),
    ('mat-qbv3-standard-deviation-002', 'standard-deviation', 'Standard Deviation', 'understand'),
    ('mat-qbv3-standard-deviation-003', 'standard-deviation', 'Standard Deviation', 'apply'),
    ('mat-qbv3-standard-deviation-004', 'standard-deviation', 'Standard Deviation', 'analyse'),
    ('mat-qbv3-standard-deviation-005', 'standard-deviation', 'Standard Deviation', 'analyse'),
    ('mat-qbv3-standard-deviation-006', 'standard-deviation', 'Standard Deviation', 'apply'),
    ('mat-qbv3-standard-deviation-007', 'standard-deviation', 'Standard Deviation', 'evaluate'),
    ('mat-qbv3-standard-deviation-008', 'standard-deviation', 'Standard Deviation', 'evaluate'),
    ('mat-qbv3-interquartile-range-001', 'interquartile-range', 'Interquartile Range', 'understand'),
    ('mat-qbv3-interquartile-range-002', 'interquartile-range', 'Interquartile Range', 'understand'),
    ('mat-qbv3-interquartile-range-003', 'interquartile-range', 'Interquartile Range', 'apply'),
    ('mat-qbv3-interquartile-range-004', 'interquartile-range', 'Interquartile Range', 'analyse'),
    ('mat-qbv3-interquartile-range-005', 'interquartile-range', 'Interquartile Range', 'analyse'),
    ('mat-qbv3-interquartile-range-006', 'interquartile-range', 'Interquartile Range', 'apply'),
    ('mat-qbv3-interquartile-range-007', 'interquartile-range', 'Interquartile Range', 'evaluate'),
    ('mat-qbv3-interquartile-range-008', 'interquartile-range', 'Interquartile Range', 'evaluate'),
    ('mat-qbv3-skewness-001', 'skewness', 'Skewness', 'understand'),
    ('mat-qbv3-skewness-002', 'skewness', 'Skewness', 'understand'),
    ('mat-qbv3-skewness-003', 'skewness', 'Skewness', 'apply'),
    ('mat-qbv3-skewness-004', 'skewness', 'Skewness', 'analyse'),
    ('mat-qbv3-skewness-005', 'skewness', 'Skewness', 'analyse'),
    ('mat-qbv3-skewness-006', 'skewness', 'Skewness', 'apply'),
    ('mat-qbv3-skewness-007', 'skewness', 'Skewness', 'evaluate'),
    ('mat-qbv3-skewness-008', 'skewness', 'Skewness', 'evaluate'),
    ('mat-qbv3-outliers-001', 'outliers', 'Outliers', 'understand'),
    ('mat-qbv3-outliers-002', 'outliers', 'Outliers', 'understand'),
    ('mat-qbv3-outliers-003', 'outliers', 'Outliers', 'apply'),
    ('mat-qbv3-outliers-004', 'outliers', 'Outliers', 'analyse'),
    ('mat-qbv3-outliers-005', 'outliers', 'Outliers', 'analyse'),
    ('mat-qbv3-outliers-006', 'outliers', 'Outliers', 'apply'),
    ('mat-qbv3-outliers-007', 'outliers', 'Outliers', 'evaluate'),
    ('mat-qbv3-outliers-008', 'outliers', 'Outliers', 'evaluate')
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
-- QBV3_OPTION mat-qbv3-arithmetic-mean-001 A
-- QBV3_OPTION mat-qbv3-arithmetic-mean-001 B
-- QBV3_OPTION mat-qbv3-arithmetic-mean-001 C
-- QBV3_OPTION mat-qbv3-arithmetic-mean-001 D
-- QBV3_OPTION mat-qbv3-median-001 A
-- QBV3_OPTION mat-qbv3-median-001 B
-- QBV3_OPTION mat-qbv3-median-001 C
-- QBV3_OPTION mat-qbv3-median-001 D
-- QBV3_OPTION mat-qbv3-variance-001 A
-- QBV3_OPTION mat-qbv3-variance-001 B
-- QBV3_OPTION mat-qbv3-variance-001 C
-- QBV3_OPTION mat-qbv3-variance-001 D
-- QBV3_OPTION mat-qbv3-standard-deviation-001 A
-- QBV3_OPTION mat-qbv3-standard-deviation-001 B
-- QBV3_OPTION mat-qbv3-standard-deviation-001 C
-- QBV3_OPTION mat-qbv3-standard-deviation-001 D
-- QBV3_OPTION mat-qbv3-interquartile-range-001 A
-- QBV3_OPTION mat-qbv3-interquartile-range-001 B
-- QBV3_OPTION mat-qbv3-interquartile-range-001 C
-- QBV3_OPTION mat-qbv3-interquartile-range-001 D
-- QBV3_OPTION mat-qbv3-skewness-001 A
-- QBV3_OPTION mat-qbv3-skewness-001 B
-- QBV3_OPTION mat-qbv3-skewness-001 C
-- QBV3_OPTION mat-qbv3-skewness-001 D
-- QBV3_OPTION mat-qbv3-outliers-001 A
-- QBV3_OPTION mat-qbv3-outliers-001 B
-- QBV3_OPTION mat-qbv3-outliers-001 C
-- QBV3_OPTION mat-qbv3-outliers-001 D
    ('mat-qbv3-arithmetic-mean-001', 'A', $opt_mat_qbv3_arithmetic_mean_001_A$It minimises the sum of absolute deviations.$opt_mat_qbv3_arithmetic_mean_001_A$, false, $opexp_mat_qbv3_arithmetic_mean_001_A$Incorrect. Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination. The option `It minimises the sum of absolute deviations.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_arithmetic_mean_001_A$, 10),
    ('mat-qbv3-arithmetic-mean-001', 'B', $opt_mat_qbv3_arithmetic_mean_001_B$It minimises the sum of squared deviations.$opt_mat_qbv3_arithmetic_mean_001_B$, true, $opexp_mat_qbv3_arithmetic_mean_001_B$Correct. The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_arithmetic_mean_001_B$, 20),
    ('mat-qbv3-arithmetic-mean-001', 'C', $opt_mat_qbv3_arithmetic_mean_001_C$It is always equal to an observed value.$opt_mat_qbv3_arithmetic_mean_001_C$, false, $opexp_mat_qbv3_arithmetic_mean_001_C$Incorrect. Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination. The option `It is always equal to an observed value.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_arithmetic_mean_001_C$, 30),
    ('mat-qbv3-arithmetic-mean-001', 'D', $opt_mat_qbv3_arithmetic_mean_001_D$It is unaffected by arbitrarily large outliers.$opt_mat_qbv3_arithmetic_mean_001_D$, false, $opexp_mat_qbv3_arithmetic_mean_001_D$Incorrect. Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination. The option `It is unaffected by arbitrarily large outliers.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_arithmetic_mean_001_D$, 40),
    ('mat-qbv3-median-001', 'A', $opt_mat_qbv3_median_001_A$It uniquely minimises squared-error loss.$opt_mat_qbv3_median_001_A$, false, $opexp_mat_qbv3_median_001_A$Incorrect. Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes. The option `It uniquely minimises squared-error loss.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_median_001_A$, 10),
    ('mat-qbv3-median-001', 'B', $opt_mat_qbv3_median_001_B$It must always be one of the observed values, even for even sample size.$opt_mat_qbv3_median_001_B$, false, $opexp_mat_qbv3_median_001_B$Incorrect. Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes. The option `It must always be one of the observed values, even for even sample size.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_median_001_B$, 20),
    ('mat-qbv3-median-001', 'C', $opt_mat_qbv3_median_001_C$Any sample median minimises the sum of absolute deviations.$opt_mat_qbv3_median_001_C$, true, $opexp_mat_qbv3_median_001_C$Correct. The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_median_001_C$, 30),
    ('mat-qbv3-median-001', 'D', $opt_mat_qbv3_median_001_D$One extreme observation can move it arbitrarily far in any sample.$opt_mat_qbv3_median_001_D$, false, $opexp_mat_qbv3_median_001_D$Incorrect. Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes. The option `One extreme observation can move it arbitrarily far in any sample.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_median_001_D$, 40),
    ('mat-qbv3-variance-001', 'A', $opt_mat_qbv3_variance_001_A$Var(aX+b)=a Var(X)+b$opt_mat_qbv3_variance_001_A$, false, $opexp_mat_qbv3_variance_001_A$Incorrect. Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions. The option `Var(aX+b)=a Var(X)+b` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_variance_001_A$, 10),
    ('mat-qbv3-variance-001', 'B', $opt_mat_qbv3_variance_001_B$Var(aX+b)=a^2 Var(X)$opt_mat_qbv3_variance_001_B$, true, $opexp_mat_qbv3_variance_001_B$Correct. Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_variance_001_B$, 20),
    ('mat-qbv3-variance-001', 'C', $opt_mat_qbv3_variance_001_C$Var(aX+b)=Var(X)+b^2$opt_mat_qbv3_variance_001_C$, false, $opexp_mat_qbv3_variance_001_C$Incorrect. Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions. The option `Var(aX+b)=Var(X)+b^2` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_variance_001_C$, 30),
    ('mat-qbv3-variance-001', 'D', $opt_mat_qbv3_variance_001_D$Var(aX+b)=|a| Var(X)$opt_mat_qbv3_variance_001_D$, false, $opexp_mat_qbv3_variance_001_D$Incorrect. Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions. The option `Var(aX+b)=|a| Var(X)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_variance_001_D$, 40),
    ('mat-qbv3-standard-deviation-001', 'A', $opt_mat_qbv3_standard_deviation_001_A$Adding 100 to every observation increases the standard deviation by 100.$opt_mat_qbv3_standard_deviation_001_A$, false, $opexp_mat_qbv3_standard_deviation_001_A$Incorrect. SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal. The option `Adding 100 to every observation increases the standard deviation by 100.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_standard_deviation_001_A$, 10),
    ('mat-qbv3-standard-deviation-001', 'B', $opt_mat_qbv3_standard_deviation_001_B$Multiplying every observation by 3 multiplies the standard deviation by 9.$opt_mat_qbv3_standard_deviation_001_B$, false, $opexp_mat_qbv3_standard_deviation_001_B$Incorrect. SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal. The option `Multiplying every observation by 3 multiplies the standard deviation by 9.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_standard_deviation_001_B$, 20),
    ('mat-qbv3-standard-deviation-001', 'C', $opt_mat_qbv3_standard_deviation_001_C$The standard deviation and standard error are interchangeable terms.$opt_mat_qbv3_standard_deviation_001_C$, false, $opexp_mat_qbv3_standard_deviation_001_C$Incorrect. SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal. The option `The standard deviation and standard error are interchangeable terms.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_standard_deviation_001_C$, 30),
    ('mat-qbv3-standard-deviation-001', 'D', $opt_mat_qbv3_standard_deviation_001_D$Multiplying every observation by -3 multiplies the standard deviation by 3.$opt_mat_qbv3_standard_deviation_001_D$, true, $opexp_mat_qbv3_standard_deviation_001_D$Correct. Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_standard_deviation_001_D$, 40),
    ('mat-qbv3-interquartile-range-001', 'A', $opt_mat_qbv3_interquartile_range_001_A$It is the distance from the minimum to maximum.$opt_mat_qbv3_interquartile_range_001_A$, false, $opexp_mat_qbv3_interquartile_range_001_A$Incorrect. IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions. The option `It is the distance from the minimum to maximum.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_interquartile_range_001_A$, 10),
    ('mat-qbv3-interquartile-range-001', 'B', $opt_mat_qbv3_interquartile_range_001_B$One arbitrarily large upper-tail value will always make the IQR arbitrarily large.$opt_mat_qbv3_interquartile_range_001_B$, false, $opexp_mat_qbv3_interquartile_range_001_B$Incorrect. IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions. The option `One arbitrarily large upper-tail value will always make the IQR arbitrarily large.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_interquartile_range_001_B$, 20),
    ('mat-qbv3-interquartile-range-001', 'C', $opt_mat_qbv3_interquartile_range_001_C$It equals Q3 minus Q1 and describes the width of the middle half of the distribution.$opt_mat_qbv3_interquartile_range_001_C$, true, $opexp_mat_qbv3_interquartile_range_001_C$Correct. The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_interquartile_range_001_C$, 30),
    ('mat-qbv3-interquartile-range-001', 'D', $opt_mat_qbv3_interquartile_range_001_D$It is identical across all sample quantile conventions.$opt_mat_qbv3_interquartile_range_001_D$, false, $opexp_mat_qbv3_interquartile_range_001_D$Incorrect. IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions. The option `It is identical across all sample quantile conventions.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_interquartile_range_001_D$, 40),
    ('mat-qbv3-skewness-001', 'A', $opt_mat_qbv3_skewness_001_A$Zero third-moment skewness guarantees a symmetric distribution.$opt_mat_qbv3_skewness_001_A$, false, $opexp_mat_qbv3_skewness_001_A$Incorrect. Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem. The option `Zero third-moment skewness guarantees a symmetric distribution.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_skewness_001_A$, 10),
    ('mat-qbv3-skewness-001', 'B', $opt_mat_qbv3_skewness_001_B$Every right-skewed distribution must have mean greater than median.$opt_mat_qbv3_skewness_001_B$, false, $opexp_mat_qbv3_skewness_001_B$Incorrect. Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem. The option `Every right-skewed distribution must have mean greater than median.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_skewness_001_B$, 20),
    ('mat-qbv3-skewness-001', 'C', $opt_mat_qbv3_skewness_001_C$A symmetric distribution with an existing third moment has zero third central moment.$opt_mat_qbv3_skewness_001_C$, true, $opexp_mat_qbv3_skewness_001_C$Correct. Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_skewness_001_C$, 30),
    ('mat-qbv3-skewness-001', 'D', $opt_mat_qbv3_skewness_001_D$Skewness is unaffected by extreme observations.$opt_mat_qbv3_skewness_001_D$, false, $opexp_mat_qbv3_skewness_001_D$Incorrect. Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem. The option `Skewness is unaffected by extreme observations.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_skewness_001_D$, 40),
    ('mat-qbv3-outliers-001', 'A', $opt_mat_qbv3_outliers_001_A$Leverage measures unusual outcome values; residual measures unusual predictors.$opt_mat_qbv3_outliers_001_A$, false, $opexp_mat_qbv3_outliers_001_A$Incorrect. Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules. The option `Leverage measures unusual outcome values; residual measures unusual predictors.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_outliers_001_A$, 10),
    ('mat-qbv3-outliers-001', 'B', $opt_mat_qbv3_outliers_001_B$Leverage reflects an unusual predictor configuration, whereas a residual reflects outcome deviation from fitted value.$opt_mat_qbv3_outliers_001_B$, true, $opexp_mat_qbv3_outliers_001_B$Correct. An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_outliers_001_B$, 20),
    ('mat-qbv3-outliers-001', 'C', $opt_mat_qbv3_outliers_001_C$They are identical statistics.$opt_mat_qbv3_outliers_001_C$, false, $opexp_mat_qbv3_outliers_001_C$Incorrect. Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules. The option `They are identical statistics.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_outliers_001_C$, 30),
    ('mat-qbv3-outliers-001', 'D', $opt_mat_qbv3_outliers_001_D$High leverage always implies a large residual.$opt_mat_qbv3_outliers_001_D$, false, $opexp_mat_qbv3_outliers_001_D$Incorrect. Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules. The option `High leverage always implies a large residual.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_outliers_001_D$, 40)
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
-- QBV3_HINT mat-qbv3-arithmetic-mean-001 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-001 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-002 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-002 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-003 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-003 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-004 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-004 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-005 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-005 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-006 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-006 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-007 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-007 2
-- QBV3_HINT mat-qbv3-arithmetic-mean-008 1
-- QBV3_HINT mat-qbv3-arithmetic-mean-008 2
-- QBV3_HINT mat-qbv3-median-001 1
-- QBV3_HINT mat-qbv3-median-001 2
-- QBV3_HINT mat-qbv3-median-002 1
-- QBV3_HINT mat-qbv3-median-002 2
-- QBV3_HINT mat-qbv3-median-003 1
-- QBV3_HINT mat-qbv3-median-003 2
-- QBV3_HINT mat-qbv3-median-004 1
-- QBV3_HINT mat-qbv3-median-004 2
-- QBV3_HINT mat-qbv3-median-005 1
-- QBV3_HINT mat-qbv3-median-005 2
-- QBV3_HINT mat-qbv3-median-006 1
-- QBV3_HINT mat-qbv3-median-006 2
-- QBV3_HINT mat-qbv3-median-007 1
-- QBV3_HINT mat-qbv3-median-007 2
-- QBV3_HINT mat-qbv3-median-008 1
-- QBV3_HINT mat-qbv3-median-008 2
-- QBV3_HINT mat-qbv3-variance-001 1
-- QBV3_HINT mat-qbv3-variance-001 2
-- QBV3_HINT mat-qbv3-variance-002 1
-- QBV3_HINT mat-qbv3-variance-002 2
-- QBV3_HINT mat-qbv3-variance-003 1
-- QBV3_HINT mat-qbv3-variance-003 2
-- QBV3_HINT mat-qbv3-variance-004 1
-- QBV3_HINT mat-qbv3-variance-004 2
-- QBV3_HINT mat-qbv3-variance-005 1
-- QBV3_HINT mat-qbv3-variance-005 2
-- QBV3_HINT mat-qbv3-variance-006 1
-- QBV3_HINT mat-qbv3-variance-006 2
-- QBV3_HINT mat-qbv3-variance-007 1
-- QBV3_HINT mat-qbv3-variance-007 2
-- QBV3_HINT mat-qbv3-variance-008 1
-- QBV3_HINT mat-qbv3-variance-008 2
-- QBV3_HINT mat-qbv3-standard-deviation-001 1
-- QBV3_HINT mat-qbv3-standard-deviation-001 2
-- QBV3_HINT mat-qbv3-standard-deviation-002 1
-- QBV3_HINT mat-qbv3-standard-deviation-002 2
-- QBV3_HINT mat-qbv3-standard-deviation-003 1
-- QBV3_HINT mat-qbv3-standard-deviation-003 2
-- QBV3_HINT mat-qbv3-standard-deviation-004 1
-- QBV3_HINT mat-qbv3-standard-deviation-004 2
-- QBV3_HINT mat-qbv3-standard-deviation-005 1
-- QBV3_HINT mat-qbv3-standard-deviation-005 2
-- QBV3_HINT mat-qbv3-standard-deviation-006 1
-- QBV3_HINT mat-qbv3-standard-deviation-006 2
-- QBV3_HINT mat-qbv3-standard-deviation-007 1
-- QBV3_HINT mat-qbv3-standard-deviation-007 2
-- QBV3_HINT mat-qbv3-standard-deviation-008 1
-- QBV3_HINT mat-qbv3-standard-deviation-008 2
-- QBV3_HINT mat-qbv3-interquartile-range-001 1
-- QBV3_HINT mat-qbv3-interquartile-range-001 2
-- QBV3_HINT mat-qbv3-interquartile-range-002 1
-- QBV3_HINT mat-qbv3-interquartile-range-002 2
-- QBV3_HINT mat-qbv3-interquartile-range-003 1
-- QBV3_HINT mat-qbv3-interquartile-range-003 2
-- QBV3_HINT mat-qbv3-interquartile-range-004 1
-- QBV3_HINT mat-qbv3-interquartile-range-004 2
-- QBV3_HINT mat-qbv3-interquartile-range-005 1
-- QBV3_HINT mat-qbv3-interquartile-range-005 2
-- QBV3_HINT mat-qbv3-interquartile-range-006 1
-- QBV3_HINT mat-qbv3-interquartile-range-006 2
-- QBV3_HINT mat-qbv3-interquartile-range-007 1
-- QBV3_HINT mat-qbv3-interquartile-range-007 2
-- QBV3_HINT mat-qbv3-interquartile-range-008 1
-- QBV3_HINT mat-qbv3-interquartile-range-008 2
-- QBV3_HINT mat-qbv3-skewness-001 1
-- QBV3_HINT mat-qbv3-skewness-001 2
-- QBV3_HINT mat-qbv3-skewness-002 1
-- QBV3_HINT mat-qbv3-skewness-002 2
-- QBV3_HINT mat-qbv3-skewness-003 1
-- QBV3_HINT mat-qbv3-skewness-003 2
-- QBV3_HINT mat-qbv3-skewness-004 1
-- QBV3_HINT mat-qbv3-skewness-004 2
-- QBV3_HINT mat-qbv3-skewness-005 1
-- QBV3_HINT mat-qbv3-skewness-005 2
-- QBV3_HINT mat-qbv3-skewness-006 1
-- QBV3_HINT mat-qbv3-skewness-006 2
-- QBV3_HINT mat-qbv3-skewness-007 1
-- QBV3_HINT mat-qbv3-skewness-007 2
-- QBV3_HINT mat-qbv3-skewness-008 1
-- QBV3_HINT mat-qbv3-skewness-008 2
-- QBV3_HINT mat-qbv3-outliers-001 1
-- QBV3_HINT mat-qbv3-outliers-001 2
-- QBV3_HINT mat-qbv3-outliers-002 1
-- QBV3_HINT mat-qbv3-outliers-002 2
-- QBV3_HINT mat-qbv3-outliers-003 1
-- QBV3_HINT mat-qbv3-outliers-003 2
-- QBV3_HINT mat-qbv3-outliers-004 1
-- QBV3_HINT mat-qbv3-outliers-004 2
-- QBV3_HINT mat-qbv3-outliers-005 1
-- QBV3_HINT mat-qbv3-outliers-005 2
-- QBV3_HINT mat-qbv3-outliers-006 1
-- QBV3_HINT mat-qbv3-outliers-006 2
-- QBV3_HINT mat-qbv3-outliers-007 1
-- QBV3_HINT mat-qbv3-outliers-007 2
-- QBV3_HINT mat-qbv3-outliers-008 1
-- QBV3_HINT mat-qbv3-outliers-008 2
    ('mat-qbv3-arithmetic-mean-001', $hint_mat_qbv3_arithmetic_mean_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_arithmetic_mean_001_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-001', $hint_mat_qbv3_arithmetic_mean_001_2$Use this governing idea: The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.$hint_mat_qbv3_arithmetic_mean_001_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-002', $hint_mat_qbv3_arithmetic_mean_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_arithmetic_mean_002_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-002', $hint_mat_qbv3_arithmetic_mean_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.$hint_mat_qbv3_arithmetic_mean_002_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-003', $hint_mat_qbv3_arithmetic_mean_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_arithmetic_mean_003_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-003', $hint_mat_qbv3_arithmetic_mean_003_2$Use the principle: The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.$hint_mat_qbv3_arithmetic_mean_003_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-004', $hint_mat_qbv3_arithmetic_mean_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_arithmetic_mean_004_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-004', $hint_mat_qbv3_arithmetic_mean_004_2$Compare the case with this distinction: Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.$hint_mat_qbv3_arithmetic_mean_004_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-005', $hint_mat_qbv3_arithmetic_mean_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_arithmetic_mean_005_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-005', $hint_mat_qbv3_arithmetic_mean_005_2$The derivation should remain consistent with: The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.$hint_mat_qbv3_arithmetic_mean_005_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-006', $hint_mat_qbv3_arithmetic_mean_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_arithmetic_mean_006_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-006', $hint_mat_qbv3_arithmetic_mean_006_2$Check whether the code respects this principle: The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.$hint_mat_qbv3_arithmetic_mean_006_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-007', $hint_mat_qbv3_arithmetic_mean_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_arithmetic_mean_007_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-007', $hint_mat_qbv3_arithmetic_mean_007_2$A strong critique should use this contrast: Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.$hint_mat_qbv3_arithmetic_mean_007_2$, 2, 20),
    ('mat-qbv3-arithmetic-mean-008', $hint_mat_qbv3_arithmetic_mean_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_arithmetic_mean_008_1$, 1, 10),
    ('mat-qbv3-arithmetic-mean-008', $hint_mat_qbv3_arithmetic_mean_008_2$Keep the advanced argument anchored to: The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.$hint_mat_qbv3_arithmetic_mean_008_2$, 2, 20),
    ('mat-qbv3-median-001', $hint_mat_qbv3_median_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_median_001_1$, 1, 10),
    ('mat-qbv3-median-001', $hint_mat_qbv3_median_001_2$Use this governing idea: The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.$hint_mat_qbv3_median_001_2$, 2, 20),
    ('mat-qbv3-median-002', $hint_mat_qbv3_median_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_median_002_1$, 1, 10),
    ('mat-qbv3-median-002', $hint_mat_qbv3_median_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.$hint_mat_qbv3_median_002_2$, 2, 20),
    ('mat-qbv3-median-003', $hint_mat_qbv3_median_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_median_003_1$, 1, 10),
    ('mat-qbv3-median-003', $hint_mat_qbv3_median_003_2$Use the principle: The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.$hint_mat_qbv3_median_003_2$, 2, 20),
    ('mat-qbv3-median-004', $hint_mat_qbv3_median_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_median_004_1$, 1, 10),
    ('mat-qbv3-median-004', $hint_mat_qbv3_median_004_2$Compare the case with this distinction: Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.$hint_mat_qbv3_median_004_2$, 2, 20),
    ('mat-qbv3-median-005', $hint_mat_qbv3_median_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_median_005_1$, 1, 10),
    ('mat-qbv3-median-005', $hint_mat_qbv3_median_005_2$The derivation should remain consistent with: The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.$hint_mat_qbv3_median_005_2$, 2, 20),
    ('mat-qbv3-median-006', $hint_mat_qbv3_median_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_median_006_1$, 1, 10),
    ('mat-qbv3-median-006', $hint_mat_qbv3_median_006_2$Check whether the code respects this principle: The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.$hint_mat_qbv3_median_006_2$, 2, 20),
    ('mat-qbv3-median-007', $hint_mat_qbv3_median_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_median_007_1$, 1, 10),
    ('mat-qbv3-median-007', $hint_mat_qbv3_median_007_2$A strong critique should use this contrast: Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.$hint_mat_qbv3_median_007_2$, 2, 20),
    ('mat-qbv3-median-008', $hint_mat_qbv3_median_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_median_008_1$, 1, 10),
    ('mat-qbv3-median-008', $hint_mat_qbv3_median_008_2$Keep the advanced argument anchored to: The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.$hint_mat_qbv3_median_008_2$, 2, 20),
    ('mat-qbv3-variance-001', $hint_mat_qbv3_variance_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_variance_001_1$, 1, 10),
    ('mat-qbv3-variance-001', $hint_mat_qbv3_variance_001_2$Use this governing idea: Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.$hint_mat_qbv3_variance_001_2$, 2, 20),
    ('mat-qbv3-variance-002', $hint_mat_qbv3_variance_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_variance_002_1$, 1, 10),
    ('mat-qbv3-variance-002', $hint_mat_qbv3_variance_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.$hint_mat_qbv3_variance_002_2$, 2, 20),
    ('mat-qbv3-variance-003', $hint_mat_qbv3_variance_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_variance_003_1$, 1, 10),
    ('mat-qbv3-variance-003', $hint_mat_qbv3_variance_003_2$Use the principle: Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.$hint_mat_qbv3_variance_003_2$, 2, 20),
    ('mat-qbv3-variance-004', $hint_mat_qbv3_variance_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_variance_004_1$, 1, 10),
    ('mat-qbv3-variance-004', $hint_mat_qbv3_variance_004_2$Compare the case with this distinction: Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.$hint_mat_qbv3_variance_004_2$, 2, 20),
    ('mat-qbv3-variance-005', $hint_mat_qbv3_variance_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_variance_005_1$, 1, 10),
    ('mat-qbv3-variance-005', $hint_mat_qbv3_variance_005_2$The derivation should remain consistent with: Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.$hint_mat_qbv3_variance_005_2$, 2, 20),
    ('mat-qbv3-variance-006', $hint_mat_qbv3_variance_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_variance_006_1$, 1, 10),
    ('mat-qbv3-variance-006', $hint_mat_qbv3_variance_006_2$Check whether the code respects this principle: Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.$hint_mat_qbv3_variance_006_2$, 2, 20),
    ('mat-qbv3-variance-007', $hint_mat_qbv3_variance_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_variance_007_1$, 1, 10),
    ('mat-qbv3-variance-007', $hint_mat_qbv3_variance_007_2$A strong critique should use this contrast: Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.$hint_mat_qbv3_variance_007_2$, 2, 20),
    ('mat-qbv3-variance-008', $hint_mat_qbv3_variance_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_variance_008_1$, 1, 10),
    ('mat-qbv3-variance-008', $hint_mat_qbv3_variance_008_2$Keep the advanced argument anchored to: Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.$hint_mat_qbv3_variance_008_2$, 2, 20),
    ('mat-qbv3-standard-deviation-001', $hint_mat_qbv3_standard_deviation_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_standard_deviation_001_1$, 1, 10),
    ('mat-qbv3-standard-deviation-001', $hint_mat_qbv3_standard_deviation_001_2$Use this governing idea: Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.$hint_mat_qbv3_standard_deviation_001_2$, 2, 20),
    ('mat-qbv3-standard-deviation-002', $hint_mat_qbv3_standard_deviation_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_standard_deviation_002_1$, 1, 10),
    ('mat-qbv3-standard-deviation-002', $hint_mat_qbv3_standard_deviation_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.$hint_mat_qbv3_standard_deviation_002_2$, 2, 20),
    ('mat-qbv3-standard-deviation-003', $hint_mat_qbv3_standard_deviation_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_standard_deviation_003_1$, 1, 10),
    ('mat-qbv3-standard-deviation-003', $hint_mat_qbv3_standard_deviation_003_2$Use the principle: Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.$hint_mat_qbv3_standard_deviation_003_2$, 2, 20),
    ('mat-qbv3-standard-deviation-004', $hint_mat_qbv3_standard_deviation_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_standard_deviation_004_1$, 1, 10),
    ('mat-qbv3-standard-deviation-004', $hint_mat_qbv3_standard_deviation_004_2$Compare the case with this distinction: SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.$hint_mat_qbv3_standard_deviation_004_2$, 2, 20),
    ('mat-qbv3-standard-deviation-005', $hint_mat_qbv3_standard_deviation_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_standard_deviation_005_1$, 1, 10),
    ('mat-qbv3-standard-deviation-005', $hint_mat_qbv3_standard_deviation_005_2$The derivation should remain consistent with: Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.$hint_mat_qbv3_standard_deviation_005_2$, 2, 20),
    ('mat-qbv3-standard-deviation-006', $hint_mat_qbv3_standard_deviation_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_standard_deviation_006_1$, 1, 10),
    ('mat-qbv3-standard-deviation-006', $hint_mat_qbv3_standard_deviation_006_2$Check whether the code respects this principle: Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.$hint_mat_qbv3_standard_deviation_006_2$, 2, 20),
    ('mat-qbv3-standard-deviation-007', $hint_mat_qbv3_standard_deviation_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_standard_deviation_007_1$, 1, 10),
    ('mat-qbv3-standard-deviation-007', $hint_mat_qbv3_standard_deviation_007_2$A strong critique should use this contrast: SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.$hint_mat_qbv3_standard_deviation_007_2$, 2, 20),
    ('mat-qbv3-standard-deviation-008', $hint_mat_qbv3_standard_deviation_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_standard_deviation_008_1$, 1, 10),
    ('mat-qbv3-standard-deviation-008', $hint_mat_qbv3_standard_deviation_008_2$Keep the advanced argument anchored to: Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.$hint_mat_qbv3_standard_deviation_008_2$, 2, 20),
    ('mat-qbv3-interquartile-range-001', $hint_mat_qbv3_interquartile_range_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_interquartile_range_001_1$, 1, 10),
    ('mat-qbv3-interquartile-range-001', $hint_mat_qbv3_interquartile_range_001_2$Use this governing idea: The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.$hint_mat_qbv3_interquartile_range_001_2$, 2, 20),
    ('mat-qbv3-interquartile-range-002', $hint_mat_qbv3_interquartile_range_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_interquartile_range_002_1$, 1, 10),
    ('mat-qbv3-interquartile-range-002', $hint_mat_qbv3_interquartile_range_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.$hint_mat_qbv3_interquartile_range_002_2$, 2, 20),
    ('mat-qbv3-interquartile-range-003', $hint_mat_qbv3_interquartile_range_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_interquartile_range_003_1$, 1, 10),
    ('mat-qbv3-interquartile-range-003', $hint_mat_qbv3_interquartile_range_003_2$Use the principle: The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.$hint_mat_qbv3_interquartile_range_003_2$, 2, 20),
    ('mat-qbv3-interquartile-range-004', $hint_mat_qbv3_interquartile_range_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_interquartile_range_004_1$, 1, 10),
    ('mat-qbv3-interquartile-range-004', $hint_mat_qbv3_interquartile_range_004_2$Compare the case with this distinction: IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.$hint_mat_qbv3_interquartile_range_004_2$, 2, 20),
    ('mat-qbv3-interquartile-range-005', $hint_mat_qbv3_interquartile_range_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_interquartile_range_005_1$, 1, 10),
    ('mat-qbv3-interquartile-range-005', $hint_mat_qbv3_interquartile_range_005_2$The derivation should remain consistent with: The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.$hint_mat_qbv3_interquartile_range_005_2$, 2, 20),
    ('mat-qbv3-interquartile-range-006', $hint_mat_qbv3_interquartile_range_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_interquartile_range_006_1$, 1, 10),
    ('mat-qbv3-interquartile-range-006', $hint_mat_qbv3_interquartile_range_006_2$Check whether the code respects this principle: The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.$hint_mat_qbv3_interquartile_range_006_2$, 2, 20),
    ('mat-qbv3-interquartile-range-007', $hint_mat_qbv3_interquartile_range_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_interquartile_range_007_1$, 1, 10),
    ('mat-qbv3-interquartile-range-007', $hint_mat_qbv3_interquartile_range_007_2$A strong critique should use this contrast: IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.$hint_mat_qbv3_interquartile_range_007_2$, 2, 20),
    ('mat-qbv3-interquartile-range-008', $hint_mat_qbv3_interquartile_range_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_interquartile_range_008_1$, 1, 10),
    ('mat-qbv3-interquartile-range-008', $hint_mat_qbv3_interquartile_range_008_2$Keep the advanced argument anchored to: The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.$hint_mat_qbv3_interquartile_range_008_2$, 2, 20),
    ('mat-qbv3-skewness-001', $hint_mat_qbv3_skewness_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_skewness_001_1$, 1, 10),
    ('mat-qbv3-skewness-001', $hint_mat_qbv3_skewness_001_2$Use this governing idea: Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.$hint_mat_qbv3_skewness_001_2$, 2, 20),
    ('mat-qbv3-skewness-002', $hint_mat_qbv3_skewness_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_skewness_002_1$, 1, 10),
    ('mat-qbv3-skewness-002', $hint_mat_qbv3_skewness_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.$hint_mat_qbv3_skewness_002_2$, 2, 20),
    ('mat-qbv3-skewness-003', $hint_mat_qbv3_skewness_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_skewness_003_1$, 1, 10),
    ('mat-qbv3-skewness-003', $hint_mat_qbv3_skewness_003_2$Use the principle: Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.$hint_mat_qbv3_skewness_003_2$, 2, 20),
    ('mat-qbv3-skewness-004', $hint_mat_qbv3_skewness_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_skewness_004_1$, 1, 10),
    ('mat-qbv3-skewness-004', $hint_mat_qbv3_skewness_004_2$Compare the case with this distinction: Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.$hint_mat_qbv3_skewness_004_2$, 2, 20),
    ('mat-qbv3-skewness-005', $hint_mat_qbv3_skewness_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_skewness_005_1$, 1, 10),
    ('mat-qbv3-skewness-005', $hint_mat_qbv3_skewness_005_2$The derivation should remain consistent with: Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.$hint_mat_qbv3_skewness_005_2$, 2, 20),
    ('mat-qbv3-skewness-006', $hint_mat_qbv3_skewness_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_skewness_006_1$, 1, 10),
    ('mat-qbv3-skewness-006', $hint_mat_qbv3_skewness_006_2$Check whether the code respects this principle: Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.$hint_mat_qbv3_skewness_006_2$, 2, 20),
    ('mat-qbv3-skewness-007', $hint_mat_qbv3_skewness_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_skewness_007_1$, 1, 10),
    ('mat-qbv3-skewness-007', $hint_mat_qbv3_skewness_007_2$A strong critique should use this contrast: Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.$hint_mat_qbv3_skewness_007_2$, 2, 20),
    ('mat-qbv3-skewness-008', $hint_mat_qbv3_skewness_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_skewness_008_1$, 1, 10),
    ('mat-qbv3-skewness-008', $hint_mat_qbv3_skewness_008_2$Keep the advanced argument anchored to: Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.$hint_mat_qbv3_skewness_008_2$, 2, 20),
    ('mat-qbv3-outliers-001', $hint_mat_qbv3_outliers_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_outliers_001_1$, 1, 10),
    ('mat-qbv3-outliers-001', $hint_mat_qbv3_outliers_001_2$Use this governing idea: An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.$hint_mat_qbv3_outliers_001_2$, 2, 20),
    ('mat-qbv3-outliers-002', $hint_mat_qbv3_outliers_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_outliers_002_1$, 1, 10),
    ('mat-qbv3-outliers-002', $hint_mat_qbv3_outliers_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.$hint_mat_qbv3_outliers_002_2$, 2, 20),
    ('mat-qbv3-outliers-003', $hint_mat_qbv3_outliers_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_outliers_003_1$, 1, 10),
    ('mat-qbv3-outliers-003', $hint_mat_qbv3_outliers_003_2$Use the principle: An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.$hint_mat_qbv3_outliers_003_2$, 2, 20),
    ('mat-qbv3-outliers-004', $hint_mat_qbv3_outliers_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_outliers_004_1$, 1, 10),
    ('mat-qbv3-outliers-004', $hint_mat_qbv3_outliers_004_2$Compare the case with this distinction: Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.$hint_mat_qbv3_outliers_004_2$, 2, 20),
    ('mat-qbv3-outliers-005', $hint_mat_qbv3_outliers_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_outliers_005_1$, 1, 10),
    ('mat-qbv3-outliers-005', $hint_mat_qbv3_outliers_005_2$The derivation should remain consistent with: An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.$hint_mat_qbv3_outliers_005_2$, 2, 20),
    ('mat-qbv3-outliers-006', $hint_mat_qbv3_outliers_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_outliers_006_1$, 1, 10),
    ('mat-qbv3-outliers-006', $hint_mat_qbv3_outliers_006_2$Check whether the code respects this principle: An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.$hint_mat_qbv3_outliers_006_2$, 2, 20),
    ('mat-qbv3-outliers-007', $hint_mat_qbv3_outliers_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_outliers_007_1$, 1, 10),
    ('mat-qbv3-outliers-007', $hint_mat_qbv3_outliers_007_2$A strong critique should use this contrast: Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.$hint_mat_qbv3_outliers_007_2$, 2, 20),
    ('mat-qbv3-outliers-008', $hint_mat_qbv3_outliers_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_outliers_008_1$, 1, 10),
    ('mat-qbv3-outliers-008', $hint_mat_qbv3_outliers_008_2$Keep the advanced argument anchored to: An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.$hint_mat_qbv3_outliers_008_2$, 2, 20)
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
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-001
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-002
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-003
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-004
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-005
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-006
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-007
-- QBV3_SOLUTION mat-qbv3-arithmetic-mean-008
-- QBV3_SOLUTION mat-qbv3-median-001
-- QBV3_SOLUTION mat-qbv3-median-002
-- QBV3_SOLUTION mat-qbv3-median-003
-- QBV3_SOLUTION mat-qbv3-median-004
-- QBV3_SOLUTION mat-qbv3-median-005
-- QBV3_SOLUTION mat-qbv3-median-006
-- QBV3_SOLUTION mat-qbv3-median-007
-- QBV3_SOLUTION mat-qbv3-median-008
-- QBV3_SOLUTION mat-qbv3-variance-001
-- QBV3_SOLUTION mat-qbv3-variance-002
-- QBV3_SOLUTION mat-qbv3-variance-003
-- QBV3_SOLUTION mat-qbv3-variance-004
-- QBV3_SOLUTION mat-qbv3-variance-005
-- QBV3_SOLUTION mat-qbv3-variance-006
-- QBV3_SOLUTION mat-qbv3-variance-007
-- QBV3_SOLUTION mat-qbv3-variance-008
-- QBV3_SOLUTION mat-qbv3-standard-deviation-001
-- QBV3_SOLUTION mat-qbv3-standard-deviation-002
-- QBV3_SOLUTION mat-qbv3-standard-deviation-003
-- QBV3_SOLUTION mat-qbv3-standard-deviation-004
-- QBV3_SOLUTION mat-qbv3-standard-deviation-005
-- QBV3_SOLUTION mat-qbv3-standard-deviation-006
-- QBV3_SOLUTION mat-qbv3-standard-deviation-007
-- QBV3_SOLUTION mat-qbv3-standard-deviation-008
-- QBV3_SOLUTION mat-qbv3-interquartile-range-001
-- QBV3_SOLUTION mat-qbv3-interquartile-range-002
-- QBV3_SOLUTION mat-qbv3-interquartile-range-003
-- QBV3_SOLUTION mat-qbv3-interquartile-range-004
-- QBV3_SOLUTION mat-qbv3-interquartile-range-005
-- QBV3_SOLUTION mat-qbv3-interquartile-range-006
-- QBV3_SOLUTION mat-qbv3-interquartile-range-007
-- QBV3_SOLUTION mat-qbv3-interquartile-range-008
-- QBV3_SOLUTION mat-qbv3-skewness-001
-- QBV3_SOLUTION mat-qbv3-skewness-002
-- QBV3_SOLUTION mat-qbv3-skewness-003
-- QBV3_SOLUTION mat-qbv3-skewness-004
-- QBV3_SOLUTION mat-qbv3-skewness-005
-- QBV3_SOLUTION mat-qbv3-skewness-006
-- QBV3_SOLUTION mat-qbv3-skewness-007
-- QBV3_SOLUTION mat-qbv3-skewness-008
-- QBV3_SOLUTION mat-qbv3-outliers-001
-- QBV3_SOLUTION mat-qbv3-outliers-002
-- QBV3_SOLUTION mat-qbv3-outliers-003
-- QBV3_SOLUTION mat-qbv3-outliers-004
-- QBV3_SOLUTION mat-qbv3-outliers-005
-- QBV3_SOLUTION mat-qbv3-outliers-006
-- QBV3_SOLUTION mat-qbv3-outliers-007
-- QBV3_SOLUTION mat-qbv3-outliers-008
    ('mat-qbv3-arithmetic-mean-001', $final_mat_qbv3_arithmetic_mean_001$B$final_mat_qbv3_arithmetic_mean_001$, $solution_mat_qbv3_arithmetic_mean_001$### Core reasoning

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Distinction that matters

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_arithmetic_mean_001$, $marking_mat_qbv3_arithmetic_mean_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_arithmetic_mean_001$, $errors_mat_qbv3_arithmetic_mean_001$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_arithmetic_mean_001$),
    ('mat-qbv3-arithmetic-mean-002', $final_mat_qbv3_arithmetic_mean_002$The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.$final_mat_qbv3_arithmetic_mean_002$, $solution_mat_qbv3_arithmetic_mean_002$### Core reasoning

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Distinction that matters

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_arithmetic_mean_002$, $marking_mat_qbv3_arithmetic_mean_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_arithmetic_mean_002$, $errors_mat_qbv3_arithmetic_mean_002$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_arithmetic_mean_002$),
    ('mat-qbv3-arithmetic-mean-003', $final_mat_qbv3_arithmetic_mean_003$The sum is 50, so mean is 10. Deviations are -6,-3,-2,1,10, whose sum is 0. This verifies the balance property `sum(x_i-̅x)=0`.$final_mat_qbv3_arithmetic_mean_003$, $solution_mat_qbv3_arithmetic_mean_003$### Worked answer

The sum is 50, so mean is 10. Deviations are -6,-3,-2,1,10, whose sum is 0. This verifies the balance property `sum(x_i-̅x)=0`.

### Why this is the correct route

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Check against a common shortcut

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_arithmetic_mean_003$, $marking_mat_qbv3_arithmetic_mean_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_arithmetic_mean_003$, $errors_mat_qbv3_arithmetic_mean_003$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_arithmetic_mean_003$),
    ('mat-qbv3-arithmetic-mean-004', $final_mat_qbv3_arithmetic_mean_004$The class means must be weighted by class size: `(10*80+90*60)/100=62`. A simple average of subgroup means is valid only when subgroup sizes/weights are equal for the target.$final_mat_qbv3_arithmetic_mean_004$, $solution_mat_qbv3_arithmetic_mean_004$### Diagnosis

The class means must be weighted by class size: `(10*80+90*60)/100=62`. A simple average of subgroup means is valid only when subgroup sizes/weights are equal for the target.

### Statistical principle

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### What a weak answer would miss

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_arithmetic_mean_004$, $marking_mat_qbv3_arithmetic_mean_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_arithmetic_mean_004$, $errors_mat_qbv3_arithmetic_mean_004$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_arithmetic_mean_004$),
    ('mat-qbv3-arithmetic-mean-005', $final_mat_qbv3_arithmetic_mean_005$Differentiate: `Q'(c)=-2 sum_i(x_i-c)=-2n(̅x-c)`. Setting to zero gives `c=̅x`. The second derivative is `Q''(c)=2n>0`, so this is the unique minimum.$final_mat_qbv3_arithmetic_mean_005$, $solution_mat_qbv3_arithmetic_mean_005$### Derivation / justification

Differentiate: `Q'(c)=-2 sum_i(x_i-c)=-2n(̅x-c)`. Setting to zero gives `c=̅x`. The second derivative is `Q''(c)=2n>0`, so this is the unique minimum.

### Interpretation

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Boundary of the result

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_arithmetic_mean_005$, $marking_mat_qbv3_arithmetic_mean_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_arithmetic_mean_005$, $errors_mat_qbv3_arithmetic_mean_005$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_arithmetic_mean_005$),
    ('mat-qbv3-arithmetic-mean-006', $final_mat_qbv3_arithmetic_mean_006$R: `mean(c(5,5,6,6,1000)); median(...)`; Python: `np.mean` and `np.median`. The mean becomes 204.4 while the median remains 6. This demonstrates unbounded sensitivity of the mean to extreme magnitude and robustness of the median.$final_mat_qbv3_arithmetic_mean_006$, $solution_mat_qbv3_arithmetic_mean_006$### Code reasoning

R: `mean(c(5,5,6,6,1000)); median(...)`; Python: `np.mean` and `np.median`. The mean becomes 204.4 while the median remains 6. This demonstrates unbounded sensitivity of the mean to extreme magnitude and robustness of the median.

### Statistical interpretation

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Failure mode to avoid

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_arithmetic_mean_006$, $marking_mat_qbv3_arithmetic_mean_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_arithmetic_mean_006$, $errors_mat_qbv3_arithmetic_mean_006$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_arithmetic_mean_006$),
    ('mat-qbv3-arithmetic-mean-007', $final_mat_qbv3_arithmetic_mean_007$Not automatically. The mean may be the key estimand when total expected cost or budget impact matters; the median describes typical individual cost. A strong report can present both, use bootstrap/robust inference for the mean if appropriate, and show distributional/tail summaries.$final_mat_qbv3_arithmetic_mean_007$, $solution_mat_qbv3_arithmetic_mean_007$### Evaluation

Not automatically. The mean may be the key estimand when total expected cost or budget impact matters; the median describes typical individual cost. A strong report can present both, use bootstrap/robust inference for the mean if appropriate, and show distributional/tail summaries.

### Governing principle

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Important qualification

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_arithmetic_mean_007$, $marking_mat_qbv3_arithmetic_mean_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_arithmetic_mean_007$, $errors_mat_qbv3_arithmetic_mean_007$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_arithmetic_mean_007$),
    ('mat-qbv3-arithmetic-mean-008', $final_mat_qbv3_arithmetic_mean_008$The constant that minimises expected squared error `E[(Y-c)^2]` is `E(Y)`. Given predictors X, the function minimising `E[(Y-g(X))^2]` is `E(Y|X)`. Linear regression models/approximates this conditional mean within a linear function class, so the ordinary mean is the intercept-only least-squares special case.$final_mat_qbv3_arithmetic_mean_008$, $solution_mat_qbv3_arithmetic_mean_008$### Research-level answer

The constant that minimises expected squared error `E[(Y-c)^2]` is `E(Y)`. Given predictors X, the function minimising `E[(Y-g(X))^2]` is `E(Y|X)`. Linear regression models/approximates this conditional mean within a linear function class, so the ordinary mean is the intercept-only least-squares special case.

### Foundation

The arithmetic mean is a descriptive centre, an estimator of expectation, the minimiser of squared-error loss, and the building block of least squares. Its efficiency and outlier sensitivity arise from the same quadratic geometry.

### Contrast / limitation

Mean and median target different functionals. The mean uses all magnitudes and relates to totals and squared loss; the median uses order and absolute loss and is more robust to extreme contamination.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_arithmetic_mean_008$, $marking_mat_qbv3_arithmetic_mean_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_arithmetic_mean_008$, $errors_mat_qbv3_arithmetic_mean_008$Using an unweighted average of group means; assuming mean must be an observed value; treating mean as robust to outliers; confusing mean of logs with log of mean; choosing median solely because data are skewed without considering the estimand. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_arithmetic_mean_008$),
    ('mat-qbv3-median-001', $final_mat_qbv3_median_001$C$final_mat_qbv3_median_001$, $solution_mat_qbv3_median_001$### Core reasoning

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Distinction that matters

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_median_001$, $marking_mat_qbv3_median_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_median_001$, $errors_mat_qbv3_median_001$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_median_001$),
    ('mat-qbv3-median-002', $final_mat_qbv3_median_002$The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.$final_mat_qbv3_median_002$, $solution_mat_qbv3_median_002$### Core reasoning

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Distinction that matters

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_median_002$, $marking_mat_qbv3_median_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_median_002$, $errors_mat_qbv3_median_002$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_median_002$),
    ('mat-qbv3-median-003', $final_mat_qbv3_median_003$For (i), median=5. For (ii), any value between 3 and 5 minimises total absolute deviation; the conventional reported sample median is `(3+5)/2=4`.$final_mat_qbv3_median_003$, $solution_mat_qbv3_median_003$### Worked answer

For (i), median=5. For (ii), any value between 3 and 5 minimises total absolute deviation; the conventional reported sample median is `(3+5)/2=4`.

### Why this is the correct route

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Check against a common shortcut

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_median_003$, $marking_mat_qbv3_median_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_median_003$, $errors_mat_qbv3_median_003$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_median_003$),
    ('mat-qbv3-median-004', $final_mat_qbv3_median_004$The median robustly describes the centre/rank position but is insensitive to the magnitude of tail changes. Distribution B has a much larger mean and upper-tail burden. One location summary cannot describe both centre and tail inequality.$final_mat_qbv3_median_004$, $solution_mat_qbv3_median_004$### Diagnosis

The median robustly describes the centre/rank position but is insensitive to the magnitude of tail changes. Distribution B has a much larger mean and upper-tail burden. One location summary cannot describe both centre and tail inequality.

### Statistical principle

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### What a weak answer would miss

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_median_004$, $marking_mat_qbv3_median_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_median_004$, $errors_mat_qbv3_median_004$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_median_004$),
    ('mat-qbv3-median-005', $final_mat_qbv3_median_005$Between data points, each observation left of c contributes slope +1 and each right contributes -1. A minimum occurs when the slope changes from negative to positive, i.e. at a point with at least half observations on each side. Those points are sample medians.$final_mat_qbv3_median_005$, $solution_mat_qbv3_median_005$### Derivation / justification

Between data points, each observation left of c contributes slope +1 and each right contributes -1. A minimum occurs when the slope changes from negative to positive, i.e. at a point with at least half observations on each side. Those points are sample medians.

### Interpretation

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Boundary of the result

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_median_005$, $marking_mat_qbv3_median_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_median_005$, $errors_mat_qbv3_median_005$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_median_005$),
    ('mat-qbv3-median-006', $final_mat_qbv3_median_006$Resample n observations with replacement many times, calculate the median for each, and use the empirical distribution for SE/intervals. With very small n, the bootstrap median distribution is highly discrete and may poorly approximate population quantile uncertainty.$final_mat_qbv3_median_006$, $solution_mat_qbv3_median_006$### Code reasoning

Resample n observations with replacement many times, calculate the median for each, and use the empirical distribution for SE/intervals. With very small n, the bootstrap median distribution is highly discrete and may poorly approximate population quantile uncertainty.

### Statistical interpretation

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Failure mode to avoid

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_median_006$, $marking_mat_qbv3_median_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_median_006$, $errors_mat_qbv3_median_006$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_median_006$),
    ('mat-qbv3-median-007', $final_mat_qbv3_median_007$Median captures a typical household and is robust to extreme wealth; mean relates to total income/resources and can be economically important. Quantiles are equivariant under monotone transforms, while means are not. A policy analysis may need both rather than declaring one universally superior.$final_mat_qbv3_median_007$, $solution_mat_qbv3_median_007$### Evaluation

Median captures a typical household and is robust to extreme wealth; mean relates to total income/resources and can be economically important. Quantiles are equivariant under monotone transforms, while means are not. A policy analysis may need both rather than declaring one universally superior.

### Governing principle

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Important qualification

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_median_007$, $marking_mat_qbv3_median_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_median_007$, $errors_mat_qbv3_median_007$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_median_007$),
    ('mat-qbv3-median-008', $final_mat_qbv3_median_008$If m is a unique median and f(m)>0, `sqrt(n)(\hat m-m) -> N(0, 1/[4f(m)^2])`, so `SE≈1/[2 f(m) sqrt(n)]`. Precision depends on density near the median: a steep CDF/high density yields a stable median; a flat region yields larger uncertainty.$final_mat_qbv3_median_008$, $solution_mat_qbv3_median_008$### Research-level answer

If m is a unique median and f(m)>0, `sqrt(n)(\hat m-m) -> N(0, 1/[4f(m)^2])`, so `SE≈1/[2 f(m) sqrt(n)]`. Precision depends on density near the median: a steep CDF/high density yields a stable median; a flat region yields larger uncertainty.

### Foundation

The median is the 0.5 quantile and minimises absolute-error loss. It is resistant to extreme tail magnitude and leads directly to quantile regression and robust location theory.

### Contrast / limitation

Unlike the mean, the median depends primarily on order, not distance. It can remain unchanged when tails change dramatically, which is a robustness strength but can hide scientifically important tail changes.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_median_008$, $marking_mat_qbv3_median_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_median_008$, $errors_mat_qbv3_median_008$Assuming the median is always an observed value; claiming robustness means tails are irrelevant; treating non-significant mean differences as median results; forgetting quantile convention differences; thinking the median has no sampling uncertainty. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_median_008$),
    ('mat-qbv3-variance-001', $final_mat_qbv3_variance_001$B$final_mat_qbv3_variance_001$, $solution_mat_qbv3_variance_001$### Core reasoning

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Distinction that matters

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_variance_001$, $marking_mat_qbv3_variance_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_variance_001$, $errors_mat_qbv3_variance_001$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_variance_001$),
    ('mat-qbv3-variance-002', $final_mat_qbv3_variance_002$Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.$final_mat_qbv3_variance_002$, $solution_mat_qbv3_variance_002$### Core reasoning

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Distinction that matters

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_variance_002$, $marking_mat_qbv3_variance_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_variance_002$, $errors_mat_qbv3_variance_002$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_variance_002$),
    ('mat-qbv3-variance-003', $final_mat_qbv3_variance_003$Mean=4; squared deviations are 4,0,4, sum=8. Population variance=8/3. Unbiased sample variance=8/(3-1)=4.$final_mat_qbv3_variance_003$, $solution_mat_qbv3_variance_003$### Worked answer

Mean=4; squared deviations are 4,0,4, sum=8. Population variance=8/3. Unbiased sample variance=8/(3-1)=4.

### Why this is the correct route

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Check against a common shortcut

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_variance_003$, $marking_mat_qbv3_variance_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_variance_003$, $errors_mat_qbv3_variance_003$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_variance_003$),
    ('mat-qbv3-variance-004', $final_mat_qbv3_variance_004$For equal correlation, `Var(̅X)=σ²/n[1+(n-1)ρ]=25/10*(1+9*0.2)=7`. Under independence it would be 25/10=2.5. Ignoring dependence severely understates uncertainty.$final_mat_qbv3_variance_004$, $solution_mat_qbv3_variance_004$### Diagnosis

For equal correlation, `Var(̅X)=σ²/n[1+(n-1)ρ]=25/10*(1+9*0.2)=7`. Under independence it would be 25/10=2.5. Ignoring dependence severely understates uncertainty.

### Statistical principle

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### What a weak answer would miss

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_variance_004$, $marking_mat_qbv3_variance_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_variance_004$, $errors_mat_qbv3_variance_004$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_variance_004$),
    ('mat-qbv3-variance-005', $final_mat_qbv3_variance_005$Write `X+Y-E(X+Y)=(X-EX)+(Y-EY)`. Squaring and taking expectation gives the two variances plus twice `E[(X-EX)(Y-EY)]`, which is covariance.$final_mat_qbv3_variance_005$, $solution_mat_qbv3_variance_005$### Derivation / justification

Write `X+Y-E(X+Y)=(X-EX)+(Y-EY)`. Squaring and taking expectation gives the two variances plus twice `E[(X-EX)(Y-EY)]`, which is covariance.

### Interpretation

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Boundary of the result

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_variance_005$, $marking_mat_qbv3_variance_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_variance_005$, $errors_mat_qbv3_variance_005$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_variance_005$),
    ('mat-qbv3-variance-006', $final_mat_qbv3_variance_006$Every finite sample has finite numeric values and hence a calculable sample variance. But the Cauchy has no finite second moment, so there is no finite σ² for the estimator to target; sample variance can remain wildly unstable as n grows.$final_mat_qbv3_variance_006$, $solution_mat_qbv3_variance_006$### Code reasoning

Every finite sample has finite numeric values and hence a calculable sample variance. But the Cauchy has no finite second moment, so there is no finite σ² for the estimator to target; sample variance can remain wildly unstable as n grows.

### Statistical interpretation

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Failure mode to avoid

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_variance_006$, $marking_mat_qbv3_variance_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_variance_006$, $errors_mat_qbv3_variance_006$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_variance_006$),
    ('mat-qbv3-variance-007', $final_mat_qbv3_variance_007$Variance uses squared deviations and is highly sensitive to extremes. If the second moment is unstable/nonexistent, it may be misleading. Robust scale measures such as IQR/MAD and robust models should be considered, while retaining variance-based summaries only if they match the inferential target and assumptions.$final_mat_qbv3_variance_007$, $solution_mat_qbv3_variance_007$### Evaluation

Variance uses squared deviations and is highly sensitive to extremes. If the second moment is unstable/nonexistent, it may be misleading. Robust scale measures such as IQR/MAD and robust models should be considered, while retaining variance-based summaries only if they match the inferential target and assumptions.

### Governing principle

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Important qualification

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_variance_007$, $marking_mat_qbv3_variance_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_variance_007$, $errors_mat_qbv3_variance_007$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_variance_007$),
    ('mat-qbv3-variance-008', $final_mat_qbv3_variance_008$For vector X with covariance Σ, `Var(a'X)=a'Σa`. Since this is nonnegative, Σ is positive semidefinite. Eigenvectors of Σ give orthogonal directions; eigenvalues give variance along them. PCA orders these eigen-directions by variance and projects data onto leading components.$final_mat_qbv3_variance_008$, $solution_mat_qbv3_variance_008$### Research-level answer

For vector X with covariance Σ, `Var(a'X)=a'Σa`. Since this is nonnegative, Σ is positive semidefinite. Eigenvectors of Σ give orthogonal directions; eigenvalues give variance along them. PCA orders these eigen-directions by variance and projects data onto leading components.

### Foundation

Variance is expected squared deviation from the mean and the algebraic engine of uncertainty propagation. It scales quadratically, combines through covariance, and decomposes into within/between components.

### Contrast / limitation

Population variance, sample variance and the Gaussian MLE use related but distinct denominators/targets. Variance is highly tail-sensitive and may not exist for heavy-tailed distributions.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_variance_008$, $marking_mat_qbv3_variance_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_variance_008$, $errors_mat_qbv3_variance_008$Using n-1 automatically for every target; forgetting covariance terms; interpreting variance in original units; assuming finite sample variance proves population variance exists; treating correlated rows as iid. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_variance_008$),
    ('mat-qbv3-standard-deviation-001', $final_mat_qbv3_standard_deviation_001$D$final_mat_qbv3_standard_deviation_001$, $solution_mat_qbv3_standard_deviation_001$### Core reasoning

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Distinction that matters

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_standard_deviation_001$, $marking_mat_qbv3_standard_deviation_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_standard_deviation_001$, $errors_mat_qbv3_standard_deviation_001$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_standard_deviation_001$),
    ('mat-qbv3-standard-deviation-002', $final_mat_qbv3_standard_deviation_002$Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.$final_mat_qbv3_standard_deviation_002$, $solution_mat_qbv3_standard_deviation_002$### Core reasoning

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Distinction that matters

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_standard_deviation_002$, $marking_mat_qbv3_standard_deviation_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_standard_deviation_002$, $errors_mat_qbv3_standard_deviation_002$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_standard_deviation_002$),
    ('mat-qbv3-standard-deviation-003', $final_mat_qbv3_standard_deviation_003$SE=20/sqrt(100)=2. SD=20 describes individual observation dispersion in the sample/population scale; SE≈2 describes repeated-sample uncertainty of the mean estimator.$final_mat_qbv3_standard_deviation_003$, $solution_mat_qbv3_standard_deviation_003$### Worked answer

SE=20/sqrt(100)=2. SD=20 describes individual observation dispersion in the sample/population scale; SE≈2 describes repeated-sample uncertainty of the mean estimator.

### Why this is the correct route

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Check against a common shortcut

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_standard_deviation_003$, $marking_mat_qbv3_standard_deviation_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_standard_deviation_003$, $errors_mat_qbv3_standard_deviation_003$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_standard_deviation_003$),
    ('mat-qbv3-standard-deviation-004', $final_mat_qbv3_standard_deviation_004$The ~95% rule is a normal-distribution calibration, not universal. With skewness/heavy tails the proportion can differ greatly. Chebyshev gives only a much weaker distribution-free bound when variance exists.$final_mat_qbv3_standard_deviation_004$, $solution_mat_qbv3_standard_deviation_004$### Diagnosis

The ~95% rule is a normal-distribution calibration, not universal. With skewness/heavy tails the proportion can differ greatly. Chebyshev gives only a much weaker distribution-free bound when variance exists.

### Statistical principle

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### What a weak answer would miss

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_standard_deviation_004$, $marking_mat_qbv3_standard_deviation_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_standard_deviation_004$, $errors_mat_qbv3_standard_deviation_004$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_standard_deviation_004$),
    ('mat-qbv3-standard-deviation-005', $final_mat_qbv3_standard_deviation_005$`Var(Y)=Var(a+bX)=b²Var(X)`. Taking the nonnegative square root gives `SD(Y)=sqrt(b²)sqrt(Var(X))=|b|SD(X)`.$final_mat_qbv3_standard_deviation_005$, $solution_mat_qbv3_standard_deviation_005$### Derivation / justification

`Var(Y)=Var(a+bX)=b²Var(X)`. Taking the nonnegative square root gives `SD(Y)=sqrt(b²)sqrt(Var(X))=|b|SD(X)`.

### Interpretation

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Boundary of the result

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_standard_deviation_005$, $marking_mat_qbv3_standard_deviation_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_standard_deviation_005$, $errors_mat_qbv3_standard_deviation_005$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_standard_deviation_005$),
    ('mat-qbv3-standard-deviation-006', $final_mat_qbv3_standard_deviation_006$Z-scoring is an affine transformation. It changes location and scale but preserves standardized shape, including skewness and tail structure. Mean 0/SD 1 does not imply normality.$final_mat_qbv3_standard_deviation_006$, $solution_mat_qbv3_standard_deviation_006$### Code reasoning

Z-scoring is an affine transformation. It changes location and scale but preserves standardized shape, including skewness and tail structure. Mean 0/SD 1 does not imply normality.

### Statistical interpretation

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Failure mode to avoid

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_standard_deviation_006$, $marking_mat_qbv3_standard_deviation_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_standard_deviation_006$, $errors_mat_qbv3_standard_deviation_006$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_standard_deviation_006$),
    ('mat-qbv3-standard-deviation-007', $final_mat_qbv3_standard_deviation_007$CV=SD/mean can compare relative variability across positive ratio-scale variables with meaningful zero. It is unstable near mean zero and meaningless when zero is arbitrary (e.g. Celsius) or when signed means cross zero.$final_mat_qbv3_standard_deviation_007$, $solution_mat_qbv3_standard_deviation_007$### Evaluation

CV=SD/mean can compare relative variability across positive ratio-scale variables with meaningful zero. It is unstable near mean zero and meaningless when zero is arbitrary (e.g. Celsius) or when signed means cross zero.

### Governing principle

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Important qualification

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_standard_deviation_007$, $marking_mat_qbv3_standard_deviation_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_standard_deviation_007$, $errors_mat_qbv3_standard_deviation_007$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_standard_deviation_007$),
    ('mat-qbv3-standard-deviation-008', $final_mat_qbv3_standard_deviation_008$Expectation does not commute with nonlinear square root: `E(sqrt(S²)) != sqrt(E(S²))`. Under normality `E(S)=c4(n)σ`, with c4(n)<1 for finite n; dividing by c4 can correct bias. The bias diminishes with n.$final_mat_qbv3_standard_deviation_008$, $solution_mat_qbv3_standard_deviation_008$### Research-level answer

Expectation does not commute with nonlinear square root: `E(sqrt(S²)) != sqrt(E(S²))`. Under normality `E(S)=c4(n)σ`, with c4(n)<1 for finite n; dividing by c4 can correct bias. The bias diminishes with n.

### Foundation

Standard deviation is the square root of variance, restoring the original measurement units. Its probability interpretation depends on distributional shape; it is not the same as standard error.

### Contrast / limitation

SD describes spread of observations; SE describes sampling variability of an estimator. Z-scoring standardises location and scale but does not make a distribution normal.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_standard_deviation_008$, $marking_mat_qbv3_standard_deviation_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_standard_deviation_008$, $errors_mat_qbv3_standard_deviation_008$Using SD as a confidence interval; assuming ±2 SD always covers 95%; believing z-scoring creates normality; forgetting absolute scaling; applying CV when zero is arbitrary or the mean is near zero. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_standard_deviation_008$),
    ('mat-qbv3-interquartile-range-001', $final_mat_qbv3_interquartile_range_001$C$final_mat_qbv3_interquartile_range_001$, $solution_mat_qbv3_interquartile_range_001$### Core reasoning

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Distinction that matters

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_interquartile_range_001$, $marking_mat_qbv3_interquartile_range_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_interquartile_range_001$, $errors_mat_qbv3_interquartile_range_001$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_interquartile_range_001$),
    ('mat-qbv3-interquartile-range-002', $final_mat_qbv3_interquartile_range_002$The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.$final_mat_qbv3_interquartile_range_002$, $solution_mat_qbv3_interquartile_range_002$### Core reasoning

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Distinction that matters

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_interquartile_range_002$, $marking_mat_qbv3_interquartile_range_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_interquartile_range_002$, $errors_mat_qbv3_interquartile_range_002$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_interquartile_range_002$),
    ('mat-qbv3-interquartile-range-003', $final_mat_qbv3_interquartile_range_003$IQR=8. Lower fence=`12-1.5*8=0`; upper fence=`20+1.5*8=32`. Values outside are flagged for investigation, not automatically labelled errors.$final_mat_qbv3_interquartile_range_003$, $solution_mat_qbv3_interquartile_range_003$### Worked answer

IQR=8. Lower fence=`12-1.5*8=0`; upper fence=`20+1.5*8=32`. Values outside are flagged for investigation, not automatically labelled errors.

### Why this is the correct route

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Check against a common shortcut

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_interquartile_range_003$, $marking_mat_qbv3_interquartile_range_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_interquartile_range_003$, $errors_mat_qbv3_interquartile_range_003$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_interquartile_range_003$),
    ('mat-qbv3-interquartile-range-004', $final_mat_qbv3_interquartile_range_004$No. Finite-sample quantiles require interpolation conventions and several standard definitions exist. Differences are most visible in small samples. Reproducible work should document the software/method when exact quartile values matter.$final_mat_qbv3_interquartile_range_004$, $solution_mat_qbv3_interquartile_range_004$### Diagnosis

No. Finite-sample quantiles require interpolation conventions and several standard definitions exist. Differences are most visible in small samples. Reproducible work should document the software/method when exact quartile values matter.

### Statistical principle

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### What a weak answer would miss

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_interquartile_range_004$, $marking_mat_qbv3_interquartile_range_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_interquartile_range_004$, $errors_mat_qbv3_interquartile_range_004$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_interquartile_range_004$),
    ('mat-qbv3-interquartile-range-005', $final_mat_qbv3_interquartile_range_005$Symmetry gives Q0.25≈-0.67449. Therefore IQR=`0.67449-(-0.67449)=1.34898` for σ=1. Under scale σ, IQR≈1.34898σ, so `\hatσ_IQR=IQR/1.34898`.$final_mat_qbv3_interquartile_range_005$, $solution_mat_qbv3_interquartile_range_005$### Derivation / justification

Symmetry gives Q0.25≈-0.67449. Therefore IQR=`0.67449-(-0.67449)=1.34898` for σ=1. Under scale σ, IQR≈1.34898σ, so `\hatσ_IQR=IQR/1.34898`.

### Interpretation

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Boundary of the result

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_interquartile_range_005$, $marking_mat_qbv3_interquartile_range_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_interquartile_range_005$, $errors_mat_qbv3_interquartile_range_005$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_interquartile_range_005$),
    ('mat-qbv3-interquartile-range-006', $final_mat_qbv3_interquartile_range_006$Compute `IQR(x)`/`quantile` in R or `np.quantile` in Python before and after replacing the maximum. If the extreme value remains beyond Q3 and does not alter the interpolation positions, Q1/Q3 and IQR remain unchanged, illustrating robustness.$final_mat_qbv3_interquartile_range_006$, $solution_mat_qbv3_interquartile_range_006$### Code reasoning

Compute `IQR(x)`/`quantile` in R or `np.quantile` in Python before and after replacing the maximum. If the extreme value remains beyond Q3 and does not alter the interpolation positions, Q1/Q3 and IQR remain unchanged, illustrating robustness.

### Statistical interpretation

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Failure mode to avoid

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_interquartile_range_006$, $marking_mat_qbv3_interquartile_range_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_interquartile_range_006$, $errors_mat_qbv3_interquartile_range_006$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_interquartile_range_006$),
    ('mat-qbv3-interquartile-range-007', $final_mat_qbv3_interquartile_range_007$It is a descriptive boxplot convention. Under a normal distribution some valid observations lie outside the fences, and under heavy-tailed distributions many more do. The rule flags values for investigation; it does not prove data error or impossibility.$final_mat_qbv3_interquartile_range_007$, $solution_mat_qbv3_interquartile_range_007$### Evaluation

It is a descriptive boxplot convention. Under a normal distribution some valid observations lie outside the fences, and under heavy-tailed distributions many more do. The rule flags values for investigation; it does not prove data error or impossibility.

### Governing principle

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Important qualification

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_interquartile_range_007$, $marking_mat_qbv3_interquartile_range_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_interquartile_range_007$, $errors_mat_qbv3_interquartile_range_007$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_interquartile_range_007$),
    ('mat-qbv3-interquartile-range-008', $final_mat_qbv3_interquartile_range_008$For smooth positive density, `Var(\hat Q_p)≈p(1-p)/[n f(Q_p)^2]`. IQR is the difference of two correlated quantile estimators, so its variance uses both marginal quantile variances and their covariance. Sparse density near Q1/Q3 increases uncertainty.$final_mat_qbv3_interquartile_range_008$, $solution_mat_qbv3_interquartile_range_008$### Research-level answer

For smooth positive density, `Var(\hat Q_p)≈p(1-p)/[n f(Q_p)^2]`. IQR is the difference of two correlated quantile estimators, so its variance uses both marginal quantile variances and their covariance. Sparse density near Q1/Q3 increases uncertainty.

### Foundation

The IQR is `Q3-Q1`, the width of the middle 50% of a distribution. It is robust to extreme tail magnitudes and depends on sample-quantile conventions in finite datasets.

### Contrast / limitation

IQR and SD measure different aspects of scale. IQR is robust and rank-based; SD uses all magnitudes and is more efficient under ideal Gaussian assumptions.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_interquartile_range_008$, $marking_mat_qbv3_interquartile_range_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_interquartile_range_008$, $errors_mat_qbv3_interquartile_range_008$Treating IQR as range; assuming Tukey-fence points are errors; ignoring quantile-definition differences; converting IQR to SD without distributional assumptions; thinking robust means uncertainty-free. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_interquartile_range_008$),
    ('mat-qbv3-skewness-001', $final_mat_qbv3_skewness_001$C$final_mat_qbv3_skewness_001$, $solution_mat_qbv3_skewness_001$### Core reasoning

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Distinction that matters

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_skewness_001$, $marking_mat_qbv3_skewness_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_skewness_001$, $errors_mat_qbv3_skewness_001$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_skewness_001$),
    ('mat-qbv3-skewness-002', $final_mat_qbv3_skewness_002$Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.$final_mat_qbv3_skewness_002$, $solution_mat_qbv3_skewness_002$### Core reasoning

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Distinction that matters

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_skewness_002$, $marking_mat_qbv3_skewness_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_skewness_002$, $errors_mat_qbv3_skewness_002$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_skewness_002$),
    ('mat-qbv3-skewness-003', $final_mat_qbv3_skewness_003$Moment skewness usually increases strongly because it contains cubed centred deviations. The extreme positive deviation contributes on the order of its cube, making the statistic highly tail-sensitive.$final_mat_qbv3_skewness_003$, $solution_mat_qbv3_skewness_003$### Worked answer

Moment skewness usually increases strongly because it contains cubed centred deviations. The extreme positive deviation contributes on the order of its cube, making the statistic highly tail-sensitive.

### Why this is the correct route

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Check against a common shortcut

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_skewness_003$, $marking_mat_qbv3_skewness_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_skewness_003$, $errors_mat_qbv3_skewness_003$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_skewness_003$),
    ('mat-qbv3-skewness-004', $final_mat_qbv3_skewness_004$No. Zero/near-zero moment skewness is only one summary and can arise in asymmetric or multimodal mixtures. Distribution plots and other diagnostics are required. Normality additionally concerns modality and tail shape.$final_mat_qbv3_skewness_004$, $solution_mat_qbv3_skewness_004$### Diagnosis

No. Zero/near-zero moment skewness is only one summary and can arise in asymmetric or multimodal mixtures. Distribution plots and other diagnostics are required. Normality additionally concerns modality and tail shape.

### Statistical principle

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### What a weak answer would miss

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_skewness_004$, $marking_mat_qbv3_skewness_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_skewness_004$, $errors_mat_qbv3_skewness_004$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_skewness_004$),
    ('mat-qbv3-skewness-005', $final_mat_qbv3_skewness_005$Third cumulants add, so κ3(sum)=nκ3. Variance of the sum is nσ², hence its SD cubed is `(sqrt(n)σ)^3=n^(3/2)σ³`. Standardised skewness is `nκ3/(n^(3/2)σ³)=γ1/sqrt(n)`.$final_mat_qbv3_skewness_005$, $solution_mat_qbv3_skewness_005$### Derivation / justification

Third cumulants add, so κ3(sum)=nκ3. Variance of the sum is nσ², hence its SD cubed is `(sqrt(n)σ)^3=n^(3/2)σ³`. Standardised skewness is `nκ3/(n^(3/2)σ³)=γ1/sqrt(n)`.

### Interpretation

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Boundary of the result

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_skewness_005$, $marking_mat_qbv3_skewness_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_skewness_005$, $errors_mat_qbv3_skewness_005$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_skewness_005$),
    ('mat-qbv3-skewness-006', $final_mat_qbv3_skewness_006$A log transformation changes the estimand/scale. A coefficient in a log-outcome model is additive on the log scale and often multiplicative after exponentiation. It is not automatically an additive original-scale mean difference. Transformation should serve the model/estimand, not merely reduce histogram skewness.$final_mat_qbv3_skewness_006$, $solution_mat_qbv3_skewness_006$### Code reasoning

A log transformation changes the estimand/scale. A coefficient in a log-outcome model is additive on the log scale and often multiplicative after exponentiation. It is not automatically an additive original-scale mean difference. Transformation should serve the model/estimand, not merely reduce histogram skewness.

### Statistical interpretation

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Failure mode to avoid

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_skewness_006$, $marking_mat_qbv3_skewness_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_skewness_006$, $errors_mat_qbv3_skewness_006$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_skewness_006$),
    ('mat-qbv3-skewness-007', $final_mat_qbv3_skewness_007$Moment skewness uses third powers and can be dominated by a few extreme values. Quantile-based measures such as Bowley skewness use Q1,Q2,Q3 and are more robust but describe central asymmetry rather than all tail magnitude. Choice depends on the feature of asymmetry of interest.$final_mat_qbv3_skewness_007$, $solution_mat_qbv3_skewness_007$### Evaluation

Moment skewness uses third powers and can be dominated by a few extreme values. Quantile-based measures such as Bowley skewness use Q1,Q2,Q3 and are more robust but describe central asymmetry rather than all tail magnitude. Choice depends on the feature of asymmetry of interest.

### Governing principle

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Important qualification

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_skewness_007$, $marking_mat_qbv3_skewness_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_skewness_007$, $errors_mat_qbv3_skewness_007$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_skewness_007$),
    ('mat-qbv3-skewness-008', $final_mat_qbv3_skewness_008$The CLT gives an asymptotic Gaussian limit, but convergence rate depends on higher moments. Berry–Esseen bounds involve the third absolute moment, and Edgeworth expansions include a first correction proportional to skewness/√n. Strong skewness can therefore yield poor tail approximation at moderate n.$final_mat_qbv3_skewness_008$, $solution_mat_qbv3_skewness_008$### Research-level answer

The CLT gives an asymptotic Gaussian limit, but convergence rate depends on higher moments. Berry–Esseen bounds involve the third absolute moment, and Edgeworth expansions include a first correction proportional to skewness/√n. Strong skewness can therefore yield poor tail approximation at moderate n.

### Foundation

Skewness characterises asymmetry but has multiple definitions. Moment skewness uses a standardised third central moment and is highly sensitive to tails; robust quantile-based alternatives measure different aspects.

### Contrast / limitation

Symmetry with finite third moment implies zero moment skewness, but zero skewness does not imply symmetry. Mean-median ordering is heuristic, not a universal theorem.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_skewness_008$, $marking_mat_qbv3_skewness_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_skewness_008$, $errors_mat_qbv3_skewness_008$Equating zero skewness with normality; treating mean>median as a theorem; ignoring tail sensitivity of moment skewness; transforming only to satisfy a visual rule; assuming large n makes raw data symmetric. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_skewness_008$),
    ('mat-qbv3-outliers-001', $final_mat_qbv3_outliers_001$B$final_mat_qbv3_outliers_001$, $solution_mat_qbv3_outliers_001$### Core reasoning

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Distinction that matters

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_outliers_001$, $marking_mat_qbv3_outliers_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_outliers_001$, $errors_mat_qbv3_outliers_001$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_outliers_001$),
    ('mat-qbv3-outliers-002', $final_mat_qbv3_outliers_002$An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.$final_mat_qbv3_outliers_002$, $solution_mat_qbv3_outliers_002$### Core reasoning

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Distinction that matters

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_outliers_002$, $marking_mat_qbv3_outliers_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_outliers_002$, $errors_mat_qbv3_outliers_002$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_outliers_002$),
    ('mat-qbv3-outliers-003', $final_mat_qbv3_outliers_003$`D²=(x-μ)'Σ^{-1}(x-μ)`. Under the exact p-dimensional multivariate normal model with known μ and Σ, `D² ~ χ²_p`. In practice, estimated classical μ/Σ can themselves be distorted by contamination.$final_mat_qbv3_outliers_003$, $solution_mat_qbv3_outliers_003$### Worked answer

`D²=(x-μ)'Σ^{-1}(x-μ)`. Under the exact p-dimensional multivariate normal model with known μ and Σ, `D² ~ χ²_p`. In practice, estimated classical μ/Σ can themselves be distorted by contamination.

### Why this is the correct route

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Check against a common shortcut

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_outliers_003$, $marking_mat_qbv3_outliers_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_outliers_003$, $errors_mat_qbv3_outliers_003$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_outliers_003$),
    ('mat-qbv3-outliers-004', $final_mat_qbv3_outliers_004$Under standard normality, `P(|Z|>3)≈0.0027`, so about 270 such observations are expected among 100,000 even with no errors. Extremeness alone is not evidence of invalidity. Investigate provenance and model assumptions before exclusion.$final_mat_qbv3_outliers_004$, $solution_mat_qbv3_outliers_004$### Diagnosis

Under standard normality, `P(|Z|>3)≈0.0027`, so about 270 such observations are expected among 100,000 even with no errors. Extremeness alone is not evidence of invalidity. Investigate provenance and model assumptions before exclusion.

### Statistical principle

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### What a weak answer would miss

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_outliers_004$, $marking_mat_qbv3_outliers_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_outliers_004$, $errors_mat_qbv3_outliers_004$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_outliers_004$),
    ('mat-qbv3-outliers-005', $final_mat_qbv3_outliers_005$The mean's influence function is `IF(x)=x-μ`, whose magnitude grows without bound as x moves to infinity. For a smooth distribution, the median influence function is proportional to `0.5-I(x≤m)` divided by f(m), hence bounded. Therefore arbitrarily extreme points can shift the mean much more strongly.$final_mat_qbv3_outliers_005$, $solution_mat_qbv3_outliers_005$### Derivation / justification

The mean's influence function is `IF(x)=x-μ`, whose magnitude grows without bound as x moves to infinity. For a smooth distribution, the median influence function is proportional to `0.5-I(x≤m)` divided by f(m), hence bounded. Therefore arbitrarily extreme points can shift the mean much more strongly.

### Interpretation

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Boundary of the result

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_outliers_005$, $marking_mat_qbv3_outliers_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_outliers_005$, $errors_mat_qbv3_outliers_005$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_outliers_005$),
    ('mat-qbv3-outliers-006', $final_mat_qbv3_outliers_006$Residual may be small, leverage high, and influence could still be substantial depending on how much its presence anchors the slope. Inspect hat values, Cook's distance, DFBETAs, residual plots and refit/sensitivity analyses rather than residual magnitude alone.$final_mat_qbv3_outliers_006$, $solution_mat_qbv3_outliers_006$### Code reasoning

Residual may be small, leverage high, and influence could still be substantial depending on how much its presence anchors the slope. Inspect hat values, Cook's distance, DFBETAs, residual plots and refit/sensitivity analyses rather than residual magnitude alone.

### Statistical interpretation

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Failure mode to avoid

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_outliers_006$, $marking_mat_qbv3_outliers_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_outliers_006$, $errors_mat_qbv3_outliers_006$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_outliers_006$),
    ('mat-qbv3-outliers-007', $final_mat_qbv3_outliers_007$Check physical plausibility, units, source records, duplicate/transcription/sensor issues, and pre-specified QC. Correct confirmed errors transparently. If valid, retain it in the primary analysis unless the estimand/design justifies otherwise, use robust/model diagnostics, and report sensitivity to its influence. Avoid deletion based on whether the result becomes significant.$final_mat_qbv3_outliers_007$, $solution_mat_qbv3_outliers_007$### Evaluation

Check physical plausibility, units, source records, duplicate/transcription/sensor issues, and pre-specified QC. Correct confirmed errors transparently. If valid, retain it in the primary analysis unless the estimand/design justifies otherwise, use robust/model diagnostics, and report sensitivity to its influence. Avoid deletion based on whether the result becomes significant.

### Governing principle

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Important qualification

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_outliers_007$, $marking_mat_qbv3_outliers_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_outliers_007$, $errors_mat_qbv3_outliers_007$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_outliers_007$),
    ('mat-qbv3-outliers-008', $final_mat_qbv3_outliers_008$Classical mean/covariance can be pulled toward contaminated observations, making the outliers look less distant ('masking') and potentially making good points look extreme ('swamping'). Robust covariance/location estimators seek high-breakdown estimates so distances are referenced to the uncontaminated structure.$final_mat_qbv3_outliers_008$, $solution_mat_qbv3_outliers_008$### Research-level answer

Classical mean/covariance can be pulled toward contaminated observations, making the outliers look less distant ('masking') and potentially making good points look extreme ('swamping'). Robust covariance/location estimators seek high-breakdown estimates so distances are referenced to the uncontaminated structure.

### Foundation

An outlier is unusual relative to a model or scientific expectation, not automatically an error. Residual extremeness, leverage, influence and multivariate distance are distinct concepts.

### Contrast / limitation

Deleting confirmed data errors is different from excluding valid extreme observations. Robust estimation and sensitivity analysis are usually preferable to arbitrary outcome-driven deletion rules.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_outliers_008$, $marking_mat_qbv3_outliers_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_outliers_008$, $errors_mat_qbv3_outliers_008$Automatically deleting 1.5-IQR or 3-SD points; confusing residual with leverage/influence; assuming extreme means erroneous; using classical covariance under heavy contamination without diagnostics; post hoc exclusion to improve significance. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_outliers_008$)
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
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
    );

  select count(*) into v_concepts
  from public.academic_question_concepts aqc
  join public.academic_questions q on q.id = aqc.question_id
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and aqc.is_primary
    and (
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
    );

  select count(*) into v_objectives
  from public.academic_question_objectives aqo
  join public.academic_questions q on q.id = aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
    );

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id = o.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
    );

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id = h.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
    );

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id = s.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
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
        (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
        or (c.slug = 'median' or c.name = 'Median')
        or (c.slug = 'variance' or c.name = 'Variance')
        or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
        or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
        or (c.slug = 'skewness' or c.name = 'Skewness')
        or (c.slug = 'outliers' or c.name = 'Outliers')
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
      (c.slug = 'arithmetic-mean' or c.name = 'Arithmetic Mean')
      or (c.slug = 'median' or c.name = 'Median')
      or (c.slug = 'variance' or c.name = 'Variance')
      or (c.slug = 'standard-deviation' or c.name = 'Standard Deviation')
      or (c.slug = 'interquartile-range' or c.name = 'Interquartile Range')
      or (c.slug = 'skewness' or c.name = 'Skewness')
      or (c.slug = 'outliers' or c.name = 'Outliers')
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
