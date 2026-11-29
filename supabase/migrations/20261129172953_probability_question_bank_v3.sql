begin;

-- MAT QUESTION BANK V3 — PROBABILITY
-- Adds new draft questions only. Existing questions and learning objectives are preserved.
-- Every question is mapped to one primary concept and one existing learning objective.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'addition-rule' or name = 'Addition Rule';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Addition Rule (addition-rule) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'addition-rule' or c.name = 'Addition Rule';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Addition Rule (addition-rule)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'multiplication-rule' or name = 'Multiplication Rule';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Multiplication Rule (multiplication-rule) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Multiplication Rule (multiplication-rule)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'conditional-probability' or name = 'Conditional Probability';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Conditional Probability (conditional-probability) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'conditional-probability' or c.name = 'Conditional Probability';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Conditional Probability (conditional-probability)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'independence' or name = 'Statistical Independence';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Statistical Independence (independence) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'independence' or c.name = 'Statistical Independence';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Statistical Independence (independence)';
  end if;

  select count(distinct id) into v_count
  from public.academic_concepts
  where slug = 'bayes-theorem' or name = 'Bayes Theorem';
  if v_count <> 1 then
    raise exception 'MAT QB v3 preflight: Bayes Theorem (bayes-theorem) resolves to % concepts, expected 1', v_count;
  end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem';
  if v_count < 1 then
    raise exception 'MAT QB v3 preflight: no learning objective exists for Bayes Theorem (bayes-theorem)';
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
-- QBV3_QUESTION mat-qbv3-addition-rule-001
-- QBV3_QUESTION mat-qbv3-addition-rule-002
-- QBV3_QUESTION mat-qbv3-addition-rule-003
-- QBV3_QUESTION mat-qbv3-addition-rule-004
-- QBV3_QUESTION mat-qbv3-addition-rule-005
-- QBV3_QUESTION mat-qbv3-addition-rule-006
-- QBV3_QUESTION mat-qbv3-addition-rule-007
-- QBV3_QUESTION mat-qbv3-addition-rule-008
-- QBV3_QUESTION mat-qbv3-multiplication-rule-001
-- QBV3_QUESTION mat-qbv3-multiplication-rule-002
-- QBV3_QUESTION mat-qbv3-multiplication-rule-003
-- QBV3_QUESTION mat-qbv3-multiplication-rule-004
-- QBV3_QUESTION mat-qbv3-multiplication-rule-005
-- QBV3_QUESTION mat-qbv3-multiplication-rule-006
-- QBV3_QUESTION mat-qbv3-multiplication-rule-007
-- QBV3_QUESTION mat-qbv3-multiplication-rule-008
-- QBV3_QUESTION mat-qbv3-conditional-probability-001
-- QBV3_QUESTION mat-qbv3-conditional-probability-002
-- QBV3_QUESTION mat-qbv3-conditional-probability-003
-- QBV3_QUESTION mat-qbv3-conditional-probability-004
-- QBV3_QUESTION mat-qbv3-conditional-probability-005
-- QBV3_QUESTION mat-qbv3-conditional-probability-006
-- QBV3_QUESTION mat-qbv3-conditional-probability-007
-- QBV3_QUESTION mat-qbv3-conditional-probability-008
-- QBV3_QUESTION mat-qbv3-independence-001
-- QBV3_QUESTION mat-qbv3-independence-002
-- QBV3_QUESTION mat-qbv3-independence-003
-- QBV3_QUESTION mat-qbv3-independence-004
-- QBV3_QUESTION mat-qbv3-independence-005
-- QBV3_QUESTION mat-qbv3-independence-006
-- QBV3_QUESTION mat-qbv3-independence-007
-- QBV3_QUESTION mat-qbv3-independence-008
-- QBV3_QUESTION mat-qbv3-bayes-theorem-001
-- QBV3_QUESTION mat-qbv3-bayes-theorem-002
-- QBV3_QUESTION mat-qbv3-bayes-theorem-003
-- QBV3_QUESTION mat-qbv3-bayes-theorem-004
-- QBV3_QUESTION mat-qbv3-bayes-theorem-005
-- QBV3_QUESTION mat-qbv3-bayes-theorem-006
-- QBV3_QUESTION mat-qbv3-bayes-theorem-007
-- QBV3_QUESTION mat-qbv3-bayes-theorem-008
  ('mat-qbv3-addition-rule-001', $title_mat_qbv3_addition_rule_001$Addition Rule · Misconception check$title_mat_qbv3_addition_rule_001$, $prompt_mat_qbv3_addition_rule_001$If P(A)=0.4, P(B)=0.5 and P(A∩B)=0.2, what is P(A∪B)?$prompt_mat_qbv3_addition_rule_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_addition_rule_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_001$),
  ('mat-qbv3-addition-rule-002', $title_mat_qbv3_addition_rule_002$Addition Rule · Conceptual distinction$title_mat_qbv3_addition_rule_002$, $prompt_mat_qbv3_addition_rule_002$Explain the central statistical meaning of **Addition Rule** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_addition_rule_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_addition_rule_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_002$),
  ('mat-qbv3-addition-rule-003', $title_mat_qbv3_addition_rule_003$Addition Rule · Applied problem$title_mat_qbv3_addition_rule_003$, $prompt_mat_qbv3_addition_rule_003$Ten independent components each fail during a mission with probability 0.01. Compute the probability that at least one fails using a complement.$prompt_mat_qbv3_addition_rule_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_addition_rule_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_003$),
  ('mat-qbv3-addition-rule-004', $title_mat_qbv3_addition_rule_004$Addition Rule · Diagnose the analysis$title_mat_qbv3_addition_rule_004$, $prompt_mat_qbv3_addition_rule_004$A report adds the probabilities of three adverse events and obtains 1.24, then states that the total probability is 124%. Diagnose the error.$prompt_mat_qbv3_addition_rule_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_addition_rule_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_004$),
  ('mat-qbv3-addition-rule-005', $title_mat_qbv3_addition_rule_005$Addition Rule · Derivation and justification$title_mat_qbv3_addition_rule_005$, $prompt_mat_qbv3_addition_rule_005$Derive the two-event addition rule from a disjoint decomposition, then state the union bound for m events.$prompt_mat_qbv3_addition_rule_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_addition_rule_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_005$),
  ('mat-qbv3-addition-rule-006', $title_mat_qbv3_addition_rule_006$Addition Rule · Code and computation$title_mat_qbv3_addition_rule_006$, $prompt_mat_qbv3_addition_rule_006$In simulation, three event indicators A,B,C are stored as booleans. Describe code logic for estimating `P(A or B or C)` and explain why summing the three sample proportions is generally wrong.$prompt_mat_qbv3_addition_rule_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_addition_rule_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_006$),
  ('mat-qbv3-addition-rule-007', $title_mat_qbv3_addition_rule_007$Addition Rule · Critical evaluation$title_mat_qbv3_addition_rule_007$, $prompt_mat_qbv3_addition_rule_007$Explain how the union bound gives Bonferroni familywise-error control and why independence is not required.$prompt_mat_qbv3_addition_rule_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_addition_rule_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_007$),
  ('mat-qbv3-addition-rule-008', $title_mat_qbv3_addition_rule_008$Addition Rule · MSc/research extension$title_mat_qbv3_addition_rule_008$, $prompt_mat_qbv3_addition_rule_008$Compare exact inclusion–exclusion with the union bound in a high-dimensional rare-event problem. When might the bound be preferable despite being loose?$prompt_mat_qbv3_addition_rule_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_addition_rule_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_addition_rule_008$),
  ('mat-qbv3-multiplication-rule-001', $title_mat_qbv3_multiplication_rule_001$Multiplication Rule · Misconception check$title_mat_qbv3_multiplication_rule_001$, $prompt_mat_qbv3_multiplication_rule_001$A bag contains 3 red and 2 blue balls. Two balls are drawn without replacement. What is P(two red)?$prompt_mat_qbv3_multiplication_rule_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_multiplication_rule_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_001$),
  ('mat-qbv3-multiplication-rule-002', $title_mat_qbv3_multiplication_rule_002$Multiplication Rule · Conceptual distinction$title_mat_qbv3_multiplication_rule_002$, $prompt_mat_qbv3_multiplication_rule_002$Explain the central statistical meaning of **Multiplication Rule** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_multiplication_rule_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_multiplication_rule_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_002$),
  ('mat-qbv3-multiplication-rule-003', $title_mat_qbv3_multiplication_rule_003$Multiplication Rule · Applied problem$title_mat_qbv3_multiplication_rule_003$, $prompt_mat_qbv3_multiplication_rule_003$Write the chain-rule factorisation for `P(A∩B∩C)` and explain what changes if A, B and C are mutually independent.$prompt_mat_qbv3_multiplication_rule_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_multiplication_rule_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_003$),
  ('mat-qbv3-multiplication-rule-004', $title_mat_qbv3_multiplication_rule_004$Multiplication Rule · Diagnose the analysis$title_mat_qbv3_multiplication_rule_004$, $prompt_mat_qbv3_multiplication_rule_004$A student computes the probability of drawing two aces from a standard deck without replacement as `(4/52)^2`. Diagnose and correct.$prompt_mat_qbv3_multiplication_rule_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_multiplication_rule_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_004$),
  ('mat-qbv3-multiplication-rule-005', $title_mat_qbv3_multiplication_rule_005$Multiplication Rule · Derivation and justification$title_mat_qbv3_multiplication_rule_005$, $prompt_mat_qbv3_multiplication_rule_005$Starting from the definition of conditional probability, derive `P(A∩B)=P(A)P(B|A)` and explain why the same joint probability can also be written `P(B)P(A|B)`.$prompt_mat_qbv3_multiplication_rule_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_multiplication_rule_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_005$),
  ('mat-qbv3-multiplication-rule-006', $title_mat_qbv3_multiplication_rule_006$Multiplication Rule · Code and computation$title_mat_qbv3_multiplication_rule_006$, $prompt_mat_qbv3_multiplication_rule_006$A Markov-chain simulation uses transition probabilities `P(X_t|X_{t-1})`. Explain how the multiplication rule determines the joint probability of a path `x1,...,xT`.$prompt_mat_qbv3_multiplication_rule_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_multiplication_rule_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_006$),
  ('mat-qbv3-multiplication-rule-007', $title_mat_qbv3_multiplication_rule_007$Multiplication Rule · Critical evaluation$title_mat_qbv3_multiplication_rule_007$, $prompt_mat_qbv3_multiplication_rule_007$Critique the statement: “The likelihood is a product because probabilities are always multiplied across observations.”$prompt_mat_qbv3_multiplication_rule_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_multiplication_rule_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_007$),
  ('mat-qbv3-multiplication-rule-008', $title_mat_qbv3_multiplication_rule_008$Multiplication Rule · MSc/research extension$title_mat_qbv3_multiplication_rule_008$, $prompt_mat_qbv3_multiplication_rule_008$Explain how Bayesian networks use the chain rule plus conditional-independence assumptions to represent a high-dimensional joint distribution compactly.$prompt_mat_qbv3_multiplication_rule_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_multiplication_rule_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_multiplication_rule_008$),
  ('mat-qbv3-conditional-probability-001', $title_mat_qbv3_conditional_probability_001$Conditional Probability · Misconception check$title_mat_qbv3_conditional_probability_001$, $prompt_mat_qbv3_conditional_probability_001$A test has sensitivity 90%. Which probability does this describe?$prompt_mat_qbv3_conditional_probability_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_conditional_probability_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_001$),
  ('mat-qbv3-conditional-probability-002', $title_mat_qbv3_conditional_probability_002$Conditional Probability · Conceptual distinction$title_mat_qbv3_conditional_probability_002$, $prompt_mat_qbv3_conditional_probability_002$Explain the central statistical meaning of **Conditional Probability** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_conditional_probability_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_conditional_probability_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_002$),
  ('mat-qbv3-conditional-probability-003', $title_mat_qbv3_conditional_probability_003$Conditional Probability · Applied problem$title_mat_qbv3_conditional_probability_003$, $prompt_mat_qbv3_conditional_probability_003$In a population, 20% have disease and 60% of diseased individuals smoke. Compute P(disease and smoke).$prompt_mat_qbv3_conditional_probability_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_conditional_probability_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_003$),
  ('mat-qbv3-conditional-probability-004', $title_mat_qbv3_conditional_probability_004$Conditional Probability · Diagnose the analysis$title_mat_qbv3_conditional_probability_004$, $prompt_mat_qbv3_conditional_probability_004$A study conditions on hospitalisation, where both an exposure and disease severity affect hospital admission. Explain how conditioning can induce a spurious exposure–severity association.$prompt_mat_qbv3_conditional_probability_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_conditional_probability_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_004$),
  ('mat-qbv3-conditional-probability-005', $title_mat_qbv3_conditional_probability_005$Conditional Probability · Derivation and justification$title_mat_qbv3_conditional_probability_005$, $prompt_mat_qbv3_conditional_probability_005$State and derive the law of total probability for a partition `B1,...,Bk`.$prompt_mat_qbv3_conditional_probability_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_conditional_probability_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_005$),
  ('mat-qbv3-conditional-probability-006', $title_mat_qbv3_conditional_probability_006$Conditional Probability · Code and computation$title_mat_qbv3_conditional_probability_006$, $prompt_mat_qbv3_conditional_probability_006$A dataframe has columns `disease` and `positive`. Describe code to estimate sensitivity and positive predictive value separately and explain their denominators.$prompt_mat_qbv3_conditional_probability_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_conditional_probability_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_006$),
  ('mat-qbv3-conditional-probability-007', $title_mat_qbv3_conditional_probability_007$Conditional Probability · Critical evaluation$title_mat_qbv3_conditional_probability_007$, $prompt_mat_qbv3_conditional_probability_007$Why can a regression coefficient conditional on covariates differ from a marginal association, even when the regression is correctly fitted?$prompt_mat_qbv3_conditional_probability_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_conditional_probability_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_007$),
  ('mat-qbv3-conditional-probability-008', $title_mat_qbv3_conditional_probability_008$Conditional Probability · MSc/research extension$title_mat_qbv3_conditional_probability_008$, $prompt_mat_qbv3_conditional_probability_008$Explain conditional expectation as an orthogonal projection under squared-error loss and connect it to regression.$prompt_mat_qbv3_conditional_probability_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_conditional_probability_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_conditional_probability_008$),
  ('mat-qbv3-independence-001', $title_mat_qbv3_independence_001$Statistical Independence · Misconception check$title_mat_qbv3_independence_001$, $prompt_mat_qbv3_independence_001$Let X be symmetric around zero and Y=X². Which statement is most accurate?$prompt_mat_qbv3_independence_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_independence_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_001$),
  ('mat-qbv3-independence-002', $title_mat_qbv3_independence_002$Statistical Independence · Conceptual distinction$title_mat_qbv3_independence_002$, $prompt_mat_qbv3_independence_002$Explain the central statistical meaning of **Statistical Independence** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_independence_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_independence_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_002$),
  ('mat-qbv3-independence-003', $title_mat_qbv3_independence_003$Statistical Independence · Applied problem$title_mat_qbv3_independence_003$, $prompt_mat_qbv3_independence_003$Events A and B have probabilities 0.5 and 0.4 and are independent. Compute P(A∩B), P(A∪B), and P(A|B).$prompt_mat_qbv3_independence_003$, 'interpretation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_independence_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_003$),
  ('mat-qbv3-independence-004', $title_mat_qbv3_independence_004$Statistical Independence · Diagnose the analysis$title_mat_qbv3_independence_004$, $prompt_mat_qbv3_independence_004$Three binary variables are pairwise independent but obey a deterministic XOR relation. Why does this not contradict pairwise independence, and what stronger property fails?$prompt_mat_qbv3_independence_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_independence_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_004$),
  ('mat-qbv3-independence-005', $title_mat_qbv3_independence_005$Statistical Independence · Derivation and justification$title_mat_qbv3_independence_005$, $prompt_mat_qbv3_independence_005$Show that independence implies zero covariance when first moments exist.$prompt_mat_qbv3_independence_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_independence_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_005$),
  ('mat-qbv3-independence-006', $title_mat_qbv3_independence_006$Statistical Independence · Code and computation$title_mat_qbv3_independence_006$, $prompt_mat_qbv3_independence_006$A student tests independence by computing Pearson correlation and obtains 0.003. Explain why this is insufficient and suggest one additional diagnostic for nonlinear dependence.$prompt_mat_qbv3_independence_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_independence_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_006$),
  ('mat-qbv3-independence-007', $title_mat_qbv3_independence_007$Statistical Independence · Critical evaluation$title_mat_qbv3_independence_007$, $prompt_mat_qbv3_independence_007$Why is the assumption of independent observations so consequential for standard errors even when the point estimator is unchanged?$prompt_mat_qbv3_independence_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_independence_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_007$),
  ('mat-qbv3-independence-008', $title_mat_qbv3_independence_008$Statistical Independence · MSc/research extension$title_mat_qbv3_independence_008$, $prompt_mat_qbv3_independence_008$Explain why zero covariance implies independence for jointly multivariate-normal variables and why this result should not be generalised to arbitrary distributions.$prompt_mat_qbv3_independence_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_independence_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_independence_008$),
  ('mat-qbv3-bayes-theorem-001', $title_mat_qbv3_bayes_theorem_001$Bayes Theorem · Misconception check$title_mat_qbv3_bayes_theorem_001$, $prompt_mat_qbv3_bayes_theorem_001$Disease prevalence is 1%, sensitivity 90%, specificity 95%. Which statement is most plausible for a positive test?$prompt_mat_qbv3_bayes_theorem_001$, 'multiple_choice', 1, 'understand', 3, 2, 'draft', $source_mat_qbv3_bayes_theorem_001$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_001$),
  ('mat-qbv3-bayes-theorem-002', $title_mat_qbv3_bayes_theorem_002$Bayes Theorem · Conceptual distinction$title_mat_qbv3_bayes_theorem_002$, $prompt_mat_qbv3_bayes_theorem_002$Explain the central statistical meaning of **Bayes Theorem** and distinguish it from the most important nearby misconception or competing concept.$prompt_mat_qbv3_bayes_theorem_002$, 'short_answer', 2, 'understand', 6, 4, 'draft', $source_mat_qbv3_bayes_theorem_002$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_002$),
  ('mat-qbv3-bayes-theorem-003', $title_mat_qbv3_bayes_theorem_003$Bayes Theorem · Applied problem$title_mat_qbv3_bayes_theorem_003$, $prompt_mat_qbv3_bayes_theorem_003$Using prevalence 1%, sensitivity 90% and specificity 95%, compute the positive predictive value using a hypothetical cohort of 10,000.$prompt_mat_qbv3_bayes_theorem_003$, 'calculation', 3, 'apply', 8, 6, 'draft', $source_mat_qbv3_bayes_theorem_003$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_003$),
  ('mat-qbv3-bayes-theorem-004', $title_mat_qbv3_bayes_theorem_004$Bayes Theorem · Diagnose the analysis$title_mat_qbv3_bayes_theorem_004$, $prompt_mat_qbv3_bayes_theorem_004$A rare-disease screening program tells patients: 'The test is 99% sensitive, so a positive result means you have a 99% chance of disease.' Diagnose the communication error.$prompt_mat_qbv3_bayes_theorem_004$, 'interpretation', 3, 'analyse', 10, 6, 'draft', $source_mat_qbv3_bayes_theorem_004$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_004$),
  ('mat-qbv3-bayes-theorem-005', $title_mat_qbv3_bayes_theorem_005$Bayes Theorem · Derivation and justification$title_mat_qbv3_bayes_theorem_005$, $prompt_mat_qbv3_bayes_theorem_005$Derive Bayes theorem from the two expressions for `P(A∩B)` and then write the odds form.$prompt_mat_qbv3_bayes_theorem_005$, 'proof', 4, 'analyse', 12, 8, 'draft', $source_mat_qbv3_bayes_theorem_005$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_005$),
  ('mat-qbv3-bayes-theorem-006', $title_mat_qbv3_bayes_theorem_006$Bayes Theorem · Code and computation$title_mat_qbv3_bayes_theorem_006$, $prompt_mat_qbv3_bayes_theorem_006$Describe how you would compute a Beta-Binomial posterior in R or Python for prior `Beta(2,2)` and 8 successes in 10 trials, including posterior mean.$prompt_mat_qbv3_bayes_theorem_006$, 'code', 4, 'apply', 12, 8, 'draft', $source_mat_qbv3_bayes_theorem_006$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_006$),
  ('mat-qbv3-bayes-theorem-007', $title_mat_qbv3_bayes_theorem_007$Bayes Theorem · Critical evaluation$title_mat_qbv3_bayes_theorem_007$, $prompt_mat_qbv3_bayes_theorem_007$Compare a Bayesian 95% credible interval for p with a frequentist 95% confidence interval for p.$prompt_mat_qbv3_bayes_theorem_007$, 'extended_response', 4, 'evaluate', 15, 10, 'draft', $source_mat_qbv3_bayes_theorem_007$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_007$),
  ('mat-qbv3-bayes-theorem-008', $title_mat_qbv3_bayes_theorem_008$Bayes Theorem · MSc/research extension$title_mat_qbv3_bayes_theorem_008$, $prompt_mat_qbv3_bayes_theorem_008$Explain prior predictive checking and why Bayesian updating does not automatically remove confounding in observational causal inference.$prompt_mat_qbv3_bayes_theorem_008$, 'extended_response', 5, 'create', 20, 12, 'draft', $source_mat_qbv3_bayes_theorem_008$MAT Question Bank v3 — independently authored assessment aligned to MAT Foundational Core v3; draft pending academic review.$source_mat_qbv3_bayes_theorem_008$)
on conflict (slug) do nothing;

-- ============================================================
-- PRIMARY CONCEPT MAPPINGS
-- ============================================================

with mappings(question_slug, concept_slug, concept_name) as (
  values
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-001
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-002
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-003
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-004
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-005
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-006
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-007
-- QBV3_CONCEPT_MAP mat-qbv3-addition-rule-008
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-001
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-002
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-003
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-004
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-005
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-006
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-007
-- QBV3_CONCEPT_MAP mat-qbv3-multiplication-rule-008
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-001
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-002
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-003
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-004
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-005
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-006
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-007
-- QBV3_CONCEPT_MAP mat-qbv3-conditional-probability-008
-- QBV3_CONCEPT_MAP mat-qbv3-independence-001
-- QBV3_CONCEPT_MAP mat-qbv3-independence-002
-- QBV3_CONCEPT_MAP mat-qbv3-independence-003
-- QBV3_CONCEPT_MAP mat-qbv3-independence-004
-- QBV3_CONCEPT_MAP mat-qbv3-independence-005
-- QBV3_CONCEPT_MAP mat-qbv3-independence-006
-- QBV3_CONCEPT_MAP mat-qbv3-independence-007
-- QBV3_CONCEPT_MAP mat-qbv3-independence-008
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-001
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-002
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-003
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-004
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-005
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-006
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-007
-- QBV3_CONCEPT_MAP mat-qbv3-bayes-theorem-008
    ('mat-qbv3-addition-rule-001', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-002', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-003', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-004', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-005', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-006', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-007', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-addition-rule-008', 'addition-rule', 'Addition Rule'),
    ('mat-qbv3-multiplication-rule-001', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-002', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-003', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-004', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-005', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-006', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-007', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-multiplication-rule-008', 'multiplication-rule', 'Multiplication Rule'),
    ('mat-qbv3-conditional-probability-001', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-002', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-003', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-004', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-005', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-006', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-007', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-conditional-probability-008', 'conditional-probability', 'Conditional Probability'),
    ('mat-qbv3-independence-001', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-002', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-003', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-004', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-005', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-006', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-007', 'independence', 'Statistical Independence'),
    ('mat-qbv3-independence-008', 'independence', 'Statistical Independence'),
    ('mat-qbv3-bayes-theorem-001', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-002', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-003', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-004', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-005', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-006', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-007', 'bayes-theorem', 'Bayes Theorem'),
    ('mat-qbv3-bayes-theorem-008', 'bayes-theorem', 'Bayes Theorem')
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
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-addition-rule-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-multiplication-rule-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-conditional-probability-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-independence-008
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-001
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-002
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-003
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-004
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-005
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-006
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-007
-- QBV3_OBJECTIVE_MAP mat-qbv3-bayes-theorem-008
    ('mat-qbv3-addition-rule-001', 'addition-rule', 'Addition Rule', 'understand'),
    ('mat-qbv3-addition-rule-002', 'addition-rule', 'Addition Rule', 'understand'),
    ('mat-qbv3-addition-rule-003', 'addition-rule', 'Addition Rule', 'apply'),
    ('mat-qbv3-addition-rule-004', 'addition-rule', 'Addition Rule', 'analyse'),
    ('mat-qbv3-addition-rule-005', 'addition-rule', 'Addition Rule', 'analyse'),
    ('mat-qbv3-addition-rule-006', 'addition-rule', 'Addition Rule', 'apply'),
    ('mat-qbv3-addition-rule-007', 'addition-rule', 'Addition Rule', 'evaluate'),
    ('mat-qbv3-addition-rule-008', 'addition-rule', 'Addition Rule', 'evaluate'),
    ('mat-qbv3-multiplication-rule-001', 'multiplication-rule', 'Multiplication Rule', 'understand'),
    ('mat-qbv3-multiplication-rule-002', 'multiplication-rule', 'Multiplication Rule', 'understand'),
    ('mat-qbv3-multiplication-rule-003', 'multiplication-rule', 'Multiplication Rule', 'apply'),
    ('mat-qbv3-multiplication-rule-004', 'multiplication-rule', 'Multiplication Rule', 'analyse'),
    ('mat-qbv3-multiplication-rule-005', 'multiplication-rule', 'Multiplication Rule', 'analyse'),
    ('mat-qbv3-multiplication-rule-006', 'multiplication-rule', 'Multiplication Rule', 'apply'),
    ('mat-qbv3-multiplication-rule-007', 'multiplication-rule', 'Multiplication Rule', 'evaluate'),
    ('mat-qbv3-multiplication-rule-008', 'multiplication-rule', 'Multiplication Rule', 'evaluate'),
    ('mat-qbv3-conditional-probability-001', 'conditional-probability', 'Conditional Probability', 'understand'),
    ('mat-qbv3-conditional-probability-002', 'conditional-probability', 'Conditional Probability', 'understand'),
    ('mat-qbv3-conditional-probability-003', 'conditional-probability', 'Conditional Probability', 'apply'),
    ('mat-qbv3-conditional-probability-004', 'conditional-probability', 'Conditional Probability', 'analyse'),
    ('mat-qbv3-conditional-probability-005', 'conditional-probability', 'Conditional Probability', 'analyse'),
    ('mat-qbv3-conditional-probability-006', 'conditional-probability', 'Conditional Probability', 'apply'),
    ('mat-qbv3-conditional-probability-007', 'conditional-probability', 'Conditional Probability', 'evaluate'),
    ('mat-qbv3-conditional-probability-008', 'conditional-probability', 'Conditional Probability', 'evaluate'),
    ('mat-qbv3-independence-001', 'independence', 'Statistical Independence', 'understand'),
    ('mat-qbv3-independence-002', 'independence', 'Statistical Independence', 'understand'),
    ('mat-qbv3-independence-003', 'independence', 'Statistical Independence', 'apply'),
    ('mat-qbv3-independence-004', 'independence', 'Statistical Independence', 'analyse'),
    ('mat-qbv3-independence-005', 'independence', 'Statistical Independence', 'analyse'),
    ('mat-qbv3-independence-006', 'independence', 'Statistical Independence', 'apply'),
    ('mat-qbv3-independence-007', 'independence', 'Statistical Independence', 'evaluate'),
    ('mat-qbv3-independence-008', 'independence', 'Statistical Independence', 'evaluate'),
    ('mat-qbv3-bayes-theorem-001', 'bayes-theorem', 'Bayes Theorem', 'understand'),
    ('mat-qbv3-bayes-theorem-002', 'bayes-theorem', 'Bayes Theorem', 'understand'),
    ('mat-qbv3-bayes-theorem-003', 'bayes-theorem', 'Bayes Theorem', 'apply'),
    ('mat-qbv3-bayes-theorem-004', 'bayes-theorem', 'Bayes Theorem', 'analyse'),
    ('mat-qbv3-bayes-theorem-005', 'bayes-theorem', 'Bayes Theorem', 'analyse'),
    ('mat-qbv3-bayes-theorem-006', 'bayes-theorem', 'Bayes Theorem', 'apply'),
    ('mat-qbv3-bayes-theorem-007', 'bayes-theorem', 'Bayes Theorem', 'evaluate'),
    ('mat-qbv3-bayes-theorem-008', 'bayes-theorem', 'Bayes Theorem', 'evaluate')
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
-- QBV3_OPTION mat-qbv3-addition-rule-001 A
-- QBV3_OPTION mat-qbv3-addition-rule-001 B
-- QBV3_OPTION mat-qbv3-addition-rule-001 C
-- QBV3_OPTION mat-qbv3-addition-rule-001 D
-- QBV3_OPTION mat-qbv3-multiplication-rule-001 A
-- QBV3_OPTION mat-qbv3-multiplication-rule-001 B
-- QBV3_OPTION mat-qbv3-multiplication-rule-001 C
-- QBV3_OPTION mat-qbv3-multiplication-rule-001 D
-- QBV3_OPTION mat-qbv3-conditional-probability-001 A
-- QBV3_OPTION mat-qbv3-conditional-probability-001 B
-- QBV3_OPTION mat-qbv3-conditional-probability-001 C
-- QBV3_OPTION mat-qbv3-conditional-probability-001 D
-- QBV3_OPTION mat-qbv3-independence-001 A
-- QBV3_OPTION mat-qbv3-independence-001 B
-- QBV3_OPTION mat-qbv3-independence-001 C
-- QBV3_OPTION mat-qbv3-independence-001 D
-- QBV3_OPTION mat-qbv3-bayes-theorem-001 A
-- QBV3_OPTION mat-qbv3-bayes-theorem-001 B
-- QBV3_OPTION mat-qbv3-bayes-theorem-001 C
-- QBV3_OPTION mat-qbv3-bayes-theorem-001 D
    ('mat-qbv3-addition-rule-001', 'A', $opt_mat_qbv3_addition_rule_001_A$0.2$opt_mat_qbv3_addition_rule_001_A$, false, $opexp_mat_qbv3_addition_rule_001_A$Incorrect. Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation. The option `0.2` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_addition_rule_001_A$, 10),
    ('mat-qbv3-addition-rule-001', 'B', $opt_mat_qbv3_addition_rule_001_B$0.7$opt_mat_qbv3_addition_rule_001_B$, true, $opexp_mat_qbv3_addition_rule_001_B$Correct. The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_addition_rule_001_B$, 20),
    ('mat-qbv3-addition-rule-001', 'C', $opt_mat_qbv3_addition_rule_001_C$0.9$opt_mat_qbv3_addition_rule_001_C$, false, $opexp_mat_qbv3_addition_rule_001_C$Incorrect. Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation. The option `0.9` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_addition_rule_001_C$, 30),
    ('mat-qbv3-addition-rule-001', 'D', $opt_mat_qbv3_addition_rule_001_D$1.1$opt_mat_qbv3_addition_rule_001_D$, false, $opexp_mat_qbv3_addition_rule_001_D$Incorrect. Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation. The option `1.1` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_addition_rule_001_D$, 40),
    ('mat-qbv3-multiplication-rule-001', 'A', $opt_mat_qbv3_multiplication_rule_001_A$9/25$opt_mat_qbv3_multiplication_rule_001_A$, false, $opexp_mat_qbv3_multiplication_rule_001_A$Incorrect. Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals. The option `9/25` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_multiplication_rule_001_A$, 10),
    ('mat-qbv3-multiplication-rule-001', 'B', $opt_mat_qbv3_multiplication_rule_001_B$3/10$opt_mat_qbv3_multiplication_rule_001_B$, true, $opexp_mat_qbv3_multiplication_rule_001_B$Correct. The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_multiplication_rule_001_B$, 20),
    ('mat-qbv3-multiplication-rule-001', 'C', $opt_mat_qbv3_multiplication_rule_001_C$6/25$opt_mat_qbv3_multiplication_rule_001_C$, false, $opexp_mat_qbv3_multiplication_rule_001_C$Incorrect. Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals. The option `6/25` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_multiplication_rule_001_C$, 30),
    ('mat-qbv3-multiplication-rule-001', 'D', $opt_mat_qbv3_multiplication_rule_001_D$1/5$opt_mat_qbv3_multiplication_rule_001_D$, false, $opexp_mat_qbv3_multiplication_rule_001_D$Incorrect. Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals. The option `1/5` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_multiplication_rule_001_D$, 40),
    ('mat-qbv3-conditional-probability-001', 'A', $opt_mat_qbv3_conditional_probability_001_A$P(disease | positive)$opt_mat_qbv3_conditional_probability_001_A$, false, $opexp_mat_qbv3_conditional_probability_001_A$Incorrect. `P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one. The option `P(disease | positive)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_conditional_probability_001_A$, 10),
    ('mat-qbv3-conditional-probability-001', 'B', $opt_mat_qbv3_conditional_probability_001_B$P(positive | disease)$opt_mat_qbv3_conditional_probability_001_B$, true, $opexp_mat_qbv3_conditional_probability_001_B$Correct. Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_conditional_probability_001_B$, 20),
    ('mat-qbv3-conditional-probability-001', 'C', $opt_mat_qbv3_conditional_probability_001_C$P(no disease | negative)$opt_mat_qbv3_conditional_probability_001_C$, false, $opexp_mat_qbv3_conditional_probability_001_C$Incorrect. `P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one. The option `P(no disease | negative)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_conditional_probability_001_C$, 30),
    ('mat-qbv3-conditional-probability-001', 'D', $opt_mat_qbv3_conditional_probability_001_D$P(positive)$opt_mat_qbv3_conditional_probability_001_D$, false, $opexp_mat_qbv3_conditional_probability_001_D$Incorrect. `P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one. The option `P(positive)` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_conditional_probability_001_D$, 40),
    ('mat-qbv3-independence-001', 'A', $opt_mat_qbv3_independence_001_A$X and Y must be independent because Cov(X,Y)=0.$opt_mat_qbv3_independence_001_A$, false, $opexp_mat_qbv3_independence_001_A$Incorrect. Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence. The option `X and Y must be independent because Cov(X,Y)=0.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_independence_001_A$, 10),
    ('mat-qbv3-independence-001', 'B', $opt_mat_qbv3_independence_001_B$X and Y can be uncorrelated but are dependent because Y is determined by X.$opt_mat_qbv3_independence_001_B$, true, $opexp_mat_qbv3_independence_001_B$Correct. Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_independence_001_B$, 20),
    ('mat-qbv3-independence-001', 'C', $opt_mat_qbv3_independence_001_C$X and Y are mutually exclusive.$opt_mat_qbv3_independence_001_C$, false, $opexp_mat_qbv3_independence_001_C$Incorrect. Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence. The option `X and Y are mutually exclusive.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_independence_001_C$, 30),
    ('mat-qbv3-independence-001', 'D', $opt_mat_qbv3_independence_001_D$Zero covariance is impossible in this construction.$opt_mat_qbv3_independence_001_D$, false, $opexp_mat_qbv3_independence_001_D$Incorrect. Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence. The option `Zero covariance is impossible in this construction.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_independence_001_D$, 40),
    ('mat-qbv3-bayes-theorem-001', 'A', $opt_mat_qbv3_bayes_theorem_001_A$The chance of disease is exactly 90%.$opt_mat_qbv3_bayes_theorem_001_A$, false, $opexp_mat_qbv3_bayes_theorem_001_A$Incorrect. Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests. The option `The chance of disease is exactly 90%.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bayes_theorem_001_A$, 10),
    ('mat-qbv3-bayes-theorem-001', 'B', $opt_mat_qbv3_bayes_theorem_001_B$The chance of disease is close to 50% because sensitivity and specificity average to about 92.5%.$opt_mat_qbv3_bayes_theorem_001_B$, false, $opexp_mat_qbv3_bayes_theorem_001_B$Incorrect. Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests. The option `The chance of disease is close to 50% because sensitivity and specificity average to about 92.5%.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bayes_theorem_001_B$, 20),
    ('mat-qbv3-bayes-theorem-001', 'C', $opt_mat_qbv3_bayes_theorem_001_C$The positive predictive value is much lower than 90% because false positives from the large non-diseased group matter.$opt_mat_qbv3_bayes_theorem_001_C$, true, $opexp_mat_qbv3_bayes_theorem_001_C$Correct. Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value. This option respects the scientific object and does not replace it with the shortcut targeted by the distractors.$opexp_mat_qbv3_bayes_theorem_001_C$, 30),
    ('mat-qbv3-bayes-theorem-001', 'D', $opt_mat_qbv3_bayes_theorem_001_D$Prevalence is irrelevant once sensitivity is known.$opt_mat_qbv3_bayes_theorem_001_D$, false, $opexp_mat_qbv3_bayes_theorem_001_D$Incorrect. Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests. The option `Prevalence is irrelevant once sensitivity is known.` relies on a shortcut or interpretation that is not generally justified by the stated data-generating structure.$opexp_mat_qbv3_bayes_theorem_001_D$, 40)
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
-- QBV3_HINT mat-qbv3-addition-rule-001 1
-- QBV3_HINT mat-qbv3-addition-rule-001 2
-- QBV3_HINT mat-qbv3-addition-rule-002 1
-- QBV3_HINT mat-qbv3-addition-rule-002 2
-- QBV3_HINT mat-qbv3-addition-rule-003 1
-- QBV3_HINT mat-qbv3-addition-rule-003 2
-- QBV3_HINT mat-qbv3-addition-rule-004 1
-- QBV3_HINT mat-qbv3-addition-rule-004 2
-- QBV3_HINT mat-qbv3-addition-rule-005 1
-- QBV3_HINT mat-qbv3-addition-rule-005 2
-- QBV3_HINT mat-qbv3-addition-rule-006 1
-- QBV3_HINT mat-qbv3-addition-rule-006 2
-- QBV3_HINT mat-qbv3-addition-rule-007 1
-- QBV3_HINT mat-qbv3-addition-rule-007 2
-- QBV3_HINT mat-qbv3-addition-rule-008 1
-- QBV3_HINT mat-qbv3-addition-rule-008 2
-- QBV3_HINT mat-qbv3-multiplication-rule-001 1
-- QBV3_HINT mat-qbv3-multiplication-rule-001 2
-- QBV3_HINT mat-qbv3-multiplication-rule-002 1
-- QBV3_HINT mat-qbv3-multiplication-rule-002 2
-- QBV3_HINT mat-qbv3-multiplication-rule-003 1
-- QBV3_HINT mat-qbv3-multiplication-rule-003 2
-- QBV3_HINT mat-qbv3-multiplication-rule-004 1
-- QBV3_HINT mat-qbv3-multiplication-rule-004 2
-- QBV3_HINT mat-qbv3-multiplication-rule-005 1
-- QBV3_HINT mat-qbv3-multiplication-rule-005 2
-- QBV3_HINT mat-qbv3-multiplication-rule-006 1
-- QBV3_HINT mat-qbv3-multiplication-rule-006 2
-- QBV3_HINT mat-qbv3-multiplication-rule-007 1
-- QBV3_HINT mat-qbv3-multiplication-rule-007 2
-- QBV3_HINT mat-qbv3-multiplication-rule-008 1
-- QBV3_HINT mat-qbv3-multiplication-rule-008 2
-- QBV3_HINT mat-qbv3-conditional-probability-001 1
-- QBV3_HINT mat-qbv3-conditional-probability-001 2
-- QBV3_HINT mat-qbv3-conditional-probability-002 1
-- QBV3_HINT mat-qbv3-conditional-probability-002 2
-- QBV3_HINT mat-qbv3-conditional-probability-003 1
-- QBV3_HINT mat-qbv3-conditional-probability-003 2
-- QBV3_HINT mat-qbv3-conditional-probability-004 1
-- QBV3_HINT mat-qbv3-conditional-probability-004 2
-- QBV3_HINT mat-qbv3-conditional-probability-005 1
-- QBV3_HINT mat-qbv3-conditional-probability-005 2
-- QBV3_HINT mat-qbv3-conditional-probability-006 1
-- QBV3_HINT mat-qbv3-conditional-probability-006 2
-- QBV3_HINT mat-qbv3-conditional-probability-007 1
-- QBV3_HINT mat-qbv3-conditional-probability-007 2
-- QBV3_HINT mat-qbv3-conditional-probability-008 1
-- QBV3_HINT mat-qbv3-conditional-probability-008 2
-- QBV3_HINT mat-qbv3-independence-001 1
-- QBV3_HINT mat-qbv3-independence-001 2
-- QBV3_HINT mat-qbv3-independence-002 1
-- QBV3_HINT mat-qbv3-independence-002 2
-- QBV3_HINT mat-qbv3-independence-003 1
-- QBV3_HINT mat-qbv3-independence-003 2
-- QBV3_HINT mat-qbv3-independence-004 1
-- QBV3_HINT mat-qbv3-independence-004 2
-- QBV3_HINT mat-qbv3-independence-005 1
-- QBV3_HINT mat-qbv3-independence-005 2
-- QBV3_HINT mat-qbv3-independence-006 1
-- QBV3_HINT mat-qbv3-independence-006 2
-- QBV3_HINT mat-qbv3-independence-007 1
-- QBV3_HINT mat-qbv3-independence-007 2
-- QBV3_HINT mat-qbv3-independence-008 1
-- QBV3_HINT mat-qbv3-independence-008 2
-- QBV3_HINT mat-qbv3-bayes-theorem-001 1
-- QBV3_HINT mat-qbv3-bayes-theorem-001 2
-- QBV3_HINT mat-qbv3-bayes-theorem-002 1
-- QBV3_HINT mat-qbv3-bayes-theorem-002 2
-- QBV3_HINT mat-qbv3-bayes-theorem-003 1
-- QBV3_HINT mat-qbv3-bayes-theorem-003 2
-- QBV3_HINT mat-qbv3-bayes-theorem-004 1
-- QBV3_HINT mat-qbv3-bayes-theorem-004 2
-- QBV3_HINT mat-qbv3-bayes-theorem-005 1
-- QBV3_HINT mat-qbv3-bayes-theorem-005 2
-- QBV3_HINT mat-qbv3-bayes-theorem-006 1
-- QBV3_HINT mat-qbv3-bayes-theorem-006 2
-- QBV3_HINT mat-qbv3-bayes-theorem-007 1
-- QBV3_HINT mat-qbv3-bayes-theorem-007 2
-- QBV3_HINT mat-qbv3-bayes-theorem-008 1
-- QBV3_HINT mat-qbv3-bayes-theorem-008 2
    ('mat-qbv3-addition-rule-001', $hint_mat_qbv3_addition_rule_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_addition_rule_001_1$, 1, 10),
    ('mat-qbv3-addition-rule-001', $hint_mat_qbv3_addition_rule_001_2$Use this governing idea: The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.$hint_mat_qbv3_addition_rule_001_2$, 2, 20),
    ('mat-qbv3-addition-rule-002', $hint_mat_qbv3_addition_rule_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_addition_rule_002_1$, 1, 10),
    ('mat-qbv3-addition-rule-002', $hint_mat_qbv3_addition_rule_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.$hint_mat_qbv3_addition_rule_002_2$, 2, 20),
    ('mat-qbv3-addition-rule-003', $hint_mat_qbv3_addition_rule_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_addition_rule_003_1$, 1, 10),
    ('mat-qbv3-addition-rule-003', $hint_mat_qbv3_addition_rule_003_2$Use the principle: The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.$hint_mat_qbv3_addition_rule_003_2$, 2, 20),
    ('mat-qbv3-addition-rule-004', $hint_mat_qbv3_addition_rule_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_addition_rule_004_1$, 1, 10),
    ('mat-qbv3-addition-rule-004', $hint_mat_qbv3_addition_rule_004_2$Compare the case with this distinction: Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.$hint_mat_qbv3_addition_rule_004_2$, 2, 20),
    ('mat-qbv3-addition-rule-005', $hint_mat_qbv3_addition_rule_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_addition_rule_005_1$, 1, 10),
    ('mat-qbv3-addition-rule-005', $hint_mat_qbv3_addition_rule_005_2$The derivation should remain consistent with: The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.$hint_mat_qbv3_addition_rule_005_2$, 2, 20),
    ('mat-qbv3-addition-rule-006', $hint_mat_qbv3_addition_rule_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_addition_rule_006_1$, 1, 10),
    ('mat-qbv3-addition-rule-006', $hint_mat_qbv3_addition_rule_006_2$Check whether the code respects this principle: The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.$hint_mat_qbv3_addition_rule_006_2$, 2, 20),
    ('mat-qbv3-addition-rule-007', $hint_mat_qbv3_addition_rule_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_addition_rule_007_1$, 1, 10),
    ('mat-qbv3-addition-rule-007', $hint_mat_qbv3_addition_rule_007_2$A strong critique should use this contrast: Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.$hint_mat_qbv3_addition_rule_007_2$, 2, 20),
    ('mat-qbv3-addition-rule-008', $hint_mat_qbv3_addition_rule_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_addition_rule_008_1$, 1, 10),
    ('mat-qbv3-addition-rule-008', $hint_mat_qbv3_addition_rule_008_2$Keep the advanced argument anchored to: The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.$hint_mat_qbv3_addition_rule_008_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-001', $hint_mat_qbv3_multiplication_rule_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_multiplication_rule_001_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-001', $hint_mat_qbv3_multiplication_rule_001_2$Use this governing idea: The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.$hint_mat_qbv3_multiplication_rule_001_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-002', $hint_mat_qbv3_multiplication_rule_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_multiplication_rule_002_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-002', $hint_mat_qbv3_multiplication_rule_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.$hint_mat_qbv3_multiplication_rule_002_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-003', $hint_mat_qbv3_multiplication_rule_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_multiplication_rule_003_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-003', $hint_mat_qbv3_multiplication_rule_003_2$Use the principle: The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.$hint_mat_qbv3_multiplication_rule_003_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-004', $hint_mat_qbv3_multiplication_rule_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_multiplication_rule_004_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-004', $hint_mat_qbv3_multiplication_rule_004_2$Compare the case with this distinction: Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.$hint_mat_qbv3_multiplication_rule_004_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-005', $hint_mat_qbv3_multiplication_rule_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_multiplication_rule_005_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-005', $hint_mat_qbv3_multiplication_rule_005_2$The derivation should remain consistent with: The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.$hint_mat_qbv3_multiplication_rule_005_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-006', $hint_mat_qbv3_multiplication_rule_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_multiplication_rule_006_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-006', $hint_mat_qbv3_multiplication_rule_006_2$Check whether the code respects this principle: The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.$hint_mat_qbv3_multiplication_rule_006_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-007', $hint_mat_qbv3_multiplication_rule_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_multiplication_rule_007_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-007', $hint_mat_qbv3_multiplication_rule_007_2$A strong critique should use this contrast: Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.$hint_mat_qbv3_multiplication_rule_007_2$, 2, 20),
    ('mat-qbv3-multiplication-rule-008', $hint_mat_qbv3_multiplication_rule_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_multiplication_rule_008_1$, 1, 10),
    ('mat-qbv3-multiplication-rule-008', $hint_mat_qbv3_multiplication_rule_008_2$Keep the advanced argument anchored to: The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.$hint_mat_qbv3_multiplication_rule_008_2$, 2, 20),
    ('mat-qbv3-conditional-probability-001', $hint_mat_qbv3_conditional_probability_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_conditional_probability_001_1$, 1, 10),
    ('mat-qbv3-conditional-probability-001', $hint_mat_qbv3_conditional_probability_001_2$Use this governing idea: Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.$hint_mat_qbv3_conditional_probability_001_2$, 2, 20),
    ('mat-qbv3-conditional-probability-002', $hint_mat_qbv3_conditional_probability_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_conditional_probability_002_1$, 1, 10),
    ('mat-qbv3-conditional-probability-002', $hint_mat_qbv3_conditional_probability_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: `P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.$hint_mat_qbv3_conditional_probability_002_2$, 2, 20),
    ('mat-qbv3-conditional-probability-003', $hint_mat_qbv3_conditional_probability_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_conditional_probability_003_1$, 1, 10),
    ('mat-qbv3-conditional-probability-003', $hint_mat_qbv3_conditional_probability_003_2$Use the principle: Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.$hint_mat_qbv3_conditional_probability_003_2$, 2, 20),
    ('mat-qbv3-conditional-probability-004', $hint_mat_qbv3_conditional_probability_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_conditional_probability_004_1$, 1, 10),
    ('mat-qbv3-conditional-probability-004', $hint_mat_qbv3_conditional_probability_004_2$Compare the case with this distinction: `P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.$hint_mat_qbv3_conditional_probability_004_2$, 2, 20),
    ('mat-qbv3-conditional-probability-005', $hint_mat_qbv3_conditional_probability_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_conditional_probability_005_1$, 1, 10),
    ('mat-qbv3-conditional-probability-005', $hint_mat_qbv3_conditional_probability_005_2$The derivation should remain consistent with: Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.$hint_mat_qbv3_conditional_probability_005_2$, 2, 20),
    ('mat-qbv3-conditional-probability-006', $hint_mat_qbv3_conditional_probability_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_conditional_probability_006_1$, 1, 10),
    ('mat-qbv3-conditional-probability-006', $hint_mat_qbv3_conditional_probability_006_2$Check whether the code respects this principle: Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.$hint_mat_qbv3_conditional_probability_006_2$, 2, 20),
    ('mat-qbv3-conditional-probability-007', $hint_mat_qbv3_conditional_probability_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_conditional_probability_007_1$, 1, 10),
    ('mat-qbv3-conditional-probability-007', $hint_mat_qbv3_conditional_probability_007_2$A strong critique should use this contrast: `P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.$hint_mat_qbv3_conditional_probability_007_2$, 2, 20),
    ('mat-qbv3-conditional-probability-008', $hint_mat_qbv3_conditional_probability_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_conditional_probability_008_1$, 1, 10),
    ('mat-qbv3-conditional-probability-008', $hint_mat_qbv3_conditional_probability_008_2$Keep the advanced argument anchored to: Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.$hint_mat_qbv3_conditional_probability_008_2$, 2, 20),
    ('mat-qbv3-independence-001', $hint_mat_qbv3_independence_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_independence_001_1$, 1, 10),
    ('mat-qbv3-independence-001', $hint_mat_qbv3_independence_001_2$Use this governing idea: Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.$hint_mat_qbv3_independence_001_2$, 2, 20),
    ('mat-qbv3-independence-002', $hint_mat_qbv3_independence_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_independence_002_1$, 1, 10),
    ('mat-qbv3-independence-002', $hint_mat_qbv3_independence_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.$hint_mat_qbv3_independence_002_2$, 2, 20),
    ('mat-qbv3-independence-003', $hint_mat_qbv3_independence_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_independence_003_1$, 1, 10),
    ('mat-qbv3-independence-003', $hint_mat_qbv3_independence_003_2$Use the principle: Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.$hint_mat_qbv3_independence_003_2$, 2, 20),
    ('mat-qbv3-independence-004', $hint_mat_qbv3_independence_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_independence_004_1$, 1, 10),
    ('mat-qbv3-independence-004', $hint_mat_qbv3_independence_004_2$Compare the case with this distinction: Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.$hint_mat_qbv3_independence_004_2$, 2, 20),
    ('mat-qbv3-independence-005', $hint_mat_qbv3_independence_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_independence_005_1$, 1, 10),
    ('mat-qbv3-independence-005', $hint_mat_qbv3_independence_005_2$The derivation should remain consistent with: Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.$hint_mat_qbv3_independence_005_2$, 2, 20),
    ('mat-qbv3-independence-006', $hint_mat_qbv3_independence_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_independence_006_1$, 1, 10),
    ('mat-qbv3-independence-006', $hint_mat_qbv3_independence_006_2$Check whether the code respects this principle: Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.$hint_mat_qbv3_independence_006_2$, 2, 20),
    ('mat-qbv3-independence-007', $hint_mat_qbv3_independence_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_independence_007_1$, 1, 10),
    ('mat-qbv3-independence-007', $hint_mat_qbv3_independence_007_2$A strong critique should use this contrast: Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.$hint_mat_qbv3_independence_007_2$, 2, 20),
    ('mat-qbv3-independence-008', $hint_mat_qbv3_independence_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_independence_008_1$, 1, 10),
    ('mat-qbv3-independence-008', $hint_mat_qbv3_independence_008_2$Keep the advanced argument anchored to: Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.$hint_mat_qbv3_independence_008_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-001', $hint_mat_qbv3_bayes_theorem_001_1$Separate the scientific meaning of each object from the tempting shortcut in the distractors.$hint_mat_qbv3_bayes_theorem_001_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-001', $hint_mat_qbv3_bayes_theorem_001_2$Use this governing idea: Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.$hint_mat_qbv3_bayes_theorem_001_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-002', $hint_mat_qbv3_bayes_theorem_002_1$Start with a precise definition before giving an example.$hint_mat_qbv3_bayes_theorem_002_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-002', $hint_mat_qbv3_bayes_theorem_002_2$Your answer should explicitly distinguish the concept from this nearby confusion: Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.$hint_mat_qbv3_bayes_theorem_002_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-003', $hint_mat_qbv3_bayes_theorem_003_1$Identify the target quantity and the structure of the data before calculating.$hint_mat_qbv3_bayes_theorem_003_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-003', $hint_mat_qbv3_bayes_theorem_003_2$Use the principle: Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.$hint_mat_qbv3_bayes_theorem_003_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-004', $hint_mat_qbv3_bayes_theorem_004_1$Name the failure mechanism first; then ask which estimate, standard error, or interpretation it distorts.$hint_mat_qbv3_bayes_theorem_004_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-004', $hint_mat_qbv3_bayes_theorem_004_2$Compare the case with this distinction: Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.$hint_mat_qbv3_bayes_theorem_004_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-005', $hint_mat_qbv3_bayes_theorem_005_1$Begin from the formal definition or model assumption rather than quoting the final result.$hint_mat_qbv3_bayes_theorem_005_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-005', $hint_mat_qbv3_bayes_theorem_005_2$The derivation should remain consistent with: Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.$hint_mat_qbv3_bayes_theorem_005_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-006', $hint_mat_qbv3_bayes_theorem_006_1$Do not judge the code only syntactically. Identify what statistical object the code is estimating.$hint_mat_qbv3_bayes_theorem_006_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-006', $hint_mat_qbv3_bayes_theorem_006_2$Check whether the code respects this principle: Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.$hint_mat_qbv3_bayes_theorem_006_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-007', $hint_mat_qbv3_bayes_theorem_007_1$Separate what is mathematically true from what is being over-interpreted scientifically.$hint_mat_qbv3_bayes_theorem_007_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-007', $hint_mat_qbv3_bayes_theorem_007_2$A strong critique should use this contrast: Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.$hint_mat_qbv3_bayes_theorem_007_2$, 2, 20),
    ('mat-qbv3-bayes-theorem-008', $hint_mat_qbv3_bayes_theorem_008_1$Connect the elementary concept to a more general likelihood, asymptotic, robust, causal or multivariate formulation.$hint_mat_qbv3_bayes_theorem_008_1$, 1, 10),
    ('mat-qbv3-bayes-theorem-008', $hint_mat_qbv3_bayes_theorem_008_2$Keep the advanced argument anchored to: Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.$hint_mat_qbv3_bayes_theorem_008_2$, 2, 20)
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
-- QBV3_SOLUTION mat-qbv3-addition-rule-001
-- QBV3_SOLUTION mat-qbv3-addition-rule-002
-- QBV3_SOLUTION mat-qbv3-addition-rule-003
-- QBV3_SOLUTION mat-qbv3-addition-rule-004
-- QBV3_SOLUTION mat-qbv3-addition-rule-005
-- QBV3_SOLUTION mat-qbv3-addition-rule-006
-- QBV3_SOLUTION mat-qbv3-addition-rule-007
-- QBV3_SOLUTION mat-qbv3-addition-rule-008
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-001
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-002
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-003
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-004
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-005
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-006
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-007
-- QBV3_SOLUTION mat-qbv3-multiplication-rule-008
-- QBV3_SOLUTION mat-qbv3-conditional-probability-001
-- QBV3_SOLUTION mat-qbv3-conditional-probability-002
-- QBV3_SOLUTION mat-qbv3-conditional-probability-003
-- QBV3_SOLUTION mat-qbv3-conditional-probability-004
-- QBV3_SOLUTION mat-qbv3-conditional-probability-005
-- QBV3_SOLUTION mat-qbv3-conditional-probability-006
-- QBV3_SOLUTION mat-qbv3-conditional-probability-007
-- QBV3_SOLUTION mat-qbv3-conditional-probability-008
-- QBV3_SOLUTION mat-qbv3-independence-001
-- QBV3_SOLUTION mat-qbv3-independence-002
-- QBV3_SOLUTION mat-qbv3-independence-003
-- QBV3_SOLUTION mat-qbv3-independence-004
-- QBV3_SOLUTION mat-qbv3-independence-005
-- QBV3_SOLUTION mat-qbv3-independence-006
-- QBV3_SOLUTION mat-qbv3-independence-007
-- QBV3_SOLUTION mat-qbv3-independence-008
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-001
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-002
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-003
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-004
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-005
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-006
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-007
-- QBV3_SOLUTION mat-qbv3-bayes-theorem-008
    ('mat-qbv3-addition-rule-001', $final_mat_qbv3_addition_rule_001$B$final_mat_qbv3_addition_rule_001$, $solution_mat_qbv3_addition_rule_001$### Core reasoning

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Distinction that matters

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_addition_rule_001$, $marking_mat_qbv3_addition_rule_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_addition_rule_001$, $errors_mat_qbv3_addition_rule_001$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_addition_rule_001$),
    ('mat-qbv3-addition-rule-002', $final_mat_qbv3_addition_rule_002$The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.$final_mat_qbv3_addition_rule_002$, $solution_mat_qbv3_addition_rule_002$### Core reasoning

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Distinction that matters

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_addition_rule_002$, $marking_mat_qbv3_addition_rule_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_addition_rule_002$, $errors_mat_qbv3_addition_rule_002$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_addition_rule_002$),
    ('mat-qbv3-addition-rule-003', $final_mat_qbv3_addition_rule_003$Probability none fail is `0.99^10`, so probability at least one fails is `1-0.99^10 ≈ 0.0956`. Adding ten 0.01 probabilities would only be an upper bound/rare-event approximation, not the exact answer because multiple failures can overlap.$final_mat_qbv3_addition_rule_003$, $solution_mat_qbv3_addition_rule_003$### Worked answer

Probability none fail is `0.99^10`, so probability at least one fails is `1-0.99^10 ≈ 0.0956`. Adding ten 0.01 probabilities would only be an upper bound/rare-event approximation, not the exact answer because multiple failures can overlap.

### Why this is the correct route

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Check against a common shortcut

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_addition_rule_003$, $marking_mat_qbv3_addition_rule_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_addition_rule_003$, $errors_mat_qbv3_addition_rule_003$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_addition_rule_003$),
    ('mat-qbv3-addition-rule-004', $final_mat_qbv3_addition_rule_004$The events overlap, so simple addition double/triple counts shared outcomes. Use inclusion–exclusion or a complement/joint model. A probability above one signals that overlap was not handled.$final_mat_qbv3_addition_rule_004$, $solution_mat_qbv3_addition_rule_004$### Diagnosis

The events overlap, so simple addition double/triple counts shared outcomes. Use inclusion–exclusion or a complement/joint model. A probability above one signals that overlap was not handled.

### Statistical principle

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### What a weak answer would miss

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_addition_rule_004$, $marking_mat_qbv3_addition_rule_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_addition_rule_004$, $errors_mat_qbv3_addition_rule_004$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_addition_rule_004$),
    ('mat-qbv3-addition-rule-005', $final_mat_qbv3_addition_rule_005$Write `A∪B = A ⊔ (B\A)`, so `P(A∪B)=P(A)+P(B\A)`. Since `P(B)=P(B\A)+P(A∩B)`, substitute to get `P(A)+P(B)-P(A∩B)`. More generally, `P(∪A_i) ≤ ΣP(A_i)`.$final_mat_qbv3_addition_rule_005$, $solution_mat_qbv3_addition_rule_005$### Derivation / justification

Write `A∪B = A ⊔ (B\A)`, so `P(A∪B)=P(A)+P(B\A)`. Since `P(B)=P(B\A)+P(A∩B)`, substitute to get `P(A)+P(B)-P(A∩B)`. More generally, `P(∪A_i) ≤ ΣP(A_i)`.

### Interpretation

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Boundary of the result

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_addition_rule_005$, $marking_mat_qbv3_addition_rule_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_addition_rule_005$, $errors_mat_qbv3_addition_rule_005$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_addition_rule_005$),
    ('mat-qbv3-addition-rule-006', $final_mat_qbv3_addition_rule_006$Estimate the union with the mean of the logical expression `(A | B | C)` (R: `mean(A | B | C)`; Python: `(A|B|C).mean()`). Summing marginal proportions counts rows with multiple events more than once.$final_mat_qbv3_addition_rule_006$, $solution_mat_qbv3_addition_rule_006$### Code reasoning

Estimate the union with the mean of the logical expression `(A | B | C)` (R: `mean(A | B | C)`; Python: `(A|B|C).mean()`). Summing marginal proportions counts rows with multiple events more than once.

### Statistical interpretation

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Failure mode to avoid

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_addition_rule_006$, $marking_mat_qbv3_addition_rule_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_addition_rule_006$, $errors_mat_qbv3_addition_rule_006$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_addition_rule_006$),
    ('mat-qbv3-addition-rule-007', $final_mat_qbv3_addition_rule_007$If A_i is the event of a false rejection, `FWER=P(∪A_i)≤ΣP(A_i)`. Testing m hypotheses at α/m makes the sum ≤α. The inequality holds for any dependence structure, so independence is unnecessary.$final_mat_qbv3_addition_rule_007$, $solution_mat_qbv3_addition_rule_007$### Evaluation

If A_i is the event of a false rejection, `FWER=P(∪A_i)≤ΣP(A_i)`. Testing m hypotheses at α/m makes the sum ≤α. The inequality holds for any dependence structure, so independence is unnecessary.

### Governing principle

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Important qualification

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_addition_rule_007$, $marking_mat_qbv3_addition_rule_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_addition_rule_007$, $errors_mat_qbv3_addition_rule_007$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_addition_rule_007$),
    ('mat-qbv3-addition-rule-008', $final_mat_qbv3_addition_rule_008$Exact inclusion–exclusion requires all intersection probabilities and grows combinatorially. The union bound needs only marginals, is computationally cheap, and remains valid under arbitrary dependence. It is useful for guarantees such as multiple-testing control even when exact union probability is unavailable.$final_mat_qbv3_addition_rule_008$, $solution_mat_qbv3_addition_rule_008$### Research-level answer

Exact inclusion–exclusion requires all intersection probabilities and grows combinatorially. The union bound needs only marginals, is computationally cheap, and remains valid under arbitrary dependence. It is useful for guarantees such as multiple-testing control even when exact union probability is unavailable.

### Foundation

The addition rule calculates probability of unions while correcting for overlap. It extends to inclusion–exclusion and the union bound, which underlies Bonferroni error control.

### Contrast / limitation

Mutual exclusivity and independence are different: mutually exclusive positive-probability events cannot occur together; independent events can and satisfy product factorisation.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_addition_rule_008$, $marking_mat_qbv3_addition_rule_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_addition_rule_008$, $errors_mat_qbv3_addition_rule_008$Adding probabilities of overlapping events; confusing independence with mutual exclusivity; reporting probabilities above one; forgetting complements for 'at least one'; assuming Bonferroni requires independence. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_addition_rule_008$),
    ('mat-qbv3-multiplication-rule-001', $final_mat_qbv3_multiplication_rule_001$B$final_mat_qbv3_multiplication_rule_001$, $solution_mat_qbv3_multiplication_rule_001$### Core reasoning

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Distinction that matters

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_multiplication_rule_001$, $marking_mat_qbv3_multiplication_rule_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_multiplication_rule_001$, $errors_mat_qbv3_multiplication_rule_001$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_multiplication_rule_001$),
    ('mat-qbv3-multiplication-rule-002', $final_mat_qbv3_multiplication_rule_002$The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.$final_mat_qbv3_multiplication_rule_002$, $solution_mat_qbv3_multiplication_rule_002$### Core reasoning

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Distinction that matters

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_multiplication_rule_002$, $marking_mat_qbv3_multiplication_rule_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_multiplication_rule_002$, $errors_mat_qbv3_multiplication_rule_002$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_multiplication_rule_002$),
    ('mat-qbv3-multiplication-rule-003', $final_mat_qbv3_multiplication_rule_003$General chain rule: `P(A)P(B|A)P(C|A,B)`. Under mutual independence, the conditionals reduce to marginals, giving `P(A)P(B)P(C)`.$final_mat_qbv3_multiplication_rule_003$, $solution_mat_qbv3_multiplication_rule_003$### Worked answer

General chain rule: `P(A)P(B|A)P(C|A,B)`. Under mutual independence, the conditionals reduce to marginals, giving `P(A)P(B)P(C)`.

### Why this is the correct route

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Check against a common shortcut

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_multiplication_rule_003$, $marking_mat_qbv3_multiplication_rule_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_multiplication_rule_003$, $errors_mat_qbv3_multiplication_rule_003$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_multiplication_rule_003$),
    ('mat-qbv3-multiplication-rule-004', $final_mat_qbv3_multiplication_rule_004$The first ace changes the deck. Correct probability is `(4/52)*(3/51)=1/221≈0.00452`. Squaring 4/52 assumes replacement/independence and is too large.$final_mat_qbv3_multiplication_rule_004$, $solution_mat_qbv3_multiplication_rule_004$### Diagnosis

The first ace changes the deck. Correct probability is `(4/52)*(3/51)=1/221≈0.00452`. Squaring 4/52 assumes replacement/independence and is too large.

### Statistical principle

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### What a weak answer would miss

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_multiplication_rule_004$, $marking_mat_qbv3_multiplication_rule_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_multiplication_rule_004$, $errors_mat_qbv3_multiplication_rule_004$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_multiplication_rule_004$),
    ('mat-qbv3-multiplication-rule-005', $final_mat_qbv3_multiplication_rule_005$`P(B|A)=P(A∩B)/P(A)` for `P(A)>0`; multiply by `P(A)`. Reversing roles gives the second expression. Both equal the same intersection probability and form the algebraic basis of Bayes theorem.$final_mat_qbv3_multiplication_rule_005$, $solution_mat_qbv3_multiplication_rule_005$### Derivation / justification

`P(B|A)=P(A∩B)/P(A)` for `P(A)>0`; multiply by `P(A)`. Reversing roles gives the second expression. Both equal the same intersection probability and form the algebraic basis of Bayes theorem.

### Interpretation

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Boundary of the result

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_multiplication_rule_005$, $marking_mat_qbv3_multiplication_rule_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_multiplication_rule_005$, $errors_mat_qbv3_multiplication_rule_005$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_multiplication_rule_005$),
    ('mat-qbv3-multiplication-rule-006', $final_mat_qbv3_multiplication_rule_006$Under the first-order Markov assumption, `p(x1,...,xT)=p(x1)∏_{t=2}^T p(x_t|x_{t-1})`. The general chain rule always conditions on the full past; the Markov assumption simplifies the conditional history.$final_mat_qbv3_multiplication_rule_006$, $solution_mat_qbv3_multiplication_rule_006$### Code reasoning

Under the first-order Markov assumption, `p(x1,...,xT)=p(x1)∏_{t=2}^T p(x_t|x_{t-1})`. The general chain rule always conditions on the full past; the Markov assumption simplifies the conditional history.

### Statistical interpretation

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Failure mode to avoid

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_multiplication_rule_006$, $marking_mat_qbv3_multiplication_rule_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_multiplication_rule_006$, $errors_mat_qbv3_multiplication_rule_006$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_multiplication_rule_006$),
    ('mat-qbv3-multiplication-rule-007', $final_mat_qbv3_multiplication_rule_007$A product likelihood over rows requires an independence or conditional-independence factorisation. Clustered, longitudinal or time-series observations may have a joint likelihood that does not factor into ordinary marginals. The multiplication rule still applies, but the correct conditionals must represent dependence.$final_mat_qbv3_multiplication_rule_007$, $solution_mat_qbv3_multiplication_rule_007$### Evaluation

A product likelihood over rows requires an independence or conditional-independence factorisation. Clustered, longitudinal or time-series observations may have a joint likelihood that does not factor into ordinary marginals. The multiplication rule still applies, but the correct conditionals must represent dependence.

### Governing principle

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Important qualification

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_multiplication_rule_007$, $marking_mat_qbv3_multiplication_rule_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_multiplication_rule_007$, $errors_mat_qbv3_multiplication_rule_007$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_multiplication_rule_007$),
    ('mat-qbv3-multiplication-rule-008', $final_mat_qbv3_multiplication_rule_008$The universal chain rule can condition each variable on all predecessors. A DAG asserts that each node is conditionally independent of non-descendants given its parents, allowing factorisation `p(x)=∏ p(x_j|pa_j)`. This dramatically reduces the number/complexity of conditional distributions needed.$final_mat_qbv3_multiplication_rule_008$, $solution_mat_qbv3_multiplication_rule_008$### Research-level answer

The universal chain rule can condition each variable on all predecessors. A DAG asserts that each node is conditionally independent of non-descendants given its parents, allowing factorisation `p(x)=∏ p(x_j|pa_j)`. This dramatically reduces the number/complexity of conditional distributions needed.

### Foundation

The multiplication rule expresses joint probability as a marginal probability times a conditional probability and extends to the chain rule. Independence is a special simplification, not the general rule.

### Contrast / limitation

Without replacement, sequential events are dependent and conditional probabilities change. With independent events, conditionals equal marginals and the joint probability becomes a product of marginals.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_multiplication_rule_008$, $marking_mat_qbv3_multiplication_rule_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_multiplication_rule_008$, $errors_mat_qbv3_multiplication_rule_008$Multiplying marginals without independence; forgetting dependence after sampling without replacement; confusing chain rule identity with Markov assumptions; assuming row-wise likelihood factorisation for clustered data. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_multiplication_rule_008$),
    ('mat-qbv3-conditional-probability-001', $final_mat_qbv3_conditional_probability_001$B$final_mat_qbv3_conditional_probability_001$, $solution_mat_qbv3_conditional_probability_001$### Core reasoning

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Distinction that matters

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_conditional_probability_001$, $marking_mat_qbv3_conditional_probability_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_conditional_probability_001$, $errors_mat_qbv3_conditional_probability_001$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_conditional_probability_001$),
    ('mat-qbv3-conditional-probability-002', $final_mat_qbv3_conditional_probability_002$Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.$final_mat_qbv3_conditional_probability_002$, $solution_mat_qbv3_conditional_probability_002$### Core reasoning

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Distinction that matters

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_conditional_probability_002$, $marking_mat_qbv3_conditional_probability_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_conditional_probability_002$, $errors_mat_qbv3_conditional_probability_002$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_conditional_probability_002$),
    ('mat-qbv3-conditional-probability-003', $final_mat_qbv3_conditional_probability_003$Using multiplication, `P(D∩S)=P(D)P(S|D)=0.20*0.60=0.12`.$final_mat_qbv3_conditional_probability_003$, $solution_mat_qbv3_conditional_probability_003$### Worked answer

Using multiplication, `P(D∩S)=P(D)P(S|D)=0.20*0.60=0.12`.

### Why this is the correct route

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Check against a common shortcut

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_conditional_probability_003$, $marking_mat_qbv3_conditional_probability_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_conditional_probability_003$, $errors_mat_qbv3_conditional_probability_003$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_conditional_probability_003$),
    ('mat-qbv3-conditional-probability-004', $final_mat_qbv3_conditional_probability_004$Hospitalisation is a collider on `Exposure -> Hospitalisation <- Severity`. Conditioning/restricting to hospitalised patients opens a path between exposure and severity even if they were independent in the source population, creating selection/collider bias.$final_mat_qbv3_conditional_probability_004$, $solution_mat_qbv3_conditional_probability_004$### Diagnosis

Hospitalisation is a collider on `Exposure -> Hospitalisation <- Severity`. Conditioning/restricting to hospitalised patients opens a path between exposure and severity even if they were independent in the source population, creating selection/collider bias.

### Statistical principle

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### What a weak answer would miss

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_conditional_probability_004$, $marking_mat_qbv3_conditional_probability_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_conditional_probability_004$, $errors_mat_qbv3_conditional_probability_004$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_conditional_probability_004$),
    ('mat-qbv3-conditional-probability-005', $final_mat_qbv3_conditional_probability_005$Because the events `A∩B_j` are disjoint and their union is A, `P(A)=ΣP(A∩B_j)=ΣP(A|B_j)P(B_j)`.$final_mat_qbv3_conditional_probability_005$, $solution_mat_qbv3_conditional_probability_005$### Derivation / justification

Because the events `A∩B_j` are disjoint and their union is A, `P(A)=ΣP(A∩B_j)=ΣP(A|B_j)P(B_j)`.

### Interpretation

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Boundary of the result

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_conditional_probability_005$, $marking_mat_qbv3_conditional_probability_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_conditional_probability_005$, $errors_mat_qbv3_conditional_probability_005$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_conditional_probability_005$),
    ('mat-qbv3-conditional-probability-006', $final_mat_qbv3_conditional_probability_006$Sensitivity: among `disease==1`, mean of `positive`; denominator is diseased individuals. PPV: among `positive==1`, mean of `disease`; denominator is positive tests. Different conditioning events mean different denominators and values.$final_mat_qbv3_conditional_probability_006$, $solution_mat_qbv3_conditional_probability_006$### Code reasoning

Sensitivity: among `disease==1`, mean of `positive`; denominator is diseased individuals. PPV: among `positive==1`, mean of `disease`; denominator is positive tests. Different conditioning events mean different denominators and values.

### Statistical interpretation

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Failure mode to avoid

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_conditional_probability_006$, $marking_mat_qbv3_conditional_probability_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_conditional_probability_006$, $errors_mat_qbv3_conditional_probability_006$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_conditional_probability_006$),
    ('mat-qbv3-conditional-probability-007', $final_mat_qbv3_conditional_probability_007$Conditioning changes the probability distribution being compared. Covariate imbalance, effect modification and non-collapsibility for measures like odds/hazard ratios can all make conditional and marginal effects differ. The estimand must specify which is intended.$final_mat_qbv3_conditional_probability_007$, $solution_mat_qbv3_conditional_probability_007$### Evaluation

Conditioning changes the probability distribution being compared. Covariate imbalance, effect modification and non-collapsibility for measures like odds/hazard ratios can all make conditional and marginal effects differ. The estimand must specify which is intended.

### Governing principle

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Important qualification

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_conditional_probability_007$, $marking_mat_qbv3_conditional_probability_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_conditional_probability_007$, $errors_mat_qbv3_conditional_probability_007$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_conditional_probability_007$),
    ('mat-qbv3-conditional-probability-008', $final_mat_qbv3_conditional_probability_008$Among square-integrable functions of X, `g(X)=E(Y|X)` minimises `E[(Y-g(X))^2]`. Geometrically it is the projection of Y onto the space of functions measurable with respect to X. Regression models/approximates this conditional mean under a chosen function class.$final_mat_qbv3_conditional_probability_008$, $solution_mat_qbv3_conditional_probability_008$### Research-level answer

Among square-integrable functions of X, `g(X)=E(Y|X)` minimises `E[(Y-g(X))^2]`. Geometrically it is the projection of Y onto the space of functions measurable with respect to X. Regression models/approximates this conditional mean under a chosen function class.

### Foundation

Conditional probability renormalises the probability space after information is known. It underlies total probability, Bayes theorem, conditional expectation, regression and selection-bias reasoning.

### Contrast / limitation

`P(A|B)` and `P(B|A)` answer different questions. Conditioning can remove association, create association through colliders, or change a marginal effect into a conditional one.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_conditional_probability_008$, $marking_mat_qbv3_conditional_probability_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_conditional_probability_008$, $errors_mat_qbv3_conditional_probability_008$Reversing conditionals; interpreting sensitivity as predictive value; ignoring base rates; assuming conditioning is always beneficial; forgetting continuous conditioning needs densities/regular conditional distributions. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_conditional_probability_008$),
    ('mat-qbv3-independence-001', $final_mat_qbv3_independence_001$B$final_mat_qbv3_independence_001$, $solution_mat_qbv3_independence_001$### Core reasoning

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Distinction that matters

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_independence_001$, $marking_mat_qbv3_independence_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_independence_001$, $errors_mat_qbv3_independence_001$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_independence_001$),
    ('mat-qbv3-independence-002', $final_mat_qbv3_independence_002$Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.$final_mat_qbv3_independence_002$, $solution_mat_qbv3_independence_002$### Core reasoning

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Distinction that matters

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_independence_002$, $marking_mat_qbv3_independence_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_independence_002$, $errors_mat_qbv3_independence_002$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_independence_002$),
    ('mat-qbv3-independence-003', $final_mat_qbv3_independence_003$Intersection=`0.5*0.4=0.2`. Union=`0.5+0.4-0.2=0.7`. Conditional `P(A|B)=P(A)=0.5` by independence.$final_mat_qbv3_independence_003$, $solution_mat_qbv3_independence_003$### Worked answer

Intersection=`0.5*0.4=0.2`. Union=`0.5+0.4-0.2=0.7`. Conditional `P(A|B)=P(A)=0.5` by independence.

### Why this is the correct route

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Check against a common shortcut

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_independence_003$, $marking_mat_qbv3_independence_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_independence_003$, $errors_mat_qbv3_independence_003$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_independence_003$),
    ('mat-qbv3-independence-004', $final_mat_qbv3_independence_004$Each pair can have factorising joint distributions while the triple is constrained, e.g. `Z=X xor Y`. Mutual/joint independence requires factorisation for the entire collection, which fails because knowing two determines the third.$final_mat_qbv3_independence_004$, $solution_mat_qbv3_independence_004$### Diagnosis

Each pair can have factorising joint distributions while the triple is constrained, e.g. `Z=X xor Y`. Mutual/joint independence requires factorisation for the entire collection, which fails because knowing two determines the third.

### Statistical principle

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### What a weak answer would miss

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_independence_004$, $marking_mat_qbv3_independence_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_independence_004$, $errors_mat_qbv3_independence_004$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_independence_004$),
    ('mat-qbv3-independence-005', $final_mat_qbv3_independence_005$Independence gives `E(XY)=E(X)E(Y)` for integrable X,Y. Therefore `Cov(X,Y)=E(XY)-E(X)E(Y)=0`.$final_mat_qbv3_independence_005$, $solution_mat_qbv3_independence_005$### Derivation / justification

Independence gives `E(XY)=E(X)E(Y)` for integrable X,Y. Therefore `Cov(X,Y)=E(XY)-E(X)E(Y)=0`.

### Interpretation

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Boundary of the result

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_independence_005$, $marking_mat_qbv3_independence_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_independence_005$, $errors_mat_qbv3_independence_005$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_independence_005$),
    ('mat-qbv3-independence-006', $final_mat_qbv3_independence_006$Near-zero Pearson correlation only checks linear second-moment association. Scatterplots, mutual information, distance correlation, contingency analysis (for categorical variables), or model-based conditional checks can detect nonlinear/structured dependence.$final_mat_qbv3_independence_006$, $solution_mat_qbv3_independence_006$### Code reasoning

Near-zero Pearson correlation only checks linear second-moment association. Scatterplots, mutual information, distance correlation, contingency analysis (for categorical variables), or model-based conditional checks can detect nonlinear/structured dependence.

### Statistical interpretation

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Failure mode to avoid

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_independence_006$, $marking_mat_qbv3_independence_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_independence_006$, $errors_mat_qbv3_independence_006$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_independence_006$),
    ('mat-qbv3-independence-007', $final_mat_qbv3_independence_007$Variance of a sum/mean contains covariance terms. Positive within-cluster dependence increases sampling variance relative to iid formulas, so ignoring it can produce overly narrow CIs and inflated test statistics even if the mean estimate itself is unchanged.$final_mat_qbv3_independence_007$, $solution_mat_qbv3_independence_007$### Evaluation

Variance of a sum/mean contains covariance terms. Positive within-cluster dependence increases sampling variance relative to iid formulas, so ignoring it can produce overly narrow CIs and inflated test statistics even if the mean estimate itself is unchanged.

### Governing principle

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Important qualification

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_independence_007$, $marking_mat_qbv3_independence_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_independence_007$, $errors_mat_qbv3_independence_007$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_independence_007$),
    ('mat-qbv3-independence-008', $final_mat_qbv3_independence_008$The multivariate normal distribution is fully determined by mean and covariance. If cross-covariance blocks are zero, the joint density/characteristic function factorises, yielding independence. Outside Gaussian families, higher-order/nonlinear dependence can remain despite zero covariance.$final_mat_qbv3_independence_008$, $solution_mat_qbv3_independence_008$### Research-level answer

The multivariate normal distribution is fully determined by mean and covariance. If cross-covariance blocks are zero, the joint density/characteristic function factorises, yielding independence. Outside Gaussian families, higher-order/nonlinear dependence can remain despite zero covariance.

### Foundation

Independence is a property of the full joint distribution: joint probabilities factorise into marginals for all measurable events. Zero covariance is generally much weaker.

### Contrast / limitation

Mutual independence is stronger than pairwise independence. Conditional independence differs from marginal independence. Joint Gaussian variables are a special case where zero covariance implies independence.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_independence_008$, $marking_mat_qbv3_independence_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_independence_008$, $errors_mat_qbv3_independence_008$Equating zero correlation with independence; confusing pairwise and mutual independence; assuming mutually exclusive events are independent; ignoring conditional independence; treating repeated observations as iid because marginal distributions match. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_independence_008$),
    ('mat-qbv3-bayes-theorem-001', $final_mat_qbv3_bayes_theorem_001$C$final_mat_qbv3_bayes_theorem_001$, $solution_mat_qbv3_bayes_theorem_001$### Core reasoning

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Distinction that matters

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_bayes_theorem_001$, $marking_mat_qbv3_bayes_theorem_001$2 marks: 2 for selecting the uniquely defensible option. No partial credit in automated marking; during tutoring, require the learner to explain why at least one distractor is wrong.$marking_mat_qbv3_bayes_theorem_001$, $errors_mat_qbv3_bayes_theorem_001$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Choosing a familiar phrase without checking the exact conditioning, support, estimand or assumption in the stem.$errors_mat_qbv3_bayes_theorem_001$),
    ('mat-qbv3-bayes-theorem-002', $final_mat_qbv3_bayes_theorem_002$Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.$final_mat_qbv3_bayes_theorem_002$, $solution_mat_qbv3_bayes_theorem_002$### Core reasoning

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Distinction that matters

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

A complete answer should state the target concept precisely, distinguish it from the nearest tempting misconception, and connect the definition to what would change in an actual analysis.$solution_mat_qbv3_bayes_theorem_002$, $marking_mat_qbv3_bayes_theorem_002$4 marks: 2 for a correct definition/central principle; 1 for the key distinction from the nearest misconception; 1 for an appropriate analytical consequence or example.$marking_mat_qbv3_bayes_theorem_002$, $errors_mat_qbv3_bayes_theorem_002$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Giving a slogan without defining the statistical object or distinguishing it from the nearby misconception.$errors_mat_qbv3_bayes_theorem_002$),
    ('mat-qbv3-bayes-theorem-003', $final_mat_qbv3_bayes_theorem_003$Expected diseased=100, true positives=90. Non-diseased=9900, false positives=0.05*9900=495. PPV=`90/(90+495)=0.1538`, about 15.4%.$final_mat_qbv3_bayes_theorem_003$, $solution_mat_qbv3_bayes_theorem_003$### Worked answer

Expected diseased=100, true positives=90. Non-diseased=9900, false positives=0.05*9900=495. PPV=`90/(90+495)=0.1538`, about 15.4%.

### Why this is the correct route

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Check against a common shortcut

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

The final conclusion should preserve the scale, conditioning set, denominator, or sampling structure specified in the question rather than silently replacing it with a simpler one.$solution_mat_qbv3_bayes_theorem_003$, $marking_mat_qbv3_bayes_theorem_003$6 marks: 1 identify the relevant structure/target; 3 correct calculation or applied reasoning; 1 correct interpretation on the requested scale; 1 explicit assumption/check.$marking_mat_qbv3_bayes_theorem_003$, $errors_mat_qbv3_bayes_theorem_003$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Calculating mechanically without identifying the target quantity, denominator, dependence structure or interpretation.$errors_mat_qbv3_bayes_theorem_003$),
    ('mat-qbv3-bayes-theorem-004', $final_mat_qbv3_bayes_theorem_004$It reverses the conditioning. Sensitivity is `P(+|D)`. The desired probability is `P(D|+)`, which also depends on prevalence and specificity. In a rare disease, false positives among many disease-free people can dominate.$final_mat_qbv3_bayes_theorem_004$, $solution_mat_qbv3_bayes_theorem_004$### Diagnosis

It reverses the conditioning. Sensitivity is `P(+|D)`. The desired probability is `P(D|+)`, which also depends on prevalence and specificity. In a rare disease, false positives among many disease-free people can dominate.

### Statistical principle

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### What a weak answer would miss

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

A strong response identifies the mechanism of failure, explains the consequence for the estimand or uncertainty, and states a defensible correction or sensitivity analysis.$solution_mat_qbv3_bayes_theorem_004$, $marking_mat_qbv3_bayes_theorem_004$6 marks: 2 diagnose the statistical problem; 2 explain its inferential consequence; 1 propose a defensible remedy/alternative; 1 communicate the conclusion without overclaiming.$marking_mat_qbv3_bayes_theorem_004$, $errors_mat_qbv3_bayes_theorem_004$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Naming a problem without explaining the direction/consequence of the error or a defensible remedy.$errors_mat_qbv3_bayes_theorem_004$),
    ('mat-qbv3-bayes-theorem-005', $final_mat_qbv3_bayes_theorem_005$`P(A∩B)=P(B|A)P(A)=P(A|B)P(B)`, so `P(A|B)=P(B|A)P(A)/P(B)`. For hypotheses H1,H0, posterior odds = prior odds × likelihood ratio `P(data|H1)/P(data|H0)`.$final_mat_qbv3_bayes_theorem_005$, $solution_mat_qbv3_bayes_theorem_005$### Derivation / justification

`P(A∩B)=P(B|A)P(A)=P(A|B)P(B)`, so `P(A|B)=P(B|A)P(A)/P(B)`. For hypotheses H1,H0, posterior odds = prior odds × likelihood ratio `P(data|H1)/P(data|H0)`.

### Interpretation

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Boundary of the result

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

Credit should be awarded for the logical route, not only the final formula: assumptions, algebra/probability steps, and the conclusion all need to be connected.$solution_mat_qbv3_bayes_theorem_005$, $marking_mat_qbv3_bayes_theorem_005$8 marks: 2 state assumptions/starting definition; 4 logically valid derivation or formal justification; 1 interpret the result; 1 identify a condition under which the result changes or fails.$marking_mat_qbv3_bayes_theorem_005$, $errors_mat_qbv3_bayes_theorem_005$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Quoting the final formula without deriving it from assumptions/definitions, or using a result outside its conditions.$errors_mat_qbv3_bayes_theorem_005$),
    ('mat-qbv3-bayes-theorem-006', $final_mat_qbv3_bayes_theorem_006$Posterior is `Beta(2+8, 2+2)=Beta(10,4)`. Posterior mean is `10/14≈0.7143`. R could use `dbeta/qbeta`; Python `scipy.stats.beta(a=10,b=4)`. The posterior combines prior pseudo-counts with data.$final_mat_qbv3_bayes_theorem_006$, $solution_mat_qbv3_bayes_theorem_006$### Code reasoning

Posterior is `Beta(2+8, 2+2)=Beta(10,4)`. Posterior mean is `10/14≈0.7143`. R could use `dbeta/qbeta`; Python `scipy.stats.beta(a=10,b=4)`. The posterior combines prior pseudo-counts with data.

### Statistical interpretation

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Failure mode to avoid

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

The code is only correct if its data structure and defaults match the scientific object. A good answer therefore explains both what the code computes and why that computation answers the stated question.$solution_mat_qbv3_bayes_theorem_006$, $marking_mat_qbv3_bayes_theorem_006$8 marks: 2 identify what the code does; 2 identify the statistical assumption/default; 2 give a correct correction or verification step; 2 interpret the resulting output rather than stopping at syntax.$marking_mat_qbv3_bayes_theorem_006$, $errors_mat_qbv3_bayes_theorem_006$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Treating syntactically valid code as statistically valid without checking data structure, defaults and interpretation.$errors_mat_qbv3_bayes_theorem_006$),
    ('mat-qbv3-bayes-theorem-007', $final_mat_qbv3_bayes_theorem_007$A Bayesian credible interval contains 95% posterior probability conditional on prior and likelihood. A frequentist CI is a random procedure calibrated to cover the fixed parameter in 95% of repeated samples under the model. Numerical intervals may be similar but interpretations differ.$final_mat_qbv3_bayes_theorem_007$, $solution_mat_qbv3_bayes_theorem_007$### Evaluation

A Bayesian credible interval contains 95% posterior probability conditional on prior and likelihood. A frequentist CI is a random procedure calibrated to cover the fixed parameter in 95% of repeated samples under the model. Numerical intervals may be similar but interpretations differ.

### Governing principle

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Important qualification

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

The strongest answers separate mathematical validity, modelling assumptions and scientific interpretation rather than treating a software output or threshold as self-interpreting.$solution_mat_qbv3_bayes_theorem_007$, $marking_mat_qbv3_bayes_theorem_007$10 marks: 3 identify the claim's valid component; 3 identify the hidden assumption or error; 2 propose a better analysis/reporting approach; 2 give a balanced scientific conclusion.$marking_mat_qbv3_bayes_theorem_007$, $errors_mat_qbv3_bayes_theorem_007$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Using significance or software output as the conclusion instead of evaluating assumptions, magnitude and uncertainty.$errors_mat_qbv3_bayes_theorem_007$),
    ('mat-qbv3-bayes-theorem-008', $final_mat_qbv3_bayes_theorem_008$The prior predictive `p(y)=∫p(y|θ)π(θ)dθ` checks whether the combined prior/model generates plausible datasets before fitting. Bayes updates uncertainty within the specified model; if the likelihood encodes a confounded observational comparison, the posterior can concentrate around a biased causal quantity. Identification assumptions remain necessary.$final_mat_qbv3_bayes_theorem_008$, $solution_mat_qbv3_bayes_theorem_008$### Research-level answer

The prior predictive `p(y)=∫p(y|θ)π(θ)dθ` checks whether the combined prior/model generates plausible datasets before fitting. Bayes updates uncertainty within the specified model; if the likelihood encodes a confounded observational comparison, the posterior can concentrate around a biased causal quantity. Identification assumptions remain necessary.

### Foundation

Bayes theorem combines prior/base-rate information with likelihood evidence to update conditional probabilities or parameter distributions. Posterior probability is distinct from a frequentist p-value.

### Contrast / limitation

Sensitivity `P(+|D)` is not positive predictive value `P(D|+)`. Posterior odds equal prior odds times a likelihood ratio; low base rates can dominate apparently accurate tests.

A distinction-level answer should connect the elementary object to its broader likelihood, asymptotic, robust, causal or multivariate role where relevant, and should state which assumptions are doing the inferential work.$solution_mat_qbv3_bayes_theorem_008$, $marking_mat_qbv3_bayes_theorem_008$12 marks: 3 formal statement of the advanced connection; 4 mathematically/statistically correct development; 3 limitation/identification or robustness discussion; 2 synthesis with the foundational concept.$marking_mat_qbv3_bayes_theorem_008$, $errors_mat_qbv3_bayes_theorem_008$Reversing conditionals; ignoring prevalence; interpreting p-values as posterior null probabilities; treating priors as irrelevant; assuming Bayesian analysis automatically solves causal confounding or model misspecification. Using advanced terminology without stating the mathematical/statistical connection, assumptions and limitation.$errors_mat_qbv3_bayes_theorem_008$)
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
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
    );

  select count(*) into v_concepts
  from public.academic_question_concepts aqc
  join public.academic_questions q on q.id = aqc.question_id
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and aqc.is_primary
    and (
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
    );

  select count(*) into v_objectives
  from public.academic_question_objectives aqo
  join public.academic_questions q on q.id = aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
    );

  select count(*) into v_options
  from public.academic_question_options o
  join public.academic_questions q on q.id = o.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
    );

  select count(*) into v_hints
  from public.academic_question_hints h
  join public.academic_questions q on q.id = h.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
    );

  select count(*) into v_solutions
  from public.academic_question_solutions s
  join public.academic_questions q on q.id = s.question_id
  join public.academic_question_concepts aqc on aqc.question_id = q.id and aqc.is_primary
  join public.academic_concepts c on c.id = aqc.concept_id
  where q.slug like 'mat-qbv3-%'
    and (
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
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
        (c.slug = 'addition-rule' or c.name = 'Addition Rule')
        or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
        or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
        or (c.slug = 'independence' or c.name = 'Statistical Independence')
        or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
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
      (c.slug = 'addition-rule' or c.name = 'Addition Rule')
      or (c.slug = 'multiplication-rule' or c.name = 'Multiplication Rule')
      or (c.slug = 'conditional-probability' or c.name = 'Conditional Probability')
      or (c.slug = 'independence' or c.name = 'Statistical Independence')
      or (c.slug = 'bayes-theorem' or c.name = 'Bayes Theorem')
    )
    and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean, false) = false;

  if v_questions <> 40 then raise exception 'MAT QB v3: expected 40 questions, found %', v_questions; end if;
  if v_concepts <> 40 then raise exception 'MAT QB v3: expected 40 concept mappings, found %', v_concepts; end if;
  if v_objectives <> 40 then raise exception 'MAT QB v3: expected 40 objective mappings, found %', v_objectives; end if;
  if v_options <> 20 then raise exception 'MAT QB v3: expected 20 options, found %', v_options; end if;
  if v_hints <> 80 then raise exception 'MAT QB v3: expected 80 hints, found %', v_hints; end if;
  if v_solutions <> 40 then raise exception 'MAT QB v3: expected 40 solutions, found %', v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT QB v3: % malformed multiple-choice questions', v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT QB v3: % questions fail the existing academic quality gate', v_not_ready; end if;
end
$verify$;

commit;
