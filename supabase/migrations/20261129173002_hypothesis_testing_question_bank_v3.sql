begin;

-- MAT QUESTION BANK V3 — HYPOTHESIS TESTING
-- Adds new draft questions only. Existing questions and learning objectives are preserved.
-- Every question is mapped to one primary concept and one existing learning objective.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'null-alternative-hypotheses' or name = 'Null and Alternative Hypotheses';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Null and Alternative Hypotheses (null-alternative-hypotheses) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Null and Alternative Hypotheses (null-alternative-hypotheses)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'test-statistic' or name = 'Test Statistic';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Test Statistic (test-statistic) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'test-statistic' or c.name = 'Test Statistic';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Test Statistic (test-statistic)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'p-value' or name = 'P-value';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: P-value (p-value) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'p-value' or c.name = 'P-value';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for P-value (p-value)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'significance-level' or name = 'Significance Level';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Significance Level (significance-level) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'significance-level' or c.name = 'Significance Level';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Significance Level (significance-level)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'type-i-error' or name = 'Type I Error';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Type I Error (type-i-error) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'type-i-error' or c.name = 'Type I Error';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Type I Error (type-i-error)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'type-ii-error' or name = 'Type II Error';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Type II Error (type-ii-error) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'type-ii-error' or c.name = 'Type II Error';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Type II Error (type-ii-error)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'statistical-power' or name = 'Statistical Power';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Statistical Power (statistical-power) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'statistical-power' or c.name = 'Statistical Power';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Statistical Power (statistical-power)';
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
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-001
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-002
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-003
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-004
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-005
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-006
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-007
-- QBV3_QUESTION mat-qbv3-null-alternative-hypotheses-008
-- QBV3_QUESTION mat-qbv3-test-statistic-001
-- QBV3_QUESTION mat-qbv3-test-statistic-002
-- QBV3_QUESTION mat-qbv3-test-statistic-003
-- QBV3_QUESTION mat-qbv3-test-statistic-004
-- QBV3_QUESTION mat-qbv3-test-statistic-005
-- QBV3_QUESTION mat-qbv3-test-statistic-006
-- QBV3_QUESTION mat-qbv3-test-statistic-007
-- QBV3_QUESTION mat-qbv3-test-statistic-008
-- QBV3_QUESTION mat-qbv3-p-value-001
-- QBV3_QUESTION mat-qbv3-p-value-002
-- QBV3_QUESTION mat-qbv3-p-value-003
-- QBV3_QUESTION mat-qbv3-p-value-004
-- QBV3_QUESTION mat-qbv3-p-value-005
-- QBV3_QUESTION mat-qbv3-p-value-006
-- QBV3_QUESTION mat-qbv3-p-value-007
-- QBV3_QUESTION mat-qbv3-p-value-008
-- QBV3_QUESTION mat-qbv3-significance-level-001
-- QBV3_QUESTION mat-qbv3-significance-level-002
-- QBV3_QUESTION mat-qbv3-significance-level-003
-- QBV3_QUESTION mat-qbv3-significance-level-004
-- QBV3_QUESTION mat-qbv3-significance-level-005
-- QBV3_QUESTION mat-qbv3-significance-level-006
-- QBV3_QUESTION mat-qbv3-significance-level-007
-- QBV3_QUESTION mat-qbv3-significance-level-008
-- QBV3_QUESTION mat-qbv3-type-i-error-001
-- QBV3_QUESTION mat-qbv3-type-i-error-002
-- QBV3_QUESTION mat-qbv3-type-i-error-003
-- QBV3_QUESTION mat-qbv3-type-i-error-004
-- QBV3_QUESTION mat-qbv3-type-i-error-005
-- QBV3_QUESTION mat-qbv3-type-i-error-006
-- QBV3_QUESTION mat-qbv3-type-i-error-007
-- QBV3_QUESTION mat-qbv3-type-i-error-008
-- QBV3_QUESTION mat-qbv3-type-ii-error-001
-- QBV3_QUESTION mat-qbv3-type-ii-error-002
-- QBV3_QUESTION mat-qbv3-type-ii-error-003
-- QBV3_QUESTION mat-qbv3-type-ii-error-004
-- QBV3_QUESTION mat-qbv3-type-ii-error-005
-- QBV3_QUESTION mat-qbv3-type-ii-error-006
-- QBV3_QUESTION mat-qbv3-type-ii-error-007
-- QBV3_QUESTION mat-qbv3-type-ii-error-008
-- QBV3_QUESTION mat-qbv3-statistical-power-001
-- QBV3_QUESTION mat-qbv3-statistical-power-002
-- QBV3_QUESTION mat-qbv3-statistical-power-003
-- QBV3_QUESTION mat-qbv3-statistical-power-004
-- QBV3_QUESTION mat-qbv3-statistical-power-005
-- QBV3_QUESTION mat-qbv3-statistical-power-006
-- QBV3_QUESTION mat-qbv3-statistical-power-007
-- QBV3_QUESTION mat-qbv3-statistical-power-008
  ('mat-qbv3-null-alternative-hypotheses-001', $title_mat_qbv3_null_alternative_hypotheses_001$Null and Alternative Hypotheses · Misconception check$title_mat_qbv3_null_alternative_hypotheses_001$, $prompt_mat_qbv3_null_alternative_hypotheses_001$Which hypothesis formulation is appropriate for demonstrating equivalence within a pre-specified margin Δ>0?$prompt_mat_qbv3_null_alternative_hypotheses_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_null_alternative_hypotheses_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_001$),
  ('mat-qbv3-null-alternative-hypotheses-002', $title_mat_qbv3_null_alternative_hypotheses_002$Null and Alternative Hypotheses · Conceptual distinction$title_mat_qbv3_null_alternative_hypotheses_002$, $prompt_mat_qbv3_null_alternative_hypotheses_002$Explain the central statistical meaning of **Null and Alternative Hypotheses** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_null_alternative_hypotheses_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_null_alternative_hypotheses_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_002$),
  ('mat-qbv3-null-alternative-hypotheses-003', $title_mat_qbv3_null_alternative_hypotheses_003$Null and Alternative Hypotheses · Applied problem$title_mat_qbv3_null_alternative_hypotheses_003$, $prompt_mat_qbv3_null_alternative_hypotheses_003$A new treatment is considered non-inferior if its mean outcome is no more than 5 units worse than control. Let θ=new−control, with larger better. Write appropriate null and alternative hypotheses.$prompt_mat_qbv3_null_alternative_hypotheses_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_null_alternative_hypotheses_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_003$),
  ('mat-qbv3-null-alternative-hypotheses-004', $title_mat_qbv3_null_alternative_hypotheses_004$Null and Alternative Hypotheses · Diagnose the analysis$title_mat_qbv3_null_alternative_hypotheses_004$, $prompt_mat_qbv3_null_alternative_hypotheses_004$A study obtains p=0.42 for H0: mean difference=0 and concludes the treatments are equivalent. Diagnose the error and describe a better design.$prompt_mat_qbv3_null_alternative_hypotheses_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_null_alternative_hypotheses_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_004$),
  ('mat-qbv3-null-alternative-hypotheses-005', $title_mat_qbv3_null_alternative_hypotheses_005$Null and Alternative Hypotheses · Derivation and justification$title_mat_qbv3_null_alternative_hypotheses_005$, $prompt_mat_qbv3_null_alternative_hypotheses_005$In a linear model with coefficient vector β, express the joint null `β2=0 and β3=0` in matrix form `Rβ=r` and state the number of restrictions.$prompt_mat_qbv3_null_alternative_hypotheses_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_null_alternative_hypotheses_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_005$),
  ('mat-qbv3-null-alternative-hypotheses-006', $title_mat_qbv3_null_alternative_hypotheses_006$Null and Alternative Hypotheses · Code and computation$title_mat_qbv3_null_alternative_hypotheses_006$, $prompt_mat_qbv3_null_alternative_hypotheses_006$A regression package reports a p-value for each coefficient separately. Explain how you would test whether a 4-level factor has any association with outcome.$prompt_mat_qbv3_null_alternative_hypotheses_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_null_alternative_hypotheses_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_006$),
  ('mat-qbv3-null-alternative-hypotheses-007', $title_mat_qbv3_null_alternative_hypotheses_007$Null and Alternative Hypotheses · Critical evaluation$title_mat_qbv3_null_alternative_hypotheses_007$, $prompt_mat_qbv3_null_alternative_hypotheses_007$Critique the practice of deciding whether a test should be one-sided after observing the direction of the estimate.$prompt_mat_qbv3_null_alternative_hypotheses_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_null_alternative_hypotheses_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_007$),
  ('mat-qbv3-null-alternative-hypotheses-008', $title_mat_qbv3_null_alternative_hypotheses_008$Null and Alternative Hypotheses · MSc/research extension$title_mat_qbv3_null_alternative_hypotheses_008$, $prompt_mat_qbv3_null_alternative_hypotheses_008$Give two examples of nonregular null hypotheses for which the usual Wilks chi-square likelihood-ratio approximation can fail, and explain the underlying issue.$prompt_mat_qbv3_null_alternative_hypotheses_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_null_alternative_hypotheses_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_null_alternative_hypotheses_008$),
  ('mat-qbv3-test-statistic-001', $title_mat_qbv3_test_statistic_001$Test Statistic · Misconception check$title_mat_qbv3_test_statistic_001$, $prompt_mat_qbv3_test_statistic_001$For a one-sample normal mean test with unknown variance, which statistic has an exact t distribution under H0?$prompt_mat_qbv3_test_statistic_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_test_statistic_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_001$),
  ('mat-qbv3-test-statistic-002', $title_mat_qbv3_test_statistic_002$Test Statistic · Conceptual distinction$title_mat_qbv3_test_statistic_002$, $prompt_mat_qbv3_test_statistic_002$Explain the central statistical meaning of **Test Statistic** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_test_statistic_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_test_statistic_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_002$),
  ('mat-qbv3-test-statistic-003', $title_mat_qbv3_test_statistic_003$Test Statistic · Applied problem$title_mat_qbv3_test_statistic_003$, $prompt_mat_qbv3_test_statistic_003$Given n=25, sample mean 104, sample SD 10 and H0: μ=100, compute the one-sample t statistic and state its null reference distribution under normal sampling.$prompt_mat_qbv3_test_statistic_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_test_statistic_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_003$),
  ('mat-qbv3-test-statistic-004', $title_mat_qbv3_test_statistic_004$Test Statistic · Diagnose the analysis$title_mat_qbv3_test_statistic_004$, $prompt_mat_qbv3_test_statistic_004$Two studies observe the same estimated mean difference of 5. Study A has SE=0.5 and study B has SE=5. Why should their test statistics differ dramatically?$prompt_mat_qbv3_test_statistic_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_test_statistic_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_004$),
  ('mat-qbv3-test-statistic-005', $title_mat_qbv3_test_statistic_005$Test Statistic · Derivation and justification$title_mat_qbv3_test_statistic_005$, $prompt_mat_qbv3_test_statistic_005$Explain conceptually why the score statistic can be computed from the null-restricted model while the likelihood-ratio statistic requires both null and unrestricted fits.$prompt_mat_qbv3_test_statistic_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_test_statistic_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_005$),
  ('mat-qbv3-test-statistic-006', $title_mat_qbv3_test_statistic_006$Test Statistic · Code and computation$title_mat_qbv3_test_statistic_006$, $prompt_mat_qbv3_test_statistic_006$A randomised trial uses a permutation/randomisation test. Describe how to generate the null reference distribution of a pre-specified difference-in-means statistic.$prompt_mat_qbv3_test_statistic_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_test_statistic_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_006$),
  ('mat-qbv3-test-statistic-007', $title_mat_qbv3_test_statistic_007$Test Statistic · Critical evaluation$title_mat_qbv3_test_statistic_007$, $prompt_mat_qbv3_test_statistic_007$Compare Wald, score and likelihood-ratio tests near a parameter boundary or with sparse data.$prompt_mat_qbv3_test_statistic_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_test_statistic_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_007$),
  ('mat-qbv3-test-statistic-008', $title_mat_qbv3_test_statistic_008$Test Statistic · MSc/research extension$title_mat_qbv3_test_statistic_008$, $prompt_mat_qbv3_test_statistic_008$Explain what 'studentisation' accomplishes and why it is important in both classical tests and resampling methods.$prompt_mat_qbv3_test_statistic_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_test_statistic_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_test_statistic_008$),
  ('mat-qbv3-p-value-001', $title_mat_qbv3_p_value_001$P-value · Misconception check$title_mat_qbv3_p_value_001$, $prompt_mat_qbv3_p_value_001$What does a two-sided p-value of 0.03 most defensibly mean?$prompt_mat_qbv3_p_value_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_p_value_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_001$),
  ('mat-qbv3-p-value-002', $title_mat_qbv3_p_value_002$P-value · Conceptual distinction$title_mat_qbv3_p_value_002$, $prompt_mat_qbv3_p_value_002$Explain the central statistical meaning of **P-value** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_p_value_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_p_value_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_002$),
  ('mat-qbv3-p-value-003', $title_mat_qbv3_p_value_003$P-value · Applied problem$title_mat_qbv3_p_value_003$, $prompt_mat_qbv3_p_value_003$An observed two-sided z statistic is 2.10. Approximate the p-value.$prompt_mat_qbv3_p_value_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_p_value_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_003$),
  ('mat-qbv3-p-value-004', $title_mat_qbv3_p_value_004$P-value · Diagnose the analysis$title_mat_qbv3_p_value_004$, $prompt_mat_qbv3_p_value_004$A team runs 200 outcomes, reports only the smallest p=0.004, and calls it 'highly significant' without correction. Explain the calibration problem.$prompt_mat_qbv3_p_value_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_p_value_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_004$),
  ('mat-qbv3-p-value-005', $title_mat_qbv3_p_value_005$P-value · Derivation and justification$title_mat_qbv3_p_value_005$, $prompt_mat_qbv3_p_value_005$Show how inversion of a family of level-α tests can produce a confidence set from a p-value function p(θ).$prompt_mat_qbv3_p_value_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_p_value_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_005$),
  ('mat-qbv3-p-value-006', $title_mat_qbv3_p_value_006$P-value · Code and computation$title_mat_qbv3_p_value_006$, $prompt_mat_qbv3_p_value_006$A script checks a p-value after each new batch of data and stops as soon as p<0.05. Why is the ordinary fixed-sample p-value no longer necessarily valid, and what alternatives exist?$prompt_mat_qbv3_p_value_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_p_value_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_006$),
  ('mat-qbv3-p-value-007', $title_mat_qbv3_p_value_007$P-value · Critical evaluation$title_mat_qbv3_p_value_007$, $prompt_mat_qbv3_p_value_007$Critique the statement: “p=0.049 proves an effect, whereas p=0.051 proves no effect.”$prompt_mat_qbv3_p_value_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_p_value_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_007$),
  ('mat-qbv3-p-value-008', $title_mat_qbv3_p_value_008$P-value · MSc/research extension$title_mat_qbv3_p_value_008$, $prompt_mat_qbv3_p_value_008$Explain the difference between a valid p-value's super-uniform property and the posterior probability that a reported discovery is false.$prompt_mat_qbv3_p_value_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_p_value_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_p_value_008$),
  ('mat-qbv3-significance-level-001', $title_mat_qbv3_significance_level_001$Significance Level · Misconception check$title_mat_qbv3_significance_level_001$, $prompt_mat_qbv3_significance_level_001$Which statement about α=0.05 is correct?$prompt_mat_qbv3_significance_level_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_significance_level_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_001$),
  ('mat-qbv3-significance-level-002', $title_mat_qbv3_significance_level_002$Significance Level · Conceptual distinction$title_mat_qbv3_significance_level_002$, $prompt_mat_qbv3_significance_level_002$Explain the central statistical meaning of **Significance Level** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_significance_level_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_significance_level_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_002$),
  ('mat-qbv3-significance-level-003', $title_mat_qbv3_significance_level_003$Significance Level · Applied problem$title_mat_qbv3_significance_level_003$, $prompt_mat_qbv3_significance_level_003$Ten confirmatory hypotheses are controlled with a simple Bonferroni familywise α=0.05. What per-test threshold is used?$prompt_mat_qbv3_significance_level_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_significance_level_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_003$),
  ('mat-qbv3-significance-level-004', $title_mat_qbv3_significance_level_004$Significance Level · Diagnose the analysis$title_mat_qbv3_significance_level_004$, $prompt_mat_qbv3_significance_level_004$After observing p=0.07, a researcher changes the study's significance level from 0.05 to 0.10 and reports success. Evaluate.$prompt_mat_qbv3_significance_level_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_significance_level_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_004$),
  ('mat-qbv3-significance-level-005', $title_mat_qbv3_significance_level_005$Significance Level · Derivation and justification$title_mat_qbv3_significance_level_005$, $prompt_mat_qbv3_significance_level_005$For a one-sided standard-normal test, derive the critical value rule in terms of `z_{1-α}` and explain how reducing α changes the rejection region.$prompt_mat_qbv3_significance_level_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_significance_level_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_005$),
  ('mat-qbv3-significance-level-006', $title_mat_qbv3_significance_level_006$Significance Level · Code and computation$title_mat_qbv3_significance_level_006$, $prompt_mat_qbv3_significance_level_006$A trial has three interim analyses. Explain why simply using 0.05 at each look inflates the overall Type I error and what an alpha-spending implementation would do.$prompt_mat_qbv3_significance_level_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_significance_level_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_006$),
  ('mat-qbv3-significance-level-007', $title_mat_qbv3_significance_level_007$Significance Level · Critical evaluation$title_mat_qbv3_significance_level_007$, $prompt_mat_qbv3_significance_level_007$When might a threshold much smaller than 0.05 be justified, and when might familywise α be the wrong error metric altogether?$prompt_mat_qbv3_significance_level_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_significance_level_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_007$),
  ('mat-qbv3-significance-level-008', $title_mat_qbv3_significance_level_008$Significance Level · MSc/research extension$title_mat_qbv3_significance_level_008$, $prompt_mat_qbv3_significance_level_008$Explain how a decision-theoretic likelihood-ratio threshold can depend on prior odds and losses, illustrating why no universal α is optimal.$prompt_mat_qbv3_significance_level_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_significance_level_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_significance_level_008$),
  ('mat-qbv3-type-i-error-001', $title_mat_qbv3_type_i_error_001$Type I Error · Misconception check$title_mat_qbv3_type_i_error_001$, $prompt_mat_qbv3_type_i_error_001$Ten independent true-null tests are each performed at α=0.05. Approximately what is the probability of at least one false rejection?$prompt_mat_qbv3_type_i_error_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_type_i_error_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_001$),
  ('mat-qbv3-type-i-error-002', $title_mat_qbv3_type_i_error_002$Type I Error · Conceptual distinction$title_mat_qbv3_type_i_error_002$, $prompt_mat_qbv3_type_i_error_002$Explain the central statistical meaning of **Type I Error** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_type_i_error_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_type_i_error_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_002$),
  ('mat-qbv3-type-i-error-003', $title_mat_qbv3_type_i_error_003$Type I Error · Applied problem$title_mat_qbv3_type_i_error_003$, $prompt_mat_qbv3_type_i_error_003$Compute exactly (to three decimals) `1-(0.95)^10` and interpret it.$prompt_mat_qbv3_type_i_error_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_type_i_error_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_003$),
  ('mat-qbv3-type-i-error-004', $title_mat_qbv3_type_i_error_004$Type I Error · Diagnose the analysis$title_mat_qbv3_type_i_error_004$, $prompt_mat_qbv3_type_i_error_004$A genomic study tests 100,000 variants and reports every p<0.05 as a discovery. Estimate the order of false positives expected under a global null and explain why the procedure is invalid for discovery.$prompt_mat_qbv3_type_i_error_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_type_i_error_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_004$),
  ('mat-qbv3-type-i-error-005', $title_mat_qbv3_type_i_error_005$Type I Error · Derivation and justification$title_mat_qbv3_type_i_error_005$, $prompt_mat_qbv3_type_i_error_005$Use the union bound to show why Bonferroni controls familywise error at α under arbitrary dependence.$prompt_mat_qbv3_type_i_error_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_type_i_error_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_005$),
  ('mat-qbv3-type-i-error-006', $title_mat_qbv3_type_i_error_006$Type I Error · Code and computation$title_mat_qbv3_type_i_error_006$, $prompt_mat_qbv3_type_i_error_006$A modelling workflow tries 30 transformations and 20 subgroup definitions before reporting the one significant model. Why is this a Type I error problem even if only one p-value appears in the paper?$prompt_mat_qbv3_type_i_error_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_type_i_error_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_006$),
  ('mat-qbv3-type-i-error-007', $title_mat_qbv3_type_i_error_007$Type I Error · Critical evaluation$title_mat_qbv3_type_i_error_007$, $prompt_mat_qbv3_type_i_error_007$Compare FWER and FDR. Give one setting where each is preferable.$prompt_mat_qbv3_type_i_error_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_type_i_error_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_007$),
  ('mat-qbv3-type-i-error-008', $title_mat_qbv3_type_i_error_008$Type I Error · MSc/research extension$title_mat_qbv3_type_i_error_008$, $prompt_mat_qbv3_type_i_error_008$Explain the difference between weak and strong FWER control and why strong control matters when some alternatives are true.$prompt_mat_qbv3_type_i_error_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_type_i_error_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_i_error_008$),
  ('mat-qbv3-type-ii-error-001', $title_mat_qbv3_type_ii_error_001$Type II Error · Misconception check$title_mat_qbv3_type_ii_error_001$, $prompt_mat_qbv3_type_ii_error_001$A study has 80% power for a specified alternative. What is its Type II error probability at that alternative?$prompt_mat_qbv3_type_ii_error_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_type_ii_error_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_001$),
  ('mat-qbv3-type-ii-error-002', $title_mat_qbv3_type_ii_error_002$Type II Error · Conceptual distinction$title_mat_qbv3_type_ii_error_002$, $prompt_mat_qbv3_type_ii_error_002$Explain the central statistical meaning of **Type II Error** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_type_ii_error_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_type_ii_error_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_002$),
  ('mat-qbv3-type-ii-error-003', $title_mat_qbv3_type_ii_error_003$Type II Error · Applied problem$title_mat_qbv3_type_ii_error_003$, $prompt_mat_qbv3_type_ii_error_003$For a one-sided z test with α=0.05, known σ=10, n=100 and true mean difference δ=2 above H0, compute the noncentral shift `δ√n/σ` and express β using Φ.$prompt_mat_qbv3_type_ii_error_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_type_ii_error_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_003$),
  ('mat-qbv3-type-ii-error-004', $title_mat_qbv3_type_ii_error_004$Type II Error · Diagnose the analysis$title_mat_qbv3_type_ii_error_004$, $prompt_mat_qbv3_type_ii_error_004$A small study estimates an effect of 0.6 with 95% CI [-0.4,1.6] and p=0.24. The team concludes 'there is no meaningful effect.' Evaluate.$prompt_mat_qbv3_type_ii_error_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_type_ii_error_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_004$),
  ('mat-qbv3-type-ii-error-005', $title_mat_qbv3_type_ii_error_005$Type II Error · Derivation and justification$title_mat_qbv3_type_ii_error_005$, $prompt_mat_qbv3_type_ii_error_005$Derive the one-sided normal-theory expression `β(μ1)=Φ[z_{1-α}-(μ1-μ0)√n/σ]`.$prompt_mat_qbv3_type_ii_error_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_type_ii_error_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_005$),
  ('mat-qbv3-type-ii-error-006', $title_mat_qbv3_type_ii_error_006$Type II Error · Code and computation$title_mat_qbv3_type_ii_error_006$, $prompt_mat_qbv3_type_ii_error_006$A power calculation assumes outcome SD=5, but the observed/plausible SD might be 10. Explain how a sensitivity grid over SD changes the interpretation of β.$prompt_mat_qbv3_type_ii_error_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_type_ii_error_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_006$),
  ('mat-qbv3-type-ii-error-007', $title_mat_qbv3_type_ii_error_007$Type II Error · Critical evaluation$title_mat_qbv3_type_ii_error_007$, $prompt_mat_qbv3_type_ii_error_007$Why is post-hoc observed power generally unhelpful after a non-significant result?$prompt_mat_qbv3_type_ii_error_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_type_ii_error_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_007$),
  ('mat-qbv3-type-ii-error-008', $title_mat_qbv3_type_ii_error_008$Type II Error · MSc/research extension$title_mat_qbv3_type_ii_error_008$, $prompt_mat_qbv3_type_ii_error_008$Explain local alternatives `θ_n=θ0+h/√n` and why they are useful for comparing tests.$prompt_mat_qbv3_type_ii_error_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_type_ii_error_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_type_ii_error_008$),
  ('mat-qbv3-statistical-power-001', $title_mat_qbv3_statistical_power_001$Statistical Power · Misconception check$title_mat_qbv3_statistical_power_001$, $prompt_mat_qbv3_statistical_power_001$If all else is fixed, approximately how must sample size change to detect half the effect size with the same z-test power?$prompt_mat_qbv3_statistical_power_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_statistical_power_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_001$),
  ('mat-qbv3-statistical-power-002', $title_mat_qbv3_statistical_power_002$Statistical Power · Conceptual distinction$title_mat_qbv3_statistical_power_002$, $prompt_mat_qbv3_statistical_power_002$Explain the central statistical meaning of **Statistical Power** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_statistical_power_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_statistical_power_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_002$),
  ('mat-qbv3-statistical-power-003', $title_mat_qbv3_statistical_power_003$Statistical Power · Applied problem$title_mat_qbv3_statistical_power_003$, $prompt_mat_qbv3_statistical_power_003$Using `n=[(z_{1-α/2}+z_{1-β})σ/δ]^2`, explain the effect on n of doubling σ while holding α, power and δ fixed.$prompt_mat_qbv3_statistical_power_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_statistical_power_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_003$),
  ('mat-qbv3-statistical-power-004', $title_mat_qbv3_statistical_power_004$Statistical Power · Diagnose the analysis$title_mat_qbv3_statistical_power_004$, $prompt_mat_qbv3_statistical_power_004$A cluster-randomised trial recruits 1,000 pupils in only 8 schools and claims high power based on an individual-randomised formula. Explain the concern.$prompt_mat_qbv3_statistical_power_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_statistical_power_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_004$),
  ('mat-qbv3-statistical-power-005', $title_mat_qbv3_statistical_power_005$Statistical Power · Derivation and justification$title_mat_qbv3_statistical_power_005$, $prompt_mat_qbv3_statistical_power_005$Derive the qualitative square-root information relationship that makes standardised signal proportional to `δ√n/σ` in a simple mean problem.$prompt_mat_qbv3_statistical_power_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_statistical_power_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_005$),
  ('mat-qbv3-statistical-power-006', $title_mat_qbv3_statistical_power_006$Statistical Power · Code and computation$title_mat_qbv3_statistical_power_006$, $prompt_mat_qbv3_statistical_power_006$Describe a simulation-based power study for a planned mixed model with dropout and an interaction term.$prompt_mat_qbv3_statistical_power_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_statistical_power_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_006$),
  ('mat-qbv3-statistical-power-007', $title_mat_qbv3_statistical_power_007$Statistical Power · Critical evaluation$title_mat_qbv3_statistical_power_007$, $prompt_mat_qbv3_statistical_power_007$Why can precision-based sample-size planning be preferable to power planning when the primary scientific goal is estimation?$prompt_mat_qbv3_statistical_power_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_statistical_power_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_007$),
  ('mat-qbv3-statistical-power-008', $title_mat_qbv3_statistical_power_008$Statistical Power · MSc/research extension$title_mat_qbv3_statistical_power_008$, $prompt_mat_qbv3_statistical_power_008$State the Neyman–Pearson lemma for simple H0 versus simple H1 and explain its relevance and limitation for modern power analysis.$prompt_mat_qbv3_statistical_power_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_statistical_power_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_statistical_power_008$)
on conflict (slug) do nothing;

-- ============================================================
-- PRIMARY CONCEPT MAPPINGS
-- ============================================================

with mappings(question_slug, concept_slug, concept_name) as (
  values
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-001
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-002
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-003
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-004
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-005
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-006
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-007
-- QBV3_CONCEPT_MAP mat-qbv3-null-alternative-hypotheses-008
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-001
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-002
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-003
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-004
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-005
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-006
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-007
-- QBV3_CONCEPT_MAP mat-qbv3-test-statistic-008
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-001
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-002
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-003
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-004
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-005
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-006
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-007
-- QBV3_CONCEPT_MAP mat-qbv3-p-value-008
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-001
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-002
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-003
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-004
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-005
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-006
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-007
-- QBV3_CONCEPT_MAP mat-qbv3-significance-level-008
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-001
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-002
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-003
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-004
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-005
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-006
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-007
-- QBV3_CONCEPT_MAP mat-qbv3-type-i-error-008
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-001
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-002
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-003
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-004
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-005
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-006
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-007
-- QBV3_CONCEPT_MAP mat-qbv3-type-ii-error-008
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-001
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-002
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-003
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-004
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-005
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-006
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-007
-- QBV3_CONCEPT_MAP mat-qbv3-statistical-power-008
    ('mat-qbv3-null-alternative-hypotheses-001', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-002', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-003', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-004', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-005', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-006', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-007', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-null-alternative-hypotheses-008', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses'),
    ('mat-qbv3-test-statistic-001', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-002', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-003', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-004', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-005', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-006', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-007', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-test-statistic-008', 'test-statistic', 'Test Statistic'),
    ('mat-qbv3-p-value-001', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-002', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-003', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-004', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-005', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-006', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-007', 'p-value', 'P-value'),
    ('mat-qbv3-p-value-008', 'p-value', 'P-value'),
    ('mat-qbv3-significance-level-001', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-002', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-003', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-004', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-005', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-006', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-007', 'significance-level', 'Significance Level'),
    ('mat-qbv3-significance-level-008', 'significance-level', 'Significance Level'),
    ('mat-qbv3-type-i-error-001', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-002', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-003', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-004', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-005', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-006', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-007', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-i-error-008', 'type-i-error', 'Type I Error'),
    ('mat-qbv3-type-ii-error-001', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-002', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-003', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-004', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-005', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-006', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-007', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-type-ii-error-008', 'type-ii-error', 'Type II Error'),
    ('mat-qbv3-statistical-power-001', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-002', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-003', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-004', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-005', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-006', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-007', 'statistical-power', 'Statistical Power'),
    ('mat-qbv3-statistical-power-008', 'statistical-power', 'Statistical Power')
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
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-null-alternative-hypotheses-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-test-statistic-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-p-value-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-significance-level-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-i-error-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-type-ii-error-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-statistical-power-008
    ('mat-qbv3-null-alternative-hypotheses-001', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'understand'),
    ('mat-qbv3-null-alternative-hypotheses-002', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'understand'),
    ('mat-qbv3-null-alternative-hypotheses-003', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'apply'),
    ('mat-qbv3-null-alternative-hypotheses-004', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'analyse'),
    ('mat-qbv3-null-alternative-hypotheses-005', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'analyse'),
    ('mat-qbv3-null-alternative-hypotheses-006', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'apply'),
    ('mat-qbv3-null-alternative-hypotheses-007', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'evaluate'),
    ('mat-qbv3-null-alternative-hypotheses-008', 'null-alternative-hypotheses', 'Null and Alternative Hypotheses', 'evaluate'),
    ('mat-qbv3-test-statistic-001', 'test-statistic', 'Test Statistic', 'understand'),
    ('mat-qbv3-test-statistic-002', 'test-statistic', 'Test Statistic', 'understand'),
    ('mat-qbv3-test-statistic-003', 'test-statistic', 'Test Statistic', 'apply'),
    ('mat-qbv3-test-statistic-004', 'test-statistic', 'Test Statistic', 'analyse'),
    ('mat-qbv3-test-statistic-005', 'test-statistic', 'Test Statistic', 'analyse'),
    ('mat-qbv3-test-statistic-006', 'test-statistic', 'Test Statistic', 'apply'),
    ('mat-qbv3-test-statistic-007', 'test-statistic', 'Test Statistic', 'evaluate'),
    ('mat-qbv3-test-statistic-008', 'test-statistic', 'Test Statistic', 'evaluate'),
    ('mat-qbv3-p-value-001', 'p-value', 'P-value', 'understand'),
    ('mat-qbv3-p-value-002', 'p-value', 'P-value', 'understand'),
    ('mat-qbv3-p-value-003', 'p-value', 'P-value', 'apply'),
    ('mat-qbv3-p-value-004', 'p-value', 'P-value', 'analyse'),
    ('mat-qbv3-p-value-005', 'p-value', 'P-value', 'analyse'),
    ('mat-qbv3-p-value-006', 'p-value', 'P-value', 'apply'),
    ('mat-qbv3-p-value-007', 'p-value', 'P-value', 'evaluate'),
    ('mat-qbv3-p-value-008', 'p-value', 'P-value', 'evaluate'),
    ('mat-qbv3-significance-level-001', 'significance-level', 'Significance Level', 'understand'),
    ('mat-qbv3-significance-level-002', 'significance-level', 'Significance Level', 'understand'),
    ('mat-qbv3-significance-level-003', 'significance-level', 'Significance Level', 'apply'),
    ('mat-qbv3-significance-level-004', 'significance-level', 'Significance Level', 'analyse'),
    ('mat-qbv3-significance-level-005', 'significance-level', 'Significance Level', 'analyse'),
    ('mat-qbv3-significance-level-006', 'significance-level', 'Significance Level', 'apply'),
    ('mat-qbv3-significance-level-007', 'significance-level', 'Significance Level', 'evaluate'),
    ('mat-qbv3-significance-level-008', 'significance-level', 'Significance Level', 'evaluate'),
    ('mat-qbv3-type-i-error-001', 'type-i-error', 'Type I Error', 'understand'),
    ('mat-qbv3-type-i-error-002', 'type-i-error', 'Type I Error', 'understand'),
    ('mat-qbv3-type-i-error-003', 'type-i-error', 'Type I Error', 'apply'),
    ('mat-qbv3-type-i-error-004', 'type-i-error', 'Type I Error', 'analyse'),
    ('mat-qbv3-type-i-error-005', 'type-i-error', 'Type I Error', 'analyse'),
    ('mat-qbv3-type-i-error-006', 'type-i-error', 'Type I Error', 'apply'),
    ('mat-qbv3-type-i-error-007', 'type-i-error', 'Type I Error', 'evaluate'),
    ('mat-qbv3-type-i-error-008', 'type-i-error', 'Type I Error', 'evaluate'),
    ('mat-qbv3-type-ii-error-001', 'type-ii-error', 'Type II Error', 'understand'),
    ('mat-qbv3-type-ii-error-002', 'type-ii-error', 'Type II Error', 'understand'),
    ('mat-qbv3-type-ii-error-003', 'type-ii-error', 'Type II Error', 'apply'),
    ('mat-qbv3-type-ii-error-004', 'type-ii-error', 'Type II Error', 'analyse'),
    ('mat-qbv3-type-ii-error-005', 'type-ii-error', 'Type II Error', 'analyse'),
    ('mat-qbv3-type-ii-error-006', 'type-ii-error', 'Type II Error', 'apply'),
    ('mat-qbv3-type-ii-error-007', 'type-ii-error', 'Type II Error', 'evaluate'),
    ('mat-qbv3-type-ii-error-008', 'type-ii-error', 'Type II Error', 'evaluate'),
    ('mat-qbv3-statistical-power-001', 'statistical-power', 'Statistical Power', 'understand'),
    ('mat-qbv3-statistical-power-002', 'statistical-power', 'Statistical Power', 'understand'),
    ('mat-qbv3-statistical-power-003', 'statistical-power', 'Statistical Power', 'apply'),
    ('mat-qbv3-statistical-power-004', 'statistical-power', 'Statistical Power', 'analyse'),
    ('mat-qbv3-statistical-power-005', 'statistical-power', 'Statistical Power', 'analyse'),
    ('mat-qbv3-statistical-power-006', 'statistical-power', 'Statistical Power', 'apply'),
    ('mat-qbv3-statistical-power-007', 'statistical-power', 'Statistical Power', 'evaluate'),
    ('mat-qbv3-statistical-power-008', 'statistical-power', 'Statistical Power', 'evaluate')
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
-- QBV3_OPTION mat-qbv3-null-alternative-hypotheses-001 A
-- QBV3_OPTION mat-qbv3-null-alternative-hypotheses-001 B
-- QBV3_OPTION mat-qbv3-null-alternative-hypotheses-001 C
-- QBV3_OPTION mat-qbv3-null-alternative-hypotheses-001 D
-- QBV3_OPTION mat-qbv3-test-statistic-001 A
-- QBV3_OPTION mat-qbv3-test-statistic-001 B
-- QBV3_OPTION mat-qbv3-test-statistic-001 C
-- QBV3_OPTION mat-qbv3-test-statistic-001 D
-- QBV3_OPTION mat-qbv3-p-value-001 A
-- QBV3_OPTION mat-qbv3-p-value-001 B
-- QBV3_OPTION mat-qbv3-p-value-001 C
-- QBV3_OPTION mat-qbv3-p-value-001 D
-- QBV3_OPTION mat-qbv3-significance-level-001 A
-- QBV3_OPTION mat-qbv3-significance-level-001 B
-- QBV3_OPTION mat-qbv3-significance-level-001 C
-- QBV3_OPTION mat-qbv3-significance-level-001 D
-- QBV3_OPTION mat-qbv3-type-i-error-001 A
-- QBV3_OPTION mat-qbv3-type-i-error-001 B
-- QBV3_OPTION mat-qbv3-type-i-error-001 C
-- QBV3_OPTION mat-qbv3-type-i-error-001 D
-- QBV3_OPTION mat-qbv3-type-ii-error-001 A
-- QBV3_OPTION mat-qbv3-type-ii-error-001 B
-- QBV3_OPTION mat-qbv3-type-ii-error-001 C
-- QBV3_OPTION mat-qbv3-type-ii-error-001 D
-- QBV3_OPTION mat-qbv3-statistical-power-001 A
-- QBV3_OPTION mat-qbv3-statistical-power-001 B
-- QBV3_OPTION mat-qbv3-statistical-power-001 C
-- QBV3_OPTION mat-qbv3-statistical-power-001 D
    ('mat-qbv3-null-alternative-hypotheses-001', 'A', $opt_mat_qbv3_null_alternative_hypotheses_001_A$H0: θ=0 versus H1: θ≠0$opt_mat_qbv3_null_alternative_hypotheses_001_A$, false, $opexp_mat_qbv3_null_alternative_hypotheses_001_A$Incorrect. Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0. The option `H0: θ=0 versus H1: θ≠0` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_null_alternative_hypotheses_001_A$, 10),
    ('mat-qbv3-null-alternative-hypotheses-001', 'B', $opt_mat_qbv3_null_alternative_hypotheses_001_B$H0: |θ|≥Δ versus H1: |θ|<Δ$opt_mat_qbv3_null_alternative_hypotheses_001_B$, true, $opexp_mat_qbv3_null_alternative_hypotheses_001_B$Correct. Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_null_alternative_hypotheses_001_B$, 20),
    ('mat-qbv3-null-alternative-hypotheses-001', 'C', $opt_mat_qbv3_null_alternative_hypotheses_001_C$H0: θ<0 versus H1: θ≥0$opt_mat_qbv3_null_alternative_hypotheses_001_C$, false, $opexp_mat_qbv3_null_alternative_hypotheses_001_C$Incorrect. Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0. The option `H0: θ<0 versus H1: θ≥0` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_null_alternative_hypotheses_001_C$, 30),
    ('mat-qbv3-null-alternative-hypotheses-001', 'D', $opt_mat_qbv3_null_alternative_hypotheses_001_D$H0: |θ|<Δ versus H1: |θ|≥Δ$opt_mat_qbv3_null_alternative_hypotheses_001_D$, false, $opexp_mat_qbv3_null_alternative_hypotheses_001_D$Incorrect. Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0. The option `H0: |θ|<Δ versus H1: |θ|≥Δ` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_null_alternative_hypotheses_001_D$, 40),
    ('mat-qbv3-test-statistic-001', 'A', $opt_mat_qbv3_test_statistic_001_A$(̅X-μ0)/σ$opt_mat_qbv3_test_statistic_001_A$, false, $opexp_mat_qbv3_test_statistic_001_A$Incorrect. The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings. The option `(̅X-μ0)/σ` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_test_statistic_001_A$, 10),
    ('mat-qbv3-test-statistic-001', 'B', $opt_mat_qbv3_test_statistic_001_B$(̅X-μ0)/(S/√n)$opt_mat_qbv3_test_statistic_001_B$, true, $opexp_mat_qbv3_test_statistic_001_B$Correct. A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_test_statistic_001_B$, 20),
    ('mat-qbv3-test-statistic-001', 'C', $opt_mat_qbv3_test_statistic_001_C$(̅X-μ0)/S²$opt_mat_qbv3_test_statistic_001_C$, false, $opexp_mat_qbv3_test_statistic_001_C$Incorrect. The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings. The option `(̅X-μ0)/S²` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_test_statistic_001_C$, 30),
    ('mat-qbv3-test-statistic-001', 'D', $opt_mat_qbv3_test_statistic_001_D$n(̅X-μ0)$opt_mat_qbv3_test_statistic_001_D$, false, $opexp_mat_qbv3_test_statistic_001_D$Incorrect. The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings. The option `n(̅X-μ0)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_test_statistic_001_D$, 40),
    ('mat-qbv3-p-value-001', 'A', $opt_mat_qbv3_p_value_001_A$There is a 3% probability H0 is true.$opt_mat_qbv3_p_value_001_A$, false, $opexp_mat_qbv3_p_value_001_A$Incorrect. Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration. The option `There is a 3% probability H0 is true.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_p_value_001_A$, 10),
    ('mat-qbv3-p-value-001', 'B', $opt_mat_qbv3_p_value_001_B$There is a 97% probability the alternative is true.$opt_mat_qbv3_p_value_001_B$, false, $opexp_mat_qbv3_p_value_001_B$Incorrect. Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration. The option `There is a 97% probability the alternative is true.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_p_value_001_B$, 20),
    ('mat-qbv3-p-value-001', 'C', $opt_mat_qbv3_p_value_001_C$Under H0 and the stated testing procedure, data at least as extreme by the chosen statistic would occur with probability about 3%.$opt_mat_qbv3_p_value_001_C$, true, $opexp_mat_qbv3_p_value_001_C$Correct. A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_p_value_001_C$, 30),
    ('mat-qbv3-p-value-001', 'D', $opt_mat_qbv3_p_value_001_D$The effect has a 3% chance of replicating.$opt_mat_qbv3_p_value_001_D$, false, $opexp_mat_qbv3_p_value_001_D$Incorrect. Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration. The option `The effect has a 3% chance of replicating.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_p_value_001_D$, 40),
    ('mat-qbv3-significance-level-001', 'A', $opt_mat_qbv3_significance_level_001_A$It means every significant result has a 5% chance of being false.$opt_mat_qbv3_significance_level_001_A$, false, $opexp_mat_qbv3_significance_level_001_A$Incorrect. Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false. The option `It means every significant result has a 5% chance of being false.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_significance_level_001_A$, 10),
    ('mat-qbv3-significance-level-001', 'B', $opt_mat_qbv3_significance_level_001_B$It is a pre-specified long-run false-rejection bound under the null for the stated procedure.$opt_mat_qbv3_significance_level_001_B$, true, $opexp_mat_qbv3_significance_level_001_B$Correct. The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_significance_level_001_B$, 20),
    ('mat-qbv3-significance-level-001', 'C', $opt_mat_qbv3_significance_level_001_C$It is calculated from the observed sample.$opt_mat_qbv3_significance_level_001_C$, false, $opexp_mat_qbv3_significance_level_001_C$Incorrect. Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false. The option `It is calculated from the observed sample.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_significance_level_001_C$, 30),
    ('mat-qbv3-significance-level-001', 'D', $opt_mat_qbv3_significance_level_001_D$It guarantees 95% power.$opt_mat_qbv3_significance_level_001_D$, false, $opexp_mat_qbv3_significance_level_001_D$Incorrect. Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false. The option `It guarantees 95% power.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_significance_level_001_D$, 40),
    ('mat-qbv3-type-i-error-001', 'A', $opt_mat_qbv3_type_i_error_001_A$0.05$opt_mat_qbv3_type_i_error_001_A$, false, $opexp_mat_qbv3_type_i_error_001_A$Incorrect. Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different. The option `0.05` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_type_i_error_001_A$, 10),
    ('mat-qbv3-type-i-error-001', 'B', $opt_mat_qbv3_type_i_error_001_B$0.10$opt_mat_qbv3_type_i_error_001_B$, false, $opexp_mat_qbv3_type_i_error_001_B$Incorrect. Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different. The option `0.10` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_type_i_error_001_B$, 20),
    ('mat-qbv3-type-i-error-001', 'C', $opt_mat_qbv3_type_i_error_001_C$0.40$opt_mat_qbv3_type_i_error_001_C$, true, $opexp_mat_qbv3_type_i_error_001_C$Correct. Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_type_i_error_001_C$, 30),
    ('mat-qbv3-type-i-error-001', 'D', $opt_mat_qbv3_type_i_error_001_D$0.50$opt_mat_qbv3_type_i_error_001_D$, false, $opexp_mat_qbv3_type_i_error_001_D$Incorrect. Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different. The option `0.50` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_type_i_error_001_D$, 40),
    ('mat-qbv3-type-ii-error-001', 'A', $opt_mat_qbv3_type_ii_error_001_A$0.05$opt_mat_qbv3_type_ii_error_001_A$, false, $opexp_mat_qbv3_type_ii_error_001_A$Incorrect. A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure. The option `0.05` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_type_ii_error_001_A$, 10),
    ('mat-qbv3-type-ii-error-001', 'B', $opt_mat_qbv3_type_ii_error_001_B$0.20$opt_mat_qbv3_type_ii_error_001_B$, true, $opexp_mat_qbv3_type_ii_error_001_B$Correct. Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_type_ii_error_001_B$, 20),
    ('mat-qbv3-type-ii-error-001', 'C', $opt_mat_qbv3_type_ii_error_001_C$0.80$opt_mat_qbv3_type_ii_error_001_C$, false, $opexp_mat_qbv3_type_ii_error_001_C$Incorrect. A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure. The option `0.80` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_type_ii_error_001_C$, 30),
    ('mat-qbv3-type-ii-error-001', 'D', $opt_mat_qbv3_type_ii_error_001_D$0.95$opt_mat_qbv3_type_ii_error_001_D$, false, $opexp_mat_qbv3_type_ii_error_001_D$Incorrect. A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure. The option `0.95` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_type_ii_error_001_D$, 40),
    ('mat-qbv3-statistical-power-001', 'A', $opt_mat_qbv3_statistical_power_001_A$Halve$opt_mat_qbv3_statistical_power_001_A$, false, $opexp_mat_qbv3_statistical_power_001_A$Incorrect. Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals. The option `Halve` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_statistical_power_001_A$, 10),
    ('mat-qbv3-statistical-power-001', 'B', $opt_mat_qbv3_statistical_power_001_B$Double$opt_mat_qbv3_statistical_power_001_B$, false, $opexp_mat_qbv3_statistical_power_001_B$Incorrect. Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals. The option `Double` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_statistical_power_001_B$, 20),
    ('mat-qbv3-statistical-power-001', 'C', $opt_mat_qbv3_statistical_power_001_C$Quadruple$opt_mat_qbv3_statistical_power_001_C$, true, $opexp_mat_qbv3_statistical_power_001_C$Correct. Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_statistical_power_001_C$, 30),
    ('mat-qbv3-statistical-power-001', 'D', $opt_mat_qbv3_statistical_power_001_D$Increase eightfold$opt_mat_qbv3_statistical_power_001_D$, false, $opexp_mat_qbv3_statistical_power_001_D$Incorrect. Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals. The option `Increase eightfold` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_statistical_power_001_D$, 40)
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
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-001 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-001 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-002 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-002 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-003 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-003 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-004 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-004 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-005 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-005 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-006 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-006 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-007 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-007 2
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-008 1
-- QBV3_HINT mat-qbv3-null-alternative-hypotheses-008 2
-- QBV3_HINT mat-qbv3-test-statistic-001 1
-- QBV3_HINT mat-qbv3-test-statistic-001 2
-- QBV3_HINT mat-qbv3-test-statistic-002 1
-- QBV3_HINT mat-qbv3-test-statistic-002 2
-- QBV3_HINT mat-qbv3-test-statistic-003 1
-- QBV3_HINT mat-qbv3-test-statistic-003 2
-- QBV3_HINT mat-qbv3-test-statistic-004 1
-- QBV3_HINT mat-qbv3-test-statistic-004 2
-- QBV3_HINT mat-qbv3-test-statistic-005 1
-- QBV3_HINT mat-qbv3-test-statistic-005 2
-- QBV3_HINT mat-qbv3-test-statistic-006 1
-- QBV3_HINT mat-qbv3-test-statistic-006 2
-- QBV3_HINT mat-qbv3-test-statistic-007 1
-- QBV3_HINT mat-qbv3-test-statistic-007 2
-- QBV3_HINT mat-qbv3-test-statistic-008 1
-- QBV3_HINT mat-qbv3-test-statistic-008 2
-- QBV3_HINT mat-qbv3-p-value-001 1
-- QBV3_HINT mat-qbv3-p-value-001 2
-- QBV3_HINT mat-qbv3-p-value-002 1
-- QBV3_HINT mat-qbv3-p-value-002 2
-- QBV3_HINT mat-qbv3-p-value-003 1
-- QBV3_HINT mat-qbv3-p-value-003 2
-- QBV3_HINT mat-qbv3-p-value-004 1
-- QBV3_HINT mat-qbv3-p-value-004 2
-- QBV3_HINT mat-qbv3-p-value-005 1
-- QBV3_HINT mat-qbv3-p-value-005 2
-- QBV3_HINT mat-qbv3-p-value-006 1
-- QBV3_HINT mat-qbv3-p-value-006 2
-- QBV3_HINT mat-qbv3-p-value-007 1
-- QBV3_HINT mat-qbv3-p-value-007 2
-- QBV3_HINT mat-qbv3-p-value-008 1
-- QBV3_HINT mat-qbv3-p-value-008 2
-- QBV3_HINT mat-qbv3-significance-level-001 1
-- QBV3_HINT mat-qbv3-significance-level-001 2
-- QBV3_HINT mat-qbv3-significance-level-002 1
-- QBV3_HINT mat-qbv3-significance-level-002 2
-- QBV3_HINT mat-qbv3-significance-level-003 1
-- QBV3_HINT mat-qbv3-significance-level-003 2
-- QBV3_HINT mat-qbv3-significance-level-004 1
-- QBV3_HINT mat-qbv3-significance-level-004 2
-- QBV3_HINT mat-qbv3-significance-level-005 1
-- QBV3_HINT mat-qbv3-significance-level-005 2
-- QBV3_HINT mat-qbv3-significance-level-006 1
-- QBV3_HINT mat-qbv3-significance-level-006 2
-- QBV3_HINT mat-qbv3-significance-level-007 1
-- QBV3_HINT mat-qbv3-significance-level-007 2
-- QBV3_HINT mat-qbv3-significance-level-008 1
-- QBV3_HINT mat-qbv3-significance-level-008 2
-- QBV3_HINT mat-qbv3-type-i-error-001 1
-- QBV3_HINT mat-qbv3-type-i-error-001 2
-- QBV3_HINT mat-qbv3-type-i-error-002 1
-- QBV3_HINT mat-qbv3-type-i-error-002 2
-- QBV3_HINT mat-qbv3-type-i-error-003 1
-- QBV3_HINT mat-qbv3-type-i-error-003 2
-- QBV3_HINT mat-qbv3-type-i-error-004 1
-- QBV3_HINT mat-qbv3-type-i-error-004 2
-- QBV3_HINT mat-qbv3-type-i-error-005 1
-- QBV3_HINT mat-qbv3-type-i-error-005 2
-- QBV3_HINT mat-qbv3-type-i-error-006 1
-- QBV3_HINT mat-qbv3-type-i-error-006 2
-- QBV3_HINT mat-qbv3-type-i-error-007 1
-- QBV3_HINT mat-qbv3-type-i-error-007 2
-- QBV3_HINT mat-qbv3-type-i-error-008 1
-- QBV3_HINT mat-qbv3-type-i-error-008 2
-- QBV3_HINT mat-qbv3-type-ii-error-001 1
-- QBV3_HINT mat-qbv3-type-ii-error-001 2
-- QBV3_HINT mat-qbv3-type-ii-error-002 1
-- QBV3_HINT mat-qbv3-type-ii-error-002 2
-- QBV3_HINT mat-qbv3-type-ii-error-003 1
-- QBV3_HINT mat-qbv3-type-ii-error-003 2
-- QBV3_HINT mat-qbv3-type-ii-error-004 1
-- QBV3_HINT mat-qbv3-type-ii-error-004 2
-- QBV3_HINT mat-qbv3-type-ii-error-005 1
-- QBV3_HINT mat-qbv3-type-ii-error-005 2
-- QBV3_HINT mat-qbv3-type-ii-error-006 1
-- QBV3_HINT mat-qbv3-type-ii-error-006 2
-- QBV3_HINT mat-qbv3-type-ii-error-007 1
-- QBV3_HINT mat-qbv3-type-ii-error-007 2
-- QBV3_HINT mat-qbv3-type-ii-error-008 1
-- QBV3_HINT mat-qbv3-type-ii-error-008 2
-- QBV3_HINT mat-qbv3-statistical-power-001 1
-- QBV3_HINT mat-qbv3-statistical-power-001 2
-- QBV3_HINT mat-qbv3-statistical-power-002 1
-- QBV3_HINT mat-qbv3-statistical-power-002 2
-- QBV3_HINT mat-qbv3-statistical-power-003 1
-- QBV3_HINT mat-qbv3-statistical-power-003 2
-- QBV3_HINT mat-qbv3-statistical-power-004 1
-- QBV3_HINT mat-qbv3-statistical-power-004 2
-- QBV3_HINT mat-qbv3-statistical-power-005 1
-- QBV3_HINT mat-qbv3-statistical-power-005 2
-- QBV3_HINT mat-qbv3-statistical-power-006 1
-- QBV3_HINT mat-qbv3-statistical-power-006 2
-- QBV3_HINT mat-qbv3-statistical-power-007 1
-- QBV3_HINT mat-qbv3-statistical-power-007 2
-- QBV3_HINT mat-qbv3-statistical-power-008 1
-- QBV3_HINT mat-qbv3-statistical-power-008 2
    ('mat-qbv3-null-alternative-hypotheses-001', $hint_mat_qbv3_null_alternative_hypotheses_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_null_alternative_hypotheses_001_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-001', $hint_mat_qbv3_null_alternative_hypotheses_001_2$Use this governing idea: Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.$hint_mat_qbv3_null_alternative_hypotheses_001_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-002', $hint_mat_qbv3_null_alternative_hypotheses_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_null_alternative_hypotheses_002_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-002', $hint_mat_qbv3_null_alternative_hypotheses_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.$hint_mat_qbv3_null_alternative_hypotheses_002_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-003', $hint_mat_qbv3_null_alternative_hypotheses_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_null_alternative_hypotheses_003_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-003', $hint_mat_qbv3_null_alternative_hypotheses_003_2$Use the principle: Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.$hint_mat_qbv3_null_alternative_hypotheses_003_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-004', $hint_mat_qbv3_null_alternative_hypotheses_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_null_alternative_hypotheses_004_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-004', $hint_mat_qbv3_null_alternative_hypotheses_004_2$Compare the case with this distinction: Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.$hint_mat_qbv3_null_alternative_hypotheses_004_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-005', $hint_mat_qbv3_null_alternative_hypotheses_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_null_alternative_hypotheses_005_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-005', $hint_mat_qbv3_null_alternative_hypotheses_005_2$The derivation should remain consistent with: Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.$hint_mat_qbv3_null_alternative_hypotheses_005_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-006', $hint_mat_qbv3_null_alternative_hypotheses_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_null_alternative_hypotheses_006_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-006', $hint_mat_qbv3_null_alternative_hypotheses_006_2$Check whether the code respects this principle: Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.$hint_mat_qbv3_null_alternative_hypotheses_006_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-007', $hint_mat_qbv3_null_alternative_hypotheses_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_null_alternative_hypotheses_007_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-007', $hint_mat_qbv3_null_alternative_hypotheses_007_2$A strong critique should use this contrast: Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.$hint_mat_qbv3_null_alternative_hypotheses_007_2$, 2, 20),
    ('mat-qbv3-null-alternative-hypotheses-008', $hint_mat_qbv3_null_alternative_hypotheses_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_null_alternative_hypotheses_008_1$, 1, 10),
    ('mat-qbv3-null-alternative-hypotheses-008', $hint_mat_qbv3_null_alternative_hypotheses_008_2$Keep the advanced argument anchored to: Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.$hint_mat_qbv3_null_alternative_hypotheses_008_2$, 2, 20),
    ('mat-qbv3-test-statistic-001', $hint_mat_qbv3_test_statistic_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_test_statistic_001_1$, 1, 10),
    ('mat-qbv3-test-statistic-001', $hint_mat_qbv3_test_statistic_001_2$Use this governing idea: A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.$hint_mat_qbv3_test_statistic_001_2$, 2, 20),
    ('mat-qbv3-test-statistic-002', $hint_mat_qbv3_test_statistic_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_test_statistic_002_1$, 1, 10),
    ('mat-qbv3-test-statistic-002', $hint_mat_qbv3_test_statistic_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.$hint_mat_qbv3_test_statistic_002_2$, 2, 20),
    ('mat-qbv3-test-statistic-003', $hint_mat_qbv3_test_statistic_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_test_statistic_003_1$, 1, 10),
    ('mat-qbv3-test-statistic-003', $hint_mat_qbv3_test_statistic_003_2$Use the principle: A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.$hint_mat_qbv3_test_statistic_003_2$, 2, 20),
    ('mat-qbv3-test-statistic-004', $hint_mat_qbv3_test_statistic_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_test_statistic_004_1$, 1, 10),
    ('mat-qbv3-test-statistic-004', $hint_mat_qbv3_test_statistic_004_2$Compare the case with this distinction: The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.$hint_mat_qbv3_test_statistic_004_2$, 2, 20),
    ('mat-qbv3-test-statistic-005', $hint_mat_qbv3_test_statistic_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_test_statistic_005_1$, 1, 10),
    ('mat-qbv3-test-statistic-005', $hint_mat_qbv3_test_statistic_005_2$The derivation should remain consistent with: A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.$hint_mat_qbv3_test_statistic_005_2$, 2, 20),
    ('mat-qbv3-test-statistic-006', $hint_mat_qbv3_test_statistic_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_test_statistic_006_1$, 1, 10),
    ('mat-qbv3-test-statistic-006', $hint_mat_qbv3_test_statistic_006_2$Check whether the code respects this principle: A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.$hint_mat_qbv3_test_statistic_006_2$, 2, 20),
    ('mat-qbv3-test-statistic-007', $hint_mat_qbv3_test_statistic_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_test_statistic_007_1$, 1, 10),
    ('mat-qbv3-test-statistic-007', $hint_mat_qbv3_test_statistic_007_2$A strong critique should use this contrast: The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.$hint_mat_qbv3_test_statistic_007_2$, 2, 20),
    ('mat-qbv3-test-statistic-008', $hint_mat_qbv3_test_statistic_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_test_statistic_008_1$, 1, 10),
    ('mat-qbv3-test-statistic-008', $hint_mat_qbv3_test_statistic_008_2$Keep the advanced argument anchored to: A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.$hint_mat_qbv3_test_statistic_008_2$, 2, 20),
    ('mat-qbv3-p-value-001', $hint_mat_qbv3_p_value_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_p_value_001_1$, 1, 10),
    ('mat-qbv3-p-value-001', $hint_mat_qbv3_p_value_001_2$Use this governing idea: A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.$hint_mat_qbv3_p_value_001_2$, 2, 20),
    ('mat-qbv3-p-value-002', $hint_mat_qbv3_p_value_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_p_value_002_1$, 1, 10),
    ('mat-qbv3-p-value-002', $hint_mat_qbv3_p_value_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.$hint_mat_qbv3_p_value_002_2$, 2, 20),
    ('mat-qbv3-p-value-003', $hint_mat_qbv3_p_value_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_p_value_003_1$, 1, 10),
    ('mat-qbv3-p-value-003', $hint_mat_qbv3_p_value_003_2$Use the principle: A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.$hint_mat_qbv3_p_value_003_2$, 2, 20),
    ('mat-qbv3-p-value-004', $hint_mat_qbv3_p_value_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_p_value_004_1$, 1, 10),
    ('mat-qbv3-p-value-004', $hint_mat_qbv3_p_value_004_2$Compare the case with this distinction: Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.$hint_mat_qbv3_p_value_004_2$, 2, 20),
    ('mat-qbv3-p-value-005', $hint_mat_qbv3_p_value_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_p_value_005_1$, 1, 10),
    ('mat-qbv3-p-value-005', $hint_mat_qbv3_p_value_005_2$The derivation should remain consistent with: A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.$hint_mat_qbv3_p_value_005_2$, 2, 20),
    ('mat-qbv3-p-value-006', $hint_mat_qbv3_p_value_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_p_value_006_1$, 1, 10),
    ('mat-qbv3-p-value-006', $hint_mat_qbv3_p_value_006_2$Check whether the code respects this principle: A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.$hint_mat_qbv3_p_value_006_2$, 2, 20),
    ('mat-qbv3-p-value-007', $hint_mat_qbv3_p_value_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_p_value_007_1$, 1, 10),
    ('mat-qbv3-p-value-007', $hint_mat_qbv3_p_value_007_2$A strong critique should use this contrast: Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.$hint_mat_qbv3_p_value_007_2$, 2, 20),
    ('mat-qbv3-p-value-008', $hint_mat_qbv3_p_value_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_p_value_008_1$, 1, 10),
    ('mat-qbv3-p-value-008', $hint_mat_qbv3_p_value_008_2$Keep the advanced argument anchored to: A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.$hint_mat_qbv3_p_value_008_2$, 2, 20),
    ('mat-qbv3-significance-level-001', $hint_mat_qbv3_significance_level_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_significance_level_001_1$, 1, 10),
    ('mat-qbv3-significance-level-001', $hint_mat_qbv3_significance_level_001_2$Use this governing idea: The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.$hint_mat_qbv3_significance_level_001_2$, 2, 20),
    ('mat-qbv3-significance-level-002', $hint_mat_qbv3_significance_level_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_significance_level_002_1$, 1, 10),
    ('mat-qbv3-significance-level-002', $hint_mat_qbv3_significance_level_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.$hint_mat_qbv3_significance_level_002_2$, 2, 20),
    ('mat-qbv3-significance-level-003', $hint_mat_qbv3_significance_level_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_significance_level_003_1$, 1, 10),
    ('mat-qbv3-significance-level-003', $hint_mat_qbv3_significance_level_003_2$Use the principle: The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.$hint_mat_qbv3_significance_level_003_2$, 2, 20),
    ('mat-qbv3-significance-level-004', $hint_mat_qbv3_significance_level_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_significance_level_004_1$, 1, 10),
    ('mat-qbv3-significance-level-004', $hint_mat_qbv3_significance_level_004_2$Compare the case with this distinction: Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.$hint_mat_qbv3_significance_level_004_2$, 2, 20),
    ('mat-qbv3-significance-level-005', $hint_mat_qbv3_significance_level_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_significance_level_005_1$, 1, 10),
    ('mat-qbv3-significance-level-005', $hint_mat_qbv3_significance_level_005_2$The derivation should remain consistent with: The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.$hint_mat_qbv3_significance_level_005_2$, 2, 20),
    ('mat-qbv3-significance-level-006', $hint_mat_qbv3_significance_level_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_significance_level_006_1$, 1, 10),
    ('mat-qbv3-significance-level-006', $hint_mat_qbv3_significance_level_006_2$Check whether the code respects this principle: The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.$hint_mat_qbv3_significance_level_006_2$, 2, 20),
    ('mat-qbv3-significance-level-007', $hint_mat_qbv3_significance_level_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_significance_level_007_1$, 1, 10),
    ('mat-qbv3-significance-level-007', $hint_mat_qbv3_significance_level_007_2$A strong critique should use this contrast: Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.$hint_mat_qbv3_significance_level_007_2$, 2, 20),
    ('mat-qbv3-significance-level-008', $hint_mat_qbv3_significance_level_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_significance_level_008_1$, 1, 10),
    ('mat-qbv3-significance-level-008', $hint_mat_qbv3_significance_level_008_2$Keep the advanced argument anchored to: The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.$hint_mat_qbv3_significance_level_008_2$, 2, 20),
    ('mat-qbv3-type-i-error-001', $hint_mat_qbv3_type_i_error_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_type_i_error_001_1$, 1, 10),
    ('mat-qbv3-type-i-error-001', $hint_mat_qbv3_type_i_error_001_2$Use this governing idea: Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.$hint_mat_qbv3_type_i_error_001_2$, 2, 20),
    ('mat-qbv3-type-i-error-002', $hint_mat_qbv3_type_i_error_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_type_i_error_002_1$, 1, 10),
    ('mat-qbv3-type-i-error-002', $hint_mat_qbv3_type_i_error_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.$hint_mat_qbv3_type_i_error_002_2$, 2, 20),
    ('mat-qbv3-type-i-error-003', $hint_mat_qbv3_type_i_error_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_type_i_error_003_1$, 1, 10),
    ('mat-qbv3-type-i-error-003', $hint_mat_qbv3_type_i_error_003_2$Use the principle: Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.$hint_mat_qbv3_type_i_error_003_2$, 2, 20),
    ('mat-qbv3-type-i-error-004', $hint_mat_qbv3_type_i_error_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_type_i_error_004_1$, 1, 10),
    ('mat-qbv3-type-i-error-004', $hint_mat_qbv3_type_i_error_004_2$Compare the case with this distinction: Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.$hint_mat_qbv3_type_i_error_004_2$, 2, 20),
    ('mat-qbv3-type-i-error-005', $hint_mat_qbv3_type_i_error_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_type_i_error_005_1$, 1, 10),
    ('mat-qbv3-type-i-error-005', $hint_mat_qbv3_type_i_error_005_2$The derivation should remain consistent with: Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.$hint_mat_qbv3_type_i_error_005_2$, 2, 20),
    ('mat-qbv3-type-i-error-006', $hint_mat_qbv3_type_i_error_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_type_i_error_006_1$, 1, 10),
    ('mat-qbv3-type-i-error-006', $hint_mat_qbv3_type_i_error_006_2$Check whether the code respects this principle: Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.$hint_mat_qbv3_type_i_error_006_2$, 2, 20),
    ('mat-qbv3-type-i-error-007', $hint_mat_qbv3_type_i_error_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_type_i_error_007_1$, 1, 10),
    ('mat-qbv3-type-i-error-007', $hint_mat_qbv3_type_i_error_007_2$A strong critique should use this contrast: Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.$hint_mat_qbv3_type_i_error_007_2$, 2, 20),
    ('mat-qbv3-type-i-error-008', $hint_mat_qbv3_type_i_error_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_type_i_error_008_1$, 1, 10),
    ('mat-qbv3-type-i-error-008', $hint_mat_qbv3_type_i_error_008_2$Keep the advanced argument anchored to: Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.$hint_mat_qbv3_type_i_error_008_2$, 2, 20),
    ('mat-qbv3-type-ii-error-001', $hint_mat_qbv3_type_ii_error_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_type_ii_error_001_1$, 1, 10),
    ('mat-qbv3-type-ii-error-001', $hint_mat_qbv3_type_ii_error_001_2$Use this governing idea: Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.$hint_mat_qbv3_type_ii_error_001_2$, 2, 20),
    ('mat-qbv3-type-ii-error-002', $hint_mat_qbv3_type_ii_error_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_type_ii_error_002_1$, 1, 10),
    ('mat-qbv3-type-ii-error-002', $hint_mat_qbv3_type_ii_error_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.$hint_mat_qbv3_type_ii_error_002_2$, 2, 20),
    ('mat-qbv3-type-ii-error-003', $hint_mat_qbv3_type_ii_error_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_type_ii_error_003_1$, 1, 10),
    ('mat-qbv3-type-ii-error-003', $hint_mat_qbv3_type_ii_error_003_2$Use the principle: Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.$hint_mat_qbv3_type_ii_error_003_2$, 2, 20),
    ('mat-qbv3-type-ii-error-004', $hint_mat_qbv3_type_ii_error_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_type_ii_error_004_1$, 1, 10),
    ('mat-qbv3-type-ii-error-004', $hint_mat_qbv3_type_ii_error_004_2$Compare the case with this distinction: A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.$hint_mat_qbv3_type_ii_error_004_2$, 2, 20),
    ('mat-qbv3-type-ii-error-005', $hint_mat_qbv3_type_ii_error_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_type_ii_error_005_1$, 1, 10),
    ('mat-qbv3-type-ii-error-005', $hint_mat_qbv3_type_ii_error_005_2$The derivation should remain consistent with: Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.$hint_mat_qbv3_type_ii_error_005_2$, 2, 20),
    ('mat-qbv3-type-ii-error-006', $hint_mat_qbv3_type_ii_error_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_type_ii_error_006_1$, 1, 10),
    ('mat-qbv3-type-ii-error-006', $hint_mat_qbv3_type_ii_error_006_2$Check whether the code respects this principle: Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.$hint_mat_qbv3_type_ii_error_006_2$, 2, 20),
    ('mat-qbv3-type-ii-error-007', $hint_mat_qbv3_type_ii_error_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_type_ii_error_007_1$, 1, 10),
    ('mat-qbv3-type-ii-error-007', $hint_mat_qbv3_type_ii_error_007_2$A strong critique should use this contrast: A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.$hint_mat_qbv3_type_ii_error_007_2$, 2, 20),
    ('mat-qbv3-type-ii-error-008', $hint_mat_qbv3_type_ii_error_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_type_ii_error_008_1$, 1, 10),
    ('mat-qbv3-type-ii-error-008', $hint_mat_qbv3_type_ii_error_008_2$Keep the advanced argument anchored to: Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.$hint_mat_qbv3_type_ii_error_008_2$, 2, 20),
    ('mat-qbv3-statistical-power-001', $hint_mat_qbv3_statistical_power_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_statistical_power_001_1$, 1, 10),
    ('mat-qbv3-statistical-power-001', $hint_mat_qbv3_statistical_power_001_2$Use this governing idea: Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.$hint_mat_qbv3_statistical_power_001_2$, 2, 20),
    ('mat-qbv3-statistical-power-002', $hint_mat_qbv3_statistical_power_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_statistical_power_002_1$, 1, 10),
    ('mat-qbv3-statistical-power-002', $hint_mat_qbv3_statistical_power_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.$hint_mat_qbv3_statistical_power_002_2$, 2, 20),
    ('mat-qbv3-statistical-power-003', $hint_mat_qbv3_statistical_power_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_statistical_power_003_1$, 1, 10),
    ('mat-qbv3-statistical-power-003', $hint_mat_qbv3_statistical_power_003_2$Use the principle: Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.$hint_mat_qbv3_statistical_power_003_2$, 2, 20),
    ('mat-qbv3-statistical-power-004', $hint_mat_qbv3_statistical_power_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_statistical_power_004_1$, 1, 10),
    ('mat-qbv3-statistical-power-004', $hint_mat_qbv3_statistical_power_004_2$Compare the case with this distinction: Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.$hint_mat_qbv3_statistical_power_004_2$, 2, 20),
    ('mat-qbv3-statistical-power-005', $hint_mat_qbv3_statistical_power_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_statistical_power_005_1$, 1, 10),
    ('mat-qbv3-statistical-power-005', $hint_mat_qbv3_statistical_power_005_2$The derivation should remain consistent with: Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.$hint_mat_qbv3_statistical_power_005_2$, 2, 20),
    ('mat-qbv3-statistical-power-006', $hint_mat_qbv3_statistical_power_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_statistical_power_006_1$, 1, 10),
    ('mat-qbv3-statistical-power-006', $hint_mat_qbv3_statistical_power_006_2$Check whether the code respects this principle: Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.$hint_mat_qbv3_statistical_power_006_2$, 2, 20),
    ('mat-qbv3-statistical-power-007', $hint_mat_qbv3_statistical_power_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_statistical_power_007_1$, 1, 10),
    ('mat-qbv3-statistical-power-007', $hint_mat_qbv3_statistical_power_007_2$A strong critique should use this contrast: Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.$hint_mat_qbv3_statistical_power_007_2$, 2, 20),
    ('mat-qbv3-statistical-power-008', $hint_mat_qbv3_statistical_power_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_statistical_power_008_1$, 1, 10),
    ('mat-qbv3-statistical-power-008', $hint_mat_qbv3_statistical_power_008_2$Keep the advanced argument anchored to: Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.$hint_mat_qbv3_statistical_power_008_2$, 2, 20)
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
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-001
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-002
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-003
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-004
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-005
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-006
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-007
-- QBV3_SOLUTION mat-qbv3-null-alternative-hypotheses-008
-- QBV3_SOLUTION mat-qbv3-test-statistic-001
-- QBV3_SOLUTION mat-qbv3-test-statistic-002
-- QBV3_SOLUTION mat-qbv3-test-statistic-003
-- QBV3_SOLUTION mat-qbv3-test-statistic-004
-- QBV3_SOLUTION mat-qbv3-test-statistic-005
-- QBV3_SOLUTION mat-qbv3-test-statistic-006
-- QBV3_SOLUTION mat-qbv3-test-statistic-007
-- QBV3_SOLUTION mat-qbv3-test-statistic-008
-- QBV3_SOLUTION mat-qbv3-p-value-001
-- QBV3_SOLUTION mat-qbv3-p-value-002
-- QBV3_SOLUTION mat-qbv3-p-value-003
-- QBV3_SOLUTION mat-qbv3-p-value-004
-- QBV3_SOLUTION mat-qbv3-p-value-005
-- QBV3_SOLUTION mat-qbv3-p-value-006
-- QBV3_SOLUTION mat-qbv3-p-value-007
-- QBV3_SOLUTION mat-qbv3-p-value-008
-- QBV3_SOLUTION mat-qbv3-significance-level-001
-- QBV3_SOLUTION mat-qbv3-significance-level-002
-- QBV3_SOLUTION mat-qbv3-significance-level-003
-- QBV3_SOLUTION mat-qbv3-significance-level-004
-- QBV3_SOLUTION mat-qbv3-significance-level-005
-- QBV3_SOLUTION mat-qbv3-significance-level-006
-- QBV3_SOLUTION mat-qbv3-significance-level-007
-- QBV3_SOLUTION mat-qbv3-significance-level-008
-- QBV3_SOLUTION mat-qbv3-type-i-error-001
-- QBV3_SOLUTION mat-qbv3-type-i-error-002
-- QBV3_SOLUTION mat-qbv3-type-i-error-003
-- QBV3_SOLUTION mat-qbv3-type-i-error-004
-- QBV3_SOLUTION mat-qbv3-type-i-error-005
-- QBV3_SOLUTION mat-qbv3-type-i-error-006
-- QBV3_SOLUTION mat-qbv3-type-i-error-007
-- QBV3_SOLUTION mat-qbv3-type-i-error-008
-- QBV3_SOLUTION mat-qbv3-type-ii-error-001
-- QBV3_SOLUTION mat-qbv3-type-ii-error-002
-- QBV3_SOLUTION mat-qbv3-type-ii-error-003
-- QBV3_SOLUTION mat-qbv3-type-ii-error-004
-- QBV3_SOLUTION mat-qbv3-type-ii-error-005
-- QBV3_SOLUTION mat-qbv3-type-ii-error-006
-- QBV3_SOLUTION mat-qbv3-type-ii-error-007
-- QBV3_SOLUTION mat-qbv3-type-ii-error-008
-- QBV3_SOLUTION mat-qbv3-statistical-power-001
-- QBV3_SOLUTION mat-qbv3-statistical-power-002
-- QBV3_SOLUTION mat-qbv3-statistical-power-003
-- QBV3_SOLUTION mat-qbv3-statistical-power-004
-- QBV3_SOLUTION mat-qbv3-statistical-power-005
-- QBV3_SOLUTION mat-qbv3-statistical-power-006
-- QBV3_SOLUTION mat-qbv3-statistical-power-007
-- QBV3_SOLUTION mat-qbv3-statistical-power-008
    ('mat-qbv3-null-alternative-hypotheses-001', $final_mat_qbv3_null_alternative_hypotheses_001$B$final_mat_qbv3_null_alternative_hypotheses_001$, $solution_mat_qbv3_null_alternative_hypotheses_001$### Core reasoning

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Distinction that matters

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_null_alternative_hypotheses_001$, $marking_mat_qbv3_null_alternative_hypotheses_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_null_alternative_hypotheses_001$, $errors_mat_qbv3_null_alternative_hypotheses_001$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_null_alternative_hypotheses_001$),
    ('mat-qbv3-null-alternative-hypotheses-002', $final_mat_qbv3_null_alternative_hypotheses_002$Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.$final_mat_qbv3_null_alternative_hypotheses_002$, $solution_mat_qbv3_null_alternative_hypotheses_002$### Core reasoning

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Distinction that matters

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_null_alternative_hypotheses_002$, $marking_mat_qbv3_null_alternative_hypotheses_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_null_alternative_hypotheses_002$, $errors_mat_qbv3_null_alternative_hypotheses_002$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_null_alternative_hypotheses_002$),
    ('mat-qbv3-null-alternative-hypotheses-003', $final_mat_qbv3_null_alternative_hypotheses_003$A common formulation is `H0: θ ≤ -5` versus `H1: θ > -5`. The null contains effects that are inferior by at least the unacceptable margin; rejection supports non-inferiority.$final_mat_qbv3_null_alternative_hypotheses_003$, $solution_mat_qbv3_null_alternative_hypotheses_003$### Worked answer

A common formulation is `H0: θ ≤ -5` versus `H1: θ > -5`. The null contains effects that are inferior by at least the unacceptable margin; rejection supports non-inferiority.

### Why this is the correct route

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Check against a common shortcut

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_null_alternative_hypotheses_003$, $marking_mat_qbv3_null_alternative_hypotheses_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_null_alternative_hypotheses_003$, $errors_mat_qbv3_null_alternative_hypotheses_003$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_null_alternative_hypotheses_003$),
    ('mat-qbv3-null-alternative-hypotheses-004', $final_mat_qbv3_null_alternative_hypotheses_004$Non-rejection of exact zero may simply reflect low precision. To claim equivalence, define a clinically acceptable margin in advance and perform an equivalence test/CI procedure that rules out effects outside that region with adequate precision.$final_mat_qbv3_null_alternative_hypotheses_004$, $solution_mat_qbv3_null_alternative_hypotheses_004$### Diagnosis

Non-rejection of exact zero may simply reflect low precision. To claim equivalence, define a clinically acceptable margin in advance and perform an equivalence test/CI procedure that rules out effects outside that region with adequate precision.

### Statistical principle

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### What a weak answer would miss

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_null_alternative_hypotheses_004$, $marking_mat_qbv3_null_alternative_hypotheses_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_null_alternative_hypotheses_004$, $errors_mat_qbv3_null_alternative_hypotheses_004$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_null_alternative_hypotheses_004$),
    ('mat-qbv3-null-alternative-hypotheses-005', $final_mat_qbv3_null_alternative_hypotheses_005$If β=(β0,β1,β2,β3,...)', choose R with rows selecting β2 and β3, e.g. rows `[0,0,1,0,...]` and `[0,0,0,1,...]`, with r=(0,0)'. Rank(R)=2, so there are two independent restrictions.$final_mat_qbv3_null_alternative_hypotheses_005$, $solution_mat_qbv3_null_alternative_hypotheses_005$### Derivation / justification

If β=(β0,β1,β2,β3,...)', choose R with rows selecting β2 and β3, e.g. rows `[0,0,1,0,...]` and `[0,0,0,1,...]`, with r=(0,0)'. Rank(R)=2, so there are two independent restrictions.

### Interpretation

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Boundary of the result

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_null_alternative_hypotheses_005$, $marking_mat_qbv3_null_alternative_hypotheses_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_null_alternative_hypotheses_005$, $errors_mat_qbv3_null_alternative_hypotheses_005$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_null_alternative_hypotheses_005$),
    ('mat-qbv3-null-alternative-hypotheses-006', $final_mat_qbv3_null_alternative_hypotheses_006$The factor is represented by multiple coefficients. Use a joint test of all factor-related coefficients, such as an F/Wald/LR test comparing full and restricted models. Testing one dummy coefficient is not the overall factor hypothesis.$final_mat_qbv3_null_alternative_hypotheses_006$, $solution_mat_qbv3_null_alternative_hypotheses_006$### Code reasoning

The factor is represented by multiple coefficients. Use a joint test of all factor-related coefficients, such as an F/Wald/LR test comparing full and restricted models. Testing one dummy coefficient is not the overall factor hypothesis.

### Statistical interpretation

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Failure mode to avoid

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_null_alternative_hypotheses_006$, $marking_mat_qbv3_null_alternative_hypotheses_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_null_alternative_hypotheses_006$, $errors_mat_qbv3_null_alternative_hypotheses_006$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_null_alternative_hypotheses_006$),
    ('mat-qbv3-null-alternative-hypotheses-007', $final_mat_qbv3_null_alternative_hypotheses_007$The direction must be chosen from the scientific question before seeing results. Switching to one-sided after observing the sign effectively uses the data twice and inflates Type I error. If effects in either direction matter, a two-sided test is appropriate.$final_mat_qbv3_null_alternative_hypotheses_007$, $solution_mat_qbv3_null_alternative_hypotheses_007$### Evaluation

The direction must be chosen from the scientific question before seeing results. Switching to one-sided after observing the sign effectively uses the data twice and inflates Type I error. If effects in either direction matter, a two-sided test is appropriate.

### Governing principle

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Important qualification

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_null_alternative_hypotheses_007$, $marking_mat_qbv3_null_alternative_hypotheses_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_null_alternative_hypotheses_007$, $errors_mat_qbv3_null_alternative_hypotheses_007$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_null_alternative_hypotheses_007$),
    ('mat-qbv3-null-alternative-hypotheses-008', $final_mat_qbv3_null_alternative_hypotheses_008$Examples include testing a variance component equal to zero (boundary of parameter space) and testing an additional mixture component where nuisance parameters are unidentified under the null. Regularity assumptions such as interior parameters and identifiable nuisance structure fail, producing nonstandard null distributions.$final_mat_qbv3_null_alternative_hypotheses_008$, $solution_mat_qbv3_null_alternative_hypotheses_008$### Research-level answer

Examples include testing a variance component equal to zero (boundary of parameter space) and testing an additional mixture component where nuisance parameters are unidentified under the null. Regularity assumptions such as interior parameters and identifiable nuisance structure fail, producing nonstandard null distributions.

### Foundation

Statistical hypotheses are subsets of a parameter/model space. A useful null/alternative pair must correspond to the scientific estimand, distinguish simple from composite restrictions, and handle one-sided, equivalence or non-inferiority questions explicitly.

### Contrast / limitation

Failure to reject a point null does not establish equivalence. A scientifically meaningful null can be a region, and nuisance parameters can remain unknown even when the target parameter is fixed under H0.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_null_alternative_hypotheses_008$, $marking_mat_qbv3_null_alternative_hypotheses_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_null_alternative_hypotheses_008$, $errors_mat_qbv3_null_alternative_hypotheses_008$Treating non-rejection as equivalence; choosing one-sided alternatives after seeing data; ignoring nuisance parameters; testing one dummy instead of a joint factor; assuming every point-null LR test is regular. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_null_alternative_hypotheses_008$),
    ('mat-qbv3-test-statistic-001', $final_mat_qbv3_test_statistic_001$B$final_mat_qbv3_test_statistic_001$, $solution_mat_qbv3_test_statistic_001$### Core reasoning

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Distinction that matters

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_test_statistic_001$, $marking_mat_qbv3_test_statistic_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_test_statistic_001$, $errors_mat_qbv3_test_statistic_001$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_test_statistic_001$),
    ('mat-qbv3-test-statistic-002', $final_mat_qbv3_test_statistic_002$A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.$final_mat_qbv3_test_statistic_002$, $solution_mat_qbv3_test_statistic_002$### Core reasoning

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Distinction that matters

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_test_statistic_002$, $marking_mat_qbv3_test_statistic_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_test_statistic_002$, $errors_mat_qbv3_test_statistic_002$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_test_statistic_002$),
    ('mat-qbv3-test-statistic-003', $final_mat_qbv3_test_statistic_003$SE=`10/5=2`; `t=(104-100)/2=2`. Under H0 and iid normal sampling, the exact reference distribution is t with 24 degrees of freedom.$final_mat_qbv3_test_statistic_003$, $solution_mat_qbv3_test_statistic_003$### Worked answer

SE=`10/5=2`; `t=(104-100)/2=2`. Under H0 and iid normal sampling, the exact reference distribution is t with 24 degrees of freedom.

### Why this is the correct route

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Check against a common shortcut

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_test_statistic_003$, $marking_mat_qbv3_test_statistic_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_test_statistic_003$, $errors_mat_qbv3_test_statistic_003$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_test_statistic_003$),
    ('mat-qbv3-test-statistic-004', $final_mat_qbv3_test_statistic_004$A statistic such as estimate/SE measures signal relative to expected sampling noise. A gives z/t≈10, B≈1. The raw effect alone does not measure compatibility with H0 because precision differs.$final_mat_qbv3_test_statistic_004$, $solution_mat_qbv3_test_statistic_004$### Diagnosis

A statistic such as estimate/SE measures signal relative to expected sampling noise. A gives z/t≈10, B≈1. The raw effect alone does not measure compatibility with H0 because precision differs.

### Statistical principle

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### What a weak answer would miss

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_test_statistic_004$, $marking_mat_qbv3_test_statistic_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_test_statistic_004$, $errors_mat_qbv3_test_statistic_004$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_test_statistic_004$),
    ('mat-qbv3-test-statistic-005', $final_mat_qbv3_test_statistic_005$The score uses the gradient of log-likelihood evaluated at the null estimate, asking whether the likelihood is locally sloping away from H0. LR compares maximised log-likelihood values under H0 and the full parameter space, so both fits are required.$final_mat_qbv3_test_statistic_005$, $solution_mat_qbv3_test_statistic_005$### Derivation / justification

The score uses the gradient of log-likelihood evaluated at the null estimate, asking whether the likelihood is locally sloping away from H0. LR compares maximised log-likelihood values under H0 and the full parameter space, so both fits are required.

### Interpretation

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Boundary of the result

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_test_statistic_005$, $marking_mat_qbv3_test_statistic_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_test_statistic_005$, $errors_mat_qbv3_test_statistic_005$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_test_statistic_005$),
    ('mat-qbv3-test-statistic-006', $final_mat_qbv3_test_statistic_006$Hold outcomes fixed under the sharp null, repeatedly reassign treatment labels according to the actual randomisation scheme, recompute the statistic, and compare the observed statistic to this randomisation distribution. Calibration comes from the assignment mechanism rather than normality.$final_mat_qbv3_test_statistic_006$, $solution_mat_qbv3_test_statistic_006$### Code reasoning

Hold outcomes fixed under the sharp null, repeatedly reassign treatment labels according to the actual randomisation scheme, recompute the statistic, and compare the observed statistic to this randomisation distribution. Calibration comes from the assignment mechanism rather than normality.

### Statistical interpretation

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Failure mode to avoid

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_test_statistic_006$, $marking_mat_qbv3_test_statistic_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_test_statistic_006$, $errors_mat_qbv3_test_statistic_006$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_test_statistic_006$),
    ('mat-qbv3-test-statistic-007', $final_mat_qbv3_test_statistic_007$First-order asymptotic equivalence may be poor. Wald can be unstable because it relies on local normality around the unrestricted estimate and parameterisation; score stays at the null; LR follows likelihood shape but can still have nonstandard boundary calibration. Exact or problem-specific methods may be preferable.$final_mat_qbv3_test_statistic_007$, $solution_mat_qbv3_test_statistic_007$### Evaluation

First-order asymptotic equivalence may be poor. Wald can be unstable because it relies on local normality around the unrestricted estimate and parameterisation; score stays at the null; LR follows likelihood shape but can still have nonstandard boundary calibration. Exact or problem-specific methods may be preferable.

### Governing principle

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Important qualification

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_test_statistic_007$, $marking_mat_qbv3_test_statistic_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_test_statistic_007$, $errors_mat_qbv3_test_statistic_007$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_test_statistic_007$),
    ('mat-qbv3-test-statistic-008', $final_mat_qbv3_test_statistic_008$Studentisation divides a centred estimator/statistic by an estimate of its sampling scale, creating a more nearly pivotal quantity whose distribution is less dependent on unknown nuisance variance. This underlies t tests and often improves bootstrap-t calibration.$final_mat_qbv3_test_statistic_008$, $solution_mat_qbv3_test_statistic_008$### Research-level answer

Studentisation divides a centred estimator/statistic by an estimate of its sampling scale, creating a more nearly pivotal quantity whose distribution is less dependent on unknown nuisance variance. This underlies t tests and often improves bootstrap-t calibration.

### Foundation

A test statistic converts data into an evidence scale calibrated under the null. Common constructions include pivots, Wald, score, likelihood-ratio, F, permutation and randomisation statistics.

### Contrast / limitation

The statistic alone is not evidence without a null reference distribution. Wald, score and likelihood-ratio tests are asymptotically related but can differ in finite samples or nonregular settings.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_test_statistic_008$, $marking_mat_qbv3_test_statistic_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_test_statistic_008$, $errors_mat_qbv3_test_statistic_008$Using a raw estimate without its SE; assuming every statistic is standard normal; confusing score and Wald fits; ignoring the randomisation scheme in permutation tests; trusting Wald tests near boundaries automatically. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_test_statistic_008$),
    ('mat-qbv3-p-value-001', $final_mat_qbv3_p_value_001$C$final_mat_qbv3_p_value_001$, $solution_mat_qbv3_p_value_001$### Core reasoning

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Distinction that matters

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_p_value_001$, $marking_mat_qbv3_p_value_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_p_value_001$, $errors_mat_qbv3_p_value_001$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_p_value_001$),
    ('mat-qbv3-p-value-002', $final_mat_qbv3_p_value_002$A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.$final_mat_qbv3_p_value_002$, $solution_mat_qbv3_p_value_002$### Core reasoning

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Distinction that matters

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_p_value_002$, $marking_mat_qbv3_p_value_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_p_value_002$, $errors_mat_qbv3_p_value_002$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_p_value_002$),
    ('mat-qbv3-p-value-003', $final_mat_qbv3_p_value_003$`p=2P(Z≥2.10)≈2*0.0179≈0.0358`.$final_mat_qbv3_p_value_003$, $solution_mat_qbv3_p_value_003$### Worked answer

`p=2P(Z≥2.10)≈2*0.0179≈0.0358`.

### Why this is the correct route

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Check against a common shortcut

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_p_value_003$, $marking_mat_qbv3_p_value_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_p_value_003$, $errors_mat_qbv3_p_value_003$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_p_value_003$),
    ('mat-qbv3-p-value-004', $final_mat_qbv3_p_value_004$The reported p-value was selected from many opportunities. Under the global null, small minima are expected. Single-test p=0.004 does not account for the search; familywise/FDR or pre-specified outcome procedures are needed.$final_mat_qbv3_p_value_004$, $solution_mat_qbv3_p_value_004$### Diagnosis

The reported p-value was selected from many opportunities. Under the global null, small minima are expected. Single-test p=0.004 does not account for the search; familywise/FDR or pre-specified outcome procedures are needed.

### Statistical principle

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### What a weak answer would miss

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_p_value_004$, $marking_mat_qbv3_p_value_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_p_value_004$, $errors_mat_qbv3_p_value_004$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_p_value_004$),
    ('mat-qbv3-p-value-005', $final_mat_qbv3_p_value_005$For each candidate θ0, test H0:θ=θ0 and compute p(θ0). The set of parameter values not rejected at level α is `{θ0:p(θ0)>α}`. Under standard test–interval duality, this is the corresponding 1−α confidence set.$final_mat_qbv3_p_value_005$, $solution_mat_qbv3_p_value_005$### Derivation / justification

For each candidate θ0, test H0:θ=θ0 and compute p(θ0). The set of parameter values not rejected at level α is `{θ0:p(θ0)>α}`. Under standard test–interval duality, this is the corresponding 1−α confidence set.

### Interpretation

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Boundary of the result

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_p_value_005$, $marking_mat_qbv3_p_value_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_p_value_005$, $errors_mat_qbv3_p_value_005$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_p_value_005$),
    ('mat-qbv3-p-value-006', $final_mat_qbv3_p_value_006$The stopping rule creates repeated chances to cross the threshold, so the distribution of the final p-value under H0 is altered. Use a pre-specified group-sequential design, alpha spending, confidence sequences or always-valid/e-value approaches as appropriate.$final_mat_qbv3_p_value_006$, $solution_mat_qbv3_p_value_006$### Code reasoning

The stopping rule creates repeated chances to cross the threshold, so the distribution of the final p-value under H0 is altered. Use a pre-specified group-sequential design, alpha spending, confidence sequences or always-valid/e-value approaches as appropriate.

### Statistical interpretation

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Failure mode to avoid

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_p_value_006$, $marking_mat_qbv3_p_value_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_p_value_006$, $errors_mat_qbv3_p_value_006$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_p_value_006$),
    ('mat-qbv3-p-value-007', $final_mat_qbv3_p_value_007$The evidence changes continuously, not discontinuously at 0.05. The estimates and intervals are likely nearly identical. Alpha is a decision threshold for error control, not a truth boundary. Report effect magnitude, uncertainty and context.$final_mat_qbv3_p_value_007$, $solution_mat_qbv3_p_value_007$### Evaluation

The evidence changes continuously, not discontinuously at 0.05. The estimates and intervals are likely nearly identical. Alpha is a decision threshold for error control, not a truth boundary. Report effect magnitude, uncertainty and context.

### Governing principle

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Important qualification

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_p_value_007$, $marking_mat_qbv3_p_value_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_p_value_007$, $errors_mat_qbv3_p_value_007$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_p_value_007$),
    ('mat-qbv3-p-value-008', $final_mat_qbv3_p_value_008$Validity means under true H0, `P(p≤α)≤α`. The probability H0 is true given a rejection reverses conditioning and also depends on prevalence/prior of true effects, power and selection. It cannot be inferred from p alone.$final_mat_qbv3_p_value_008$, $solution_mat_qbv3_p_value_008$### Research-level answer

Validity means under true H0, `P(p≤α)≤α`. The probability H0 is true given a rejection reverses conditioning and also depends on prevalence/prior of true effects, power and selection. It cannot be inferred from p alone.

### Foundation

A p-value is a null-model tail probability for a statistic at least as incompatible with H0 as observed. Valid p-values are super-uniform under the null; they are not posterior probabilities of hypotheses or measures of effect size.

### Contrast / limitation

Small p-values can occur for trivial effects in huge samples; large p-values can occur for important effects in underpowered studies. Multiplicity, optional stopping and selective reporting alter calibration.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_p_value_008$, $marking_mat_qbv3_p_value_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_p_value_008$, $errors_mat_qbv3_p_value_008$Interpreting p as P(H0|data); treating p as effect size; dichotomising 0.049 vs 0.051; ignoring multiplicity/optional stopping; saying non-significant means no effect. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_p_value_008$),
    ('mat-qbv3-significance-level-001', $final_mat_qbv3_significance_level_001$B$final_mat_qbv3_significance_level_001$, $solution_mat_qbv3_significance_level_001$### Core reasoning

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Distinction that matters

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_significance_level_001$, $marking_mat_qbv3_significance_level_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_significance_level_001$, $errors_mat_qbv3_significance_level_001$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_significance_level_001$),
    ('mat-qbv3-significance-level-002', $final_mat_qbv3_significance_level_002$The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.$final_mat_qbv3_significance_level_002$, $solution_mat_qbv3_significance_level_002$### Core reasoning

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Distinction that matters

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_significance_level_002$, $marking_mat_qbv3_significance_level_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_significance_level_002$, $errors_mat_qbv3_significance_level_002$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_significance_level_002$),
    ('mat-qbv3-significance-level-003', $final_mat_qbv3_significance_level_003$`0.05/10=0.005` per test.$final_mat_qbv3_significance_level_003$, $solution_mat_qbv3_significance_level_003$### Worked answer

`0.05/10=0.005` per test.

### Why this is the correct route

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Check against a common shortcut

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_significance_level_003$, $marking_mat_qbv3_significance_level_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_significance_level_003$, $errors_mat_qbv3_significance_level_003$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_significance_level_003$),
    ('mat-qbv3-significance-level-004', $final_mat_qbv3_significance_level_004$The threshold was chosen after seeing data, so the claimed pre-specified Type I error control no longer applies. Alpha should be determined by the design/decision context before outcome inspection.$final_mat_qbv3_significance_level_004$, $solution_mat_qbv3_significance_level_004$### Diagnosis

The threshold was chosen after seeing data, so the claimed pre-specified Type I error control no longer applies. Alpha should be determined by the design/decision context before outcome inspection.

### Statistical principle

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### What a weak answer would miss

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_significance_level_004$, $marking_mat_qbv3_significance_level_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_significance_level_004$, $errors_mat_qbv3_significance_level_004$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_significance_level_004$),
    ('mat-qbv3-significance-level-005', $final_mat_qbv3_significance_level_005$Choose c so `P_H0(Z≥c)=α`; therefore `c=z_{1-α}`. Reject if observed Z≥c. Smaller α increases the quantile c, making rejection harder and usually reducing power at fixed n/effect.$final_mat_qbv3_significance_level_005$, $solution_mat_qbv3_significance_level_005$### Derivation / justification

Choose c so `P_H0(Z≥c)=α`; therefore `c=z_{1-α}`. Reject if observed Z≥c. Smaller α increases the quantile c, making rejection harder and usually reducing power at fixed n/effect.

### Interpretation

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Boundary of the result

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_significance_level_005$, $marking_mat_qbv3_significance_level_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_significance_level_005$, $errors_mat_qbv3_significance_level_005$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_significance_level_005$),
    ('mat-qbv3-significance-level-006', $final_mat_qbv3_significance_level_006$Each look provides another rejection opportunity. An alpha-spending design allocates a total cumulative α across information times, e.g. stringent early boundaries and more conventional later thresholds, so the probability of ever falsely rejecting remains controlled.$final_mat_qbv3_significance_level_006$, $solution_mat_qbv3_significance_level_006$### Code reasoning

Each look provides another rejection opportunity. An alpha-spending design allocates a total cumulative α across information times, e.g. stringent early boundaries and more conventional later thresholds, so the probability of ever falsely rejecting remains controlled.

### Statistical interpretation

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Failure mode to avoid

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_significance_level_006$, $marking_mat_qbv3_significance_level_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_significance_level_006$, $errors_mat_qbv3_significance_level_006$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_significance_level_006$),
    ('mat-qbv3-significance-level-007', $final_mat_qbv3_significance_level_007$High-stakes irreversible claims or huge multiplicity may justify smaller α. In high-dimensional exploratory discovery, controlling FDR rather than probability of any false positive may be more appropriate. The error metric should match the decision objective.$final_mat_qbv3_significance_level_007$, $solution_mat_qbv3_significance_level_007$### Evaluation

High-stakes irreversible claims or huge multiplicity may justify smaller α. In high-dimensional exploratory discovery, controlling FDR rather than probability of any false positive may be more appropriate. The error metric should match the decision objective.

### Governing principle

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Important qualification

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_significance_level_007$, $marking_mat_qbv3_significance_level_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_significance_level_007$, $errors_mat_qbv3_significance_level_007$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_significance_level_007$),
    ('mat-qbv3-significance-level-008', $final_mat_qbv3_significance_level_008$An optimal decision compares likelihood ratio to a threshold involving prior odds and relative false-positive/false-negative losses. Changing costs or prior plausibility changes the rational threshold, so fixed 0.05 cannot be universally optimal for every decision problem.$final_mat_qbv3_significance_level_008$, $solution_mat_qbv3_significance_level_008$### Research-level answer

An optimal decision compares likelihood ratio to a threshold involving prior odds and relative false-positive/false-negative losses. Changing costs or prior plausibility changes the rational threshold, so fixed 0.05 cannot be universally optimal for every decision problem.

### Foundation

The significance level α is a pre-specified bound on Type I error for a testing procedure. It determines rejection thresholds and interacts with power, multiplicity and sequential monitoring.

### Contrast / limitation

Alpha is not a property of the observed data and 0.05 is conventional, not universally optimal. It does not equal the probability a significant result is false.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_significance_level_008$, $marking_mat_qbv3_significance_level_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_significance_level_008$, $errors_mat_qbv3_significance_level_008$Choosing alpha after seeing p-values; treating 0.05 as a law of nature; confusing alpha with false discovery probability; ignoring multiplicity/sequential looks; assuming smaller alpha is always better without power/cost consequences. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_significance_level_008$),
    ('mat-qbv3-type-i-error-001', $final_mat_qbv3_type_i_error_001$C$final_mat_qbv3_type_i_error_001$, $solution_mat_qbv3_type_i_error_001$### Core reasoning

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Distinction that matters

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_type_i_error_001$, $marking_mat_qbv3_type_i_error_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_type_i_error_001$, $errors_mat_qbv3_type_i_error_001$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_type_i_error_001$),
    ('mat-qbv3-type-i-error-002', $final_mat_qbv3_type_i_error_002$Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.$final_mat_qbv3_type_i_error_002$, $solution_mat_qbv3_type_i_error_002$### Core reasoning

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Distinction that matters

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_type_i_error_002$, $marking_mat_qbv3_type_i_error_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_type_i_error_002$, $errors_mat_qbv3_type_i_error_002$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_type_i_error_002$),
    ('mat-qbv3-type-i-error-003', $final_mat_qbv3_type_i_error_003$`1-0.95^10≈1-0.5987=0.401`. Even with every null true, ten independent 5% tests have about a 40.1% chance of at least one false rejection.$final_mat_qbv3_type_i_error_003$, $solution_mat_qbv3_type_i_error_003$### Worked answer

`1-0.95^10≈1-0.5987=0.401`. Even with every null true, ten independent 5% tests have about a 40.1% chance of at least one false rejection.

### Why this is the correct route

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Check against a common shortcut

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_type_i_error_003$, $marking_mat_qbv3_type_i_error_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_type_i_error_003$, $errors_mat_qbv3_type_i_error_003$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_type_i_error_003$),
    ('mat-qbv3-type-i-error-004', $final_mat_qbv3_type_i_error_004$Under the global null, about `100000*0.05=5000` false rejections are expected on average. A multiplicity procedure such as genome-wide FWER or FDR control is required; raw 0.05 thresholds are not appropriate.$final_mat_qbv3_type_i_error_004$, $solution_mat_qbv3_type_i_error_004$### Diagnosis

Under the global null, about `100000*0.05=5000` false rejections are expected on average. A multiplicity procedure such as genome-wide FWER or FDR control is required; raw 0.05 thresholds are not appropriate.

### Statistical principle

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### What a weak answer would miss

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_type_i_error_004$, $marking_mat_qbv3_type_i_error_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_type_i_error_004$, $errors_mat_qbv3_type_i_error_004$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_type_i_error_004$),
    ('mat-qbv3-type-i-error-005', $final_mat_qbv3_type_i_error_005$Let A_i be false rejection of test i. `FWER=P(∪A_i)≤ΣP(A_i)`. If each test uses level α/m, the sum is at most m(α/m)=α, regardless of dependence.$final_mat_qbv3_type_i_error_005$, $solution_mat_qbv3_type_i_error_005$### Derivation / justification

Let A_i be false rejection of test i. `FWER=P(∪A_i)≤ΣP(A_i)`. If each test uses level α/m, the sum is at most m(α/m)=α, regardless of dependence.

### Interpretation

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Boundary of the result

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_type_i_error_005$, $marking_mat_qbv3_type_i_error_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_type_i_error_005$, $errors_mat_qbv3_type_i_error_005$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_type_i_error_005$),
    ('mat-qbv3-type-i-error-006', $final_mat_qbv3_type_i_error_006$The actual procedure contains hundreds of data-dependent opportunities. Selection changes the null distribution of the reported statistic/p-value. The hidden search must be accounted for through pre-specification, validation, selective inference, splitting or multiplicity adjustment.$final_mat_qbv3_type_i_error_006$, $solution_mat_qbv3_type_i_error_006$### Code reasoning

The actual procedure contains hundreds of data-dependent opportunities. Selection changes the null distribution of the reported statistic/p-value. The hidden search must be accounted for through pre-specification, validation, selective inference, splitting or multiplicity adjustment.

### Statistical interpretation

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Failure mode to avoid

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_type_i_error_006$, $marking_mat_qbv3_type_i_error_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_type_i_error_006$, $errors_mat_qbv3_type_i_error_006$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_type_i_error_006$),
    ('mat-qbv3-type-i-error-007', $final_mat_qbv3_type_i_error_007$FWER controls probability of at least one false rejection and suits small confirmatory families/high-stakes claims. FDR controls expected false-discovery proportion among rejections and is often better for large exploratory screens where some false discoveries are tolerable in exchange for power.$final_mat_qbv3_type_i_error_007$, $solution_mat_qbv3_type_i_error_007$### Evaluation

FWER controls probability of at least one false rejection and suits small confirmatory families/high-stakes claims. FDR controls expected false-discovery proportion among rejections and is often better for large exploratory screens where some false discoveries are tolerable in exchange for power.

### Governing principle

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Important qualification

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_type_i_error_007$, $marking_mat_qbv3_type_i_error_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_type_i_error_007$, $errors_mat_qbv3_type_i_error_007$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_type_i_error_007$),
    ('mat-qbv3-type-i-error-008', $final_mat_qbv3_type_i_error_008$Weak control guarantees FWER only under the global null. Strong control guarantees it for every configuration of true and false nulls. In real studies some effects may exist, so strong control prevents false claims among remaining true nulls across mixed configurations.$final_mat_qbv3_type_i_error_008$, $solution_mat_qbv3_type_i_error_008$### Research-level answer

Weak control guarantees FWER only under the global null. Strong control guarantees it for every configuration of true and false nulls. In real studies some effects may exist, so strong control prevents false claims among remaining true nulls across mixed configurations.

### Foundation

Type I error is false rejection of a true null. Single-test α, familywise error and false-discovery rate are distinct operating characteristics, especially under multiplicity and selection.

### Contrast / limitation

Controlling Type I error does not protect against confounding, measurement error, model misspecification or a scientifically meaningless null. Strong and weak familywise control are also different.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_type_i_error_008$, $marking_mat_qbv3_type_i_error_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_type_i_error_008$, $errors_mat_qbv3_type_i_error_008$Thinking per-test alpha equals familywise error; using 0.05 across thousands of tests; ignoring hidden model/subgroup search; claiming Type I control protects against bias; confusing FWER with FDR. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_type_i_error_008$),
    ('mat-qbv3-type-ii-error-001', $final_mat_qbv3_type_ii_error_001$B$final_mat_qbv3_type_ii_error_001$, $solution_mat_qbv3_type_ii_error_001$### Core reasoning

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Distinction that matters

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_type_ii_error_001$, $marking_mat_qbv3_type_ii_error_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_type_ii_error_001$, $errors_mat_qbv3_type_ii_error_001$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_type_ii_error_001$),
    ('mat-qbv3-type-ii-error-002', $final_mat_qbv3_type_ii_error_002$Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.$final_mat_qbv3_type_ii_error_002$, $solution_mat_qbv3_type_ii_error_002$### Core reasoning

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Distinction that matters

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_type_ii_error_002$, $marking_mat_qbv3_type_ii_error_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_type_ii_error_002$, $errors_mat_qbv3_type_ii_error_002$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_type_ii_error_002$),
    ('mat-qbv3-type-ii-error-003', $final_mat_qbv3_type_ii_error_003$Shift=`2*10/10=2`. Critical z=`z_0.95≈1.645`. `β=Φ(1.645-2)=Φ(-0.355)≈0.361`; power≈0.639.$final_mat_qbv3_type_ii_error_003$, $solution_mat_qbv3_type_ii_error_003$### Worked answer

Shift=`2*10/10=2`. Critical z=`z_0.95≈1.645`. `β=Φ(1.645-2)=Φ(-0.355)≈0.361`; power≈0.639.

### Why this is the correct route

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Check against a common shortcut

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_type_ii_error_003$, $marking_mat_qbv3_type_ii_error_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_type_ii_error_003$, $errors_mat_qbv3_type_ii_error_003$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_type_ii_error_003$),
    ('mat-qbv3-type-ii-error-004', $final_mat_qbv3_type_ii_error_004$The interval includes zero but also substantial positive effects. Non-rejection may reflect low precision/high Type II error. The result is inconclusive about effects that would be practically meaningful; equivalence/non-inferiority requires pre-specified margins and adequate precision.$final_mat_qbv3_type_ii_error_004$, $solution_mat_qbv3_type_ii_error_004$### Diagnosis

The interval includes zero but also substantial positive effects. Non-rejection may reflect low precision/high Type II error. The result is inconclusive about effects that would be practically meaningful; equivalence/non-inferiority requires pre-specified margins and adequate precision.

### Statistical principle

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### What a weak answer would miss

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_type_ii_error_004$, $marking_mat_qbv3_type_ii_error_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_type_ii_error_004$, $errors_mat_qbv3_type_ii_error_004$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_type_ii_error_004$),
    ('mat-qbv3-type-ii-error-005', $final_mat_qbv3_type_ii_error_005$Reject when `̅X>μ0+z_{1-α}σ/√n`. Under true μ1, standardise the non-rejection event using `(̅X-μ1)/(σ/√n)~N(0,1)`, giving the threshold `z_{1-α}-(μ1-μ0)√n/σ` inside Φ.$final_mat_qbv3_type_ii_error_005$, $solution_mat_qbv3_type_ii_error_005$### Derivation / justification

Reject when `̅X>μ0+z_{1-α}σ/√n`. Under true μ1, standardise the non-rejection event using `(̅X-μ1)/(σ/√n)~N(0,1)`, giving the threshold `z_{1-α}-(μ1-μ0)√n/σ` inside Φ.

### Interpretation

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Boundary of the result

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_type_ii_error_005$, $marking_mat_qbv3_type_ii_error_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_type_ii_error_005$, $errors_mat_qbv3_type_ii_error_005$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_type_ii_error_005$),
    ('mat-qbv3-type-ii-error-006', $final_mat_qbv3_type_ii_error_006$Larger SD lowers the standardised signal `δ√n/σ`, increasing β and reducing power. Planning should report power over plausible SD, dropout, ICC/event-rate values rather than one optimistic nuisance assumption.$final_mat_qbv3_type_ii_error_006$, $solution_mat_qbv3_type_ii_error_006$### Code reasoning

Larger SD lowers the standardised signal `δ√n/σ`, increasing β and reducing power. Planning should report power over plausible SD, dropout, ICC/event-rate values rather than one optimistic nuisance assumption.

### Statistical interpretation

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Failure mode to avoid

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_type_ii_error_006$, $marking_mat_qbv3_type_ii_error_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_type_ii_error_006$, $errors_mat_qbv3_type_ii_error_006$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_type_ii_error_006$),
    ('mat-qbv3-type-ii-error-007', $final_mat_qbv3_type_ii_error_007$Plugging the observed effect into the same power formula produces a quantity largely determined by the observed test statistic/p-value and treats a noisy estimate as the truth. The estimate and confidence interval directly show effect uncertainty more informatively.$final_mat_qbv3_type_ii_error_007$, $solution_mat_qbv3_type_ii_error_007$### Evaluation

Plugging the observed effect into the same power formula produces a quantity largely determined by the observed test statistic/p-value and treats a noisy estimate as the truth. The estimate and confidence interval directly show effect uncertainty more informatively.

### Governing principle

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Important qualification

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_type_ii_error_007$, $marking_mat_qbv3_type_ii_error_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_type_ii_error_007$, $errors_mat_qbv3_type_ii_error_007$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_type_ii_error_007$),
    ('mat-qbv3-type-ii-error-008', $final_mat_qbv3_type_ii_error_008$They approach the null at the same root-n rate as estimator uncertainty, producing nontrivial limiting rejection probabilities between α and 1. This allows asymptotic power/efficiency comparisons such as Pitman relative efficiency.$final_mat_qbv3_type_ii_error_008$, $solution_mat_qbv3_type_ii_error_008$### Research-level answer

They approach the null at the same root-n rate as estimator uncertainty, producing nontrivial limiting rejection probabilities between α and 1. This allows asymptotic power/efficiency comparisons such as Pitman relative efficiency.

### Foundation

Type II error β(θ) is the probability of failing to reject at a particular false parameter value. It varies across alternatives and nuisance parameters; power is 1−β.

### Contrast / limitation

A non-significant result is not automatically evidence for the null. Low power/high β can make an important effect compatible with non-rejection. Equivalence requires a different hypothesis structure.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_type_ii_error_008$, $marking_mat_qbv3_type_ii_error_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_type_ii_error_008$, $errors_mat_qbv3_type_ii_error_008$Treating beta as one constant for all alternatives; interpreting non-significance as no effect; using observed power post hoc; planning with one optimistic variance; forgetting alpha-power trade-offs. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_type_ii_error_008$),
    ('mat-qbv3-statistical-power-001', $final_mat_qbv3_statistical_power_001$C$final_mat_qbv3_statistical_power_001$, $solution_mat_qbv3_statistical_power_001$### Core reasoning

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Distinction that matters

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_statistical_power_001$, $marking_mat_qbv3_statistical_power_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_statistical_power_001$, $errors_mat_qbv3_statistical_power_001$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_statistical_power_001$),
    ('mat-qbv3-statistical-power-002', $final_mat_qbv3_statistical_power_002$Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.$final_mat_qbv3_statistical_power_002$, $solution_mat_qbv3_statistical_power_002$### Core reasoning

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Distinction that matters

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_statistical_power_002$, $marking_mat_qbv3_statistical_power_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_statistical_power_002$, $errors_mat_qbv3_statistical_power_002$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_statistical_power_002$),
    ('mat-qbv3-statistical-power-003', $final_mat_qbv3_statistical_power_003$σ enters squared. Doubling σ multiplies required n by 4.$final_mat_qbv3_statistical_power_003$, $solution_mat_qbv3_statistical_power_003$### Worked answer

σ enters squared. Doubling σ multiplies required n by 4.

### Why this is the correct route

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Check against a common shortcut

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_statistical_power_003$, $marking_mat_qbv3_statistical_power_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_statistical_power_003$, $errors_mat_qbv3_statistical_power_003$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_statistical_power_003$),
    ('mat-qbv3-statistical-power-004', $final_mat_qbv3_statistical_power_004$Within-school correlation reduces effective information; eight independent clusters may be far less informative than 1,000 iid pupils. Power must incorporate ICC, cluster sizes, number of clusters and small-cluster inference, not just total pupils.$final_mat_qbv3_statistical_power_004$, $solution_mat_qbv3_statistical_power_004$### Diagnosis

Within-school correlation reduces effective information; eight independent clusters may be far less informative than 1,000 iid pupils. Power must incorporate ICC, cluster sizes, number of clusters and small-cluster inference, not just total pupils.

### Statistical principle

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### What a weak answer would miss

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_statistical_power_004$, $marking_mat_qbv3_statistical_power_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_statistical_power_004$, $errors_mat_qbv3_statistical_power_004$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_statistical_power_004$),
    ('mat-qbv3-statistical-power-005', $final_mat_qbv3_statistical_power_005$For an iid mean, `SE=σ/√n`. The standardised departure from H0 is `δ/SE = δ√n/σ`. Therefore information grows linearly with n while signal-to-noise grows with √n.$final_mat_qbv3_statistical_power_005$, $solution_mat_qbv3_statistical_power_005$### Derivation / justification

For an iid mean, `SE=σ/√n`. The standardised departure from H0 is `δ/SE = δ√n/σ`. Therefore information grows linearly with n while signal-to-noise grows with √n.

### Interpretation

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Boundary of the result

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_statistical_power_005$, $marking_mat_qbv3_statistical_power_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_statistical_power_005$, $errors_mat_qbv3_statistical_power_005$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_statistical_power_005$),
    ('mat-qbv3-statistical-power-006', $final_mat_qbv3_statistical_power_006$Specify plausible parameter scenarios; simulate full clustered/repeated data including dropout; fit the exact planned model; apply the exact success criterion; repeat many times; estimate rejection/success proportion with Monte Carlo error. Vary effect, ICC, dropout and variance in sensitivity grids.$final_mat_qbv3_statistical_power_006$, $solution_mat_qbv3_statistical_power_006$### Code reasoning

Specify plausible parameter scenarios; simulate full clustered/repeated data including dropout; fit the exact planned model; apply the exact success criterion; repeat many times; estimate rejection/success proportion with Monte Carlo error. Vary effect, ICC, dropout and variance in sensitivity grids.

### Statistical interpretation

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Failure mode to avoid

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_statistical_power_006$, $marking_mat_qbv3_statistical_power_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_statistical_power_006$, $errors_mat_qbv3_statistical_power_006$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_statistical_power_006$),
    ('mat-qbv3-statistical-power-007', $final_mat_qbv3_statistical_power_007$If the aim is to estimate an effect accurately rather than cross a null threshold, targeting CI width/SE directly aligns design with the scientific objective and avoids arbitrary dependence on a point null and rejection criterion.$final_mat_qbv3_statistical_power_007$, $solution_mat_qbv3_statistical_power_007$### Evaluation

If the aim is to estimate an effect accurately rather than cross a null threshold, targeting CI width/SE directly aligns design with the scientific objective and avoids arbitrary dependence on a point null and rejection criterion.

### Governing principle

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Important qualification

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_statistical_power_007$, $marking_mat_qbv3_statistical_power_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_statistical_power_007$, $errors_mat_qbv3_statistical_power_007$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_statistical_power_007$),
    ('mat-qbv3-statistical-power-008', $final_mat_qbv3_statistical_power_008$Among tests with a fixed size α for simple H0 and H1, a likelihood-ratio rejection region is most powerful. The result motivates likelihood-based optimality but does not directly solve composite hypotheses, nuisance parameters, multiplicity, adaptive designs or practical-effect choices.$final_mat_qbv3_statistical_power_008$, $solution_mat_qbv3_statistical_power_008$### Research-level answer

Among tests with a fixed size α for simple H0 and H1, a likelihood-ratio rejection region is most powerful. The result motivates likelihood-based optimality but does not directly solve composite hypotheses, nuisance parameters, multiplicity, adaptive designs or practical-effect choices.

### Foundation

Power is the probability that the complete testing procedure rejects under a specified alternative. It depends on effect size, information, α, design, nuisance parameters, multiplicity and analysis strategy.

### Contrast / limitation

Power is not a generic property of a study and should not be quoted without the alternative. Post-hoc observed power is not a substitute for effect estimates and confidence intervals.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_statistical_power_008$, $marking_mat_qbv3_statistical_power_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_statistical_power_008$, $errors_mat_qbv3_statistical_power_008$Saying a study 'has 80% power' without specifying effect; using post-hoc power; ignoring clustering/dropout/multiplicity; choosing an implausibly large effect to reduce n; equating statistical power with practical importance. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_statistical_power_008$)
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
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
    );

  select count(*) into v_concepts
  from public.academic_question_concepts aqc
  join public.academic_questions q on q.id = aqc.question_id
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and aqc.is_primary
    and (
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
    );

  select count(*) into v_objectives
  from public.academic_question_objectives aqo
  join public.academic_questions q on q.id = aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
    );

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id = o.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
    );

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id = h.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
    );

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id = s.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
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
        (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
        or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
        or (c.slug = 'p-value' or c.name = 'P-value')
        or (c.slug = 'significance-level' or c.name = 'Significance Level')
        or (c.slug = 'type-i-error' or c.name = 'Type I Error')
        or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
        or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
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
      (c.slug = 'null-alternative-hypotheses' or c.name = 'Null and Alternative Hypotheses')
      or (c.slug = 'test-statistic' or c.name = 'Test Statistic')
      or (c.slug = 'p-value' or c.name = 'P-value')
      or (c.slug = 'significance-level' or c.name = 'Significance Level')
      or (c.slug = 'type-i-error' or c.name = 'Type I Error')
      or (c.slug = 'type-ii-error' or c.name = 'Type II Error')
      or (c.slug = 'statistical-power' or c.name = 'Statistical Power')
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
