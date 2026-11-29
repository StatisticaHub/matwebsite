begin;

-- MAT QUESTION BANK V3 — RANDOM VARIABLES & DISTRIBUTIONS
-- Adds new draft questions only. Existing questions and learning objectives are preserved.
-- Every question is mapped to one primary concept and one existing learning objective.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'discrete-random-variable' or name = 'Discrete Random Variable';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Discrete Random Variable (discrete-random-variable) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Discrete Random Variable (discrete-random-variable)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'continuous-random-variable' or name = 'Continuous Random Variable';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Continuous Random Variable (continuous-random-variable) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Continuous Random Variable (continuous-random-variable)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'expected-value' or name = 'Expected Value';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Expected Value (expected-value) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'expected-value' or c.name = 'Expected Value';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Expected Value (expected-value)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'variance-random-variable' or name = 'Variance of a Random Variable';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Variance of a Random Variable (variance-random-variable) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Variance of a Random Variable (variance-random-variable)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'bernoulli-distribution' or name = 'Bernoulli Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Bernoulli Distribution (bernoulli-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Bernoulli Distribution (bernoulli-distribution)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'binomial-distribution' or name = 'Binomial Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Binomial Distribution (binomial-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Binomial Distribution (binomial-distribution)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'poisson-distribution' or name = 'Poisson Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Poisson Distribution (poisson-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Poisson Distribution (poisson-distribution)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'exponential-distribution' or name = 'Exponential Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Exponential Distribution (exponential-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Exponential Distribution (exponential-distribution)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'gamma-distribution' or name = 'Gamma Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Gamma Distribution (gamma-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Gamma Distribution (gamma-distribution)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'normal-distribution' or name = 'Normal Distribution';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Normal Distribution (normal-distribution) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'normal-distribution' or c.name = 'Normal Distribution';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Normal Distribution (normal-distribution)';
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
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-001
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-002
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-003
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-004
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-005
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-006
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-007
-- QBV3_QUESTION mat-qbv3-discrete-random-variable-008
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-001
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-002
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-003
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-004
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-005
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-006
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-007
-- QBV3_QUESTION mat-qbv3-continuous-random-variable-008
-- QBV3_QUESTION mat-qbv3-expected-value-001
-- QBV3_QUESTION mat-qbv3-expected-value-002
-- QBV3_QUESTION mat-qbv3-expected-value-003
-- QBV3_QUESTION mat-qbv3-expected-value-004
-- QBV3_QUESTION mat-qbv3-expected-value-005
-- QBV3_QUESTION mat-qbv3-expected-value-006
-- QBV3_QUESTION mat-qbv3-expected-value-007
-- QBV3_QUESTION mat-qbv3-expected-value-008
-- QBV3_QUESTION mat-qbv3-variance-random-variable-001
-- QBV3_QUESTION mat-qbv3-variance-random-variable-002
-- QBV3_QUESTION mat-qbv3-variance-random-variable-003
-- QBV3_QUESTION mat-qbv3-variance-random-variable-004
-- QBV3_QUESTION mat-qbv3-variance-random-variable-005
-- QBV3_QUESTION mat-qbv3-variance-random-variable-006
-- QBV3_QUESTION mat-qbv3-variance-random-variable-007
-- QBV3_QUESTION mat-qbv3-variance-random-variable-008
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-001
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-002
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-003
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-004
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-005
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-006
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-007
-- QBV3_QUESTION mat-qbv3-bernoulli-distribution-008
-- QBV3_QUESTION mat-qbv3-binomial-distribution-001
-- QBV3_QUESTION mat-qbv3-binomial-distribution-002
-- QBV3_QUESTION mat-qbv3-binomial-distribution-003
-- QBV3_QUESTION mat-qbv3-binomial-distribution-004
-- QBV3_QUESTION mat-qbv3-binomial-distribution-005
-- QBV3_QUESTION mat-qbv3-binomial-distribution-006
-- QBV3_QUESTION mat-qbv3-binomial-distribution-007
-- QBV3_QUESTION mat-qbv3-binomial-distribution-008
-- QBV3_QUESTION mat-qbv3-poisson-distribution-001
-- QBV3_QUESTION mat-qbv3-poisson-distribution-002
-- QBV3_QUESTION mat-qbv3-poisson-distribution-003
-- QBV3_QUESTION mat-qbv3-poisson-distribution-004
-- QBV3_QUESTION mat-qbv3-poisson-distribution-005
-- QBV3_QUESTION mat-qbv3-poisson-distribution-006
-- QBV3_QUESTION mat-qbv3-poisson-distribution-007
-- QBV3_QUESTION mat-qbv3-poisson-distribution-008
-- QBV3_QUESTION mat-qbv3-exponential-distribution-001
-- QBV3_QUESTION mat-qbv3-exponential-distribution-002
-- QBV3_QUESTION mat-qbv3-exponential-distribution-003
-- QBV3_QUESTION mat-qbv3-exponential-distribution-004
-- QBV3_QUESTION mat-qbv3-exponential-distribution-005
-- QBV3_QUESTION mat-qbv3-exponential-distribution-006
-- QBV3_QUESTION mat-qbv3-exponential-distribution-007
-- QBV3_QUESTION mat-qbv3-exponential-distribution-008
-- QBV3_QUESTION mat-qbv3-gamma-distribution-001
-- QBV3_QUESTION mat-qbv3-gamma-distribution-002
-- QBV3_QUESTION mat-qbv3-gamma-distribution-003
-- QBV3_QUESTION mat-qbv3-gamma-distribution-004
-- QBV3_QUESTION mat-qbv3-gamma-distribution-005
-- QBV3_QUESTION mat-qbv3-gamma-distribution-006
-- QBV3_QUESTION mat-qbv3-gamma-distribution-007
-- QBV3_QUESTION mat-qbv3-gamma-distribution-008
-- QBV3_QUESTION mat-qbv3-normal-distribution-001
-- QBV3_QUESTION mat-qbv3-normal-distribution-002
-- QBV3_QUESTION mat-qbv3-normal-distribution-003
-- QBV3_QUESTION mat-qbv3-normal-distribution-004
-- QBV3_QUESTION mat-qbv3-normal-distribution-005
-- QBV3_QUESTION mat-qbv3-normal-distribution-006
-- QBV3_QUESTION mat-qbv3-normal-distribution-007
-- QBV3_QUESTION mat-qbv3-normal-distribution-008
  ('mat-qbv3-discrete-random-variable-001', $title_mat_qbv3_discrete_random_variable_001$Discrete Random Variable · Misconception check$title_mat_qbv3_discrete_random_variable_001$, $prompt_mat_qbv3_discrete_random_variable_001$A discrete PMF has p(0)=0.2, p(1)=0.5, p(3)=0.3. What is P(X≥1)?$prompt_mat_qbv3_discrete_random_variable_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_discrete_random_variable_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_001$),
  ('mat-qbv3-discrete-random-variable-002', $title_mat_qbv3_discrete_random_variable_002$Discrete Random Variable · Conceptual distinction$title_mat_qbv3_discrete_random_variable_002$, $prompt_mat_qbv3_discrete_random_variable_002$Explain the central statistical meaning of **Discrete Random Variable** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_discrete_random_variable_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_discrete_random_variable_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_002$),
  ('mat-qbv3-discrete-random-variable-003', $title_mat_qbv3_discrete_random_variable_003$Discrete Random Variable · Applied problem$title_mat_qbv3_discrete_random_variable_003$, $prompt_mat_qbv3_discrete_random_variable_003$For the PMF p(0)=0.2, p(1)=0.5, p(3)=0.3, compute E(X) and E(X²).$prompt_mat_qbv3_discrete_random_variable_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_discrete_random_variable_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_003$),
  ('mat-qbv3-discrete-random-variable-004', $title_mat_qbv3_discrete_random_variable_004$Discrete Random Variable · Diagnose the analysis$title_mat_qbv3_discrete_random_variable_004$, $prompt_mat_qbv3_discrete_random_variable_004$A variable is stored as integers 1,2,3,4 representing blood groups. A student treats it as a discrete quantitative random variable and computes E(X). Explain why the expectation depends on arbitrary coding and lacks scientific meaning.$prompt_mat_qbv3_discrete_random_variable_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_discrete_random_variable_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_004$),
  ('mat-qbv3-discrete-random-variable-005', $title_mat_qbv3_discrete_random_variable_005$Discrete Random Variable · Derivation and justification$title_mat_qbv3_discrete_random_variable_005$, $prompt_mat_qbv3_discrete_random_variable_005$Let `Y=I(X≥1)` for the same PMF. Derive the PMF of Y and its expectation.$prompt_mat_qbv3_discrete_random_variable_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_discrete_random_variable_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_005$),
  ('mat-qbv3-discrete-random-variable-006', $title_mat_qbv3_discrete_random_variable_006$Discrete Random Variable · Code and computation$title_mat_qbv3_discrete_random_variable_006$, $prompt_mat_qbv3_discrete_random_variable_006$Write a short R/Python strategy to simulate 100,000 values from a custom discrete PMF with support {0,1,3} and compare simulated mean to the theoretical expectation.$prompt_mat_qbv3_discrete_random_variable_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_discrete_random_variable_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_006$),
  ('mat-qbv3-discrete-random-variable-007', $title_mat_qbv3_discrete_random_variable_007$Discrete Random Variable · Critical evaluation$title_mat_qbv3_discrete_random_variable_007$, $prompt_mat_qbv3_discrete_random_variable_007$A count variable has many zeros and a maximum possible value of 5. Evaluate whether 'it is discrete, therefore use Poisson' is a valid modelling rule.$prompt_mat_qbv3_discrete_random_variable_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_discrete_random_variable_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_007$),
  ('mat-qbv3-discrete-random-variable-008', $title_mat_qbv3_discrete_random_variable_008$Discrete Random Variable · MSc/research extension$title_mat_qbv3_discrete_random_variable_008$, $prompt_mat_qbv3_discrete_random_variable_008$Explain how probability generating functions convert convolution of independent nonnegative integer-valued variables into multiplication, and why this is useful.$prompt_mat_qbv3_discrete_random_variable_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_discrete_random_variable_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_discrete_random_variable_008$),
  ('mat-qbv3-continuous-random-variable-001', $title_mat_qbv3_continuous_random_variable_001$Continuous Random Variable · Misconception check$title_mat_qbv3_continuous_random_variable_001$, $prompt_mat_qbv3_continuous_random_variable_001$Which statement about a continuous PDF f is correct?$prompt_mat_qbv3_continuous_random_variable_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_continuous_random_variable_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_001$),
  ('mat-qbv3-continuous-random-variable-002', $title_mat_qbv3_continuous_random_variable_002$Continuous Random Variable · Conceptual distinction$title_mat_qbv3_continuous_random_variable_002$, $prompt_mat_qbv3_continuous_random_variable_002$Explain the central statistical meaning of **Continuous Random Variable** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_continuous_random_variable_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_continuous_random_variable_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_002$),
  ('mat-qbv3-continuous-random-variable-003', $title_mat_qbv3_continuous_random_variable_003$Continuous Random Variable · Applied problem$title_mat_qbv3_continuous_random_variable_003$, $prompt_mat_qbv3_continuous_random_variable_003$Let `f(x)=2x` for 0<x<1. Verify it is a valid density and compute P(X≤0.5).$prompt_mat_qbv3_continuous_random_variable_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_continuous_random_variable_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_003$),
  ('mat-qbv3-continuous-random-variable-004', $title_mat_qbv3_continuous_random_variable_004$Continuous Random Variable · Diagnose the analysis$title_mat_qbv3_continuous_random_variable_004$, $prompt_mat_qbv3_continuous_random_variable_004$A density curve reaches a height of 1.8 and a student concludes it is invalid because probabilities cannot exceed 1. Diagnose the error.$prompt_mat_qbv3_continuous_random_variable_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_continuous_random_variable_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_004$),
  ('mat-qbv3-continuous-random-variable-005', $title_mat_qbv3_continuous_random_variable_005$Continuous Random Variable · Derivation and justification$title_mat_qbv3_continuous_random_variable_005$, $prompt_mat_qbv3_continuous_random_variable_005$For Y=X² with X having density 2x on (0,1), derive the distribution of Y using the CDF method.$prompt_mat_qbv3_continuous_random_variable_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_continuous_random_variable_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_005$),
  ('mat-qbv3-continuous-random-variable-006', $title_mat_qbv3_continuous_random_variable_006$Continuous Random Variable · Code and computation$title_mat_qbv3_continuous_random_variable_006$, $prompt_mat_qbv3_continuous_random_variable_006$Describe a simulation using the probability integral transform to generate observations from a continuous CDF F with an available inverse quantile function.$prompt_mat_qbv3_continuous_random_variable_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_continuous_random_variable_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_006$),
  ('mat-qbv3-continuous-random-variable-007', $title_mat_qbv3_continuous_random_variable_007$Continuous Random Variable · Critical evaluation$title_mat_qbv3_continuous_random_variable_007$, $prompt_mat_qbv3_continuous_random_variable_007$A healthcare-cost variable has 35% exact zeros and otherwise positive continuous values. Explain why fitting one ordinary continuous density to all values is structurally questionable.$prompt_mat_qbv3_continuous_random_variable_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_continuous_random_variable_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_007$),
  ('mat-qbv3-continuous-random-variable-008', $title_mat_qbv3_continuous_random_variable_008$Continuous Random Variable · MSc/research extension$title_mat_qbv3_continuous_random_variable_008$, $prompt_mat_qbv3_continuous_random_variable_008$State the multivariate change-of-variables formula and explain the role of the Jacobian determinant.$prompt_mat_qbv3_continuous_random_variable_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_continuous_random_variable_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_continuous_random_variable_008$),
  ('mat-qbv3-expected-value-001', $title_mat_qbv3_expected_value_001$Expected Value · Misconception check$title_mat_qbv3_expected_value_001$, $prompt_mat_qbv3_expected_value_001$Which identity holds whenever the expectations exist, without requiring X and Y to be independent?$prompt_mat_qbv3_expected_value_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_expected_value_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_001$),
  ('mat-qbv3-expected-value-002', $title_mat_qbv3_expected_value_002$Expected Value · Conceptual distinction$title_mat_qbv3_expected_value_002$, $prompt_mat_qbv3_expected_value_002$Explain the central statistical meaning of **Expected Value** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_expected_value_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_expected_value_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_002$),
  ('mat-qbv3-expected-value-003', $title_mat_qbv3_expected_value_003$Expected Value · Applied problem$title_mat_qbv3_expected_value_003$, $prompt_mat_qbv3_expected_value_003$If T has survival function S(t)=exp(-2t) for t≥0, compute E(T) using the tail-integral identity.$prompt_mat_qbv3_expected_value_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_expected_value_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_003$),
  ('mat-qbv3-expected-value-004', $title_mat_qbv3_expected_value_004$Expected Value · Diagnose the analysis$title_mat_qbv3_expected_value_004$, $prompt_mat_qbv3_expected_value_004$A gamble has a highly skewed payoff. A decision maker says two gambles with the same expected monetary payoff are equally desirable. Explain why expected utility can disagree.$prompt_mat_qbv3_expected_value_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_expected_value_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_004$),
  ('mat-qbv3-expected-value-005', $title_mat_qbv3_expected_value_005$Expected Value · Derivation and justification$title_mat_qbv3_expected_value_005$, $prompt_mat_qbv3_expected_value_005$Prove `E(I_A)=P(A)` and use indicators to derive the expected number of events among indicators `I_1,...,I_n` without assuming independence.$prompt_mat_qbv3_expected_value_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_expected_value_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_005$),
  ('mat-qbv3-expected-value-006', $title_mat_qbv3_expected_value_006$Expected Value · Code and computation$title_mat_qbv3_expected_value_006$, $prompt_mat_qbv3_expected_value_006$A Monte Carlo routine estimates `E[g(X)]` by averaging `g(X)` over simulated draws. State the theoretical justification and one failure mode.$prompt_mat_qbv3_expected_value_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_expected_value_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_006$),
  ('mat-qbv3-expected-value-007', $title_mat_qbv3_expected_value_007$Expected Value · Critical evaluation$title_mat_qbv3_expected_value_007$, $prompt_mat_qbv3_expected_value_007$Why is it incorrect to assert `E(log X)=log E(X)`? Give the inequality direction for positive X using concavity of log.$prompt_mat_qbv3_expected_value_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_expected_value_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_007$),
  ('mat-qbv3-expected-value-008', $title_mat_qbv3_expected_value_008$Expected Value · MSc/research extension$title_mat_qbv3_expected_value_008$, $prompt_mat_qbv3_expected_value_008$Explain why conditional expectation is the optimal squared-error predictor and how this result generalises the arithmetic mean.$prompt_mat_qbv3_expected_value_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_expected_value_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_expected_value_008$),
  ('mat-qbv3-variance-random-variable-001', $title_mat_qbv3_variance_random_variable_001$Variance of a Random Variable · Misconception check$title_mat_qbv3_variance_random_variable_001$, $prompt_mat_qbv3_variance_random_variable_001$If Var(X)=4, Var(Y)=9 and Cov(X,Y)=3, what is Var(X+Y)?$prompt_mat_qbv3_variance_random_variable_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_variance_random_variable_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_001$),
  ('mat-qbv3-variance-random-variable-002', $title_mat_qbv3_variance_random_variable_002$Variance of a Random Variable · Conceptual distinction$title_mat_qbv3_variance_random_variable_002$, $prompt_mat_qbv3_variance_random_variable_002$Explain the central statistical meaning of **Variance of a Random Variable** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_variance_random_variable_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_variance_random_variable_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_002$),
  ('mat-qbv3-variance-random-variable-003', $title_mat_qbv3_variance_random_variable_003$Variance of a Random Variable · Applied problem$title_mat_qbv3_variance_random_variable_003$, $prompt_mat_qbv3_variance_random_variable_003$If X has variance 5, compute Var(2X-3). Then explain why the additive constant does not matter.$prompt_mat_qbv3_variance_random_variable_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_variance_random_variable_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_003$),
  ('mat-qbv3-variance-random-variable-004', $title_mat_qbv3_variance_random_variable_004$Variance of a Random Variable · Diagnose the analysis$title_mat_qbv3_variance_random_variable_004$, $prompt_mat_qbv3_variance_random_variable_004$A repeated-measures study has 20 measurements per patient but only 30 patients. Explain why using `σ²/(600)` as the variance of the grand mean can be badly wrong.$prompt_mat_qbv3_variance_random_variable_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_variance_random_variable_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_004$),
  ('mat-qbv3-variance-random-variable-005', $title_mat_qbv3_variance_random_variable_005$Variance of a Random Variable · Derivation and justification$title_mat_qbv3_variance_random_variable_005$, $prompt_mat_qbv3_variance_random_variable_005$For random vector X with covariance matrix Σ, show why `a'Σa≥0` for every vector a.$prompt_mat_qbv3_variance_random_variable_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_variance_random_variable_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_005$),
  ('mat-qbv3-variance-random-variable-006', $title_mat_qbv3_variance_random_variable_006$Variance of a Random Variable · Code and computation$title_mat_qbv3_variance_random_variable_006$, $prompt_mat_qbv3_variance_random_variable_006$A mixed model is `Y_ij=μ+b_j+ε_ij` with Var(b)=9 and Var(ε)=16. Compute the marginal variance and intraclass correlation, and explain what simulation code should reproduce.$prompt_mat_qbv3_variance_random_variable_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_variance_random_variable_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_006$),
  ('mat-qbv3-variance-random-variable-007', $title_mat_qbv3_variance_random_variable_007$Variance of a Random Variable · Critical evaluation$title_mat_qbv3_variance_random_variable_007$, $prompt_mat_qbv3_variance_random_variable_007$Compare the role of a covariance matrix with a list of marginal standard deviations in multivariate uncertainty analysis.$prompt_mat_qbv3_variance_random_variable_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_variance_random_variable_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_007$),
  ('mat-qbv3-variance-random-variable-008', $title_mat_qbv3_variance_random_variable_008$Variance of a Random Variable · MSc/research extension$title_mat_qbv3_variance_random_variable_008$, $prompt_mat_qbv3_variance_random_variable_008$State the delta-method variance approximation for a smooth scalar function of a vector estimator and interpret it geometrically.$prompt_mat_qbv3_variance_random_variable_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_variance_random_variable_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_variance_random_variable_008$),
  ('mat-qbv3-bernoulli-distribution-001', $title_mat_qbv3_bernoulli_distribution_001$Bernoulli Distribution · Misconception check$title_mat_qbv3_bernoulli_distribution_001$, $prompt_mat_qbv3_bernoulli_distribution_001$For X~Bernoulli(p), where is Var(X)=p(1-p) maximised?$prompt_mat_qbv3_bernoulli_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_bernoulli_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_001$),
  ('mat-qbv3-bernoulli-distribution-002', $title_mat_qbv3_bernoulli_distribution_002$Bernoulli Distribution · Conceptual distinction$title_mat_qbv3_bernoulli_distribution_002$, $prompt_mat_qbv3_bernoulli_distribution_002$Explain the central statistical meaning of **Bernoulli Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_bernoulli_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_bernoulli_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_002$),
  ('mat-qbv3-bernoulli-distribution-003', $title_mat_qbv3_bernoulli_distribution_003$Bernoulli Distribution · Applied problem$title_mat_qbv3_bernoulli_distribution_003$, $prompt_mat_qbv3_bernoulli_distribution_003$For p=0.3, compute E(X), Var(X), and the odds `p/(1-p)`.$prompt_mat_qbv3_bernoulli_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_bernoulli_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_003$),
  ('mat-qbv3-bernoulli-distribution-004', $title_mat_qbv3_bernoulli_distribution_004$Bernoulli Distribution · Diagnose the analysis$title_mat_qbv3_bernoulli_distribution_004$, $prompt_mat_qbv3_bernoulli_distribution_004$Two patients each have marginal probability 0.2 of an adverse event. A student concludes the two outcomes are independent because both are Bernoulli(0.2). Explain the error.$prompt_mat_qbv3_bernoulli_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_bernoulli_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_004$),
  ('mat-qbv3-bernoulli-distribution-005', $title_mat_qbv3_bernoulli_distribution_005$Bernoulli Distribution · Derivation and justification$title_mat_qbv3_bernoulli_distribution_005$, $prompt_mat_qbv3_bernoulli_distribution_005$Use the identity X²=X for Bernoulli variables to derive Var(X)=p(1-p).$prompt_mat_qbv3_bernoulli_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_bernoulli_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_005$),
  ('mat-qbv3-bernoulli-distribution-006', $title_mat_qbv3_bernoulli_distribution_006$Bernoulli Distribution · Code and computation$title_mat_qbv3_bernoulli_distribution_006$, $prompt_mat_qbv3_bernoulli_distribution_006$In logistic regression, explain why the inverse-logit `exp(η)/(1+exp(η))` is used rather than modelling p directly as an unconstrained linear predictor.$prompt_mat_qbv3_bernoulli_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_bernoulli_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_006$),
  ('mat-qbv3-bernoulli-distribution-007', $title_mat_qbv3_bernoulli_distribution_007$Bernoulli Distribution · Critical evaluation$title_mat_qbv3_bernoulli_distribution_007$, $prompt_mat_qbv3_bernoulli_distribution_007$A binary treatment indicator A is Bernoulli marginally in an observational study. Why does that fact not imply treatment is randomised or unconfounded?$prompt_mat_qbv3_bernoulli_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_bernoulli_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_007$),
  ('mat-qbv3-bernoulli-distribution-008', $title_mat_qbv3_bernoulli_distribution_008$Bernoulli Distribution · MSc/research extension$title_mat_qbv3_bernoulli_distribution_008$, $prompt_mat_qbv3_bernoulli_distribution_008$Derive the Bernoulli score equation for p from the likelihood and show why the MLE is the sample mean.$prompt_mat_qbv3_bernoulli_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_bernoulli_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bernoulli_distribution_008$),
  ('mat-qbv3-binomial-distribution-001', $title_mat_qbv3_binomial_distribution_001$Binomial Distribution · Misconception check$title_mat_qbv3_binomial_distribution_001$, $prompt_mat_qbv3_binomial_distribution_001$For X~Binomial(10,0.2), what is E(X)?$prompt_mat_qbv3_binomial_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_binomial_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_001$),
  ('mat-qbv3-binomial-distribution-002', $title_mat_qbv3_binomial_distribution_002$Binomial Distribution · Conceptual distinction$title_mat_qbv3_binomial_distribution_002$, $prompt_mat_qbv3_binomial_distribution_002$Explain the central statistical meaning of **Binomial Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_binomial_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_binomial_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_002$),
  ('mat-qbv3-binomial-distribution-003', $title_mat_qbv3_binomial_distribution_003$Binomial Distribution · Applied problem$title_mat_qbv3_binomial_distribution_003$, $prompt_mat_qbv3_binomial_distribution_003$For X~Binomial(10,0.2), compute Var(X) and write the probability of exactly 2 successes.$prompt_mat_qbv3_binomial_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_binomial_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_003$),
  ('mat-qbv3-binomial-distribution-004', $title_mat_qbv3_binomial_distribution_004$Binomial Distribution · Diagnose the analysis$title_mat_qbv3_binomial_distribution_004$, $prompt_mat_qbv3_binomial_distribution_004$A study records the number of successes out of 20 trials, but each trial has a different success probability because difficulty changes. Why can an ordinary Binomial(20,p) model fail?$prompt_mat_qbv3_binomial_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_binomial_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_004$),
  ('mat-qbv3-binomial-distribution-005', $title_mat_qbv3_binomial_distribution_005$Binomial Distribution · Derivation and justification$title_mat_qbv3_binomial_distribution_005$, $prompt_mat_qbv3_binomial_distribution_005$Derive the binomial PMF by counting success arrangements and multiplying Bernoulli path probabilities.$prompt_mat_qbv3_binomial_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_binomial_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_005$),
  ('mat-qbv3-binomial-distribution-006', $title_mat_qbv3_binomial_distribution_006$Binomial Distribution · Code and computation$title_mat_qbv3_binomial_distribution_006$, $prompt_mat_qbv3_binomial_distribution_006$A simulation compares Binomial(1000,0.002) counts with Poisson(2). Explain the approximation being tested and what features should look similar.$prompt_mat_qbv3_binomial_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_binomial_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_006$),
  ('mat-qbv3-binomial-distribution-007', $title_mat_qbv3_binomial_distribution_007$Binomial Distribution · Critical evaluation$title_mat_qbv3_binomial_distribution_007$, $prompt_mat_qbv3_binomial_distribution_007$Why can the Wald confidence interval for a binomial proportion behave badly near p=0 or 1?$prompt_mat_qbv3_binomial_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_binomial_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_007$),
  ('mat-qbv3-binomial-distribution-008', $title_mat_qbv3_binomial_distribution_008$Binomial Distribution · MSc/research extension$title_mat_qbv3_binomial_distribution_008$, $prompt_mat_qbv3_binomial_distribution_008$Explain one mechanism producing beta-binomial overdispersion and derive qualitatively why marginal variance exceeds binomial variance.$prompt_mat_qbv3_binomial_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_binomial_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_binomial_distribution_008$),
  ('mat-qbv3-poisson-distribution-001', $title_mat_qbv3_poisson_distribution_001$Poisson Distribution · Misconception check$title_mat_qbv3_poisson_distribution_001$, $prompt_mat_qbv3_poisson_distribution_001$If X~Poisson(3), what is P(X=0)?$prompt_mat_qbv3_poisson_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_poisson_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_001$),
  ('mat-qbv3-poisson-distribution-002', $title_mat_qbv3_poisson_distribution_002$Poisson Distribution · Conceptual distinction$title_mat_qbv3_poisson_distribution_002$, $prompt_mat_qbv3_poisson_distribution_002$Explain the central statistical meaning of **Poisson Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_poisson_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_poisson_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_002$),
  ('mat-qbv3-poisson-distribution-003', $title_mat_qbv3_poisson_distribution_003$Poisson Distribution · Applied problem$title_mat_qbv3_poisson_distribution_003$, $prompt_mat_qbv3_poisson_distribution_003$A clinic observes 12 events over 40 person-years. Under a constant Poisson rate, estimate λ and state the expected count over 10 person-years.$prompt_mat_qbv3_poisson_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_poisson_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_003$),
  ('mat-qbv3-poisson-distribution-004', $title_mat_qbv3_poisson_distribution_004$Poisson Distribution · Diagnose the analysis$title_mat_qbv3_poisson_distribution_004$, $prompt_mat_qbv3_poisson_distribution_004$A count outcome has mean 2 and variance 11 after accounting for exposure. Evaluate the adequacy of a basic Poisson model and propose next diagnostics/models.$prompt_mat_qbv3_poisson_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_poisson_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_004$),
  ('mat-qbv3-poisson-distribution-005', $title_mat_qbv3_poisson_distribution_005$Poisson Distribution · Derivation and justification$title_mat_qbv3_poisson_distribution_005$, $prompt_mat_qbv3_poisson_distribution_005$Show using MGFs or PGFs that the sum of independent Poisson(λ1) and Poisson(λ2) variables is Poisson(λ1+λ2).$prompt_mat_qbv3_poisson_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_poisson_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_005$),
  ('mat-qbv3-poisson-distribution-006', $title_mat_qbv3_poisson_distribution_006$Poisson Distribution · Code and computation$title_mat_qbv3_poisson_distribution_006$, $prompt_mat_qbv3_poisson_distribution_006$In Poisson regression for event counts with unequal follow-up time t_i, explain the role of `offset(log(t_i))`.$prompt_mat_qbv3_poisson_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_poisson_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_006$),
  ('mat-qbv3-poisson-distribution-007', $title_mat_qbv3_poisson_distribution_007$Poisson Distribution · Critical evaluation$title_mat_qbv3_poisson_distribution_007$, $prompt_mat_qbv3_poisson_distribution_007$Critique the statement: “A Poisson model is rejected whenever sample variance differs from sample mean.”$prompt_mat_qbv3_poisson_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_poisson_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_007$),
  ('mat-qbv3-poisson-distribution-008', $title_mat_qbv3_poisson_distribution_008$Poisson Distribution · MSc/research extension$title_mat_qbv3_poisson_distribution_008$, $prompt_mat_qbv3_poisson_distribution_008$Explain how a Poisson-gamma mixture yields negative-binomial-type overdispersion using the law of total variance.$prompt_mat_qbv3_poisson_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_poisson_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_poisson_distribution_008$),
  ('mat-qbv3-exponential-distribution-001', $title_mat_qbv3_exponential_distribution_001$Exponential Distribution · Misconception check$title_mat_qbv3_exponential_distribution_001$, $prompt_mat_qbv3_exponential_distribution_001$If T~Exponential(rate=0.2 per year), what is E(T)?$prompt_mat_qbv3_exponential_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_exponential_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_001$),
  ('mat-qbv3-exponential-distribution-002', $title_mat_qbv3_exponential_distribution_002$Exponential Distribution · Conceptual distinction$title_mat_qbv3_exponential_distribution_002$, $prompt_mat_qbv3_exponential_distribution_002$Explain the central statistical meaning of **Exponential Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_exponential_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_exponential_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_002$),
  ('mat-qbv3-exponential-distribution-003', $title_mat_qbv3_exponential_distribution_003$Exponential Distribution · Applied problem$title_mat_qbv3_exponential_distribution_003$, $prompt_mat_qbv3_exponential_distribution_003$For λ=0.2/year, compute P(T>3) and, given survival to 5 years, P(T>7).$prompt_mat_qbv3_exponential_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_exponential_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_003$),
  ('mat-qbv3-exponential-distribution-004', $title_mat_qbv3_exponential_distribution_004$Exponential Distribution · Diagnose the analysis$title_mat_qbv3_exponential_distribution_004$, $prompt_mat_qbv3_exponential_distribution_004$A mechanical component has failure hazard that rises steeply with age. An analyst fits an exponential model. What assumption is being violated and what alternative family could be considered?$prompt_mat_qbv3_exponential_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_exponential_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_004$),
  ('mat-qbv3-exponential-distribution-005', $title_mat_qbv3_exponential_distribution_005$Exponential Distribution · Derivation and justification$title_mat_qbv3_exponential_distribution_005$, $prompt_mat_qbv3_exponential_distribution_005$Derive the memoryless property from the exponential survival function.$prompt_mat_qbv3_exponential_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_exponential_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_005$),
  ('mat-qbv3-exponential-distribution-006', $title_mat_qbv3_exponential_distribution_006$Exponential Distribution · Code and computation$title_mat_qbv3_exponential_distribution_006$, $prompt_mat_qbv3_exponential_distribution_006$A right-censored exponential sample has 18 observed events over total time at risk 120 years. What is the MLE of λ, and what likelihood contribution does a censored observation add?$prompt_mat_qbv3_exponential_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_exponential_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_006$),
  ('mat-qbv3-exponential-distribution-007', $title_mat_qbv3_exponential_distribution_007$Exponential Distribution · Critical evaluation$title_mat_qbv3_exponential_distribution_007$, $prompt_mat_qbv3_exponential_distribution_007$Explain why mean waiting time and hazard rate move in opposite directions in the exponential model, and why this interpretation does not generalise to arbitrary survival distributions.$prompt_mat_qbv3_exponential_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_exponential_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_007$),
  ('mat-qbv3-exponential-distribution-008', $title_mat_qbv3_exponential_distribution_008$Exponential Distribution · MSc/research extension$title_mat_qbv3_exponential_distribution_008$, $prompt_mat_qbv3_exponential_distribution_008$For independent exponential clocks with rates λ1,...,λk, derive the distribution of the minimum and the probability that clock j rings first.$prompt_mat_qbv3_exponential_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_exponential_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_exponential_distribution_008$),
  ('mat-qbv3-gamma-distribution-001', $title_mat_qbv3_gamma_distribution_001$Gamma Distribution · Misconception check$title_mat_qbv3_gamma_distribution_001$, $prompt_mat_qbv3_gamma_distribution_001$Under shape-rate parameterisation, X~Gamma(α=3, β=2). What is E(X)?$prompt_mat_qbv3_gamma_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_gamma_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_001$),
  ('mat-qbv3-gamma-distribution-002', $title_mat_qbv3_gamma_distribution_002$Gamma Distribution · Conceptual distinction$title_mat_qbv3_gamma_distribution_002$, $prompt_mat_qbv3_gamma_distribution_002$Explain the central statistical meaning of **Gamma Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_gamma_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_gamma_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_002$),
  ('mat-qbv3-gamma-distribution-003', $title_mat_qbv3_gamma_distribution_003$Gamma Distribution · Applied problem$title_mat_qbv3_gamma_distribution_003$, $prompt_mat_qbv3_gamma_distribution_003$For Gamma(shape=3, rate=2), compute the variance and identify the equivalent scale parameter.$prompt_mat_qbv3_gamma_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_gamma_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_003$),
  ('mat-qbv3-gamma-distribution-004', $title_mat_qbv3_gamma_distribution_004$Gamma Distribution · Diagnose the analysis$title_mat_qbv3_gamma_distribution_004$, $prompt_mat_qbv3_gamma_distribution_004$One software library requests gamma `scale=2`, another requests `rate=2`. A student assumes these are equivalent. Explain the consequence for a shape-3 distribution.$prompt_mat_qbv3_gamma_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_gamma_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_004$),
  ('mat-qbv3-gamma-distribution-005', $title_mat_qbv3_gamma_distribution_005$Gamma Distribution · Derivation and justification$title_mat_qbv3_gamma_distribution_005$, $prompt_mat_qbv3_gamma_distribution_005$Use the MGF to show that independent gamma variables with a common rate β add by summing their shape parameters.$prompt_mat_qbv3_gamma_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_gamma_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_005$),
  ('mat-qbv3-gamma-distribution-006', $title_mat_qbv3_gamma_distribution_006$Gamma Distribution · Code and computation$title_mat_qbv3_gamma_distribution_006$, $prompt_mat_qbv3_gamma_distribution_006$How would you verify in R/Python that χ²_10 is a gamma distribution, and what gamma parameters should be used in shape-rate form?$prompt_mat_qbv3_gamma_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_gamma_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_006$),
  ('mat-qbv3-gamma-distribution-007', $title_mat_qbv3_gamma_distribution_007$Gamma Distribution · Critical evaluation$title_mat_qbv3_gamma_distribution_007$, $prompt_mat_qbv3_gamma_distribution_007$A positive outcome is strongly right-skewed. Is that alone enough to choose a gamma GLM?$prompt_mat_qbv3_gamma_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_gamma_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_007$),
  ('mat-qbv3-gamma-distribution-008', $title_mat_qbv3_gamma_distribution_008$Gamma Distribution · MSc/research extension$title_mat_qbv3_gamma_distribution_008$, $prompt_mat_qbv3_gamma_distribution_008$Explain how a Poisson-gamma mixture produces a negative-binomial distribution and why this is useful for overdispersed count data.$prompt_mat_qbv3_gamma_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_gamma_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_gamma_distribution_008$),
  ('mat-qbv3-normal-distribution-001', $title_mat_qbv3_normal_distribution_001$Normal Distribution · Misconception check$title_mat_qbv3_normal_distribution_001$, $prompt_mat_qbv3_normal_distribution_001$If X~N(10,4), using the convention N(mean, variance), what is the standard deviation?$prompt_mat_qbv3_normal_distribution_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_normal_distribution_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_001$),
  ('mat-qbv3-normal-distribution-002', $title_mat_qbv3_normal_distribution_002$Normal Distribution · Conceptual distinction$title_mat_qbv3_normal_distribution_002$, $prompt_mat_qbv3_normal_distribution_002$Explain the central statistical meaning of **Normal Distribution** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_normal_distribution_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_normal_distribution_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_002$),
  ('mat-qbv3-normal-distribution-003', $title_mat_qbv3_normal_distribution_003$Normal Distribution · Applied problem$title_mat_qbv3_normal_distribution_003$, $prompt_mat_qbv3_normal_distribution_003$If X~N(10,4), compute the z-score for x=14 and interpret it.$prompt_mat_qbv3_normal_distribution_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_normal_distribution_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_003$),
  ('mat-qbv3-normal-distribution-004', $title_mat_qbv3_normal_distribution_004$Normal Distribution · Diagnose the analysis$title_mat_qbv3_normal_distribution_004$, $prompt_mat_qbv3_normal_distribution_004$A large sample has a visibly skewed outcome, but the research target is the mean and the estimated mean is based on n=50,000 independent observations with finite variance. Is raw-data non-normality alone enough to invalidate a mean CI?$prompt_mat_qbv3_normal_distribution_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_normal_distribution_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_004$),
  ('mat-qbv3-normal-distribution-005', $title_mat_qbv3_normal_distribution_005$Normal Distribution · Derivation and justification$title_mat_qbv3_normal_distribution_005$, $prompt_mat_qbv3_normal_distribution_005$If independent X~N(2,9) and Y~N(5,4), derive the distribution of X+Y using means and variances.$prompt_mat_qbv3_normal_distribution_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_normal_distribution_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_005$),
  ('mat-qbv3-normal-distribution-006', $title_mat_qbv3_normal_distribution_006$Normal Distribution · Code and computation$title_mat_qbv3_normal_distribution_006$, $prompt_mat_qbv3_normal_distribution_006$A student standardises a variable using `(x-mean(x))/sd(x)` and then runs a Shapiro test, claiming standardisation made the data normal. Explain what standardisation changes and what it leaves unchanged.$prompt_mat_qbv3_normal_distribution_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_normal_distribution_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_006$),
  ('mat-qbv3-normal-distribution-007', $title_mat_qbv3_normal_distribution_007$Normal Distribution · Critical evaluation$title_mat_qbv3_normal_distribution_007$, $prompt_mat_qbv3_normal_distribution_007$Compare the roles of normality in ordinary least squares point estimation, exact small-sample t/F inference, and asymptotic inference.$prompt_mat_qbv3_normal_distribution_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_normal_distribution_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_007$),
  ('mat-qbv3-normal-distribution-008', $title_mat_qbv3_normal_distribution_008$Normal Distribution · MSc/research extension$title_mat_qbv3_normal_distribution_008$, $prompt_mat_qbv3_normal_distribution_008$Explain why zero covariance implies independence for jointly normal variables and connect Gaussian quadratic forms to chi-square distributions.$prompt_mat_qbv3_normal_distribution_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_normal_distribution_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_normal_distribution_008$)
on conflict (slug) do nothing;

-- ============================================================
-- PRIMARY CONCEPT MAPPINGS
-- ============================================================

with mappings(question_slug, concept_slug, concept_name) as (
  values
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-001
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-002
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-003
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-004
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-005
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-006
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-007
-- QBV3_CONCEPT_MAP mat-qbv3-discrete-random-variable-008
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-001
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-002
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-003
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-004
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-005
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-006
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-007
-- QBV3_CONCEPT_MAP mat-qbv3-continuous-random-variable-008
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-001
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-002
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-003
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-004
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-005
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-006
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-007
-- QBV3_CONCEPT_MAP mat-qbv3-expected-value-008
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-001
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-002
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-003
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-004
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-005
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-006
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-007
-- QBV3_CONCEPT_MAP mat-qbv3-variance-random-variable-008
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-bernoulli-distribution-008
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-binomial-distribution-008
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-poisson-distribution-008
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-exponential-distribution-008
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-gamma-distribution-008
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-001
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-002
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-003
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-004
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-005
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-006
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-007
-- QBV3_CONCEPT_MAP mat-qbv3-normal-distribution-008
    ('mat-qbv3-discrete-random-variable-001', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-002', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-003', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-004', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-005', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-006', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-007', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-discrete-random-variable-008', 'discrete-random-variable', 'Discrete Random Variable'),
    ('mat-qbv3-continuous-random-variable-001', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-002', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-003', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-004', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-005', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-006', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-007', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-continuous-random-variable-008', 'continuous-random-variable', 'Continuous Random Variable'),
    ('mat-qbv3-expected-value-001', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-002', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-003', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-004', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-005', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-006', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-007', 'expected-value', 'Expected Value'),
    ('mat-qbv3-expected-value-008', 'expected-value', 'Expected Value'),
    ('mat-qbv3-variance-random-variable-001', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-002', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-003', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-004', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-005', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-006', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-007', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-variance-random-variable-008', 'variance-random-variable', 'Variance of a Random Variable'),
    ('mat-qbv3-bernoulli-distribution-001', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-002', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-003', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-004', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-005', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-006', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-007', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-bernoulli-distribution-008', 'bernoulli-distribution', 'Bernoulli Distribution'),
    ('mat-qbv3-binomial-distribution-001', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-002', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-003', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-004', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-005', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-006', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-007', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-binomial-distribution-008', 'binomial-distribution', 'Binomial Distribution'),
    ('mat-qbv3-poisson-distribution-001', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-002', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-003', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-004', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-005', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-006', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-007', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-poisson-distribution-008', 'poisson-distribution', 'Poisson Distribution'),
    ('mat-qbv3-exponential-distribution-001', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-002', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-003', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-004', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-005', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-006', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-007', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-exponential-distribution-008', 'exponential-distribution', 'Exponential Distribution'),
    ('mat-qbv3-gamma-distribution-001', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-002', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-003', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-004', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-005', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-006', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-007', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-gamma-distribution-008', 'gamma-distribution', 'Gamma Distribution'),
    ('mat-qbv3-normal-distribution-001', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-002', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-003', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-004', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-005', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-006', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-007', 'normal-distribution', 'Normal Distribution'),
    ('mat-qbv3-normal-distribution-008', 'normal-distribution', 'Normal Distribution')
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
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-discrete-random-variable-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-continuous-random-variable-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-expected-value-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-variance-random-variable-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-bernoulli-distribution-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-binomial-distribution-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-poisson-distribution-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-exponential-distribution-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-gamma-distribution-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-normal-distribution-008
    ('mat-qbv3-discrete-random-variable-001', 'discrete-random-variable', 'Discrete Random Variable', 'understand'),
    ('mat-qbv3-discrete-random-variable-002', 'discrete-random-variable', 'Discrete Random Variable', 'understand'),
    ('mat-qbv3-discrete-random-variable-003', 'discrete-random-variable', 'Discrete Random Variable', 'apply'),
    ('mat-qbv3-discrete-random-variable-004', 'discrete-random-variable', 'Discrete Random Variable', 'analyse'),
    ('mat-qbv3-discrete-random-variable-005', 'discrete-random-variable', 'Discrete Random Variable', 'analyse'),
    ('mat-qbv3-discrete-random-variable-006', 'discrete-random-variable', 'Discrete Random Variable', 'apply'),
    ('mat-qbv3-discrete-random-variable-007', 'discrete-random-variable', 'Discrete Random Variable', 'evaluate'),
    ('mat-qbv3-discrete-random-variable-008', 'discrete-random-variable', 'Discrete Random Variable', 'evaluate'),
    ('mat-qbv3-continuous-random-variable-001', 'continuous-random-variable', 'Continuous Random Variable', 'understand'),
    ('mat-qbv3-continuous-random-variable-002', 'continuous-random-variable', 'Continuous Random Variable', 'understand'),
    ('mat-qbv3-continuous-random-variable-003', 'continuous-random-variable', 'Continuous Random Variable', 'apply'),
    ('mat-qbv3-continuous-random-variable-004', 'continuous-random-variable', 'Continuous Random Variable', 'analyse'),
    ('mat-qbv3-continuous-random-variable-005', 'continuous-random-variable', 'Continuous Random Variable', 'analyse'),
    ('mat-qbv3-continuous-random-variable-006', 'continuous-random-variable', 'Continuous Random Variable', 'apply'),
    ('mat-qbv3-continuous-random-variable-007', 'continuous-random-variable', 'Continuous Random Variable', 'evaluate'),
    ('mat-qbv3-continuous-random-variable-008', 'continuous-random-variable', 'Continuous Random Variable', 'evaluate'),
    ('mat-qbv3-expected-value-001', 'expected-value', 'Expected Value', 'understand'),
    ('mat-qbv3-expected-value-002', 'expected-value', 'Expected Value', 'understand'),
    ('mat-qbv3-expected-value-003', 'expected-value', 'Expected Value', 'apply'),
    ('mat-qbv3-expected-value-004', 'expected-value', 'Expected Value', 'analyse'),
    ('mat-qbv3-expected-value-005', 'expected-value', 'Expected Value', 'analyse'),
    ('mat-qbv3-expected-value-006', 'expected-value', 'Expected Value', 'apply'),
    ('mat-qbv3-expected-value-007', 'expected-value', 'Expected Value', 'evaluate'),
    ('mat-qbv3-expected-value-008', 'expected-value', 'Expected Value', 'evaluate'),
    ('mat-qbv3-variance-random-variable-001', 'variance-random-variable', 'Variance of a Random Variable', 'understand'),
    ('mat-qbv3-variance-random-variable-002', 'variance-random-variable', 'Variance of a Random Variable', 'understand'),
    ('mat-qbv3-variance-random-variable-003', 'variance-random-variable', 'Variance of a Random Variable', 'apply'),
    ('mat-qbv3-variance-random-variable-004', 'variance-random-variable', 'Variance of a Random Variable', 'analyse'),
    ('mat-qbv3-variance-random-variable-005', 'variance-random-variable', 'Variance of a Random Variable', 'analyse'),
    ('mat-qbv3-variance-random-variable-006', 'variance-random-variable', 'Variance of a Random Variable', 'apply'),
    ('mat-qbv3-variance-random-variable-007', 'variance-random-variable', 'Variance of a Random Variable', 'evaluate'),
    ('mat-qbv3-variance-random-variable-008', 'variance-random-variable', 'Variance of a Random Variable', 'evaluate'),
    ('mat-qbv3-bernoulli-distribution-001', 'bernoulli-distribution', 'Bernoulli Distribution', 'understand'),
    ('mat-qbv3-bernoulli-distribution-002', 'bernoulli-distribution', 'Bernoulli Distribution', 'understand'),
    ('mat-qbv3-bernoulli-distribution-003', 'bernoulli-distribution', 'Bernoulli Distribution', 'apply'),
    ('mat-qbv3-bernoulli-distribution-004', 'bernoulli-distribution', 'Bernoulli Distribution', 'analyse'),
    ('mat-qbv3-bernoulli-distribution-005', 'bernoulli-distribution', 'Bernoulli Distribution', 'analyse'),
    ('mat-qbv3-bernoulli-distribution-006', 'bernoulli-distribution', 'Bernoulli Distribution', 'apply'),
    ('mat-qbv3-bernoulli-distribution-007', 'bernoulli-distribution', 'Bernoulli Distribution', 'evaluate'),
    ('mat-qbv3-bernoulli-distribution-008', 'bernoulli-distribution', 'Bernoulli Distribution', 'evaluate'),
    ('mat-qbv3-binomial-distribution-001', 'binomial-distribution', 'Binomial Distribution', 'understand'),
    ('mat-qbv3-binomial-distribution-002', 'binomial-distribution', 'Binomial Distribution', 'understand'),
    ('mat-qbv3-binomial-distribution-003', 'binomial-distribution', 'Binomial Distribution', 'apply'),
    ('mat-qbv3-binomial-distribution-004', 'binomial-distribution', 'Binomial Distribution', 'analyse'),
    ('mat-qbv3-binomial-distribution-005', 'binomial-distribution', 'Binomial Distribution', 'analyse'),
    ('mat-qbv3-binomial-distribution-006', 'binomial-distribution', 'Binomial Distribution', 'apply'),
    ('mat-qbv3-binomial-distribution-007', 'binomial-distribution', 'Binomial Distribution', 'evaluate'),
    ('mat-qbv3-binomial-distribution-008', 'binomial-distribution', 'Binomial Distribution', 'evaluate'),
    ('mat-qbv3-poisson-distribution-001', 'poisson-distribution', 'Poisson Distribution', 'understand'),
    ('mat-qbv3-poisson-distribution-002', 'poisson-distribution', 'Poisson Distribution', 'understand'),
    ('mat-qbv3-poisson-distribution-003', 'poisson-distribution', 'Poisson Distribution', 'apply'),
    ('mat-qbv3-poisson-distribution-004', 'poisson-distribution', 'Poisson Distribution', 'analyse'),
    ('mat-qbv3-poisson-distribution-005', 'poisson-distribution', 'Poisson Distribution', 'analyse'),
    ('mat-qbv3-poisson-distribution-006', 'poisson-distribution', 'Poisson Distribution', 'apply'),
    ('mat-qbv3-poisson-distribution-007', 'poisson-distribution', 'Poisson Distribution', 'evaluate'),
    ('mat-qbv3-poisson-distribution-008', 'poisson-distribution', 'Poisson Distribution', 'evaluate'),
    ('mat-qbv3-exponential-distribution-001', 'exponential-distribution', 'Exponential Distribution', 'understand'),
    ('mat-qbv3-exponential-distribution-002', 'exponential-distribution', 'Exponential Distribution', 'understand'),
    ('mat-qbv3-exponential-distribution-003', 'exponential-distribution', 'Exponential Distribution', 'apply'),
    ('mat-qbv3-exponential-distribution-004', 'exponential-distribution', 'Exponential Distribution', 'analyse'),
    ('mat-qbv3-exponential-distribution-005', 'exponential-distribution', 'Exponential Distribution', 'analyse'),
    ('mat-qbv3-exponential-distribution-006', 'exponential-distribution', 'Exponential Distribution', 'apply'),
    ('mat-qbv3-exponential-distribution-007', 'exponential-distribution', 'Exponential Distribution', 'evaluate'),
    ('mat-qbv3-exponential-distribution-008', 'exponential-distribution', 'Exponential Distribution', 'evaluate'),
    ('mat-qbv3-gamma-distribution-001', 'gamma-distribution', 'Gamma Distribution', 'understand'),
    ('mat-qbv3-gamma-distribution-002', 'gamma-distribution', 'Gamma Distribution', 'understand'),
    ('mat-qbv3-gamma-distribution-003', 'gamma-distribution', 'Gamma Distribution', 'apply'),
    ('mat-qbv3-gamma-distribution-004', 'gamma-distribution', 'Gamma Distribution', 'analyse'),
    ('mat-qbv3-gamma-distribution-005', 'gamma-distribution', 'Gamma Distribution', 'analyse'),
    ('mat-qbv3-gamma-distribution-006', 'gamma-distribution', 'Gamma Distribution', 'apply'),
    ('mat-qbv3-gamma-distribution-007', 'gamma-distribution', 'Gamma Distribution', 'evaluate'),
    ('mat-qbv3-gamma-distribution-008', 'gamma-distribution', 'Gamma Distribution', 'evaluate'),
    ('mat-qbv3-normal-distribution-001', 'normal-distribution', 'Normal Distribution', 'understand'),
    ('mat-qbv3-normal-distribution-002', 'normal-distribution', 'Normal Distribution', 'understand'),
    ('mat-qbv3-normal-distribution-003', 'normal-distribution', 'Normal Distribution', 'apply'),
    ('mat-qbv3-normal-distribution-004', 'normal-distribution', 'Normal Distribution', 'analyse'),
    ('mat-qbv3-normal-distribution-005', 'normal-distribution', 'Normal Distribution', 'analyse'),
    ('mat-qbv3-normal-distribution-006', 'normal-distribution', 'Normal Distribution', 'apply'),
    ('mat-qbv3-normal-distribution-007', 'normal-distribution', 'Normal Distribution', 'evaluate'),
    ('mat-qbv3-normal-distribution-008', 'normal-distribution', 'Normal Distribution', 'evaluate')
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
-- QBV3_OPTION mat-qbv3-discrete-random-variable-001 A
-- QBV3_OPTION mat-qbv3-discrete-random-variable-001 B
-- QBV3_OPTION mat-qbv3-discrete-random-variable-001 C
-- QBV3_OPTION mat-qbv3-discrete-random-variable-001 D
-- QBV3_OPTION mat-qbv3-continuous-random-variable-001 A
-- QBV3_OPTION mat-qbv3-continuous-random-variable-001 B
-- QBV3_OPTION mat-qbv3-continuous-random-variable-001 C
-- QBV3_OPTION mat-qbv3-continuous-random-variable-001 D
-- QBV3_OPTION mat-qbv3-expected-value-001 A
-- QBV3_OPTION mat-qbv3-expected-value-001 B
-- QBV3_OPTION mat-qbv3-expected-value-001 C
-- QBV3_OPTION mat-qbv3-expected-value-001 D
-- QBV3_OPTION mat-qbv3-variance-random-variable-001 A
-- QBV3_OPTION mat-qbv3-variance-random-variable-001 B
-- QBV3_OPTION mat-qbv3-variance-random-variable-001 C
-- QBV3_OPTION mat-qbv3-variance-random-variable-001 D
-- QBV3_OPTION mat-qbv3-bernoulli-distribution-001 A
-- QBV3_OPTION mat-qbv3-bernoulli-distribution-001 B
-- QBV3_OPTION mat-qbv3-bernoulli-distribution-001 C
-- QBV3_OPTION mat-qbv3-bernoulli-distribution-001 D
-- QBV3_OPTION mat-qbv3-binomial-distribution-001 A
-- QBV3_OPTION mat-qbv3-binomial-distribution-001 B
-- QBV3_OPTION mat-qbv3-binomial-distribution-001 C
-- QBV3_OPTION mat-qbv3-binomial-distribution-001 D
-- QBV3_OPTION mat-qbv3-poisson-distribution-001 A
-- QBV3_OPTION mat-qbv3-poisson-distribution-001 B
-- QBV3_OPTION mat-qbv3-poisson-distribution-001 C
-- QBV3_OPTION mat-qbv3-poisson-distribution-001 D
-- QBV3_OPTION mat-qbv3-exponential-distribution-001 A
-- QBV3_OPTION mat-qbv3-exponential-distribution-001 B
-- QBV3_OPTION mat-qbv3-exponential-distribution-001 C
-- QBV3_OPTION mat-qbv3-exponential-distribution-001 D
-- QBV3_OPTION mat-qbv3-gamma-distribution-001 A
-- QBV3_OPTION mat-qbv3-gamma-distribution-001 B
-- QBV3_OPTION mat-qbv3-gamma-distribution-001 C
-- QBV3_OPTION mat-qbv3-gamma-distribution-001 D
-- QBV3_OPTION mat-qbv3-normal-distribution-001 A
-- QBV3_OPTION mat-qbv3-normal-distribution-001 B
-- QBV3_OPTION mat-qbv3-normal-distribution-001 C
-- QBV3_OPTION mat-qbv3-normal-distribution-001 D
    ('mat-qbv3-discrete-random-variable-001', 'A', $opt_mat_qbv3_discrete_random_variable_001_A$0.3$opt_mat_qbv3_discrete_random_variable_001_A$, false, $opexp_mat_qbv3_discrete_random_variable_001_A$Incorrect. A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic. The option `0.3` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_discrete_random_variable_001_A$, 10),
    ('mat-qbv3-discrete-random-variable-001', 'B', $opt_mat_qbv3_discrete_random_variable_001_B$0.5$opt_mat_qbv3_discrete_random_variable_001_B$, false, $opexp_mat_qbv3_discrete_random_variable_001_B$Incorrect. A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic. The option `0.5` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_discrete_random_variable_001_B$, 20),
    ('mat-qbv3-discrete-random-variable-001', 'C', $opt_mat_qbv3_discrete_random_variable_001_C$0.8$opt_mat_qbv3_discrete_random_variable_001_C$, true, $opexp_mat_qbv3_discrete_random_variable_001_C$Correct. A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_discrete_random_variable_001_C$, 30),
    ('mat-qbv3-discrete-random-variable-001', 'D', $opt_mat_qbv3_discrete_random_variable_001_D$1.0$opt_mat_qbv3_discrete_random_variable_001_D$, false, $opexp_mat_qbv3_discrete_random_variable_001_D$Incorrect. A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic. The option `1.0` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_discrete_random_variable_001_D$, 40),
    ('mat-qbv3-continuous-random-variable-001', 'A', $opt_mat_qbv3_continuous_random_variable_001_A$f(x) must be between 0 and 1 for every x.$opt_mat_qbv3_continuous_random_variable_001_A$, false, $opexp_mat_qbv3_continuous_random_variable_001_A$Incorrect. Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses. The option `f(x) must be between 0 and 1 for every x.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_continuous_random_variable_001_A$, 10),
    ('mat-qbv3-continuous-random-variable-001', 'B', $opt_mat_qbv3_continuous_random_variable_001_B$P(X=x)=f(x).$opt_mat_qbv3_continuous_random_variable_001_B$, false, $opexp_mat_qbv3_continuous_random_variable_001_B$Incorrect. Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses. The option `P(X=x)=f(x).` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_continuous_random_variable_001_B$, 20),
    ('mat-qbv3-continuous-random-variable-001', 'C', $opt_mat_qbv3_continuous_random_variable_001_C$f(x) may exceed 1, provided it is nonnegative and integrates to 1.$opt_mat_qbv3_continuous_random_variable_001_C$, true, $opexp_mat_qbv3_continuous_random_variable_001_C$Correct. A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_continuous_random_variable_001_C$, 30),
    ('mat-qbv3-continuous-random-variable-001', 'D', $opt_mat_qbv3_continuous_random_variable_001_D$Every continuous random variable has a normal distribution.$opt_mat_qbv3_continuous_random_variable_001_D$, false, $opexp_mat_qbv3_continuous_random_variable_001_D$Incorrect. Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses. The option `Every continuous random variable has a normal distribution.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_continuous_random_variable_001_D$, 40),
    ('mat-qbv3-expected-value-001', 'A', $opt_mat_qbv3_expected_value_001_A$E(XY)=E(X)E(Y)$opt_mat_qbv3_expected_value_001_A$, false, $opexp_mat_qbv3_expected_value_001_A$Incorrect. Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation. The option `E(XY)=E(X)E(Y)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_expected_value_001_A$, 10),
    ('mat-qbv3-expected-value-001', 'B', $opt_mat_qbv3_expected_value_001_B$E(X+Y)=E(X)+E(Y)$opt_mat_qbv3_expected_value_001_B$, true, $opexp_mat_qbv3_expected_value_001_B$Correct. Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_expected_value_001_B$, 20),
    ('mat-qbv3-expected-value-001', 'C', $opt_mat_qbv3_expected_value_001_C$Var(X+Y)=Var(X)+Var(Y)$opt_mat_qbv3_expected_value_001_C$, false, $opexp_mat_qbv3_expected_value_001_C$Incorrect. Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation. The option `Var(X+Y)=Var(X)+Var(Y)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_expected_value_001_C$, 30),
    ('mat-qbv3-expected-value-001', 'D', $opt_mat_qbv3_expected_value_001_D$E[g(X)]=g(E(X)) for any g$opt_mat_qbv3_expected_value_001_D$, false, $opexp_mat_qbv3_expected_value_001_D$Incorrect. Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation. The option `E[g(X)]=g(E(X)) for any g` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_expected_value_001_D$, 40),
    ('mat-qbv3-variance-random-variable-001', 'A', $opt_mat_qbv3_variance_random_variable_001_A$7$opt_mat_qbv3_variance_random_variable_001_A$, false, $opexp_mat_qbv3_variance_random_variable_001_A$Incorrect. Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance. The option `7` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_variance_random_variable_001_A$, 10),
    ('mat-qbv3-variance-random-variable-001', 'B', $opt_mat_qbv3_variance_random_variable_001_B$13$opt_mat_qbv3_variance_random_variable_001_B$, false, $opexp_mat_qbv3_variance_random_variable_001_B$Incorrect. Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance. The option `13` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_variance_random_variable_001_B$, 20),
    ('mat-qbv3-variance-random-variable-001', 'C', $opt_mat_qbv3_variance_random_variable_001_C$16$opt_mat_qbv3_variance_random_variable_001_C$, false, $opexp_mat_qbv3_variance_random_variable_001_C$Incorrect. Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance. The option `16` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_variance_random_variable_001_C$, 30),
    ('mat-qbv3-variance-random-variable-001', 'D', $opt_mat_qbv3_variance_random_variable_001_D$19$opt_mat_qbv3_variance_random_variable_001_D$, true, $opexp_mat_qbv3_variance_random_variable_001_D$Correct. Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_variance_random_variable_001_D$, 40),
    ('mat-qbv3-bernoulli-distribution-001', 'A', $opt_mat_qbv3_bernoulli_distribution_001_A$p=0$opt_mat_qbv3_bernoulli_distribution_001_A$, false, $opexp_mat_qbv3_bernoulli_distribution_001_A$Incorrect. A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism. The option `p=0` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bernoulli_distribution_001_A$, 10),
    ('mat-qbv3-bernoulli-distribution-001', 'B', $opt_mat_qbv3_bernoulli_distribution_001_B$p=0.25$opt_mat_qbv3_bernoulli_distribution_001_B$, false, $opexp_mat_qbv3_bernoulli_distribution_001_B$Incorrect. A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism. The option `p=0.25` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bernoulli_distribution_001_B$, 20),
    ('mat-qbv3-bernoulli-distribution-001', 'C', $opt_mat_qbv3_bernoulli_distribution_001_C$p=0.5$opt_mat_qbv3_bernoulli_distribution_001_C$, true, $opexp_mat_qbv3_bernoulli_distribution_001_C$Correct. Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_bernoulli_distribution_001_C$, 30),
    ('mat-qbv3-bernoulli-distribution-001', 'D', $opt_mat_qbv3_bernoulli_distribution_001_D$p=1$opt_mat_qbv3_bernoulli_distribution_001_D$, false, $opexp_mat_qbv3_bernoulli_distribution_001_D$Incorrect. A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism. The option `p=1` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bernoulli_distribution_001_D$, 40),
    ('mat-qbv3-binomial-distribution-001', 'A', $opt_mat_qbv3_binomial_distribution_001_A$0.2$opt_mat_qbv3_binomial_distribution_001_A$, false, $opexp_mat_qbv3_binomial_distribution_001_A$Incorrect. A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures. The option `0.2` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_binomial_distribution_001_A$, 10),
    ('mat-qbv3-binomial-distribution-001', 'B', $opt_mat_qbv3_binomial_distribution_001_B$1.6$opt_mat_qbv3_binomial_distribution_001_B$, false, $opexp_mat_qbv3_binomial_distribution_001_B$Incorrect. A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures. The option `1.6` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_binomial_distribution_001_B$, 20),
    ('mat-qbv3-binomial-distribution-001', 'C', $opt_mat_qbv3_binomial_distribution_001_C$2$opt_mat_qbv3_binomial_distribution_001_C$, true, $opexp_mat_qbv3_binomial_distribution_001_C$Correct. Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_binomial_distribution_001_C$, 30),
    ('mat-qbv3-binomial-distribution-001', 'D', $opt_mat_qbv3_binomial_distribution_001_D$8$opt_mat_qbv3_binomial_distribution_001_D$, false, $opexp_mat_qbv3_binomial_distribution_001_D$Incorrect. A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures. The option `8` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_binomial_distribution_001_D$, 40),
    ('mat-qbv3-poisson-distribution-001', 'A', $opt_mat_qbv3_poisson_distribution_001_A$0$opt_mat_qbv3_poisson_distribution_001_A$, false, $opexp_mat_qbv3_poisson_distribution_001_A$Incorrect. Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism. The option `0` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_poisson_distribution_001_A$, 10),
    ('mat-qbv3-poisson-distribution-001', 'B', $opt_mat_qbv3_poisson_distribution_001_B$e^-3$opt_mat_qbv3_poisson_distribution_001_B$, true, $opexp_mat_qbv3_poisson_distribution_001_B$Correct. Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_poisson_distribution_001_B$, 20),
    ('mat-qbv3-poisson-distribution-001', 'C', $opt_mat_qbv3_poisson_distribution_001_C$3e^-3$opt_mat_qbv3_poisson_distribution_001_C$, false, $opexp_mat_qbv3_poisson_distribution_001_C$Incorrect. Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism. The option `3e^-3` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_poisson_distribution_001_C$, 30),
    ('mat-qbv3-poisson-distribution-001', 'D', $opt_mat_qbv3_poisson_distribution_001_D$1-e^-3$opt_mat_qbv3_poisson_distribution_001_D$, false, $opexp_mat_qbv3_poisson_distribution_001_D$Incorrect. Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism. The option `1-e^-3` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_poisson_distribution_001_D$, 40),
    ('mat-qbv3-exponential-distribution-001', 'A', $opt_mat_qbv3_exponential_distribution_001_A$0.2 years$opt_mat_qbv3_exponential_distribution_001_A$, false, $opexp_mat_qbv3_exponential_distribution_001_A$Incorrect. Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models. The option `0.2 years` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_exponential_distribution_001_A$, 10),
    ('mat-qbv3-exponential-distribution-001', 'B', $opt_mat_qbv3_exponential_distribution_001_B$2 years$opt_mat_qbv3_exponential_distribution_001_B$, false, $opexp_mat_qbv3_exponential_distribution_001_B$Incorrect. Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models. The option `2 years` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_exponential_distribution_001_B$, 20),
    ('mat-qbv3-exponential-distribution-001', 'C', $opt_mat_qbv3_exponential_distribution_001_C$5 years$opt_mat_qbv3_exponential_distribution_001_C$, true, $opexp_mat_qbv3_exponential_distribution_001_C$Correct. The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_exponential_distribution_001_C$, 30),
    ('mat-qbv3-exponential-distribution-001', 'D', $opt_mat_qbv3_exponential_distribution_001_D$20 years$opt_mat_qbv3_exponential_distribution_001_D$, false, $opexp_mat_qbv3_exponential_distribution_001_D$Incorrect. Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models. The option `20 years` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_exponential_distribution_001_D$, 40),
    ('mat-qbv3-gamma-distribution-001', 'A', $opt_mat_qbv3_gamma_distribution_001_A$1/6$opt_mat_qbv3_gamma_distribution_001_A$, false, $opexp_mat_qbv3_gamma_distribution_001_A$Incorrect. Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure. The option `1/6` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_gamma_distribution_001_A$, 10),
    ('mat-qbv3-gamma-distribution-001', 'B', $opt_mat_qbv3_gamma_distribution_001_B$2/3$opt_mat_qbv3_gamma_distribution_001_B$, false, $opexp_mat_qbv3_gamma_distribution_001_B$Incorrect. Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure. The option `2/3` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_gamma_distribution_001_B$, 20),
    ('mat-qbv3-gamma-distribution-001', 'C', $opt_mat_qbv3_gamma_distribution_001_C$3/2$opt_mat_qbv3_gamma_distribution_001_C$, true, $opexp_mat_qbv3_gamma_distribution_001_C$Correct. Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_gamma_distribution_001_C$, 30),
    ('mat-qbv3-gamma-distribution-001', 'D', $opt_mat_qbv3_gamma_distribution_001_D$6$opt_mat_qbv3_gamma_distribution_001_D$, false, $opexp_mat_qbv3_gamma_distribution_001_D$Incorrect. Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure. The option `6` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_gamma_distribution_001_D$, 40),
    ('mat-qbv3-normal-distribution-001', 'A', $opt_mat_qbv3_normal_distribution_001_A$2$opt_mat_qbv3_normal_distribution_001_A$, true, $opexp_mat_qbv3_normal_distribution_001_A$Correct. The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_normal_distribution_001_A$, 10),
    ('mat-qbv3-normal-distribution-001', 'B', $opt_mat_qbv3_normal_distribution_001_B$4$opt_mat_qbv3_normal_distribution_001_B$, false, $opexp_mat_qbv3_normal_distribution_001_B$Incorrect. The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does. The option `4` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_normal_distribution_001_B$, 20),
    ('mat-qbv3-normal-distribution-001', 'C', $opt_mat_qbv3_normal_distribution_001_C$8$opt_mat_qbv3_normal_distribution_001_C$, false, $opexp_mat_qbv3_normal_distribution_001_C$Incorrect. The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does. The option `8` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_normal_distribution_001_C$, 30),
    ('mat-qbv3-normal-distribution-001', 'D', $opt_mat_qbv3_normal_distribution_001_D$16$opt_mat_qbv3_normal_distribution_001_D$, false, $opexp_mat_qbv3_normal_distribution_001_D$Incorrect. The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does. The option `16` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_normal_distribution_001_D$, 40)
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
-- QBV3_HINT mat-qbv3-discrete-random-variable-001 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-001 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-002 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-002 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-003 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-003 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-004 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-004 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-005 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-005 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-006 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-006 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-007 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-007 2
-- QBV3_HINT mat-qbv3-discrete-random-variable-008 1
-- QBV3_HINT mat-qbv3-discrete-random-variable-008 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-001 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-001 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-002 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-002 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-003 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-003 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-004 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-004 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-005 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-005 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-006 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-006 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-007 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-007 2
-- QBV3_HINT mat-qbv3-continuous-random-variable-008 1
-- QBV3_HINT mat-qbv3-continuous-random-variable-008 2
-- QBV3_HINT mat-qbv3-expected-value-001 1
-- QBV3_HINT mat-qbv3-expected-value-001 2
-- QBV3_HINT mat-qbv3-expected-value-002 1
-- QBV3_HINT mat-qbv3-expected-value-002 2
-- QBV3_HINT mat-qbv3-expected-value-003 1
-- QBV3_HINT mat-qbv3-expected-value-003 2
-- QBV3_HINT mat-qbv3-expected-value-004 1
-- QBV3_HINT mat-qbv3-expected-value-004 2
-- QBV3_HINT mat-qbv3-expected-value-005 1
-- QBV3_HINT mat-qbv3-expected-value-005 2
-- QBV3_HINT mat-qbv3-expected-value-006 1
-- QBV3_HINT mat-qbv3-expected-value-006 2
-- QBV3_HINT mat-qbv3-expected-value-007 1
-- QBV3_HINT mat-qbv3-expected-value-007 2
-- QBV3_HINT mat-qbv3-expected-value-008 1
-- QBV3_HINT mat-qbv3-expected-value-008 2
-- QBV3_HINT mat-qbv3-variance-random-variable-001 1
-- QBV3_HINT mat-qbv3-variance-random-variable-001 2
-- QBV3_HINT mat-qbv3-variance-random-variable-002 1
-- QBV3_HINT mat-qbv3-variance-random-variable-002 2
-- QBV3_HINT mat-qbv3-variance-random-variable-003 1
-- QBV3_HINT mat-qbv3-variance-random-variable-003 2
-- QBV3_HINT mat-qbv3-variance-random-variable-004 1
-- QBV3_HINT mat-qbv3-variance-random-variable-004 2
-- QBV3_HINT mat-qbv3-variance-random-variable-005 1
-- QBV3_HINT mat-qbv3-variance-random-variable-005 2
-- QBV3_HINT mat-qbv3-variance-random-variable-006 1
-- QBV3_HINT mat-qbv3-variance-random-variable-006 2
-- QBV3_HINT mat-qbv3-variance-random-variable-007 1
-- QBV3_HINT mat-qbv3-variance-random-variable-007 2
-- QBV3_HINT mat-qbv3-variance-random-variable-008 1
-- QBV3_HINT mat-qbv3-variance-random-variable-008 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-001 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-001 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-002 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-002 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-003 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-003 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-004 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-004 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-005 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-005 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-006 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-006 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-007 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-007 2
-- QBV3_HINT mat-qbv3-bernoulli-distribution-008 1
-- QBV3_HINT mat-qbv3-bernoulli-distribution-008 2
-- QBV3_HINT mat-qbv3-binomial-distribution-001 1
-- QBV3_HINT mat-qbv3-binomial-distribution-001 2
-- QBV3_HINT mat-qbv3-binomial-distribution-002 1
-- QBV3_HINT mat-qbv3-binomial-distribution-002 2
-- QBV3_HINT mat-qbv3-binomial-distribution-003 1
-- QBV3_HINT mat-qbv3-binomial-distribution-003 2
-- QBV3_HINT mat-qbv3-binomial-distribution-004 1
-- QBV3_HINT mat-qbv3-binomial-distribution-004 2
-- QBV3_HINT mat-qbv3-binomial-distribution-005 1
-- QBV3_HINT mat-qbv3-binomial-distribution-005 2
-- QBV3_HINT mat-qbv3-binomial-distribution-006 1
-- QBV3_HINT mat-qbv3-binomial-distribution-006 2
-- QBV3_HINT mat-qbv3-binomial-distribution-007 1
-- QBV3_HINT mat-qbv3-binomial-distribution-007 2
-- QBV3_HINT mat-qbv3-binomial-distribution-008 1
-- QBV3_HINT mat-qbv3-binomial-distribution-008 2
-- QBV3_HINT mat-qbv3-poisson-distribution-001 1
-- QBV3_HINT mat-qbv3-poisson-distribution-001 2
-- QBV3_HINT mat-qbv3-poisson-distribution-002 1
-- QBV3_HINT mat-qbv3-poisson-distribution-002 2
-- QBV3_HINT mat-qbv3-poisson-distribution-003 1
-- QBV3_HINT mat-qbv3-poisson-distribution-003 2
-- QBV3_HINT mat-qbv3-poisson-distribution-004 1
-- QBV3_HINT mat-qbv3-poisson-distribution-004 2
-- QBV3_HINT mat-qbv3-poisson-distribution-005 1
-- QBV3_HINT mat-qbv3-poisson-distribution-005 2
-- QBV3_HINT mat-qbv3-poisson-distribution-006 1
-- QBV3_HINT mat-qbv3-poisson-distribution-006 2
-- QBV3_HINT mat-qbv3-poisson-distribution-007 1
-- QBV3_HINT mat-qbv3-poisson-distribution-007 2
-- QBV3_HINT mat-qbv3-poisson-distribution-008 1
-- QBV3_HINT mat-qbv3-poisson-distribution-008 2
-- QBV3_HINT mat-qbv3-exponential-distribution-001 1
-- QBV3_HINT mat-qbv3-exponential-distribution-001 2
-- QBV3_HINT mat-qbv3-exponential-distribution-002 1
-- QBV3_HINT mat-qbv3-exponential-distribution-002 2
-- QBV3_HINT mat-qbv3-exponential-distribution-003 1
-- QBV3_HINT mat-qbv3-exponential-distribution-003 2
-- QBV3_HINT mat-qbv3-exponential-distribution-004 1
-- QBV3_HINT mat-qbv3-exponential-distribution-004 2
-- QBV3_HINT mat-qbv3-exponential-distribution-005 1
-- QBV3_HINT mat-qbv3-exponential-distribution-005 2
-- QBV3_HINT mat-qbv3-exponential-distribution-006 1
-- QBV3_HINT mat-qbv3-exponential-distribution-006 2
-- QBV3_HINT mat-qbv3-exponential-distribution-007 1
-- QBV3_HINT mat-qbv3-exponential-distribution-007 2
-- QBV3_HINT mat-qbv3-exponential-distribution-008 1
-- QBV3_HINT mat-qbv3-exponential-distribution-008 2
-- QBV3_HINT mat-qbv3-gamma-distribution-001 1
-- QBV3_HINT mat-qbv3-gamma-distribution-001 2
-- QBV3_HINT mat-qbv3-gamma-distribution-002 1
-- QBV3_HINT mat-qbv3-gamma-distribution-002 2
-- QBV3_HINT mat-qbv3-gamma-distribution-003 1
-- QBV3_HINT mat-qbv3-gamma-distribution-003 2
-- QBV3_HINT mat-qbv3-gamma-distribution-004 1
-- QBV3_HINT mat-qbv3-gamma-distribution-004 2
-- QBV3_HINT mat-qbv3-gamma-distribution-005 1
-- QBV3_HINT mat-qbv3-gamma-distribution-005 2
-- QBV3_HINT mat-qbv3-gamma-distribution-006 1
-- QBV3_HINT mat-qbv3-gamma-distribution-006 2
-- QBV3_HINT mat-qbv3-gamma-distribution-007 1
-- QBV3_HINT mat-qbv3-gamma-distribution-007 2
-- QBV3_HINT mat-qbv3-gamma-distribution-008 1
-- QBV3_HINT mat-qbv3-gamma-distribution-008 2
-- QBV3_HINT mat-qbv3-normal-distribution-001 1
-- QBV3_HINT mat-qbv3-normal-distribution-001 2
-- QBV3_HINT mat-qbv3-normal-distribution-002 1
-- QBV3_HINT mat-qbv3-normal-distribution-002 2
-- QBV3_HINT mat-qbv3-normal-distribution-003 1
-- QBV3_HINT mat-qbv3-normal-distribution-003 2
-- QBV3_HINT mat-qbv3-normal-distribution-004 1
-- QBV3_HINT mat-qbv3-normal-distribution-004 2
-- QBV3_HINT mat-qbv3-normal-distribution-005 1
-- QBV3_HINT mat-qbv3-normal-distribution-005 2
-- QBV3_HINT mat-qbv3-normal-distribution-006 1
-- QBV3_HINT mat-qbv3-normal-distribution-006 2
-- QBV3_HINT mat-qbv3-normal-distribution-007 1
-- QBV3_HINT mat-qbv3-normal-distribution-007 2
-- QBV3_HINT mat-qbv3-normal-distribution-008 1
-- QBV3_HINT mat-qbv3-normal-distribution-008 2
    ('mat-qbv3-discrete-random-variable-001', $hint_mat_qbv3_discrete_random_variable_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_discrete_random_variable_001_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-001', $hint_mat_qbv3_discrete_random_variable_001_2$Use this governing idea: A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.$hint_mat_qbv3_discrete_random_variable_001_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-002', $hint_mat_qbv3_discrete_random_variable_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_discrete_random_variable_002_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-002', $hint_mat_qbv3_discrete_random_variable_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.$hint_mat_qbv3_discrete_random_variable_002_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-003', $hint_mat_qbv3_discrete_random_variable_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_discrete_random_variable_003_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-003', $hint_mat_qbv3_discrete_random_variable_003_2$Use the principle: A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.$hint_mat_qbv3_discrete_random_variable_003_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-004', $hint_mat_qbv3_discrete_random_variable_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_discrete_random_variable_004_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-004', $hint_mat_qbv3_discrete_random_variable_004_2$Compare the case with this distinction: A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.$hint_mat_qbv3_discrete_random_variable_004_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-005', $hint_mat_qbv3_discrete_random_variable_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_discrete_random_variable_005_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-005', $hint_mat_qbv3_discrete_random_variable_005_2$The derivation should remain consistent with: A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.$hint_mat_qbv3_discrete_random_variable_005_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-006', $hint_mat_qbv3_discrete_random_variable_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_discrete_random_variable_006_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-006', $hint_mat_qbv3_discrete_random_variable_006_2$Check whether the code respects this principle: A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.$hint_mat_qbv3_discrete_random_variable_006_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-007', $hint_mat_qbv3_discrete_random_variable_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_discrete_random_variable_007_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-007', $hint_mat_qbv3_discrete_random_variable_007_2$A strong critique should use this contrast: A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.$hint_mat_qbv3_discrete_random_variable_007_2$, 2, 20),
    ('mat-qbv3-discrete-random-variable-008', $hint_mat_qbv3_discrete_random_variable_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_discrete_random_variable_008_1$, 1, 10),
    ('mat-qbv3-discrete-random-variable-008', $hint_mat_qbv3_discrete_random_variable_008_2$Keep the advanced argument anchored to: A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.$hint_mat_qbv3_discrete_random_variable_008_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-001', $hint_mat_qbv3_continuous_random_variable_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_continuous_random_variable_001_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-001', $hint_mat_qbv3_continuous_random_variable_001_2$Use this governing idea: A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.$hint_mat_qbv3_continuous_random_variable_001_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-002', $hint_mat_qbv3_continuous_random_variable_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_continuous_random_variable_002_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-002', $hint_mat_qbv3_continuous_random_variable_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.$hint_mat_qbv3_continuous_random_variable_002_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-003', $hint_mat_qbv3_continuous_random_variable_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_continuous_random_variable_003_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-003', $hint_mat_qbv3_continuous_random_variable_003_2$Use the principle: A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.$hint_mat_qbv3_continuous_random_variable_003_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-004', $hint_mat_qbv3_continuous_random_variable_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_continuous_random_variable_004_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-004', $hint_mat_qbv3_continuous_random_variable_004_2$Compare the case with this distinction: Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.$hint_mat_qbv3_continuous_random_variable_004_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-005', $hint_mat_qbv3_continuous_random_variable_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_continuous_random_variable_005_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-005', $hint_mat_qbv3_continuous_random_variable_005_2$The derivation should remain consistent with: A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.$hint_mat_qbv3_continuous_random_variable_005_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-006', $hint_mat_qbv3_continuous_random_variable_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_continuous_random_variable_006_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-006', $hint_mat_qbv3_continuous_random_variable_006_2$Check whether the code respects this principle: A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.$hint_mat_qbv3_continuous_random_variable_006_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-007', $hint_mat_qbv3_continuous_random_variable_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_continuous_random_variable_007_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-007', $hint_mat_qbv3_continuous_random_variable_007_2$A strong critique should use this contrast: Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.$hint_mat_qbv3_continuous_random_variable_007_2$, 2, 20),
    ('mat-qbv3-continuous-random-variable-008', $hint_mat_qbv3_continuous_random_variable_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_continuous_random_variable_008_1$, 1, 10),
    ('mat-qbv3-continuous-random-variable-008', $hint_mat_qbv3_continuous_random_variable_008_2$Keep the advanced argument anchored to: A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.$hint_mat_qbv3_continuous_random_variable_008_2$, 2, 20),
    ('mat-qbv3-expected-value-001', $hint_mat_qbv3_expected_value_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_expected_value_001_1$, 1, 10),
    ('mat-qbv3-expected-value-001', $hint_mat_qbv3_expected_value_001_2$Use this governing idea: Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.$hint_mat_qbv3_expected_value_001_2$, 2, 20),
    ('mat-qbv3-expected-value-002', $hint_mat_qbv3_expected_value_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_expected_value_002_1$, 1, 10),
    ('mat-qbv3-expected-value-002', $hint_mat_qbv3_expected_value_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.$hint_mat_qbv3_expected_value_002_2$, 2, 20),
    ('mat-qbv3-expected-value-003', $hint_mat_qbv3_expected_value_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_expected_value_003_1$, 1, 10),
    ('mat-qbv3-expected-value-003', $hint_mat_qbv3_expected_value_003_2$Use the principle: Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.$hint_mat_qbv3_expected_value_003_2$, 2, 20),
    ('mat-qbv3-expected-value-004', $hint_mat_qbv3_expected_value_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_expected_value_004_1$, 1, 10),
    ('mat-qbv3-expected-value-004', $hint_mat_qbv3_expected_value_004_2$Compare the case with this distinction: Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.$hint_mat_qbv3_expected_value_004_2$, 2, 20),
    ('mat-qbv3-expected-value-005', $hint_mat_qbv3_expected_value_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_expected_value_005_1$, 1, 10),
    ('mat-qbv3-expected-value-005', $hint_mat_qbv3_expected_value_005_2$The derivation should remain consistent with: Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.$hint_mat_qbv3_expected_value_005_2$, 2, 20),
    ('mat-qbv3-expected-value-006', $hint_mat_qbv3_expected_value_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_expected_value_006_1$, 1, 10),
    ('mat-qbv3-expected-value-006', $hint_mat_qbv3_expected_value_006_2$Check whether the code respects this principle: Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.$hint_mat_qbv3_expected_value_006_2$, 2, 20),
    ('mat-qbv3-expected-value-007', $hint_mat_qbv3_expected_value_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_expected_value_007_1$, 1, 10),
    ('mat-qbv3-expected-value-007', $hint_mat_qbv3_expected_value_007_2$A strong critique should use this contrast: Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.$hint_mat_qbv3_expected_value_007_2$, 2, 20),
    ('mat-qbv3-expected-value-008', $hint_mat_qbv3_expected_value_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_expected_value_008_1$, 1, 10),
    ('mat-qbv3-expected-value-008', $hint_mat_qbv3_expected_value_008_2$Keep the advanced argument anchored to: Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.$hint_mat_qbv3_expected_value_008_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-001', $hint_mat_qbv3_variance_random_variable_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_variance_random_variable_001_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-001', $hint_mat_qbv3_variance_random_variable_001_2$Use this governing idea: Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.$hint_mat_qbv3_variance_random_variable_001_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-002', $hint_mat_qbv3_variance_random_variable_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_variance_random_variable_002_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-002', $hint_mat_qbv3_variance_random_variable_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.$hint_mat_qbv3_variance_random_variable_002_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-003', $hint_mat_qbv3_variance_random_variable_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_variance_random_variable_003_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-003', $hint_mat_qbv3_variance_random_variable_003_2$Use the principle: Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.$hint_mat_qbv3_variance_random_variable_003_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-004', $hint_mat_qbv3_variance_random_variable_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_variance_random_variable_004_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-004', $hint_mat_qbv3_variance_random_variable_004_2$Compare the case with this distinction: Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.$hint_mat_qbv3_variance_random_variable_004_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-005', $hint_mat_qbv3_variance_random_variable_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_variance_random_variable_005_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-005', $hint_mat_qbv3_variance_random_variable_005_2$The derivation should remain consistent with: Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.$hint_mat_qbv3_variance_random_variable_005_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-006', $hint_mat_qbv3_variance_random_variable_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_variance_random_variable_006_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-006', $hint_mat_qbv3_variance_random_variable_006_2$Check whether the code respects this principle: Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.$hint_mat_qbv3_variance_random_variable_006_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-007', $hint_mat_qbv3_variance_random_variable_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_variance_random_variable_007_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-007', $hint_mat_qbv3_variance_random_variable_007_2$A strong critique should use this contrast: Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.$hint_mat_qbv3_variance_random_variable_007_2$, 2, 20),
    ('mat-qbv3-variance-random-variable-008', $hint_mat_qbv3_variance_random_variable_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_variance_random_variable_008_1$, 1, 10),
    ('mat-qbv3-variance-random-variable-008', $hint_mat_qbv3_variance_random_variable_008_2$Keep the advanced argument anchored to: Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.$hint_mat_qbv3_variance_random_variable_008_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-001', $hint_mat_qbv3_bernoulli_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_bernoulli_distribution_001_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-001', $hint_mat_qbv3_bernoulli_distribution_001_2$Use this governing idea: Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.$hint_mat_qbv3_bernoulli_distribution_001_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-002', $hint_mat_qbv3_bernoulli_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_bernoulli_distribution_002_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-002', $hint_mat_qbv3_bernoulli_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.$hint_mat_qbv3_bernoulli_distribution_002_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-003', $hint_mat_qbv3_bernoulli_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_bernoulli_distribution_003_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-003', $hint_mat_qbv3_bernoulli_distribution_003_2$Use the principle: Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.$hint_mat_qbv3_bernoulli_distribution_003_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-004', $hint_mat_qbv3_bernoulli_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_bernoulli_distribution_004_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-004', $hint_mat_qbv3_bernoulli_distribution_004_2$Compare the case with this distinction: A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.$hint_mat_qbv3_bernoulli_distribution_004_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-005', $hint_mat_qbv3_bernoulli_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_bernoulli_distribution_005_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-005', $hint_mat_qbv3_bernoulli_distribution_005_2$The derivation should remain consistent with: Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.$hint_mat_qbv3_bernoulli_distribution_005_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-006', $hint_mat_qbv3_bernoulli_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_bernoulli_distribution_006_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-006', $hint_mat_qbv3_bernoulli_distribution_006_2$Check whether the code respects this principle: Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.$hint_mat_qbv3_bernoulli_distribution_006_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-007', $hint_mat_qbv3_bernoulli_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_bernoulli_distribution_007_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-007', $hint_mat_qbv3_bernoulli_distribution_007_2$A strong critique should use this contrast: A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.$hint_mat_qbv3_bernoulli_distribution_007_2$, 2, 20),
    ('mat-qbv3-bernoulli-distribution-008', $hint_mat_qbv3_bernoulli_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_bernoulli_distribution_008_1$, 1, 10),
    ('mat-qbv3-bernoulli-distribution-008', $hint_mat_qbv3_bernoulli_distribution_008_2$Keep the advanced argument anchored to: Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.$hint_mat_qbv3_bernoulli_distribution_008_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-001', $hint_mat_qbv3_binomial_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_binomial_distribution_001_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-001', $hint_mat_qbv3_binomial_distribution_001_2$Use this governing idea: Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.$hint_mat_qbv3_binomial_distribution_001_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-002', $hint_mat_qbv3_binomial_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_binomial_distribution_002_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-002', $hint_mat_qbv3_binomial_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.$hint_mat_qbv3_binomial_distribution_002_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-003', $hint_mat_qbv3_binomial_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_binomial_distribution_003_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-003', $hint_mat_qbv3_binomial_distribution_003_2$Use the principle: Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.$hint_mat_qbv3_binomial_distribution_003_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-004', $hint_mat_qbv3_binomial_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_binomial_distribution_004_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-004', $hint_mat_qbv3_binomial_distribution_004_2$Compare the case with this distinction: A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.$hint_mat_qbv3_binomial_distribution_004_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-005', $hint_mat_qbv3_binomial_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_binomial_distribution_005_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-005', $hint_mat_qbv3_binomial_distribution_005_2$The derivation should remain consistent with: Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.$hint_mat_qbv3_binomial_distribution_005_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-006', $hint_mat_qbv3_binomial_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_binomial_distribution_006_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-006', $hint_mat_qbv3_binomial_distribution_006_2$Check whether the code respects this principle: Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.$hint_mat_qbv3_binomial_distribution_006_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-007', $hint_mat_qbv3_binomial_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_binomial_distribution_007_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-007', $hint_mat_qbv3_binomial_distribution_007_2$A strong critique should use this contrast: A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.$hint_mat_qbv3_binomial_distribution_007_2$, 2, 20),
    ('mat-qbv3-binomial-distribution-008', $hint_mat_qbv3_binomial_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_binomial_distribution_008_1$, 1, 10),
    ('mat-qbv3-binomial-distribution-008', $hint_mat_qbv3_binomial_distribution_008_2$Keep the advanced argument anchored to: Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.$hint_mat_qbv3_binomial_distribution_008_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-001', $hint_mat_qbv3_poisson_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_poisson_distribution_001_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-001', $hint_mat_qbv3_poisson_distribution_001_2$Use this governing idea: Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.$hint_mat_qbv3_poisson_distribution_001_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-002', $hint_mat_qbv3_poisson_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_poisson_distribution_002_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-002', $hint_mat_qbv3_poisson_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.$hint_mat_qbv3_poisson_distribution_002_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-003', $hint_mat_qbv3_poisson_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_poisson_distribution_003_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-003', $hint_mat_qbv3_poisson_distribution_003_2$Use the principle: Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.$hint_mat_qbv3_poisson_distribution_003_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-004', $hint_mat_qbv3_poisson_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_poisson_distribution_004_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-004', $hint_mat_qbv3_poisson_distribution_004_2$Compare the case with this distinction: Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.$hint_mat_qbv3_poisson_distribution_004_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-005', $hint_mat_qbv3_poisson_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_poisson_distribution_005_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-005', $hint_mat_qbv3_poisson_distribution_005_2$The derivation should remain consistent with: Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.$hint_mat_qbv3_poisson_distribution_005_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-006', $hint_mat_qbv3_poisson_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_poisson_distribution_006_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-006', $hint_mat_qbv3_poisson_distribution_006_2$Check whether the code respects this principle: Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.$hint_mat_qbv3_poisson_distribution_006_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-007', $hint_mat_qbv3_poisson_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_poisson_distribution_007_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-007', $hint_mat_qbv3_poisson_distribution_007_2$A strong critique should use this contrast: Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.$hint_mat_qbv3_poisson_distribution_007_2$, 2, 20),
    ('mat-qbv3-poisson-distribution-008', $hint_mat_qbv3_poisson_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_poisson_distribution_008_1$, 1, 10),
    ('mat-qbv3-poisson-distribution-008', $hint_mat_qbv3_poisson_distribution_008_2$Keep the advanced argument anchored to: Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.$hint_mat_qbv3_poisson_distribution_008_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-001', $hint_mat_qbv3_exponential_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_exponential_distribution_001_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-001', $hint_mat_qbv3_exponential_distribution_001_2$Use this governing idea: The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.$hint_mat_qbv3_exponential_distribution_001_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-002', $hint_mat_qbv3_exponential_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_exponential_distribution_002_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-002', $hint_mat_qbv3_exponential_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.$hint_mat_qbv3_exponential_distribution_002_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-003', $hint_mat_qbv3_exponential_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_exponential_distribution_003_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-003', $hint_mat_qbv3_exponential_distribution_003_2$Use the principle: The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.$hint_mat_qbv3_exponential_distribution_003_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-004', $hint_mat_qbv3_exponential_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_exponential_distribution_004_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-004', $hint_mat_qbv3_exponential_distribution_004_2$Compare the case with this distinction: Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.$hint_mat_qbv3_exponential_distribution_004_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-005', $hint_mat_qbv3_exponential_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_exponential_distribution_005_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-005', $hint_mat_qbv3_exponential_distribution_005_2$The derivation should remain consistent with: The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.$hint_mat_qbv3_exponential_distribution_005_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-006', $hint_mat_qbv3_exponential_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_exponential_distribution_006_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-006', $hint_mat_qbv3_exponential_distribution_006_2$Check whether the code respects this principle: The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.$hint_mat_qbv3_exponential_distribution_006_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-007', $hint_mat_qbv3_exponential_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_exponential_distribution_007_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-007', $hint_mat_qbv3_exponential_distribution_007_2$A strong critique should use this contrast: Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.$hint_mat_qbv3_exponential_distribution_007_2$, 2, 20),
    ('mat-qbv3-exponential-distribution-008', $hint_mat_qbv3_exponential_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_exponential_distribution_008_1$, 1, 10),
    ('mat-qbv3-exponential-distribution-008', $hint_mat_qbv3_exponential_distribution_008_2$Keep the advanced argument anchored to: The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.$hint_mat_qbv3_exponential_distribution_008_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-001', $hint_mat_qbv3_gamma_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_gamma_distribution_001_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-001', $hint_mat_qbv3_gamma_distribution_001_2$Use this governing idea: Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.$hint_mat_qbv3_gamma_distribution_001_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-002', $hint_mat_qbv3_gamma_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_gamma_distribution_002_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-002', $hint_mat_qbv3_gamma_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.$hint_mat_qbv3_gamma_distribution_002_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-003', $hint_mat_qbv3_gamma_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_gamma_distribution_003_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-003', $hint_mat_qbv3_gamma_distribution_003_2$Use the principle: Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.$hint_mat_qbv3_gamma_distribution_003_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-004', $hint_mat_qbv3_gamma_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_gamma_distribution_004_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-004', $hint_mat_qbv3_gamma_distribution_004_2$Compare the case with this distinction: Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.$hint_mat_qbv3_gamma_distribution_004_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-005', $hint_mat_qbv3_gamma_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_gamma_distribution_005_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-005', $hint_mat_qbv3_gamma_distribution_005_2$The derivation should remain consistent with: Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.$hint_mat_qbv3_gamma_distribution_005_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-006', $hint_mat_qbv3_gamma_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_gamma_distribution_006_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-006', $hint_mat_qbv3_gamma_distribution_006_2$Check whether the code respects this principle: Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.$hint_mat_qbv3_gamma_distribution_006_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-007', $hint_mat_qbv3_gamma_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_gamma_distribution_007_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-007', $hint_mat_qbv3_gamma_distribution_007_2$A strong critique should use this contrast: Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.$hint_mat_qbv3_gamma_distribution_007_2$, 2, 20),
    ('mat-qbv3-gamma-distribution-008', $hint_mat_qbv3_gamma_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_gamma_distribution_008_1$, 1, 10),
    ('mat-qbv3-gamma-distribution-008', $hint_mat_qbv3_gamma_distribution_008_2$Keep the advanced argument anchored to: Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.$hint_mat_qbv3_gamma_distribution_008_2$, 2, 20),
    ('mat-qbv3-normal-distribution-001', $hint_mat_qbv3_normal_distribution_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_normal_distribution_001_1$, 1, 10),
    ('mat-qbv3-normal-distribution-001', $hint_mat_qbv3_normal_distribution_001_2$Use this governing idea: The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.$hint_mat_qbv3_normal_distribution_001_2$, 2, 20),
    ('mat-qbv3-normal-distribution-002', $hint_mat_qbv3_normal_distribution_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_normal_distribution_002_1$, 1, 10),
    ('mat-qbv3-normal-distribution-002', $hint_mat_qbv3_normal_distribution_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.$hint_mat_qbv3_normal_distribution_002_2$, 2, 20),
    ('mat-qbv3-normal-distribution-003', $hint_mat_qbv3_normal_distribution_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_normal_distribution_003_1$, 1, 10),
    ('mat-qbv3-normal-distribution-003', $hint_mat_qbv3_normal_distribution_003_2$Use the principle: The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.$hint_mat_qbv3_normal_distribution_003_2$, 2, 20),
    ('mat-qbv3-normal-distribution-004', $hint_mat_qbv3_normal_distribution_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_normal_distribution_004_1$, 1, 10),
    ('mat-qbv3-normal-distribution-004', $hint_mat_qbv3_normal_distribution_004_2$Compare the case with this distinction: The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.$hint_mat_qbv3_normal_distribution_004_2$, 2, 20),
    ('mat-qbv3-normal-distribution-005', $hint_mat_qbv3_normal_distribution_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_normal_distribution_005_1$, 1, 10),
    ('mat-qbv3-normal-distribution-005', $hint_mat_qbv3_normal_distribution_005_2$The derivation should remain consistent with: The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.$hint_mat_qbv3_normal_distribution_005_2$, 2, 20),
    ('mat-qbv3-normal-distribution-006', $hint_mat_qbv3_normal_distribution_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_normal_distribution_006_1$, 1, 10),
    ('mat-qbv3-normal-distribution-006', $hint_mat_qbv3_normal_distribution_006_2$Check whether the code respects this principle: The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.$hint_mat_qbv3_normal_distribution_006_2$, 2, 20),
    ('mat-qbv3-normal-distribution-007', $hint_mat_qbv3_normal_distribution_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_normal_distribution_007_1$, 1, 10),
    ('mat-qbv3-normal-distribution-007', $hint_mat_qbv3_normal_distribution_007_2$A strong critique should use this contrast: The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.$hint_mat_qbv3_normal_distribution_007_2$, 2, 20),
    ('mat-qbv3-normal-distribution-008', $hint_mat_qbv3_normal_distribution_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_normal_distribution_008_1$, 1, 10),
    ('mat-qbv3-normal-distribution-008', $hint_mat_qbv3_normal_distribution_008_2$Keep the advanced argument anchored to: The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.$hint_mat_qbv3_normal_distribution_008_2$, 2, 20)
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
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-001
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-002
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-003
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-004
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-005
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-006
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-007
-- QBV3_SOLUTION mat-qbv3-discrete-random-variable-008
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-001
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-002
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-003
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-004
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-005
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-006
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-007
-- QBV3_SOLUTION mat-qbv3-continuous-random-variable-008
-- QBV3_SOLUTION mat-qbv3-expected-value-001
-- QBV3_SOLUTION mat-qbv3-expected-value-002
-- QBV3_SOLUTION mat-qbv3-expected-value-003
-- QBV3_SOLUTION mat-qbv3-expected-value-004
-- QBV3_SOLUTION mat-qbv3-expected-value-005
-- QBV3_SOLUTION mat-qbv3-expected-value-006
-- QBV3_SOLUTION mat-qbv3-expected-value-007
-- QBV3_SOLUTION mat-qbv3-expected-value-008
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-001
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-002
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-003
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-004
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-005
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-006
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-007
-- QBV3_SOLUTION mat-qbv3-variance-random-variable-008
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-001
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-002
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-003
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-004
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-005
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-006
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-007
-- QBV3_SOLUTION mat-qbv3-bernoulli-distribution-008
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-001
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-002
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-003
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-004
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-005
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-006
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-007
-- QBV3_SOLUTION mat-qbv3-binomial-distribution-008
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-001
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-002
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-003
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-004
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-005
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-006
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-007
-- QBV3_SOLUTION mat-qbv3-poisson-distribution-008
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-001
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-002
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-003
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-004
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-005
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-006
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-007
-- QBV3_SOLUTION mat-qbv3-exponential-distribution-008
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-001
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-002
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-003
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-004
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-005
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-006
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-007
-- QBV3_SOLUTION mat-qbv3-gamma-distribution-008
-- QBV3_SOLUTION mat-qbv3-normal-distribution-001
-- QBV3_SOLUTION mat-qbv3-normal-distribution-002
-- QBV3_SOLUTION mat-qbv3-normal-distribution-003
-- QBV3_SOLUTION mat-qbv3-normal-distribution-004
-- QBV3_SOLUTION mat-qbv3-normal-distribution-005
-- QBV3_SOLUTION mat-qbv3-normal-distribution-006
-- QBV3_SOLUTION mat-qbv3-normal-distribution-007
-- QBV3_SOLUTION mat-qbv3-normal-distribution-008
    ('mat-qbv3-discrete-random-variable-001', $final_mat_qbv3_discrete_random_variable_001$C$final_mat_qbv3_discrete_random_variable_001$, $solution_mat_qbv3_discrete_random_variable_001$### Core reasoning

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Distinction that matters

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_discrete_random_variable_001$, $marking_mat_qbv3_discrete_random_variable_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_discrete_random_variable_001$, $errors_mat_qbv3_discrete_random_variable_001$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_discrete_random_variable_001$),
    ('mat-qbv3-discrete-random-variable-002', $final_mat_qbv3_discrete_random_variable_002$A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.$final_mat_qbv3_discrete_random_variable_002$, $solution_mat_qbv3_discrete_random_variable_002$### Core reasoning

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Distinction that matters

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_discrete_random_variable_002$, $marking_mat_qbv3_discrete_random_variable_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_discrete_random_variable_002$, $errors_mat_qbv3_discrete_random_variable_002$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_discrete_random_variable_002$),
    ('mat-qbv3-discrete-random-variable-003', $final_mat_qbv3_discrete_random_variable_003$`E(X)=0*0.2+1*0.5+3*0.3=1.4`. `E(X²)=0+1*0.5+9*0.3=3.2`. Hence `Var(X)=3.2-1.4²=1.24` if required.$final_mat_qbv3_discrete_random_variable_003$, $solution_mat_qbv3_discrete_random_variable_003$### Worked answer

`E(X)=0*0.2+1*0.5+3*0.3=1.4`. `E(X²)=0+1*0.5+9*0.3=3.2`. Hence `Var(X)=3.2-1.4²=1.24` if required.

### Why this is the correct route

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Check against a common shortcut

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_discrete_random_variable_003$, $marking_mat_qbv3_discrete_random_variable_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_discrete_random_variable_003$, $errors_mat_qbv3_discrete_random_variable_003$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_discrete_random_variable_003$),
    ('mat-qbv3-discrete-random-variable-004', $final_mat_qbv3_discrete_random_variable_004$The numerical labels are nominal codes. Relabelling categories changes the arithmetic expectation without changing the underlying blood-group distribution. A probability vector over categories is meaningful, but an ordinary numeric mean of arbitrary labels is not.$final_mat_qbv3_discrete_random_variable_004$, $solution_mat_qbv3_discrete_random_variable_004$### Diagnosis

The numerical labels are nominal codes. Relabelling categories changes the arithmetic expectation without changing the underlying blood-group distribution. A probability vector over categories is meaningful, but an ordinary numeric mean of arbitrary labels is not.

### Statistical principle

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### What a weak answer would miss

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_discrete_random_variable_004$, $marking_mat_qbv3_discrete_random_variable_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_discrete_random_variable_004$, $errors_mat_qbv3_discrete_random_variable_004$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_discrete_random_variable_004$),
    ('mat-qbv3-discrete-random-variable-005', $final_mat_qbv3_discrete_random_variable_005$`P(Y=1)=P(X≥1)=0.8`, `P(Y=0)=0.2`; thus `Y~Bernoulli(0.8)` and `E(Y)=0.8`. This illustrates the indicator identity `E(I_A)=P(A)`.$final_mat_qbv3_discrete_random_variable_005$, $solution_mat_qbv3_discrete_random_variable_005$### Derivation / justification

`P(Y=1)=P(X≥1)=0.8`, `P(Y=0)=0.2`; thus `Y~Bernoulli(0.8)` and `E(Y)=0.8`. This illustrates the indicator identity `E(I_A)=P(A)`.

### Interpretation

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Boundary of the result

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_discrete_random_variable_005$, $marking_mat_qbv3_discrete_random_variable_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_discrete_random_variable_005$, $errors_mat_qbv3_discrete_random_variable_005$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_discrete_random_variable_005$),
    ('mat-qbv3-discrete-random-variable-006', $final_mat_qbv3_discrete_random_variable_006$R: `sample(c(0,1,3), size=1e5, replace=TRUE, prob=c(.2,.5,.3))`; Python: `rng.choice([0,1,3], size=100000, p=[.2,.5,.3])`. The empirical mean should approach 1.4 by the law of large numbers.$final_mat_qbv3_discrete_random_variable_006$, $solution_mat_qbv3_discrete_random_variable_006$### Code reasoning

R: `sample(c(0,1,3), size=1e5, replace=TRUE, prob=c(.2,.5,.3))`; Python: `rng.choice([0,1,3], size=100000, p=[.2,.5,.3])`. The empirical mean should approach 1.4 by the law of large numbers.

### Statistical interpretation

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Failure mode to avoid

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_discrete_random_variable_006$, $marking_mat_qbv3_discrete_random_variable_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_discrete_random_variable_006$, $errors_mat_qbv3_discrete_random_variable_006$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_discrete_random_variable_006$),
    ('mat-qbv3-discrete-random-variable-007', $final_mat_qbv3_discrete_random_variable_007$No. Poisson support is unbounded nonnegative integers and imposes a mean–variance structure. A bounded count might be binomial if generated by 5 trials, or require another mechanism. Zero inflation, dependence and heterogeneity also matter.$final_mat_qbv3_discrete_random_variable_007$, $solution_mat_qbv3_discrete_random_variable_007$### Evaluation

No. Poisson support is unbounded nonnegative integers and imposes a mean–variance structure. A bounded count might be binomial if generated by 5 trials, or require another mechanism. Zero inflation, dependence and heterogeneity also matter.

### Governing principle

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Important qualification

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_discrete_random_variable_007$, $marking_mat_qbv3_discrete_random_variable_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_discrete_random_variable_007$, $errors_mat_qbv3_discrete_random_variable_007$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_discrete_random_variable_007$),
    ('mat-qbv3-discrete-random-variable-008', $final_mat_qbv3_discrete_random_variable_008$For `G_X(s)=E(s^X)`, independence gives `G_{X+Y}(s)=E(s^{X+Y})=E(s^X)E(s^Y)=G_X(s)G_Y(s)`. Coefficients of the product encode convolution probabilities. This yields clean proofs of binomial/Poisson additive properties and moments via derivatives.$final_mat_qbv3_discrete_random_variable_008$, $solution_mat_qbv3_discrete_random_variable_008$### Research-level answer

For `G_X(s)=E(s^X)`, independence gives `G_{X+Y}(s)=E(s^{X+Y})=E(s^X)E(s^Y)=G_X(s)G_Y(s)`. Coefficients of the product encode convolution probabilities. This yields clean proofs of binomial/Poisson additive properties and moments via derivatives.

### Foundation

A discrete random variable maps outcomes to a finite or countable numerical support. Its PMF defines point masses, its CDF accumulates them, and expectations/transformations follow by summation over support.

### Contrast / limitation

A discrete variable is not merely an integer-valued spreadsheet column. The probability model depends on support and mechanism; nominal category codes may be integers without meaningful random-variable arithmetic.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_discrete_random_variable_008$, $marking_mat_qbv3_discrete_random_variable_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_discrete_random_variable_008$, $errors_mat_qbv3_discrete_random_variable_008$Treating arbitrary integer codes as quantitative; forgetting PMF must sum to one; confusing PMF with CDF; assuming every count is Poisson; deriving transformed probabilities without pooling all preimages. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_discrete_random_variable_008$),
    ('mat-qbv3-continuous-random-variable-001', $final_mat_qbv3_continuous_random_variable_001$C$final_mat_qbv3_continuous_random_variable_001$, $solution_mat_qbv3_continuous_random_variable_001$### Core reasoning

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Distinction that matters

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_continuous_random_variable_001$, $marking_mat_qbv3_continuous_random_variable_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_continuous_random_variable_001$, $errors_mat_qbv3_continuous_random_variable_001$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_continuous_random_variable_001$),
    ('mat-qbv3-continuous-random-variable-002', $final_mat_qbv3_continuous_random_variable_002$A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.$final_mat_qbv3_continuous_random_variable_002$, $solution_mat_qbv3_continuous_random_variable_002$### Core reasoning

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Distinction that matters

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_continuous_random_variable_002$, $marking_mat_qbv3_continuous_random_variable_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_continuous_random_variable_002$, $errors_mat_qbv3_continuous_random_variable_002$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_continuous_random_variable_002$),
    ('mat-qbv3-continuous-random-variable-003', $final_mat_qbv3_continuous_random_variable_003$Normalization: `∫_0^1 2x dx = [x²]_0^1=1`. CDF on (0,1) is `F(x)=x²`, so `P(X≤0.5)=0.25`.$final_mat_qbv3_continuous_random_variable_003$, $solution_mat_qbv3_continuous_random_variable_003$### Worked answer

Normalization: `∫_0^1 2x dx = [x²]_0^1=1`. CDF on (0,1) is `F(x)=x²`, so `P(X≤0.5)=0.25`.

### Why this is the correct route

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Check against a common shortcut

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_continuous_random_variable_003$, $marking_mat_qbv3_continuous_random_variable_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_continuous_random_variable_003$, $errors_mat_qbv3_continuous_random_variable_003$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_continuous_random_variable_003$),
    ('mat-qbv3-continuous-random-variable-004', $final_mat_qbv3_continuous_random_variable_004$Density is probability per unit of the measurement scale, not a point probability. It may exceed 1 over a narrow region as long as the total integral is 1. Only probabilities over sets/intervals must lie in [0,1].$final_mat_qbv3_continuous_random_variable_004$, $solution_mat_qbv3_continuous_random_variable_004$### Diagnosis

Density is probability per unit of the measurement scale, not a point probability. It may exceed 1 over a narrow region as long as the total integral is 1. Only probabilities over sets/intervals must lie in [0,1].

### Statistical principle

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### What a weak answer would miss

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_continuous_random_variable_004$, $marking_mat_qbv3_continuous_random_variable_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_continuous_random_variable_004$, $errors_mat_qbv3_continuous_random_variable_004$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_continuous_random_variable_004$),
    ('mat-qbv3-continuous-random-variable-005', $final_mat_qbv3_continuous_random_variable_005$For 0<y<1, `F_Y(y)=P(X²≤y)=P(X≤√y)=F_X(√y)=(√y)²=y`. Therefore Y is Uniform(0,1), with density 1 on (0,1).$final_mat_qbv3_continuous_random_variable_005$, $solution_mat_qbv3_continuous_random_variable_005$### Derivation / justification

For 0<y<1, `F_Y(y)=P(X²≤y)=P(X≤√y)=F_X(√y)=(√y)²=y`. Therefore Y is Uniform(0,1), with density 1 on (0,1).

### Interpretation

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Boundary of the result

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_continuous_random_variable_005$, $marking_mat_qbv3_continuous_random_variable_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_continuous_random_variable_005$, $errors_mat_qbv3_continuous_random_variable_005$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_continuous_random_variable_005$),
    ('mat-qbv3-continuous-random-variable-006', $final_mat_qbv3_continuous_random_variable_006$Generate `U~Uniform(0,1)` and set `X=F^{-1}(U)`. Then `P(X≤x)=P(U≤F(x))=F(x)`. In R use `runif` plus a quantile function; in Python use `rng.uniform` plus the distribution's `ppf`.$final_mat_qbv3_continuous_random_variable_006$, $solution_mat_qbv3_continuous_random_variable_006$### Code reasoning

Generate `U~Uniform(0,1)` and set `X=F^{-1}(U)`. Then `P(X≤x)=P(U≤F(x))=F(x)`. In R use `runif` plus a quantile function; in Python use `rng.uniform` plus the distribution's `ppf`.

### Statistical interpretation

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Failure mode to avoid

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_continuous_random_variable_006$, $marking_mat_qbv3_continuous_random_variable_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_continuous_random_variable_006$, $errors_mat_qbv3_continuous_random_variable_006$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_continuous_random_variable_006$),
    ('mat-qbv3-continuous-random-variable-007', $final_mat_qbv3_continuous_random_variable_007$There is a point mass at zero plus a continuous positive component, so the distribution is mixed. A two-part/hurdle model can separately model probability of positive cost and positive-cost magnitude. A purely absolutely continuous density assigns zero mass to exact zero.$final_mat_qbv3_continuous_random_variable_007$, $solution_mat_qbv3_continuous_random_variable_007$### Evaluation

There is a point mass at zero plus a continuous positive component, so the distribution is mixed. A two-part/hurdle model can separately model probability of positive cost and positive-cost magnitude. A purely absolutely continuous density assigns zero mass to exact zero.

### Governing principle

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Important qualification

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_continuous_random_variable_007$, $marking_mat_qbv3_continuous_random_variable_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_continuous_random_variable_007$, $errors_mat_qbv3_continuous_random_variable_007$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_continuous_random_variable_007$),
    ('mat-qbv3-continuous-random-variable-008', $final_mat_qbv3_continuous_random_variable_008$For one-to-one differentiable `Y=g(X)`, `f_Y(y)=f_X(g^{-1}(y))*|det J_{g^{-1}}(y)|`. The determinant corrects for local volume expansion/contraction so total probability is preserved under coordinate transformation.$final_mat_qbv3_continuous_random_variable_008$, $solution_mat_qbv3_continuous_random_variable_008$### Research-level answer

For one-to-one differentiable `Y=g(X)`, `f_Y(y)=f_X(g^{-1}(y))*|det J_{g^{-1}}(y)|`. The determinant corrects for local volume expansion/contraction so total probability is preserved under coordinate transformation.

### Foundation

A continuous distribution assigns probability through integrals of a density. Point probabilities are zero under absolute continuity, while CDFs, transformations, Jacobians and survival functions govern interval probabilities.

### Contrast / limitation

Density values are not probabilities and may exceed one. Continuous measurement does not imply normality, and real data can combine continuous components with point masses.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_continuous_random_variable_008$, $marking_mat_qbv3_continuous_random_variable_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_continuous_random_variable_008$, $errors_mat_qbv3_continuous_random_variable_008$Treating PDF height as probability; requiring density ≤1; assuming continuous means normal; forgetting Jacobian factors; ignoring mixed point-mass/continuous structures. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_continuous_random_variable_008$),
    ('mat-qbv3-expected-value-001', $final_mat_qbv3_expected_value_001$B$final_mat_qbv3_expected_value_001$, $solution_mat_qbv3_expected_value_001$### Core reasoning

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Distinction that matters

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_expected_value_001$, $marking_mat_qbv3_expected_value_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_expected_value_001$, $errors_mat_qbv3_expected_value_001$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_expected_value_001$),
    ('mat-qbv3-expected-value-002', $final_mat_qbv3_expected_value_002$Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.$final_mat_qbv3_expected_value_002$, $solution_mat_qbv3_expected_value_002$### Core reasoning

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Distinction that matters

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_expected_value_002$, $marking_mat_qbv3_expected_value_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_expected_value_002$, $errors_mat_qbv3_expected_value_002$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_expected_value_002$),
    ('mat-qbv3-expected-value-003', $final_mat_qbv3_expected_value_003$For nonnegative T, `E(T)=∫_0^∞ S(t) dt = ∫_0^∞ e^{-2t}dt = 1/2`.$final_mat_qbv3_expected_value_003$, $solution_mat_qbv3_expected_value_003$### Worked answer

For nonnegative T, `E(T)=∫_0^∞ S(t) dt = ∫_0^∞ e^{-2t}dt = 1/2`.

### Why this is the correct route

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Check against a common shortcut

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_expected_value_003$, $marking_mat_qbv3_expected_value_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_expected_value_003$, $errors_mat_qbv3_expected_value_003$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_expected_value_003$),
    ('mat-qbv3-expected-value-004', $final_mat_qbv3_expected_value_004$If utility u is nonlinear, especially concave under risk aversion, `E[u(X)]` need not equal `u(E[X])`. Jensen gives `E[u(X)]≤u(E[X])` for concave u. Two payoff distributions with the same mean can differ in risk and expected utility.$final_mat_qbv3_expected_value_004$, $solution_mat_qbv3_expected_value_004$### Diagnosis

If utility u is nonlinear, especially concave under risk aversion, `E[u(X)]` need not equal `u(E[X])`. Jensen gives `E[u(X)]≤u(E[X])` for concave u. Two payoff distributions with the same mean can differ in risk and expected utility.

### Statistical principle

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### What a weak answer would miss

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_expected_value_004$, $marking_mat_qbv3_expected_value_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_expected_value_004$, $errors_mat_qbv3_expected_value_004$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_expected_value_004$),
    ('mat-qbv3-expected-value-005', $final_mat_qbv3_expected_value_005$`I_A` equals 1 on A and 0 otherwise, so `E(I_A)=1*P(A)+0*P(A^c)=P(A)`. If `N=ΣI_i`, linearity gives `E(N)=ΣE(I_i)=ΣP(A_i)`; independence is unnecessary.$final_mat_qbv3_expected_value_005$, $solution_mat_qbv3_expected_value_005$### Derivation / justification

`I_A` equals 1 on A and 0 otherwise, so `E(I_A)=1*P(A)+0*P(A^c)=P(A)`. If `N=ΣI_i`, linearity gives `E(N)=ΣE(I_i)=ΣP(A_i)`; independence is unnecessary.

### Interpretation

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Boundary of the result

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_expected_value_005$, $marking_mat_qbv3_expected_value_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_expected_value_005$, $errors_mat_qbv3_expected_value_005$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_expected_value_005$),
    ('mat-qbv3-expected-value-006', $final_mat_qbv3_expected_value_006$The law of large numbers justifies convergence of the sample average to `E[g(X)]` under integrability and appropriate sampling. Failure can occur if the expectation does not exist, simulation is biased/wrong, or dependence invalidates the assumed convergence rate.$final_mat_qbv3_expected_value_006$, $solution_mat_qbv3_expected_value_006$### Code reasoning

The law of large numbers justifies convergence of the sample average to `E[g(X)]` under integrability and appropriate sampling. Failure can occur if the expectation does not exist, simulation is biased/wrong, or dependence invalidates the assumed convergence rate.

### Statistical interpretation

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Failure mode to avoid

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_expected_value_006$, $marking_mat_qbv3_expected_value_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_expected_value_006$, $errors_mat_qbv3_expected_value_006$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_expected_value_006$),
    ('mat-qbv3-expected-value-007', $final_mat_qbv3_expected_value_007$Log is concave, so Jensen gives `E(log X)≤log E(X)`, with equality only in degenerate/special cases. Back-transforming a mean on the log scale therefore does not generally recover the arithmetic mean on the original scale.$final_mat_qbv3_expected_value_007$, $solution_mat_qbv3_expected_value_007$### Evaluation

Log is concave, so Jensen gives `E(log X)≤log E(X)`, with equality only in degenerate/special cases. Back-transforming a mean on the log scale therefore does not generally recover the arithmetic mean on the original scale.

### Governing principle

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Important qualification

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_expected_value_007$, $marking_mat_qbv3_expected_value_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_expected_value_007$, $errors_mat_qbv3_expected_value_007$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_expected_value_007$),
    ('mat-qbv3-expected-value-008', $final_mat_qbv3_expected_value_008$For any function g(X), decompose `Y-g(X) = [Y-E(Y|X)] + [E(Y|X)-g(X)]`. The cross term has conditional expectation zero, so expected squared error equals irreducible conditional variance plus `E[(E(Y|X)-g(X))²]`, minimised at `g=E(Y|X)`. Without predictors, this reduces to the unconditional mean.$final_mat_qbv3_expected_value_008$, $solution_mat_qbv3_expected_value_008$### Research-level answer

For any function g(X), decompose `Y-g(X) = [Y-E(Y|X)] + [E(Y|X)-g(X)]`. The cross term has conditional expectation zero, so expected squared error equals irreducible conditional variance plus `E[(E(Y|X)-g(X))²]`, minimised at `g=E(Y|X)`. Without predictors, this reduces to the unconditional mean.

### Foundation

Expectation is integration with respect to probability. It is linear without requiring independence, underlies indicator counting, conditional prediction, Jensen's inequality, tail integration and many estimators.

### Contrast / limitation

Expectation need not exist. A symmetric distribution is not automatically mean-zero if positive and negative parts are not integrable. Nonlinear transformations generally do not commute with expectation.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_expected_value_008$, $marking_mat_qbv3_expected_value_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_expected_value_008$, $errors_mat_qbv3_expected_value_008$Assuming independence is needed for linearity; interchanging nonlinear functions and expectation; assigning a finite mean to Cauchy by symmetry; confusing expected value with most likely value; using Monte Carlo when the target expectation is undefined. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_expected_value_008$),
    ('mat-qbv3-variance-random-variable-001', $final_mat_qbv3_variance_random_variable_001$D$final_mat_qbv3_variance_random_variable_001$, $solution_mat_qbv3_variance_random_variable_001$### Core reasoning

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Distinction that matters

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_variance_random_variable_001$, $marking_mat_qbv3_variance_random_variable_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_variance_random_variable_001$, $errors_mat_qbv3_variance_random_variable_001$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_variance_random_variable_001$),
    ('mat-qbv3-variance-random-variable-002', $final_mat_qbv3_variance_random_variable_002$Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.$final_mat_qbv3_variance_random_variable_002$, $solution_mat_qbv3_variance_random_variable_002$### Core reasoning

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Distinction that matters

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_variance_random_variable_002$, $marking_mat_qbv3_variance_random_variable_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_variance_random_variable_002$, $errors_mat_qbv3_variance_random_variable_002$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_variance_random_variable_002$),
    ('mat-qbv3-variance-random-variable-003', $final_mat_qbv3_variance_random_variable_003$`Var(2X-3)=4*5=20`. Subtracting/adding a constant shifts every value and the mean equally, leaving centred deviations unchanged.$final_mat_qbv3_variance_random_variable_003$, $solution_mat_qbv3_variance_random_variable_003$### Worked answer

`Var(2X-3)=4*5=20`. Subtracting/adding a constant shifts every value and the mean equally, leaving centred deviations unchanged.

### Why this is the correct route

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Check against a common shortcut

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_variance_random_variable_003$, $marking_mat_qbv3_variance_random_variable_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_variance_random_variable_003$, $errors_mat_qbv3_variance_random_variable_003$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_variance_random_variable_003$),
    ('mat-qbv3-variance-random-variable-004', $final_mat_qbv3_variance_random_variable_004$Measurements within patient are correlated. The variance contains within-patient covariance terms; effective information is driven by independent patients/clusters as well as within-cluster replication. An iid 600-row formula ignores these covariances and usually understates uncertainty.$final_mat_qbv3_variance_random_variable_004$, $solution_mat_qbv3_variance_random_variable_004$### Diagnosis

Measurements within patient are correlated. The variance contains within-patient covariance terms; effective information is driven by independent patients/clusters as well as within-cluster replication. An iid 600-row formula ignores these covariances and usually understates uncertainty.

### Statistical principle

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### What a weak answer would miss

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_variance_random_variable_004$, $marking_mat_qbv3_variance_random_variable_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_variance_random_variable_004$, $errors_mat_qbv3_variance_random_variable_004$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_variance_random_variable_004$),
    ('mat-qbv3-variance-random-variable-005', $final_mat_qbv3_variance_random_variable_005$By the covariance definition, `a'Σa = Var(a'X)`. Variance is an expectation of a square and cannot be negative. Therefore Σ is positive semidefinite.$final_mat_qbv3_variance_random_variable_005$, $solution_mat_qbv3_variance_random_variable_005$### Derivation / justification

By the covariance definition, `a'Σa = Var(a'X)`. Variance is an expectation of a square and cannot be negative. Therefore Σ is positive semidefinite.

### Interpretation

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Boundary of the result

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_variance_random_variable_005$, $marking_mat_qbv3_variance_random_variable_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_variance_random_variable_005$, $errors_mat_qbv3_variance_random_variable_005$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_variance_random_variable_005$),
    ('mat-qbv3-variance-random-variable-006', $final_mat_qbv3_variance_random_variable_006$Marginal variance is 25. Same-cluster covariance is 9. ICC=`9/25=0.36`. Simulated observations from the same cluster should have correlation about 0.36 and different clusters about 0, under independence of random effects/errors.$final_mat_qbv3_variance_random_variable_006$, $solution_mat_qbv3_variance_random_variable_006$### Code reasoning

Marginal variance is 25. Same-cluster covariance is 9. ICC=`9/25=0.36`. Simulated observations from the same cluster should have correlation about 0.36 and different clusters about 0, under independence of random effects/errors.

### Statistical interpretation

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Failure mode to avoid

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_variance_random_variable_006$, $marking_mat_qbv3_variance_random_variable_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_variance_random_variable_006$, $errors_mat_qbv3_variance_random_variable_006$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_variance_random_variable_006$),
    ('mat-qbv3-variance-random-variable-007', $final_mat_qbv3_variance_random_variable_007$Marginal SDs capture each coordinate scale but ignore cross-variable dependence. The covariance matrix determines variance of every linear combination, joint ellipsoidal geometry, Mahalanobis distance and PCA directions. Two systems can share all marginal SDs yet have very different joint uncertainty.$final_mat_qbv3_variance_random_variable_007$, $solution_mat_qbv3_variance_random_variable_007$### Evaluation

Marginal SDs capture each coordinate scale but ignore cross-variable dependence. The covariance matrix determines variance of every linear combination, joint ellipsoidal geometry, Mahalanobis distance and PCA directions. Two systems can share all marginal SDs yet have very different joint uncertainty.

### Governing principle

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Important qualification

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_variance_random_variable_007$, $marking_mat_qbv3_variance_random_variable_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_variance_random_variable_007$, $errors_mat_qbv3_variance_random_variable_007$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_variance_random_variable_007$),
    ('mat-qbv3-variance-random-variable-008', $final_mat_qbv3_variance_random_variable_008$If `\hatθ` has covariance Σ/n, then `Var(g(\hatθ))≈∇g(θ)' Σ ∇g(θ)/n`. The gradient selects the local direction in parameter space to which g is sensitive; the covariance quadratic form measures uncertainty along that direction.$final_mat_qbv3_variance_random_variable_008$, $solution_mat_qbv3_variance_random_variable_008$### Research-level answer

If `\hatθ` has covariance Σ/n, then `Var(g(\hatθ))≈∇g(θ)' Σ ∇g(θ)/n`. The gradient selects the local direction in parameter space to which g is sensitive; the covariance quadratic form measures uncertainty along that direction.

### Foundation

Variance of a random variable quantifies quadratic uncertainty and propagates through covariance. In vector form, covariance matrices define uncertainty geometry; conditional variance decomposes hierarchical sources.

### Contrast / limitation

Independence implies zero covariance when moments exist, but zero covariance does not generally imply independence. Variance of a mean depends on covariance structure, not only marginal variance.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_variance_random_variable_008$, $marking_mat_qbv3_variance_random_variable_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_variance_random_variable_008$, $errors_mat_qbv3_variance_random_variable_008$Dropping covariance terms without independence; treating zero covariance as independence; using row count instead of independent-cluster count; confusing covariance matrix with correlation matrix; forgetting squared scaling under linear transformations. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_variance_random_variable_008$),
    ('mat-qbv3-bernoulli-distribution-001', $final_mat_qbv3_bernoulli_distribution_001$C$final_mat_qbv3_bernoulli_distribution_001$, $solution_mat_qbv3_bernoulli_distribution_001$### Core reasoning

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Distinction that matters

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_bernoulli_distribution_001$, $marking_mat_qbv3_bernoulli_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_bernoulli_distribution_001$, $errors_mat_qbv3_bernoulli_distribution_001$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_bernoulli_distribution_001$),
    ('mat-qbv3-bernoulli-distribution-002', $final_mat_qbv3_bernoulli_distribution_002$Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.$final_mat_qbv3_bernoulli_distribution_002$, $solution_mat_qbv3_bernoulli_distribution_002$### Core reasoning

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Distinction that matters

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_bernoulli_distribution_002$, $marking_mat_qbv3_bernoulli_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_bernoulli_distribution_002$, $errors_mat_qbv3_bernoulli_distribution_002$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_bernoulli_distribution_002$),
    ('mat-qbv3-bernoulli-distribution-003', $final_mat_qbv3_bernoulli_distribution_003$`E(X)=0.3`. `Var(X)=0.3*0.7=0.21`. Odds=`0.3/0.7≈0.4286`.$final_mat_qbv3_bernoulli_distribution_003$, $solution_mat_qbv3_bernoulli_distribution_003$### Worked answer

`E(X)=0.3`. `Var(X)=0.3*0.7=0.21`. Odds=`0.3/0.7≈0.4286`.

### Why this is the correct route

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Check against a common shortcut

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_bernoulli_distribution_003$, $marking_mat_qbv3_bernoulli_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_bernoulli_distribution_003$, $errors_mat_qbv3_bernoulli_distribution_003$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_bernoulli_distribution_003$),
    ('mat-qbv3-bernoulli-distribution-004', $final_mat_qbv3_bernoulli_distribution_004$Bernoulli(0.2) describes each marginal distribution only. Joint dependence is separate. Shared clinic, genetics, household or repeated-measures structure can make the two binary outcomes correlated.$final_mat_qbv3_bernoulli_distribution_004$, $solution_mat_qbv3_bernoulli_distribution_004$### Diagnosis

Bernoulli(0.2) describes each marginal distribution only. Joint dependence is separate. Shared clinic, genetics, household or repeated-measures structure can make the two binary outcomes correlated.

### Statistical principle

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### What a weak answer would miss

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_bernoulli_distribution_004$, $marking_mat_qbv3_bernoulli_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_bernoulli_distribution_004$, $errors_mat_qbv3_bernoulli_distribution_004$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_bernoulli_distribution_004$),
    ('mat-qbv3-bernoulli-distribution-005', $final_mat_qbv3_bernoulli_distribution_005$Because X∈{0,1}, `X²=X`, so `E(X²)=E(X)=p`. Thus `Var(X)=E(X²)-E(X)²=p-p²=p(1-p)`.$final_mat_qbv3_bernoulli_distribution_005$, $solution_mat_qbv3_bernoulli_distribution_005$### Derivation / justification

Because X∈{0,1}, `X²=X`, so `E(X²)=E(X)=p`. Thus `Var(X)=E(X²)-E(X)²=p-p²=p(1-p)`.

### Interpretation

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Boundary of the result

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_bernoulli_distribution_005$, $marking_mat_qbv3_bernoulli_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_bernoulli_distribution_005$, $errors_mat_qbv3_bernoulli_distribution_005$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_bernoulli_distribution_005$),
    ('mat-qbv3-bernoulli-distribution-006', $final_mat_qbv3_bernoulli_distribution_006$The linear predictor η can take any real value. The inverse logit maps it to `(0,1)`, ensuring valid Bernoulli probabilities. A direct linear probability model can predict values below 0 or above 1.$final_mat_qbv3_bernoulli_distribution_006$, $solution_mat_qbv3_bernoulli_distribution_006$### Code reasoning

The linear predictor η can take any real value. The inverse logit maps it to `(0,1)`, ensuring valid Bernoulli probabilities. A direct linear probability model can predict values below 0 or above 1.

### Statistical interpretation

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Failure mode to avoid

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_bernoulli_distribution_006$, $marking_mat_qbv3_bernoulli_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_bernoulli_distribution_006$, $errors_mat_qbv3_bernoulli_distribution_006$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_bernoulli_distribution_006$),
    ('mat-qbv3-bernoulli-distribution-007', $final_mat_qbv3_bernoulli_distribution_007$Marginal Bernoulli only states `P(A=1)=p`. Randomisation/ignorability concerns the joint relation between A and covariates/potential outcomes, e.g. `A ⟂ (Y^0,Y^1)` or conditionally given X. Observational assignment can be Bernoulli-like yet strongly confounded.$final_mat_qbv3_bernoulli_distribution_007$, $solution_mat_qbv3_bernoulli_distribution_007$### Evaluation

Marginal Bernoulli only states `P(A=1)=p`. Randomisation/ignorability concerns the joint relation between A and covariates/potential outcomes, e.g. `A ⟂ (Y^0,Y^1)` or conditionally given X. Observational assignment can be Bernoulli-like yet strongly confounded.

### Governing principle

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Important qualification

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_bernoulli_distribution_007$, $marking_mat_qbv3_bernoulli_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_bernoulli_distribution_007$, $errors_mat_qbv3_bernoulli_distribution_007$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_bernoulli_distribution_007$),
    ('mat-qbv3-bernoulli-distribution-008', $final_mat_qbv3_bernoulli_distribution_008$For iid data, `ℓ(p)=Σ[x_i log p +(1-x_i)log(1-p)]`. Differentiate: `U(p)=Σx_i/p -(n-Σx_i)/(1-p) = (Σx_i-np)/[p(1-p)]`. Setting U=0 gives `\hatp=Σx_i/n=̅X`.$final_mat_qbv3_bernoulli_distribution_008$, $solution_mat_qbv3_bernoulli_distribution_008$### Research-level answer

For iid data, `ℓ(p)=Σ[x_i log p +(1-x_i)log(1-p)]`. Differentiate: `U(p)=Σx_i/p -(n-Σx_i)/(1-p) = (Σx_i-np)/[p(1-p)]`. Setting U=0 gives `\hatp=Σx_i/n=̅X`.

### Foundation

Bernoulli(p) models a single binary trial. Its mean is p, variance p(1-p), and canonical logit parameterisation leads directly to logistic regression.

### Contrast / limitation

A marginal Bernoulli distribution does not imply repeated binary outcomes are independent. Binary coding also does not by itself establish a causal treatment-assignment mechanism.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_bernoulli_distribution_008$, $marking_mat_qbv3_bernoulli_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_bernoulli_distribution_008$, $errors_mat_qbv3_bernoulli_distribution_008$Assuming Bernoulli outcomes are independent; confusing probability with odds/log-odds; forgetting variance is largest at p=.5; treating binary coding as evidence of randomisation; using unconstrained predictions as probabilities without justification. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_bernoulli_distribution_008$),
    ('mat-qbv3-binomial-distribution-001', $final_mat_qbv3_binomial_distribution_001$C$final_mat_qbv3_binomial_distribution_001$, $solution_mat_qbv3_binomial_distribution_001$### Core reasoning

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Distinction that matters

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_binomial_distribution_001$, $marking_mat_qbv3_binomial_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_binomial_distribution_001$, $errors_mat_qbv3_binomial_distribution_001$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_binomial_distribution_001$),
    ('mat-qbv3-binomial-distribution-002', $final_mat_qbv3_binomial_distribution_002$Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.$final_mat_qbv3_binomial_distribution_002$, $solution_mat_qbv3_binomial_distribution_002$### Core reasoning

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Distinction that matters

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_binomial_distribution_002$, $marking_mat_qbv3_binomial_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_binomial_distribution_002$, $errors_mat_qbv3_binomial_distribution_002$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_binomial_distribution_002$),
    ('mat-qbv3-binomial-distribution-003', $final_mat_qbv3_binomial_distribution_003$Variance=`10*0.2*0.8=1.6`. `P(X=2)=C(10,2)(0.2)^2(0.8)^8`.$final_mat_qbv3_binomial_distribution_003$, $solution_mat_qbv3_binomial_distribution_003$### Worked answer

Variance=`10*0.2*0.8=1.6`. `P(X=2)=C(10,2)(0.2)^2(0.8)^8`.

### Why this is the correct route

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Check against a common shortcut

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_binomial_distribution_003$, $marking_mat_qbv3_binomial_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_binomial_distribution_003$, $errors_mat_qbv3_binomial_distribution_003$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_binomial_distribution_003$),
    ('mat-qbv3-binomial-distribution-004', $final_mat_qbv3_binomial_distribution_004$The common-p assumption fails. With independent but unequal probabilities, the total follows a Poisson-binomial distribution. If probabilities also vary randomly by subject or trials are correlated, hierarchical/beta-binomial models may be appropriate.$final_mat_qbv3_binomial_distribution_004$, $solution_mat_qbv3_binomial_distribution_004$### Diagnosis

The common-p assumption fails. With independent but unequal probabilities, the total follows a Poisson-binomial distribution. If probabilities also vary randomly by subject or trials are correlated, hierarchical/beta-binomial models may be appropriate.

### Statistical principle

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### What a weak answer would miss

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_binomial_distribution_004$, $marking_mat_qbv3_binomial_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_binomial_distribution_004$, $errors_mat_qbv3_binomial_distribution_004$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_binomial_distribution_004$),
    ('mat-qbv3-binomial-distribution-005', $final_mat_qbv3_binomial_distribution_005$Any specific sequence with x successes and n−x failures has probability `p^x(1-p)^(n-x)`. There are `C(n,x)` sequences with x success positions. Multiplying gives `P(X=x)=C(n,x)p^x(1-p)^(n-x)`.$final_mat_qbv3_binomial_distribution_005$, $solution_mat_qbv3_binomial_distribution_005$### Derivation / justification

Any specific sequence with x successes and n−x failures has probability `p^x(1-p)^(n-x)`. There are `C(n,x)` sequences with x success positions. Multiplying gives `P(X=x)=C(n,x)p^x(1-p)^(n-x)`.

### Interpretation

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Boundary of the result

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_binomial_distribution_005$, $marking_mat_qbv3_binomial_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_binomial_distribution_005$, $errors_mat_qbv3_binomial_distribution_005$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_binomial_distribution_005$),
    ('mat-qbv3-binomial-distribution-006', $final_mat_qbv3_binomial_distribution_006$This is the rare-event Poisson limit with n large, p small and np=2 fixed. PMFs, means and variances should be close; the binomial has exact upper bound 1000 while Poisson is unbounded, but that difference is irrelevant in the rare region.$final_mat_qbv3_binomial_distribution_006$, $solution_mat_qbv3_binomial_distribution_006$### Code reasoning

This is the rare-event Poisson limit with n large, p small and np=2 fixed. PMFs, means and variances should be close; the binomial has exact upper bound 1000 while Poisson is unbounded, but that difference is irrelevant in the rare region.

### Statistical interpretation

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Failure mode to avoid

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_binomial_distribution_006$, $marking_mat_qbv3_binomial_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_binomial_distribution_006$, $errors_mat_qbv3_binomial_distribution_006$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_binomial_distribution_006$),
    ('mat-qbv3-binomial-distribution-007', $final_mat_qbv3_binomial_distribution_007$It plugs `\hatp` into a symmetric normal approximation and estimated variance. Near boundaries the sampling distribution is skewed/discrete, the SE can collapse (e.g. x=0), and the interval can leave [0,1]. Score/Wilson or likelihood methods are better.$final_mat_qbv3_binomial_distribution_007$, $solution_mat_qbv3_binomial_distribution_007$### Evaluation

It plugs `\hatp` into a symmetric normal approximation and estimated variance. Near boundaries the sampling distribution is skewed/discrete, the SE can collapse (e.g. x=0), and the interval can leave [0,1]. Score/Wilson or likelihood methods are better.

### Governing principle

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Important qualification

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_binomial_distribution_007$, $marking_mat_qbv3_binomial_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_binomial_distribution_007$, $errors_mat_qbv3_binomial_distribution_007$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_binomial_distribution_007$),
    ('mat-qbv3-binomial-distribution-008', $final_mat_qbv3_binomial_distribution_008$If cluster/subject-specific p varies according to a beta distribution, conditional counts are binomial but marginal variation includes both binomial noise and between-unit p heterogeneity. By total variance, `Var(X)=E[Var(X|p)]+Var(E[X|p])`, adding a positive heterogeneity term.$final_mat_qbv3_binomial_distribution_008$, $solution_mat_qbv3_binomial_distribution_008$### Research-level answer

If cluster/subject-specific p varies according to a beta distribution, conditional counts are binomial but marginal variation includes both binomial noise and between-unit p heterogeneity. By total variance, `Var(X)=E[Var(X|p)]+Var(E[X|p])`, adding a positive heterogeneity term.

### Foundation

Binomial(n,p) is the distribution of the sum of n independent Bernoulli trials with common success probability p. Its mechanism implies fixed n, binary trials, common p and independence.

### Contrast / limitation

A bounded count is not automatically binomial. Heterogeneous p values, clustering or changing probabilities produce Poisson-binomial, beta-binomial or other structures.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_binomial_distribution_008$, $marking_mat_qbv3_binomial_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_binomial_distribution_008$, $errors_mat_qbv3_binomial_distribution_008$Using binomial without common p/independence; forgetting combinatorial coefficient; confusing count X with proportion X/n; using normal approximation at boundaries blindly; treating overdispersion as a numerical nuisance rather than a mechanism clue. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_binomial_distribution_008$),
    ('mat-qbv3-poisson-distribution-001', $final_mat_qbv3_poisson_distribution_001$B$final_mat_qbv3_poisson_distribution_001$, $solution_mat_qbv3_poisson_distribution_001$### Core reasoning

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Distinction that matters

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_poisson_distribution_001$, $marking_mat_qbv3_poisson_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_poisson_distribution_001$, $errors_mat_qbv3_poisson_distribution_001$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_poisson_distribution_001$),
    ('mat-qbv3-poisson-distribution-002', $final_mat_qbv3_poisson_distribution_002$Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.$final_mat_qbv3_poisson_distribution_002$, $solution_mat_qbv3_poisson_distribution_002$### Core reasoning

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Distinction that matters

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_poisson_distribution_002$, $marking_mat_qbv3_poisson_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_poisson_distribution_002$, $errors_mat_qbv3_poisson_distribution_002$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_poisson_distribution_002$),
    ('mat-qbv3-poisson-distribution-003', $final_mat_qbv3_poisson_distribution_003$MLE rate=`12/40=0.3` events/person-year. Expected count over 10 person-years is `0.3*10=3`.$final_mat_qbv3_poisson_distribution_003$, $solution_mat_qbv3_poisson_distribution_003$### Worked answer

MLE rate=`12/40=0.3` events/person-year. Expected count over 10 person-years is `0.3*10=3`.

### Why this is the correct route

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Check against a common shortcut

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_poisson_distribution_003$, $marking_mat_qbv3_poisson_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_poisson_distribution_003$, $errors_mat_qbv3_poisson_distribution_003$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_poisson_distribution_003$),
    ('mat-qbv3-poisson-distribution-004', $final_mat_qbv3_poisson_distribution_004$Poisson equidispersion is strongly violated. Investigate heterogeneity, clustering, omitted covariates, excess zeros and dependence. Negative-binomial, random-effects, quasi-Poisson or zero-inflated/hurdle models may be appropriate depending on mechanism.$final_mat_qbv3_poisson_distribution_004$, $solution_mat_qbv3_poisson_distribution_004$### Diagnosis

Poisson equidispersion is strongly violated. Investigate heterogeneity, clustering, omitted covariates, excess zeros and dependence. Negative-binomial, random-effects, quasi-Poisson or zero-inflated/hurdle models may be appropriate depending on mechanism.

### Statistical principle

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### What a weak answer would miss

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_poisson_distribution_004$, $marking_mat_qbv3_poisson_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_poisson_distribution_004$, $errors_mat_qbv3_poisson_distribution_004$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_poisson_distribution_004$),
    ('mat-qbv3-poisson-distribution-005', $final_mat_qbv3_poisson_distribution_005$The MGF is `M_X(t)=exp[λ(e^t-1)]`. Independence makes the sum MGF the product: `exp[λ1(e^t-1)]exp[λ2(e^t-1)]=exp[(λ1+λ2)(e^t-1)]`, the Poisson(λ1+λ2) MGF.$final_mat_qbv3_poisson_distribution_005$, $solution_mat_qbv3_poisson_distribution_005$### Derivation / justification

The MGF is `M_X(t)=exp[λ(e^t-1)]`. Independence makes the sum MGF the product: `exp[λ1(e^t-1)]exp[λ2(e^t-1)]=exp[(λ1+λ2)(e^t-1)]`, the Poisson(λ1+λ2) MGF.

### Interpretation

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Boundary of the result

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_poisson_distribution_005$, $marking_mat_qbv3_poisson_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_poisson_distribution_005$, $errors_mat_qbv3_poisson_distribution_005$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_poisson_distribution_005$),
    ('mat-qbv3-poisson-distribution-006', $final_mat_qbv3_poisson_distribution_006$The model is `log E(Y_i|X)=log(t_i)+Xβ`, so `E(Y_i)=t_i exp(Xβ)`. The offset fixes the exposure coefficient at 1 and models rates; exponentiated β values are rate ratios comparing equal exposure.$final_mat_qbv3_poisson_distribution_006$, $solution_mat_qbv3_poisson_distribution_006$### Code reasoning

The model is `log E(Y_i|X)=log(t_i)+Xβ`, so `E(Y_i)=t_i exp(Xβ)`. The offset fixes the exposure coefficient at 1 and models rates; exponentiated β values are rate ratios comparing equal exposure.

### Statistical interpretation

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Failure mode to avoid

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_poisson_distribution_006$, $marking_mat_qbv3_poisson_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_poisson_distribution_006$, $errors_mat_qbv3_poisson_distribution_006$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_poisson_distribution_006$),
    ('mat-qbv3-poisson-distribution-007', $final_mat_qbv3_poisson_distribution_007$Raw sample mean/variance can differ because of covariate heterogeneity even when conditional Poisson assumptions hold. Dispersion should be assessed relative to the fitted conditional model and design. Large samples can detect trivial deviations; mechanism and predictive/inferential consequences matter.$final_mat_qbv3_poisson_distribution_007$, $solution_mat_qbv3_poisson_distribution_007$### Evaluation

Raw sample mean/variance can differ because of covariate heterogeneity even when conditional Poisson assumptions hold. Dispersion should be assessed relative to the fitted conditional model and design. Large samples can detect trivial deviations; mechanism and predictive/inferential consequences matter.

### Governing principle

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Important qualification

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_poisson_distribution_007$, $marking_mat_qbv3_poisson_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_poisson_distribution_007$, $errors_mat_qbv3_poisson_distribution_007$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_poisson_distribution_007$),
    ('mat-qbv3-poisson-distribution-008', $final_mat_qbv3_poisson_distribution_008$Conditional on random rate Λ, `E(Y|Λ)=Λ`, `Var(Y|Λ)=Λ`. Marginally, `Var(Y)=E(Λ)+Var(Λ)`, exceeding `E(Y)=E(Λ)` whenever the latent rate varies. Gamma mixing gives the negative-binomial distribution analytically.$final_mat_qbv3_poisson_distribution_008$, $solution_mat_qbv3_poisson_distribution_008$### Research-level answer

Conditional on random rate Λ, `E(Y|Λ)=Λ`, `Var(Y|Λ)=Λ`. Marginally, `Var(Y)=E(Λ)+Var(Λ)`, exceeding `E(Y)=E(Λ)` whenever the latent rate varies. Gamma mixing gives the negative-binomial distribution analytically.

### Foundation

Poisson(λ) models counts from a constant-rate independent-increment mechanism. Mean and variance both equal λ; exposure enters through λt; regression uses a log link and offsets.

### Contrast / limitation

Count data are not automatically Poisson. Overdispersion, underdispersion, zero inflation, time-varying exposure, clustering and latent heterogeneity can violate the mechanism.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_poisson_distribution_008$, $marking_mat_qbv3_poisson_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_poisson_distribution_008$, $errors_mat_qbv3_poisson_distribution_008$Ignoring exposure time; assuming all counts are Poisson; diagnosing dispersion only from raw mean/variance; treating excess zeros without mechanism; interpreting Poisson regression coefficients as count differences rather than log rate ratios. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_poisson_distribution_008$),
    ('mat-qbv3-exponential-distribution-001', $final_mat_qbv3_exponential_distribution_001$C$final_mat_qbv3_exponential_distribution_001$, $solution_mat_qbv3_exponential_distribution_001$### Core reasoning

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Distinction that matters

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_exponential_distribution_001$, $marking_mat_qbv3_exponential_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_exponential_distribution_001$, $errors_mat_qbv3_exponential_distribution_001$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_exponential_distribution_001$),
    ('mat-qbv3-exponential-distribution-002', $final_mat_qbv3_exponential_distribution_002$The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.$final_mat_qbv3_exponential_distribution_002$, $solution_mat_qbv3_exponential_distribution_002$### Core reasoning

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Distinction that matters

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_exponential_distribution_002$, $marking_mat_qbv3_exponential_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_exponential_distribution_002$, $errors_mat_qbv3_exponential_distribution_002$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_exponential_distribution_002$),
    ('mat-qbv3-exponential-distribution-003', $final_mat_qbv3_exponential_distribution_003$`P(T>3)=e^{-0.6}`. Memorylessness gives `P(T>7|T>5)=P(T>2)=e^{-0.4}`.$final_mat_qbv3_exponential_distribution_003$, $solution_mat_qbv3_exponential_distribution_003$### Worked answer

`P(T>3)=e^{-0.6}`. Memorylessness gives `P(T>7|T>5)=P(T>2)=e^{-0.4}`.

### Why this is the correct route

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Check against a common shortcut

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_exponential_distribution_003$, $marking_mat_qbv3_exponential_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_exponential_distribution_003$, $errors_mat_qbv3_exponential_distribution_003$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_exponential_distribution_003$),
    ('mat-qbv3-exponential-distribution-004', $final_mat_qbv3_exponential_distribution_004$Exponential assumes constant hazard. Rising hazard suggests Weibull with shape>1, Gompertz, piecewise exponential, or flexible parametric survival models depending on context.$final_mat_qbv3_exponential_distribution_004$, $solution_mat_qbv3_exponential_distribution_004$### Diagnosis

Exponential assumes constant hazard. Rising hazard suggests Weibull with shape>1, Gompertz, piecewise exponential, or flexible parametric survival models depending on context.

### Statistical principle

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### What a weak answer would miss

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_exponential_distribution_004$, $marking_mat_qbv3_exponential_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_exponential_distribution_004$, $errors_mat_qbv3_exponential_distribution_004$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_exponential_distribution_004$),
    ('mat-qbv3-exponential-distribution-005', $final_mat_qbv3_exponential_distribution_005$`P(T>s+t|T>s)=S(s+t)/S(s)=e^{-λ(s+t)}/e^{-λs}=e^{-λt}=P(T>t)`.$final_mat_qbv3_exponential_distribution_005$, $solution_mat_qbv3_exponential_distribution_005$### Derivation / justification

`P(T>s+t|T>s)=S(s+t)/S(s)=e^{-λ(s+t)}/e^{-λs}=e^{-λt}=P(T>t)`.

### Interpretation

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Boundary of the result

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_exponential_distribution_005$, $marking_mat_qbv3_exponential_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_exponential_distribution_005$, $errors_mat_qbv3_exponential_distribution_005$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_exponential_distribution_005$),
    ('mat-qbv3-exponential-distribution-006', $final_mat_qbv3_exponential_distribution_006$`\hatλ=18/120=0.15` per year. An event contributes `λe^{-λt}`; a right-censored observation contributes survival `e^{-λt}` because only T>t is known.$final_mat_qbv3_exponential_distribution_006$, $solution_mat_qbv3_exponential_distribution_006$### Code reasoning

`\hatλ=18/120=0.15` per year. An event contributes `λe^{-λt}`; a right-censored observation contributes survival `e^{-λt}` because only T>t is known.

### Statistical interpretation

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Failure mode to avoid

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_exponential_distribution_006$, $marking_mat_qbv3_exponential_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_exponential_distribution_006$, $errors_mat_qbv3_exponential_distribution_006$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_exponential_distribution_006$),
    ('mat-qbv3-exponential-distribution-007', $final_mat_qbv3_exponential_distribution_007$For exponential, mean=`1/λ` because hazard is constant; higher λ implies shorter average wait. In general time-varying hazards, no single hazard parameter is simply the reciprocal of mean survival; mean depends on the entire survival curve.$final_mat_qbv3_exponential_distribution_007$, $solution_mat_qbv3_exponential_distribution_007$### Evaluation

For exponential, mean=`1/λ` because hazard is constant; higher λ implies shorter average wait. In general time-varying hazards, no single hazard parameter is simply the reciprocal of mean survival; mean depends on the entire survival curve.

### Governing principle

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Important qualification

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_exponential_distribution_007$, $marking_mat_qbv3_exponential_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_exponential_distribution_007$, $errors_mat_qbv3_exponential_distribution_007$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_exponential_distribution_007$),
    ('mat-qbv3-exponential-distribution-008', $final_mat_qbv3_exponential_distribution_008$Survival of the minimum is `∏exp(-λ_j t)=exp[-(Σλ_j)t]`, so the minimum is Exponential(Σλ_j). Cause-j density integrated against survival of all clocks gives probability `λ_j/(Σλ_k)`.$final_mat_qbv3_exponential_distribution_008$, $solution_mat_qbv3_exponential_distribution_008$### Research-level answer

Survival of the minimum is `∏exp(-λ_j t)=exp[-(Σλ_j)t]`, so the minimum is Exponential(Σλ_j). Cause-j density integrated against survival of all clocks gives probability `λ_j/(Σλ_k)`.

### Foundation

The exponential distribution models nonnegative waiting times with constant hazard λ, survival exp(-λt), mean 1/λ and the unique continuous memoryless property.

### Contrast / limitation

Constant hazard is a substantive assumption. Exponential waiting times arise from homogeneous Poisson processes; ageing, recovery or changing risk often require Weibull, piecewise or flexible survival models.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_exponential_distribution_008$, $marking_mat_qbv3_exponential_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_exponential_distribution_008$, $errors_mat_qbv3_exponential_distribution_008$Confusing rate with mean/scale; assuming memorylessness for all waiting-time distributions; ignoring censoring; treating constant hazard as a harmless convenience; misreading hazard as a probability. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_exponential_distribution_008$),
    ('mat-qbv3-gamma-distribution-001', $final_mat_qbv3_gamma_distribution_001$C$final_mat_qbv3_gamma_distribution_001$, $solution_mat_qbv3_gamma_distribution_001$### Core reasoning

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Distinction that matters

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_gamma_distribution_001$, $marking_mat_qbv3_gamma_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_gamma_distribution_001$, $errors_mat_qbv3_gamma_distribution_001$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_gamma_distribution_001$),
    ('mat-qbv3-gamma-distribution-002', $final_mat_qbv3_gamma_distribution_002$Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.$final_mat_qbv3_gamma_distribution_002$, $solution_mat_qbv3_gamma_distribution_002$### Core reasoning

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Distinction that matters

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_gamma_distribution_002$, $marking_mat_qbv3_gamma_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_gamma_distribution_002$, $errors_mat_qbv3_gamma_distribution_002$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_gamma_distribution_002$),
    ('mat-qbv3-gamma-distribution-003', $final_mat_qbv3_gamma_distribution_003$Variance=`α/β²=3/4=0.75`. Scale=`θ=1/β=0.5`.$final_mat_qbv3_gamma_distribution_003$, $solution_mat_qbv3_gamma_distribution_003$### Worked answer

Variance=`α/β²=3/4=0.75`. Scale=`θ=1/β=0.5`.

### Why this is the correct route

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Check against a common shortcut

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_gamma_distribution_003$, $marking_mat_qbv3_gamma_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_gamma_distribution_003$, $errors_mat_qbv3_gamma_distribution_003$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_gamma_distribution_003$),
    ('mat-qbv3-gamma-distribution-004', $final_mat_qbv3_gamma_distribution_004$They are reciprocals, not equal parameterisations. Rate=2 gives scale=0.5 and mean=1.5. Scale=2 gives rate=0.5 and mean=6. The same numeric argument can therefore change the mean fourfold.$final_mat_qbv3_gamma_distribution_004$, $solution_mat_qbv3_gamma_distribution_004$### Diagnosis

They are reciprocals, not equal parameterisations. Rate=2 gives scale=0.5 and mean=1.5. Scale=2 gives rate=0.5 and mean=6. The same numeric argument can therefore change the mean fourfold.

### Statistical principle

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### What a weak answer would miss

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_gamma_distribution_004$, $marking_mat_qbv3_gamma_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_gamma_distribution_004$, $errors_mat_qbv3_gamma_distribution_004$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_gamma_distribution_004$),
    ('mat-qbv3-gamma-distribution-005', $final_mat_qbv3_gamma_distribution_005$Gamma MGF is `(β/(β-t))^α`. For independent X_i, multiply MGFs to get `(β/(β-t))^{Σα_i}`, which is the MGF of Gamma(shape Σα_i, rate β).$final_mat_qbv3_gamma_distribution_005$, $solution_mat_qbv3_gamma_distribution_005$### Derivation / justification

Gamma MGF is `(β/(β-t))^α`. For independent X_i, multiply MGFs to get `(β/(β-t))^{Σα_i}`, which is the MGF of Gamma(shape Σα_i, rate β).

### Interpretation

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Boundary of the result

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_gamma_distribution_005$, $marking_mat_qbv3_gamma_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_gamma_distribution_005$, $errors_mat_qbv3_gamma_distribution_005$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_gamma_distribution_005$),
    ('mat-qbv3-gamma-distribution-006', $final_mat_qbv3_gamma_distribution_006$`χ²_ν = Gamma(shape=ν/2, rate=1/2)`, so χ²_10 is Gamma(5,0.5). Compare simulated/quantile functions using R `rchisq` vs `rgamma(shape=5,rate=.5)` or Python `chi2` vs `gamma(a=5, scale=2)`.$final_mat_qbv3_gamma_distribution_006$, $solution_mat_qbv3_gamma_distribution_006$### Code reasoning

`χ²_ν = Gamma(shape=ν/2, rate=1/2)`, so χ²_10 is Gamma(5,0.5). Compare simulated/quantile functions using R `rchisq` vs `rgamma(shape=5,rate=.5)` or Python `chi2` vs `gamma(a=5, scale=2)`.

### Statistical interpretation

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Failure mode to avoid

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_gamma_distribution_006$, $marking_mat_qbv3_gamma_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_gamma_distribution_006$, $errors_mat_qbv3_gamma_distribution_006$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_gamma_distribution_006$),
    ('mat-qbv3-gamma-distribution-007', $final_mat_qbv3_gamma_distribution_007$No. A gamma GLM specifies a conditional mean–variance relationship and link, not merely a marginal histogram. Consider whether outcomes are positive, variance scales with mean, link interpretation is appropriate, residual diagnostics, clustering and alternative models.$final_mat_qbv3_gamma_distribution_007$, $solution_mat_qbv3_gamma_distribution_007$### Evaluation

No. A gamma GLM specifies a conditional mean–variance relationship and link, not merely a marginal histogram. Consider whether outcomes are positive, variance scales with mean, link interpretation is appropriate, residual diagnostics, clustering and alternative models.

### Governing principle

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Important qualification

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_gamma_distribution_007$, $marking_mat_qbv3_gamma_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_gamma_distribution_007$, $errors_mat_qbv3_gamma_distribution_007$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_gamma_distribution_007$),
    ('mat-qbv3-gamma-distribution-008', $final_mat_qbv3_gamma_distribution_008$Condition on a gamma-distributed latent rate Λ and integrate the Poisson likelihood over Λ. The resulting marginal PMF is negative binomial. Total variance adds `Var(Λ)` to the Poisson mean component, giving overdispersion driven by unobserved rate heterogeneity.$final_mat_qbv3_gamma_distribution_008$, $solution_mat_qbv3_gamma_distribution_008$### Research-level answer

Condition on a gamma-distributed latent rate Λ and integrate the Poisson likelihood over Λ. The resulting marginal PMF is negative binomial. Total variance adds `Var(Λ)` to the Poisson mean component, giving overdispersion driven by unobserved rate heterogeneity.

### Foundation

Gamma(shape α, rate β) models positive continuous variables and accumulated waiting times. It includes exponential and chi-square special cases and provides conjugate/random-rate structure.

### Contrast / limitation

Rate β and scale θ=1/β are reciprocal parameterisations. Confusing them can produce severe numerical errors. Gamma-shaped marginal data do not automatically justify a gamma GLM without considering conditional mean/variance structure.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_gamma_distribution_008$, $marking_mat_qbv3_gamma_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_gamma_distribution_008$, $errors_mat_qbv3_gamma_distribution_008$Confusing rate and scale; assuming gamma means exponential; choosing gamma GLM from marginal skewness alone; forgetting chi-square parameter mapping; treating shape as a rate parameter. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_gamma_distribution_008$),
    ('mat-qbv3-normal-distribution-001', $final_mat_qbv3_normal_distribution_001$A$final_mat_qbv3_normal_distribution_001$, $solution_mat_qbv3_normal_distribution_001$### Core reasoning

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Distinction that matters

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_normal_distribution_001$, $marking_mat_qbv3_normal_distribution_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_normal_distribution_001$, $errors_mat_qbv3_normal_distribution_001$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_normal_distribution_001$),
    ('mat-qbv3-normal-distribution-002', $final_mat_qbv3_normal_distribution_002$The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.$final_mat_qbv3_normal_distribution_002$, $solution_mat_qbv3_normal_distribution_002$### Core reasoning

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Distinction that matters

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_normal_distribution_002$, $marking_mat_qbv3_normal_distribution_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_normal_distribution_002$, $errors_mat_qbv3_normal_distribution_002$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_normal_distribution_002$),
    ('mat-qbv3-normal-distribution-003', $final_mat_qbv3_normal_distribution_003$SD=`sqrt(4)=2`; `z=(14-10)/2=2`. The value is two population standard deviations above the mean under the model.$final_mat_qbv3_normal_distribution_003$, $solution_mat_qbv3_normal_distribution_003$### Worked answer

SD=`sqrt(4)=2`; `z=(14-10)/2=2`. The value is two population standard deviations above the mean under the model.

### Why this is the correct route

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Check against a common shortcut

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_normal_distribution_003$, $marking_mat_qbv3_normal_distribution_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_normal_distribution_003$, $errors_mat_qbv3_normal_distribution_003$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_normal_distribution_003$),
    ('mat-qbv3-normal-distribution-004', $final_mat_qbv3_normal_distribution_004$No. The sampling distribution of the mean can be very close to normal by the CLT even when raw data are skewed. One should still consider dependence, heavy tails, influential observations and whether the mean is the right estimand, but raw normality is not a necessary large-sample condition.$final_mat_qbv3_normal_distribution_004$, $solution_mat_qbv3_normal_distribution_004$### Diagnosis

No. The sampling distribution of the mean can be very close to normal by the CLT even when raw data are skewed. One should still consider dependence, heavy tails, influential observations and whether the mean is the right estimand, but raw normality is not a necessary large-sample condition.

### Statistical principle

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### What a weak answer would miss

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_normal_distribution_004$, $marking_mat_qbv3_normal_distribution_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_normal_distribution_004$, $errors_mat_qbv3_normal_distribution_004$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_normal_distribution_004$),
    ('mat-qbv3-normal-distribution-005', $final_mat_qbv3_normal_distribution_005$A linear combination of independent normals is normal. Mean=`2+5=7`; variance=`9+4=13`; hence `X+Y~N(7,13)`.$final_mat_qbv3_normal_distribution_005$, $solution_mat_qbv3_normal_distribution_005$### Derivation / justification

A linear combination of independent normals is normal. Mean=`2+5=7`; variance=`9+4=13`; hence `X+Y~N(7,13)`.

### Interpretation

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Boundary of the result

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_normal_distribution_005$, $marking_mat_qbv3_normal_distribution_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_normal_distribution_005$, $errors_mat_qbv3_normal_distribution_005$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_normal_distribution_005$),
    ('mat-qbv3-normal-distribution-006', $final_mat_qbv3_normal_distribution_006$It shifts mean to approximately 0 and rescales SD to 1. It is affine and preserves ranks, skewness, kurtosis shape and normal/non-normal status. A Shapiro p-value after z-scoring will reflect the same shape information.$final_mat_qbv3_normal_distribution_006$, $solution_mat_qbv3_normal_distribution_006$### Code reasoning

It shifts mean to approximately 0 and rescales SD to 1. It is affine and preserves ranks, skewness, kurtosis shape and normal/non-normal status. A Shapiro p-value after z-scoring will reflect the same shape information.

### Statistical interpretation

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Failure mode to avoid

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_normal_distribution_006$, $marking_mat_qbv3_normal_distribution_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_normal_distribution_006$, $errors_mat_qbv3_normal_distribution_006$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_normal_distribution_006$),
    ('mat-qbv3-normal-distribution-007', $final_mat_qbv3_normal_distribution_007$OLS coefficients exist and can be unbiased/consistent under linear mean/exogeneity without normal errors. Exact finite-sample t/F distributions require Gaussian error assumptions (plus standard conditions). Large-sample robust/asymptotic inference can work under weaker distributional assumptions with correct variance treatment.$final_mat_qbv3_normal_distribution_007$, $solution_mat_qbv3_normal_distribution_007$### Evaluation

OLS coefficients exist and can be unbiased/consistent under linear mean/exogeneity without normal errors. Exact finite-sample t/F distributions require Gaussian error assumptions (plus standard conditions). Large-sample robust/asymptotic inference can work under weaker distributional assumptions with correct variance treatment.

### Governing principle

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Important qualification

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_normal_distribution_007$, $marking_mat_qbv3_normal_distribution_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_normal_distribution_007$, $errors_mat_qbv3_normal_distribution_007$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_normal_distribution_007$),
    ('mat-qbv3-normal-distribution-008', $final_mat_qbv3_normal_distribution_008$A multivariate normal law is fully characterised by mean and covariance; zero cross-covariance blocks make the joint characteristic function/density factorise. For standard Gaussian Z and symmetric idempotent A of rank r, `Z'AZ~χ²_r`, underpinning exact sums-of-squares inference.$final_mat_qbv3_normal_distribution_008$, $solution_mat_qbv3_normal_distribution_008$### Research-level answer

A multivariate normal law is fully characterised by mean and covariance; zero cross-covariance blocks make the joint characteristic function/density factorise. For standard Gaussian Z and symmetric idempotent A of rank r, `Z'AZ~χ²_r`, underpinning exact sums-of-squares inference.

### Foundation

The normal distribution combines symmetry, linear stability, Gaussian likelihood and exact quadratic-form theory. It is central as a model and asymptotic approximation, not because all observed data are normal.

### Contrast / limitation

The CLT concerns sums/estimators, not the raw data distribution. Z-scoring does not create normality. Exact t/F theory requires stronger normal assumptions than asymptotic mean inference often does.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_normal_distribution_008$, $marking_mat_qbv3_normal_distribution_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_normal_distribution_008$, $errors_mat_qbv3_normal_distribution_008$Treating N(μ,σ²) second parameter as SD when notation uses variance; assuming CLT makes raw data normal; thinking z-scoring normalises shape; requiring normality for OLS coefficients themselves; ignoring heavy tails/dependence. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_normal_distribution_008$)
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
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
    );

  select count(*) into v_concepts
  from public.academic_question_concepts aqc
  join public.academic_questions q on q.id = aqc.question_id
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and aqc.is_primary
    and (
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
    );

  select count(*) into v_objectives
  from public.academic_question_objectives aqo
  join public.academic_questions q on q.id = aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
    );

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id = o.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
    );

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id = h.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
    );

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id = s.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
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
        (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
        or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
        or (c.slug = 'expected-value' or c.name = 'Expected Value')
        or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
        or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
        or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
        or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
        or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
        or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
        or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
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
      (c.slug = 'discrete-random-variable' or c.name = 'Discrete Random Variable')
      or (c.slug = 'continuous-random-variable' or c.name = 'Continuous Random Variable')
      or (c.slug = 'expected-value' or c.name = 'Expected Value')
      or (c.slug = 'variance-random-variable' or c.name = 'Variance of a Random Variable')
      or (c.slug = 'bernoulli-distribution' or c.name = 'Bernoulli Distribution')
      or (c.slug = 'binomial-distribution' or c.name = 'Binomial Distribution')
      or (c.slug = 'poisson-distribution' or c.name = 'Poisson Distribution')
      or (c.slug = 'exponential-distribution' or c.name = 'Exponential Distribution')
      or (c.slug = 'gamma-distribution' or c.name = 'Gamma Distribution')
      or (c.slug = 'normal-distribution' or c.name = 'Normal Distribution')
    )
    and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean, false) = false;

  if v_questions <> 80 then raise exception 'MAT QB v3: expected 80 questions, found %', v_questions; end if;
  if v_concepts <> 80 then raise exception 'MAT QB v3: expected 80 concept mappings, found %', v_concepts; end if;
  if v_objectives <> 80 then raise exception 'MAT QB v3: expected 80 objective mappings, found %', v_objectives; end if;
  if v_options <> 40 then raise exception 'MAT QB v3: expected 40 options, found %', v_options; end if;
  if v_hints <> 160 then raise exception 'MAT QB v3: expected 160 hints, found %', v_hints; end if;
  if v_solutions <> 80 then raise exception 'MAT QB v3: expected 80 solutions, found %', v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT QB v3: % malformed multiple-choice questions', v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT QB v3: % questions fail the existing academic quality gate', v_not_ready; end if;
end
$verify$;

commit;
