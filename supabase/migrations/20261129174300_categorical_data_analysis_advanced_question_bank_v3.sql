begin;

-- MAT ADVANCED QUESTION BANK V3 — CATEGORICAL DATA ANALYSIS
-- Adds new draft questions only. Existing questions, objectives and earlier QB v3 rows are preserved.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Two-Way Contingency Table (two-way-contingency-table) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Two-Way Contingency Table (two-way-contingency-table)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Chi-Square Test of Independence (chi-square-independence) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Chi-Square Test of Independence (chi-square-independence)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'odds' or c.name = 'Odds';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Odds (odds) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'odds' or c.name = 'Odds';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Odds (odds)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'odds-ratio' or c.name = 'Odds Ratio';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Odds Ratio (odds-ratio) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'odds-ratio' or c.name = 'Odds Ratio';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Odds Ratio (odds-ratio)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Logistic Regression Coefficient (logistic-regression-coefficient) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Logistic Regression Coefficient (logistic-regression-coefficient)'; end if;

end
$preflight$;

-- QUESTIONS
insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-001
  ('mat-qbadv3-two-way-contingency-table-001', $title_mat_qbadv3_two_way_contingency_table_001$Two-Way Contingency Table · Misconception check$title_mat_qbadv3_two_way_contingency_table_001$, $prompt_mat_qbadv3_two_way_contingency_table_001$**Two-Way Contingency Table** — Which statement is correct?$prompt_mat_qbadv3_two_way_contingency_table_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_two_way_contingency_table_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_001$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-002
  ('mat-qbadv3-two-way-contingency-table-002', $title_mat_qbadv3_two_way_contingency_table_002$Two-Way Contingency Table · Conceptual distinction$title_mat_qbadv3_two_way_contingency_table_002$, $prompt_mat_qbadv3_two_way_contingency_table_002$**Two-Way Contingency Table** — Explain the central meaning of **Two-Way Contingency Table** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_two_way_contingency_table_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_two_way_contingency_table_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_002$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-003
  ('mat-qbadv3-two-way-contingency-table-003', $title_mat_qbadv3_two_way_contingency_table_003$Two-Way Contingency Table · Applied problem$title_mat_qbadv3_two_way_contingency_table_003$, $prompt_mat_qbadv3_two_way_contingency_table_003$**Two-Way Contingency Table** — For table exposed: 30 diseased,70 not; unexposed:10 diseased,90 not. Compute risks and risk ratio.$prompt_mat_qbadv3_two_way_contingency_table_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_two_way_contingency_table_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_003$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-004
  ('mat-qbadv3-two-way-contingency-table-004', $title_mat_qbadv3_two_way_contingency_table_004$Two-Way Contingency Table · Diagnose the analysis$title_mat_qbadv3_two_way_contingency_table_004$, $prompt_mat_qbadv3_two_way_contingency_table_004$**Two-Way Contingency Table** — A stratified dataset shows positive association in every stratum but negative marginal association. Explain.$prompt_mat_qbadv3_two_way_contingency_table_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_two_way_contingency_table_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_004$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-005
  ('mat-qbadv3-two-way-contingency-table-005', $title_mat_qbadv3_two_way_contingency_table_005$Two-Way Contingency Table · Derivation and justification$title_mat_qbadv3_two_way_contingency_table_005$, $prompt_mat_qbadv3_two_way_contingency_table_005$**Two-Way Contingency Table** — Derive expected counts under independence E_ij=(row total_i)(column total_j)/N.$prompt_mat_qbadv3_two_way_contingency_table_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_two_way_contingency_table_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_005$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-006
  ('mat-qbadv3-two-way-contingency-table-006', $title_mat_qbadv3_two_way_contingency_table_006$Two-Way Contingency Table · Code and computation$title_mat_qbadv3_two_way_contingency_table_006$, $prompt_mat_qbadv3_two_way_contingency_table_006$**Two-Way Contingency Table** — Give code to produce counts, row proportions, column proportions and standardised residuals.$prompt_mat_qbadv3_two_way_contingency_table_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_two_way_contingency_table_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_006$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-007
  ('mat-qbadv3-two-way-contingency-table-007', $title_mat_qbadv3_two_way_contingency_table_007$Two-Way Contingency Table · Critical evaluation$title_mat_qbadv3_two_way_contingency_table_007$, $prompt_mat_qbadv3_two_way_contingency_table_007$**Two-Way Contingency Table** — Evaluate reporting only a chi-square p-value for a 2x2 clinical table.$prompt_mat_qbadv3_two_way_contingency_table_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_two_way_contingency_table_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_007$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-008
  ('mat-qbadv3-two-way-contingency-table-008', $title_mat_qbadv3_two_way_contingency_table_008$Two-Way Contingency Table · MSc/research extension$title_mat_qbadv3_two_way_contingency_table_008$, $prompt_mat_qbadv3_two_way_contingency_table_008$**Two-Way Contingency Table** — Explain multinomial/product-multinomial/Poisson sampling views and their connection to log-linear models.$prompt_mat_qbadv3_two_way_contingency_table_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_two_way_contingency_table_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_008$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-009
  ('mat-qbadv3-two-way-contingency-table-009', $title_mat_qbadv3_two_way_contingency_table_009$Two-Way Contingency Table · Advanced topic · cell residuals$title_mat_qbadv3_two_way_contingency_table_009$, $prompt_mat_qbadv3_two_way_contingency_table_009$**Two-Way Contingency Table** — Advanced integration: explain **cell residuals** in the context of **Two-Way Contingency Table**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_two_way_contingency_table_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_two_way_contingency_table_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_009$),
-- QBADV3_QUESTION mat-qbadv3-two-way-contingency-table-010
  ('mat-qbadv3-two-way-contingency-table-010', $title_mat_qbadv3_two_way_contingency_table_010$Two-Way Contingency Table · Advanced topic · effect measure choice$title_mat_qbadv3_two_way_contingency_table_010$, $prompt_mat_qbadv3_two_way_contingency_table_010$**Two-Way Contingency Table** — Methods decision: a researcher is using **Two-Way Contingency Table**. Explain how **effect measure choice** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_two_way_contingency_table_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_two_way_contingency_table_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_two_way_contingency_table_010$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-001
  ('mat-qbadv3-chi-square-independence-001', $title_mat_qbadv3_chi_square_independence_001$Chi-Square Test of Independence · Misconception check$title_mat_qbadv3_chi_square_independence_001$, $prompt_mat_qbadv3_chi_square_independence_001$**Chi-Square Test of Independence** — Which formula is Pearson chi-square?$prompt_mat_qbadv3_chi_square_independence_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_chi_square_independence_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_001$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-002
  ('mat-qbadv3-chi-square-independence-002', $title_mat_qbadv3_chi_square_independence_002$Chi-Square Test of Independence · Conceptual distinction$title_mat_qbadv3_chi_square_independence_002$, $prompt_mat_qbadv3_chi_square_independence_002$**Chi-Square Test of Independence** — Explain the central meaning of **Chi-Square Test of Independence** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_chi_square_independence_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_chi_square_independence_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_002$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-003
  ('mat-qbadv3-chi-square-independence-003', $title_mat_qbadv3_chi_square_independence_003$Chi-Square Test of Independence · Applied problem$title_mat_qbadv3_chi_square_independence_003$, $prompt_mat_qbadv3_chi_square_independence_003$**Chi-Square Test of Independence** — Observed 2x2 table [[30,70],[10,90]]. Compute expected diseased count in exposed row when row totals are 100,100 and diseased total is 40.$prompt_mat_qbadv3_chi_square_independence_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_chi_square_independence_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_003$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-004
  ('mat-qbadv3-chi-square-independence-004', $title_mat_qbadv3_chi_square_independence_004$Chi-Square Test of Independence · Diagnose the analysis$title_mat_qbadv3_chi_square_independence_004$, $prompt_mat_qbadv3_chi_square_independence_004$**Chi-Square Test of Independence** — Several expected counts are below 1 in a 4x5 table. The analyst quotes the asymptotic p-value to four decimals. Evaluate.$prompt_mat_qbadv3_chi_square_independence_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_chi_square_independence_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_004$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-005
  ('mat-qbadv3-chi-square-independence-005', $title_mat_qbadv3_chi_square_independence_005$Chi-Square Test of Independence · Derivation and justification$title_mat_qbadv3_chi_square_independence_005$, $prompt_mat_qbadv3_chi_square_independence_005$**Chi-Square Test of Independence** — Derive df=(r-1)(c-1) by counting free cell probabilities after fixed row/column constraints.$prompt_mat_qbadv3_chi_square_independence_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_chi_square_independence_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_005$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-006
  ('mat-qbadv3-chi-square-independence-006', $title_mat_qbadv3_chi_square_independence_006$Chi-Square Test of Independence · Code and computation$title_mat_qbadv3_chi_square_independence_006$, $prompt_mat_qbadv3_chi_square_independence_006$**Chi-Square Test of Independence** — Give code for Pearson chi-square and inspect expected counts and residuals.$prompt_mat_qbadv3_chi_square_independence_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_chi_square_independence_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_006$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-007
  ('mat-qbadv3-chi-square-independence-007', $title_mat_qbadv3_chi_square_independence_007$Chi-Square Test of Independence · Critical evaluation$title_mat_qbadv3_chi_square_independence_007$, $prompt_mat_qbadv3_chi_square_independence_007$**Chi-Square Test of Independence** — Evaluate using chi-square significance as a measure of strength of association.$prompt_mat_qbadv3_chi_square_independence_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_chi_square_independence_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_007$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-008
  ('mat-qbadv3-chi-square-independence-008', $title_mat_qbadv3_chi_square_independence_008$Chi-Square Test of Independence · MSc/research extension$title_mat_qbadv3_chi_square_independence_008$, $prompt_mat_qbadv3_chi_square_independence_008$**Chi-Square Test of Independence** — Explain Pearson X² versus likelihood-ratio G² and their asymptotic relationship.$prompt_mat_qbadv3_chi_square_independence_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_chi_square_independence_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_008$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-009
  ('mat-qbadv3-chi-square-independence-009', $title_mat_qbadv3_chi_square_independence_009$Chi-Square Test of Independence · Advanced topic · Cramer V$title_mat_qbadv3_chi_square_independence_009$, $prompt_mat_qbadv3_chi_square_independence_009$**Chi-Square Test of Independence** — Advanced integration: explain **Cramer V** in the context of **Chi-Square Test of Independence**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_chi_square_independence_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_chi_square_independence_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_009$),
-- QBADV3_QUESTION mat-qbadv3-chi-square-independence-010
  ('mat-qbadv3-chi-square-independence-010', $title_mat_qbadv3_chi_square_independence_010$Chi-Square Test of Independence · Advanced topic · exact conditional tests$title_mat_qbadv3_chi_square_independence_010$, $prompt_mat_qbadv3_chi_square_independence_010$**Chi-Square Test of Independence** — Methods decision: a researcher is using **Chi-Square Test of Independence**. Explain how **exact conditional tests** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_chi_square_independence_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_chi_square_independence_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_chi_square_independence_010$),
-- QBADV3_QUESTION mat-qbadv3-odds-001
  ('mat-qbadv3-odds-001', $title_mat_qbadv3_odds_001$Odds · Misconception check$title_mat_qbadv3_odds_001$, $prompt_mat_qbadv3_odds_001$**Odds** — If probability is 0.2, what are the odds?$prompt_mat_qbadv3_odds_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_odds_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_001$),
-- QBADV3_QUESTION mat-qbadv3-odds-002
  ('mat-qbadv3-odds-002', $title_mat_qbadv3_odds_002$Odds · Conceptual distinction$title_mat_qbadv3_odds_002$, $prompt_mat_qbadv3_odds_002$**Odds** — Explain the central meaning of **Odds** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_odds_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_odds_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_002$),
-- QBADV3_QUESTION mat-qbadv3-odds-003
  ('mat-qbadv3-odds-003', $title_mat_qbadv3_odds_003$Odds · Applied problem$title_mat_qbadv3_odds_003$, $prompt_mat_qbadv3_odds_003$**Odds** — Convert odds 4 to probability.$prompt_mat_qbadv3_odds_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_odds_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_003$),
-- QBADV3_QUESTION mat-qbadv3-odds-004
  ('mat-qbadv3-odds-004', $title_mat_qbadv3_odds_004$Odds · Diagnose the analysis$title_mat_qbadv3_odds_004$, $prompt_mat_qbadv3_odds_004$**Odds** — A clinician says “odds of 2 means a 200% chance.” Correct the statement.$prompt_mat_qbadv3_odds_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_odds_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_004$),
-- QBADV3_QUESTION mat-qbadv3-odds-005
  ('mat-qbadv3-odds-005', $title_mat_qbadv3_odds_005$Odds · Derivation and justification$title_mat_qbadv3_odds_005$, $prompt_mat_qbadv3_odds_005$**Odds** — Derive the inverse-logit p=e^η/(1+e^η) from η=log[p/(1-p)].$prompt_mat_qbadv3_odds_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_odds_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_005$),
-- QBADV3_QUESTION mat-qbadv3-odds-006
  ('mat-qbadv3-odds-006', $title_mat_qbadv3_odds_006$Odds · Code and computation$title_mat_qbadv3_odds_006$, $prompt_mat_qbadv3_odds_006$**Odds** — Give code to convert vectors of probabilities to odds/log-odds safely near boundaries.$prompt_mat_qbadv3_odds_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_odds_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_006$),
-- QBADV3_QUESTION mat-qbadv3-odds-007
  ('mat-qbadv3-odds-007', $title_mat_qbadv3_odds_007$Odds · Critical evaluation$title_mat_qbadv3_odds_007$, $prompt_mat_qbadv3_odds_007$**Odds** — Evaluate using odds rather than risks in public communication.$prompt_mat_qbadv3_odds_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_odds_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_007$),
-- QBADV3_QUESTION mat-qbadv3-odds-008
  ('mat-qbadv3-odds-008', $title_mat_qbadv3_odds_008$Odds · MSc/research extension$title_mat_qbadv3_odds_008$, $prompt_mat_qbadv3_odds_008$**Odds** — Explain why log-odds provide a convenient unconstrained linear predictor scale.$prompt_mat_qbadv3_odds_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_odds_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_008$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-001
  ('mat-qbadv3-odds-ratio-001', $title_mat_qbadv3_odds_ratio_001$Odds Ratio · Misconception check$title_mat_qbadv3_odds_ratio_001$, $prompt_mat_qbadv3_odds_ratio_001$**Odds Ratio** — In a 2x2 table with cells a,b,c,d, which is the cross-product odds ratio?$prompt_mat_qbadv3_odds_ratio_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_odds_ratio_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_001$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-002
  ('mat-qbadv3-odds-ratio-002', $title_mat_qbadv3_odds_ratio_002$Odds Ratio · Conceptual distinction$title_mat_qbadv3_odds_ratio_002$, $prompt_mat_qbadv3_odds_ratio_002$**Odds Ratio** — Explain the central meaning of **Odds Ratio** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_odds_ratio_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_odds_ratio_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_002$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-003
  ('mat-qbadv3-odds-ratio-003', $title_mat_qbadv3_odds_ratio_003$Odds Ratio · Applied problem$title_mat_qbadv3_odds_ratio_003$, $prompt_mat_qbadv3_odds_ratio_003$**Odds Ratio** — Using exposed 30/70 and unexposed 10/90, compute OR.$prompt_mat_qbadv3_odds_ratio_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_odds_ratio_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_003$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-004
  ('mat-qbadv3-odds-ratio-004', $title_mat_qbadv3_odds_ratio_004$Odds Ratio · Diagnose the analysis$title_mat_qbadv3_odds_ratio_004$, $prompt_mat_qbadv3_odds_ratio_004$**Odds Ratio** — Outcome risk is 40% vs 20%; OR=2.67 while RR=2. Explain why.$prompt_mat_qbadv3_odds_ratio_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_odds_ratio_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_004$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-005
  ('mat-qbadv3-odds-ratio-005', $title_mat_qbadv3_odds_ratio_005$Odds Ratio · Derivation and justification$title_mat_qbadv3_odds_ratio_005$, $prompt_mat_qbadv3_odds_ratio_005$**Odds Ratio** — Derive log(OR) large-sample SE sqrt(1/a+1/b+1/c+1/d) under independent multinomial/Poisson-type cell approximations.$prompt_mat_qbadv3_odds_ratio_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_odds_ratio_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_005$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-006
  ('mat-qbadv3-odds-ratio-006', $title_mat_qbadv3_odds_ratio_006$Odds Ratio · Code and computation$title_mat_qbadv3_odds_ratio_006$, $prompt_mat_qbadv3_odds_ratio_006$**Odds Ratio** — Give code to estimate OR and CI, including what happens with a zero cell.$prompt_mat_qbadv3_odds_ratio_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_odds_ratio_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_006$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-007
  ('mat-qbadv3-odds-ratio-007', $title_mat_qbadv3_odds_ratio_007$Odds Ratio · Critical evaluation$title_mat_qbadv3_odds_ratio_007$, $prompt_mat_qbadv3_odds_ratio_007$**Odds Ratio** — Evaluate interpreting an adjusted logistic-regression OR as the marginal causal RR.$prompt_mat_qbadv3_odds_ratio_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_odds_ratio_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_007$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-008
  ('mat-qbadv3-odds-ratio-008', $title_mat_qbadv3_odds_ratio_008$Odds Ratio · MSc/research extension$title_mat_qbadv3_odds_ratio_008$, $prompt_mat_qbadv3_odds_ratio_008$**Odds Ratio** — Explain non-collapsibility of the OR and distinguish it from confounding.$prompt_mat_qbadv3_odds_ratio_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_odds_ratio_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_008$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-009
  ('mat-qbadv3-odds-ratio-009', $title_mat_qbadv3_odds_ratio_009$Odds Ratio · Advanced topic · case-control studies$title_mat_qbadv3_odds_ratio_009$, $prompt_mat_qbadv3_odds_ratio_009$**Odds Ratio** — Advanced integration: explain **case-control studies** in the context of **Odds Ratio**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_odds_ratio_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_odds_ratio_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_009$),
-- QBADV3_QUESTION mat-qbadv3-odds-ratio-010
  ('mat-qbadv3-odds-ratio-010', $title_mat_qbadv3_odds_ratio_010$Odds Ratio · Advanced topic · interaction on odds scale$title_mat_qbadv3_odds_ratio_010$, $prompt_mat_qbadv3_odds_ratio_010$**Odds Ratio** — Methods decision: a researcher is using **Odds Ratio**. Explain how **interaction on odds scale** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_odds_ratio_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_odds_ratio_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_odds_ratio_010$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-001
  ('mat-qbadv3-logistic-regression-coefficient-001', $title_mat_qbadv3_logistic_regression_coefficient_001$Logistic Regression Coefficient · Misconception check$title_mat_qbadv3_logistic_regression_coefficient_001$, $prompt_mat_qbadv3_logistic_regression_coefficient_001$**Logistic Regression Coefficient** — If β=log(2), what does exp(β) represent?$prompt_mat_qbadv3_logistic_regression_coefficient_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_001$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-002
  ('mat-qbadv3-logistic-regression-coefficient-002', $title_mat_qbadv3_logistic_regression_coefficient_002$Logistic Regression Coefficient · Conceptual distinction$title_mat_qbadv3_logistic_regression_coefficient_002$, $prompt_mat_qbadv3_logistic_regression_coefficient_002$**Logistic Regression Coefficient** — Explain the central meaning of **Logistic Regression Coefficient** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_logistic_regression_coefficient_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_002$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-003
  ('mat-qbadv3-logistic-regression-coefficient-003', $title_mat_qbadv3_logistic_regression_coefficient_003$Logistic Regression Coefficient · Applied problem$title_mat_qbadv3_logistic_regression_coefficient_003$, $prompt_mat_qbadv3_logistic_regression_coefficient_003$**Logistic Regression Coefficient** — If intercept=-2 and slope=0.5, compute predicted probability at x=4.$prompt_mat_qbadv3_logistic_regression_coefficient_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_003$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-004
  ('mat-qbadv3-logistic-regression-coefficient-004', $title_mat_qbadv3_logistic_regression_coefficient_004$Logistic Regression Coefficient · Diagnose the analysis$title_mat_qbadv3_logistic_regression_coefficient_004$, $prompt_mat_qbadv3_logistic_regression_coefficient_004$**Logistic Regression Coefficient** — A logistic coefficient for age is 0.04. The report says probability rises by 4 percentage points per year. Diagnose.$prompt_mat_qbadv3_logistic_regression_coefficient_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_004$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-005
  ('mat-qbadv3-logistic-regression-coefficient-005', $title_mat_qbadv3_logistic_regression_coefficient_005$Logistic Regression Coefficient · Derivation and justification$title_mat_qbadv3_logistic_regression_coefficient_005$, $prompt_mat_qbadv3_logistic_regression_coefficient_005$**Logistic Regression Coefficient** — Derive the Bernoulli log-likelihood score for logistic regression and show the score equations X^T(y-p)=0.$prompt_mat_qbadv3_logistic_regression_coefficient_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_005$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-006
  ('mat-qbadv3-logistic-regression-coefficient-006', $title_mat_qbadv3_logistic_regression_coefficient_006$Logistic Regression Coefficient · Code and computation$title_mat_qbadv3_logistic_regression_coefficient_006$, $prompt_mat_qbadv3_logistic_regression_coefficient_006$**Logistic Regression Coefficient** — Give code to fit logistic regression, obtain predicted probabilities, and compute an average marginal risk difference for binary treatment.$prompt_mat_qbadv3_logistic_regression_coefficient_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_006$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-007
  ('mat-qbadv3-logistic-regression-coefficient-007', $title_mat_qbadv3_logistic_regression_coefficient_007$Logistic Regression Coefficient · Critical evaluation$title_mat_qbadv3_logistic_regression_coefficient_007$, $prompt_mat_qbadv3_logistic_regression_coefficient_007$**Logistic Regression Coefficient** — Evaluate an odds ratio of 3 when outcome prevalence is 60%.$prompt_mat_qbadv3_logistic_regression_coefficient_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_007$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-008
  ('mat-qbadv3-logistic-regression-coefficient-008', $title_mat_qbadv3_logistic_regression_coefficient_008$Logistic Regression Coefficient · MSc/research extension$title_mat_qbadv3_logistic_regression_coefficient_008$, $prompt_mat_qbadv3_logistic_regression_coefficient_008$**Logistic Regression Coefficient** — Explain separation, penalised likelihood, and why standard MLE can diverge.$prompt_mat_qbadv3_logistic_regression_coefficient_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_008$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-009
  ('mat-qbadv3-logistic-regression-coefficient-009', $title_mat_qbadv3_logistic_regression_coefficient_009$Logistic Regression Coefficient · Advanced topic · likelihood-ratio/Wald/score inference$title_mat_qbadv3_logistic_regression_coefficient_009$, $prompt_mat_qbadv3_logistic_regression_coefficient_009$**Logistic Regression Coefficient** — Advanced integration: explain **likelihood-ratio/Wald/score inference** in the context of **Logistic Regression Coefficient**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_logistic_regression_coefficient_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_009$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-010
  ('mat-qbadv3-logistic-regression-coefficient-010', $title_mat_qbadv3_logistic_regression_coefficient_010$Logistic Regression Coefficient · Advanced topic · splines$title_mat_qbadv3_logistic_regression_coefficient_010$, $prompt_mat_qbadv3_logistic_regression_coefficient_010$**Logistic Regression Coefficient** — Methods decision: a researcher is using **Logistic Regression Coefficient**. Explain how **splines** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_logistic_regression_coefficient_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_010$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-011
  ('mat-qbadv3-logistic-regression-coefficient-011', $title_mat_qbadv3_logistic_regression_coefficient_011$Logistic Regression Coefficient · Advanced topic · calibration$title_mat_qbadv3_logistic_regression_coefficient_011$, $prompt_mat_qbadv3_logistic_regression_coefficient_011$**Logistic Regression Coefficient** — Design a computational or simulation check for **calibration** within **Logistic Regression Coefficient**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_logistic_regression_coefficient_011$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_011$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_011$),
-- QBADV3_QUESTION mat-qbadv3-logistic-regression-coefficient-012
  ('mat-qbadv3-logistic-regression-coefficient-012', $title_mat_qbadv3_logistic_regression_coefficient_012$Logistic Regression Coefficient · Advanced topic · case-control intercept$title_mat_qbadv3_logistic_regression_coefficient_012$, $prompt_mat_qbadv3_logistic_regression_coefficient_012$**Logistic Regression Coefficient** — Advanced integration: explain **case-control intercept** in the context of **Logistic Regression Coefficient**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_logistic_regression_coefficient_012$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_logistic_regression_coefficient_012$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_logistic_regression_coefficient_012$)
on conflict (slug) do nothing;

-- PRIMARY CONCEPT MAPPINGS
with mappings(question_slug, concept_slug, concept_name) as (
  values
    ('mat-qbadv3-two-way-contingency-table-001', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-002', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-003', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-004', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-005', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-006', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-007', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-008', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-009', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-two-way-contingency-table-010', 'two-way-contingency-table', 'Two-Way Contingency Table'),
    ('mat-qbadv3-chi-square-independence-001', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-002', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-003', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-004', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-005', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-006', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-007', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-008', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-009', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-chi-square-independence-010', 'chi-square-independence', 'Chi-Square Test of Independence'),
    ('mat-qbadv3-odds-001', 'odds', 'Odds'),
    ('mat-qbadv3-odds-002', 'odds', 'Odds'),
    ('mat-qbadv3-odds-003', 'odds', 'Odds'),
    ('mat-qbadv3-odds-004', 'odds', 'Odds'),
    ('mat-qbadv3-odds-005', 'odds', 'Odds'),
    ('mat-qbadv3-odds-006', 'odds', 'Odds'),
    ('mat-qbadv3-odds-007', 'odds', 'Odds'),
    ('mat-qbadv3-odds-008', 'odds', 'Odds'),
    ('mat-qbadv3-odds-ratio-001', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-002', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-003', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-004', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-005', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-006', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-007', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-008', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-009', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-odds-ratio-010', 'odds-ratio', 'Odds Ratio'),
    ('mat-qbadv3-logistic-regression-coefficient-001', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-002', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-003', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-004', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-005', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-006', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-007', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-008', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-009', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-010', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-011', 'logistic-regression-coefficient', 'Logistic Regression Coefficient'),
    ('mat-qbadv3-logistic-regression-coefficient-012', 'logistic-regression-coefficient', 'Logistic Regression Coefficient')
)
insert into public.academic_question_concepts (
  question_id, concept_id, is_primary, sort_order
)
select q.id, c.id, true, 0
from mappings m
join public.academic_questions q on q.slug = m.question_slug
join public.academic_concepts c on c.slug = m.concept_slug or c.name = m.concept_name
on conflict do nothing;

-- OBJECTIVE MAPPINGS
with mappings(question_slug, concept_slug, concept_name, preferred_type) as (
  values
    ('mat-qbadv3-two-way-contingency-table-001', 'two-way-contingency-table', 'Two-Way Contingency Table', 'understand'),
    ('mat-qbadv3-two-way-contingency-table-002', 'two-way-contingency-table', 'Two-Way Contingency Table', 'understand'),
    ('mat-qbadv3-two-way-contingency-table-003', 'two-way-contingency-table', 'Two-Way Contingency Table', 'apply'),
    ('mat-qbadv3-two-way-contingency-table-004', 'two-way-contingency-table', 'Two-Way Contingency Table', 'analyse'),
    ('mat-qbadv3-two-way-contingency-table-005', 'two-way-contingency-table', 'Two-Way Contingency Table', 'analyse'),
    ('mat-qbadv3-two-way-contingency-table-006', 'two-way-contingency-table', 'Two-Way Contingency Table', 'apply'),
    ('mat-qbadv3-two-way-contingency-table-007', 'two-way-contingency-table', 'Two-Way Contingency Table', 'evaluate'),
    ('mat-qbadv3-two-way-contingency-table-008', 'two-way-contingency-table', 'Two-Way Contingency Table', 'evaluate'),
    ('mat-qbadv3-two-way-contingency-table-009', 'two-way-contingency-table', 'Two-Way Contingency Table', 'analyse'),
    ('mat-qbadv3-two-way-contingency-table-010', 'two-way-contingency-table', 'Two-Way Contingency Table', 'evaluate'),
    ('mat-qbadv3-chi-square-independence-001', 'chi-square-independence', 'Chi-Square Test of Independence', 'understand'),
    ('mat-qbadv3-chi-square-independence-002', 'chi-square-independence', 'Chi-Square Test of Independence', 'understand'),
    ('mat-qbadv3-chi-square-independence-003', 'chi-square-independence', 'Chi-Square Test of Independence', 'apply'),
    ('mat-qbadv3-chi-square-independence-004', 'chi-square-independence', 'Chi-Square Test of Independence', 'analyse'),
    ('mat-qbadv3-chi-square-independence-005', 'chi-square-independence', 'Chi-Square Test of Independence', 'analyse'),
    ('mat-qbadv3-chi-square-independence-006', 'chi-square-independence', 'Chi-Square Test of Independence', 'apply'),
    ('mat-qbadv3-chi-square-independence-007', 'chi-square-independence', 'Chi-Square Test of Independence', 'evaluate'),
    ('mat-qbadv3-chi-square-independence-008', 'chi-square-independence', 'Chi-Square Test of Independence', 'evaluate'),
    ('mat-qbadv3-chi-square-independence-009', 'chi-square-independence', 'Chi-Square Test of Independence', 'analyse'),
    ('mat-qbadv3-chi-square-independence-010', 'chi-square-independence', 'Chi-Square Test of Independence', 'evaluate'),
    ('mat-qbadv3-odds-001', 'odds', 'Odds', 'understand'),
    ('mat-qbadv3-odds-002', 'odds', 'Odds', 'understand'),
    ('mat-qbadv3-odds-003', 'odds', 'Odds', 'apply'),
    ('mat-qbadv3-odds-004', 'odds', 'Odds', 'analyse'),
    ('mat-qbadv3-odds-005', 'odds', 'Odds', 'analyse'),
    ('mat-qbadv3-odds-006', 'odds', 'Odds', 'apply'),
    ('mat-qbadv3-odds-007', 'odds', 'Odds', 'evaluate'),
    ('mat-qbadv3-odds-008', 'odds', 'Odds', 'evaluate'),
    ('mat-qbadv3-odds-ratio-001', 'odds-ratio', 'Odds Ratio', 'understand'),
    ('mat-qbadv3-odds-ratio-002', 'odds-ratio', 'Odds Ratio', 'understand'),
    ('mat-qbadv3-odds-ratio-003', 'odds-ratio', 'Odds Ratio', 'apply'),
    ('mat-qbadv3-odds-ratio-004', 'odds-ratio', 'Odds Ratio', 'analyse'),
    ('mat-qbadv3-odds-ratio-005', 'odds-ratio', 'Odds Ratio', 'analyse'),
    ('mat-qbadv3-odds-ratio-006', 'odds-ratio', 'Odds Ratio', 'apply'),
    ('mat-qbadv3-odds-ratio-007', 'odds-ratio', 'Odds Ratio', 'evaluate'),
    ('mat-qbadv3-odds-ratio-008', 'odds-ratio', 'Odds Ratio', 'evaluate'),
    ('mat-qbadv3-odds-ratio-009', 'odds-ratio', 'Odds Ratio', 'analyse'),
    ('mat-qbadv3-odds-ratio-010', 'odds-ratio', 'Odds Ratio', 'evaluate'),
    ('mat-qbadv3-logistic-regression-coefficient-001', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'understand'),
    ('mat-qbadv3-logistic-regression-coefficient-002', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'understand'),
    ('mat-qbadv3-logistic-regression-coefficient-003', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'apply'),
    ('mat-qbadv3-logistic-regression-coefficient-004', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'analyse'),
    ('mat-qbadv3-logistic-regression-coefficient-005', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'analyse'),
    ('mat-qbadv3-logistic-regression-coefficient-006', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'apply'),
    ('mat-qbadv3-logistic-regression-coefficient-007', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'evaluate'),
    ('mat-qbadv3-logistic-regression-coefficient-008', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'evaluate'),
    ('mat-qbadv3-logistic-regression-coefficient-009', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'analyse'),
    ('mat-qbadv3-logistic-regression-coefficient-010', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'evaluate'),
    ('mat-qbadv3-logistic-regression-coefficient-011', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'evaluate'),
    ('mat-qbadv3-logistic-regression-coefficient-012', 'logistic-regression-coefficient', 'Logistic Regression Coefficient', 'analyse')
)
insert into public.academic_question_objectives (question_id, learning_objective_id)
select q.id, objective.id
from mappings m
join public.academic_questions q on q.slug = m.question_slug
join public.academic_concepts c on c.slug = m.concept_slug or c.name = m.concept_name
join lateral (
  select alo.id from public.academic_learning_objectives alo
  where alo.concept_id = c.id
  order by case when alo.objective_type = m.preferred_type then 0 else 1 end, alo.sort_order, alo.id
  limit 1
) objective on true
on conflict do nothing;

-- MCQ OPTIONS
with options(question_slug, option_key, option_text, is_correct, explanation, sort_order) as (
  values
-- QBADV3_OPTION mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', 'A', $opt_mat_qbadv3_two_way_contingency_table_001_A$Row and column percentages are interchangeable.$opt_mat_qbadv3_two_way_contingency_table_001_A$, false, $opexp_mat_qbadv3_two_way_contingency_table_001_A$Incorrect. Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$opexp_mat_qbadv3_two_way_contingency_table_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', 'B', $opt_mat_qbadv3_two_way_contingency_table_001_B$Independence means every joint probability factorises into product of marginals.$opt_mat_qbadv3_two_way_contingency_table_001_B$, true, $opexp_mat_qbadv3_two_way_contingency_table_001_B$Correct. A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$opexp_mat_qbadv3_two_way_contingency_table_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', 'C', $opt_mat_qbadv3_two_way_contingency_table_001_C$A large cell count alone proves positive association.$opt_mat_qbadv3_two_way_contingency_table_001_C$, false, $opexp_mat_qbadv3_two_way_contingency_table_001_C$Incorrect. Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$opexp_mat_qbadv3_two_way_contingency_table_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', 'D', $opt_mat_qbadv3_two_way_contingency_table_001_D$Marginal totals are irrelevant.$opt_mat_qbadv3_two_way_contingency_table_001_D$, false, $opexp_mat_qbadv3_two_way_contingency_table_001_D$Incorrect. Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$opexp_mat_qbadv3_two_way_contingency_table_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', 'A', $opt_mat_qbadv3_chi_square_independence_001_A$Σ(O-E).$opt_mat_qbadv3_chi_square_independence_001_A$, false, $opexp_mat_qbadv3_chi_square_independence_001_A$Incorrect. Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$opexp_mat_qbadv3_chi_square_independence_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', 'B', $opt_mat_qbadv3_chi_square_independence_001_B$Σ(O-E)²/E.$opt_mat_qbadv3_chi_square_independence_001_B$, true, $opexp_mat_qbadv3_chi_square_independence_001_B$Correct. The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$opexp_mat_qbadv3_chi_square_independence_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', 'C', $opt_mat_qbadv3_chi_square_independence_001_C$ΣO/E.$opt_mat_qbadv3_chi_square_independence_001_C$, false, $opexp_mat_qbadv3_chi_square_independence_001_C$Incorrect. Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$opexp_mat_qbadv3_chi_square_independence_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', 'D', $opt_mat_qbadv3_chi_square_independence_001_D$Σ|O-E|.$opt_mat_qbadv3_chi_square_independence_001_D$, false, $opexp_mat_qbadv3_chi_square_independence_001_D$Incorrect. Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$opexp_mat_qbadv3_chi_square_independence_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', 'A', $opt_mat_qbadv3_odds_001_A$0.20$opt_mat_qbadv3_odds_001_A$, false, $opexp_mat_qbadv3_odds_001_A$Incorrect. Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.$opexp_mat_qbadv3_odds_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', 'B', $opt_mat_qbadv3_odds_001_B$0.25$opt_mat_qbadv3_odds_001_B$, true, $opexp_mat_qbadv3_odds_001_B$Correct. Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$opexp_mat_qbadv3_odds_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', 'C', $opt_mat_qbadv3_odds_001_C$0.80$opt_mat_qbadv3_odds_001_C$, false, $opexp_mat_qbadv3_odds_001_C$Incorrect. Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.$opexp_mat_qbadv3_odds_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', 'D', $opt_mat_qbadv3_odds_001_D$1.20$opt_mat_qbadv3_odds_001_D$, false, $opexp_mat_qbadv3_odds_001_D$Incorrect. Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.$opexp_mat_qbadv3_odds_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', 'A', $opt_mat_qbadv3_odds_ratio_001_A$ab/cd$opt_mat_qbadv3_odds_ratio_001_A$, false, $opexp_mat_qbadv3_odds_ratio_001_A$Incorrect. An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$opexp_mat_qbadv3_odds_ratio_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', 'B', $opt_mat_qbadv3_odds_ratio_001_B$ad/bc$opt_mat_qbadv3_odds_ratio_001_B$, true, $opexp_mat_qbadv3_odds_ratio_001_B$Correct. The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$opexp_mat_qbadv3_odds_ratio_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', 'C', $opt_mat_qbadv3_odds_ratio_001_C$ac/bd$opt_mat_qbadv3_odds_ratio_001_C$, false, $opexp_mat_qbadv3_odds_ratio_001_C$Incorrect. An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$opexp_mat_qbadv3_odds_ratio_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', 'D', $opt_mat_qbadv3_odds_ratio_001_D$(a+b)/(c+d)$opt_mat_qbadv3_odds_ratio_001_D$, false, $opexp_mat_qbadv3_odds_ratio_001_D$Incorrect. An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$opexp_mat_qbadv3_odds_ratio_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', 'A', $opt_mat_qbadv3_logistic_regression_coefficient_001_A$A 2-unit probability increase.$opt_mat_qbadv3_logistic_regression_coefficient_001_A$, false, $opexp_mat_qbadv3_logistic_regression_coefficient_001_A$Incorrect. It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$opexp_mat_qbadv3_logistic_regression_coefficient_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', 'B', $opt_mat_qbadv3_logistic_regression_coefficient_001_B$A conditional odds ratio of 2 per one-unit predictor increase.$opt_mat_qbadv3_logistic_regression_coefficient_001_B$, true, $opexp_mat_qbadv3_logistic_regression_coefficient_001_B$Correct. In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$opexp_mat_qbadv3_logistic_regression_coefficient_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', 'C', $opt_mat_qbadv3_logistic_regression_coefficient_001_C$A risk ratio exactly equal to 2.$opt_mat_qbadv3_logistic_regression_coefficient_001_C$, false, $opexp_mat_qbadv3_logistic_regression_coefficient_001_C$Incorrect. It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$opexp_mat_qbadv3_logistic_regression_coefficient_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', 'D', $opt_mat_qbadv3_logistic_regression_coefficient_001_D$An R² of 2.$opt_mat_qbadv3_logistic_regression_coefficient_001_D$, false, $opexp_mat_qbadv3_logistic_regression_coefficient_001_D$Incorrect. It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$opexp_mat_qbadv3_logistic_regression_coefficient_001_D$, 40)
)
insert into public.academic_question_options (question_id, option_key, option_text, is_correct, explanation, sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order from options o
join public.academic_questions q on q.slug=o.question_slug
on conflict (question_id, option_key) do nothing;

-- PROGRESSIVE HINTS
with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', $hint_mat_qbadv3_two_way_contingency_table_001_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', $hint_mat_qbadv3_two_way_contingency_table_001_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-002
    ('mat-qbadv3-two-way-contingency-table-002', $hint_mat_qbadv3_two_way_contingency_table_002_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-002
    ('mat-qbadv3-two-way-contingency-table-002', $hint_mat_qbadv3_two_way_contingency_table_002_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-003
    ('mat-qbadv3-two-way-contingency-table-003', $hint_mat_qbadv3_two_way_contingency_table_003_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-003
    ('mat-qbadv3-two-way-contingency-table-003', $hint_mat_qbadv3_two_way_contingency_table_003_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-004
    ('mat-qbadv3-two-way-contingency-table-004', $hint_mat_qbadv3_two_way_contingency_table_004_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-004
    ('mat-qbadv3-two-way-contingency-table-004', $hint_mat_qbadv3_two_way_contingency_table_004_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-005
    ('mat-qbadv3-two-way-contingency-table-005', $hint_mat_qbadv3_two_way_contingency_table_005_1$Start from the defining equation/model for **Two-Way Contingency Table** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_two_way_contingency_table_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-005
    ('mat-qbadv3-two-way-contingency-table-005', $hint_mat_qbadv3_two_way_contingency_table_005_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-006
    ('mat-qbadv3-two-way-contingency-table-006', $hint_mat_qbadv3_two_way_contingency_table_006_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-006
    ('mat-qbadv3-two-way-contingency-table-006', $hint_mat_qbadv3_two_way_contingency_table_006_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-007
    ('mat-qbadv3-two-way-contingency-table-007', $hint_mat_qbadv3_two_way_contingency_table_007_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-007
    ('mat-qbadv3-two-way-contingency-table-007', $hint_mat_qbadv3_two_way_contingency_table_007_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-008
    ('mat-qbadv3-two-way-contingency-table-008', $hint_mat_qbadv3_two_way_contingency_table_008_1$Identify the exact statistical object or assumption in **Two-Way Contingency Table** before calculating or interpreting anything.$hint_mat_qbadv3_two_way_contingency_table_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-008
    ('mat-qbadv3-two-way-contingency-table-008', $hint_mat_qbadv3_two_way_contingency_table_008_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-009
    ('mat-qbadv3-two-way-contingency-table-009', $hint_mat_qbadv3_two_way_contingency_table_009_1$Start from the defining equation/model for **Two-Way Contingency Table** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_two_way_contingency_table_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-009
    ('mat-qbadv3-two-way-contingency-table-009', $hint_mat_qbadv3_two_way_contingency_table_009_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-010
    ('mat-qbadv3-two-way-contingency-table-010', $hint_mat_qbadv3_two_way_contingency_table_010_1$Start from the defining equation/model for **Two-Way Contingency Table** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_two_way_contingency_table_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-two-way-contingency-table-010
    ('mat-qbadv3-two-way-contingency-table-010', $hint_mat_qbadv3_two_way_contingency_table_010_2$Use this governing principle: A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.$hint_mat_qbadv3_two_way_contingency_table_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', $hint_mat_qbadv3_chi_square_independence_001_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', $hint_mat_qbadv3_chi_square_independence_001_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-002
    ('mat-qbadv3-chi-square-independence-002', $hint_mat_qbadv3_chi_square_independence_002_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-002
    ('mat-qbadv3-chi-square-independence-002', $hint_mat_qbadv3_chi_square_independence_002_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-003
    ('mat-qbadv3-chi-square-independence-003', $hint_mat_qbadv3_chi_square_independence_003_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-003
    ('mat-qbadv3-chi-square-independence-003', $hint_mat_qbadv3_chi_square_independence_003_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-004
    ('mat-qbadv3-chi-square-independence-004', $hint_mat_qbadv3_chi_square_independence_004_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-004
    ('mat-qbadv3-chi-square-independence-004', $hint_mat_qbadv3_chi_square_independence_004_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-005
    ('mat-qbadv3-chi-square-independence-005', $hint_mat_qbadv3_chi_square_independence_005_1$Start from the defining equation/model for **Chi-Square Test of Independence** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_chi_square_independence_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-005
    ('mat-qbadv3-chi-square-independence-005', $hint_mat_qbadv3_chi_square_independence_005_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-006
    ('mat-qbadv3-chi-square-independence-006', $hint_mat_qbadv3_chi_square_independence_006_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-006
    ('mat-qbadv3-chi-square-independence-006', $hint_mat_qbadv3_chi_square_independence_006_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-007
    ('mat-qbadv3-chi-square-independence-007', $hint_mat_qbadv3_chi_square_independence_007_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-007
    ('mat-qbadv3-chi-square-independence-007', $hint_mat_qbadv3_chi_square_independence_007_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-008
    ('mat-qbadv3-chi-square-independence-008', $hint_mat_qbadv3_chi_square_independence_008_1$Identify the exact statistical object or assumption in **Chi-Square Test of Independence** before calculating or interpreting anything.$hint_mat_qbadv3_chi_square_independence_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-008
    ('mat-qbadv3-chi-square-independence-008', $hint_mat_qbadv3_chi_square_independence_008_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-009
    ('mat-qbadv3-chi-square-independence-009', $hint_mat_qbadv3_chi_square_independence_009_1$Start from the defining equation/model for **Chi-Square Test of Independence** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_chi_square_independence_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-009
    ('mat-qbadv3-chi-square-independence-009', $hint_mat_qbadv3_chi_square_independence_009_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-010
    ('mat-qbadv3-chi-square-independence-010', $hint_mat_qbadv3_chi_square_independence_010_1$Start from the defining equation/model for **Chi-Square Test of Independence** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_chi_square_independence_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-chi-square-independence-010
    ('mat-qbadv3-chi-square-independence-010', $hint_mat_qbadv3_chi_square_independence_010_2$Use this governing principle: The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.$hint_mat_qbadv3_chi_square_independence_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', $hint_mat_qbadv3_odds_001_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', $hint_mat_qbadv3_odds_001_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-002
    ('mat-qbadv3-odds-002', $hint_mat_qbadv3_odds_002_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-002
    ('mat-qbadv3-odds-002', $hint_mat_qbadv3_odds_002_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-003
    ('mat-qbadv3-odds-003', $hint_mat_qbadv3_odds_003_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-003
    ('mat-qbadv3-odds-003', $hint_mat_qbadv3_odds_003_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-004
    ('mat-qbadv3-odds-004', $hint_mat_qbadv3_odds_004_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-004
    ('mat-qbadv3-odds-004', $hint_mat_qbadv3_odds_004_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-005
    ('mat-qbadv3-odds-005', $hint_mat_qbadv3_odds_005_1$Start from the defining equation/model for **Odds** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_odds_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-005
    ('mat-qbadv3-odds-005', $hint_mat_qbadv3_odds_005_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-006
    ('mat-qbadv3-odds-006', $hint_mat_qbadv3_odds_006_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-006
    ('mat-qbadv3-odds-006', $hint_mat_qbadv3_odds_006_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-007
    ('mat-qbadv3-odds-007', $hint_mat_qbadv3_odds_007_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-007
    ('mat-qbadv3-odds-007', $hint_mat_qbadv3_odds_007_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-008
    ('mat-qbadv3-odds-008', $hint_mat_qbadv3_odds_008_1$Identify the exact statistical object or assumption in **Odds** before calculating or interpreting anything.$hint_mat_qbadv3_odds_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-008
    ('mat-qbadv3-odds-008', $hint_mat_qbadv3_odds_008_2$Use this governing principle: Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.$hint_mat_qbadv3_odds_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', $hint_mat_qbadv3_odds_ratio_001_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', $hint_mat_qbadv3_odds_ratio_001_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-002
    ('mat-qbadv3-odds-ratio-002', $hint_mat_qbadv3_odds_ratio_002_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-002
    ('mat-qbadv3-odds-ratio-002', $hint_mat_qbadv3_odds_ratio_002_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-003
    ('mat-qbadv3-odds-ratio-003', $hint_mat_qbadv3_odds_ratio_003_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-003
    ('mat-qbadv3-odds-ratio-003', $hint_mat_qbadv3_odds_ratio_003_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-004
    ('mat-qbadv3-odds-ratio-004', $hint_mat_qbadv3_odds_ratio_004_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-004
    ('mat-qbadv3-odds-ratio-004', $hint_mat_qbadv3_odds_ratio_004_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-005
    ('mat-qbadv3-odds-ratio-005', $hint_mat_qbadv3_odds_ratio_005_1$Start from the defining equation/model for **Odds Ratio** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_odds_ratio_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-005
    ('mat-qbadv3-odds-ratio-005', $hint_mat_qbadv3_odds_ratio_005_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-006
    ('mat-qbadv3-odds-ratio-006', $hint_mat_qbadv3_odds_ratio_006_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-006
    ('mat-qbadv3-odds-ratio-006', $hint_mat_qbadv3_odds_ratio_006_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-007
    ('mat-qbadv3-odds-ratio-007', $hint_mat_qbadv3_odds_ratio_007_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-007
    ('mat-qbadv3-odds-ratio-007', $hint_mat_qbadv3_odds_ratio_007_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-008
    ('mat-qbadv3-odds-ratio-008', $hint_mat_qbadv3_odds_ratio_008_1$Identify the exact statistical object or assumption in **Odds Ratio** before calculating or interpreting anything.$hint_mat_qbadv3_odds_ratio_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-008
    ('mat-qbadv3-odds-ratio-008', $hint_mat_qbadv3_odds_ratio_008_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-009
    ('mat-qbadv3-odds-ratio-009', $hint_mat_qbadv3_odds_ratio_009_1$Start from the defining equation/model for **Odds Ratio** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_odds_ratio_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-009
    ('mat-qbadv3-odds-ratio-009', $hint_mat_qbadv3_odds_ratio_009_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-odds-ratio-010
    ('mat-qbadv3-odds-ratio-010', $hint_mat_qbadv3_odds_ratio_010_1$Start from the defining equation/model for **Odds Ratio** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_odds_ratio_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-odds-ratio-010
    ('mat-qbadv3-odds-ratio-010', $hint_mat_qbadv3_odds_ratio_010_2$Use this governing principle: The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$hint_mat_qbadv3_odds_ratio_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', $hint_mat_qbadv3_logistic_regression_coefficient_001_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', $hint_mat_qbadv3_logistic_regression_coefficient_001_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-002
    ('mat-qbadv3-logistic-regression-coefficient-002', $hint_mat_qbadv3_logistic_regression_coefficient_002_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-002
    ('mat-qbadv3-logistic-regression-coefficient-002', $hint_mat_qbadv3_logistic_regression_coefficient_002_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-003
    ('mat-qbadv3-logistic-regression-coefficient-003', $hint_mat_qbadv3_logistic_regression_coefficient_003_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-003
    ('mat-qbadv3-logistic-regression-coefficient-003', $hint_mat_qbadv3_logistic_regression_coefficient_003_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-004
    ('mat-qbadv3-logistic-regression-coefficient-004', $hint_mat_qbadv3_logistic_regression_coefficient_004_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-004
    ('mat-qbadv3-logistic-regression-coefficient-004', $hint_mat_qbadv3_logistic_regression_coefficient_004_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-005
    ('mat-qbadv3-logistic-regression-coefficient-005', $hint_mat_qbadv3_logistic_regression_coefficient_005_1$Start from the defining equation/model for **Logistic Regression Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_logistic_regression_coefficient_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-005
    ('mat-qbadv3-logistic-regression-coefficient-005', $hint_mat_qbadv3_logistic_regression_coefficient_005_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-006
    ('mat-qbadv3-logistic-regression-coefficient-006', $hint_mat_qbadv3_logistic_regression_coefficient_006_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-006
    ('mat-qbadv3-logistic-regression-coefficient-006', $hint_mat_qbadv3_logistic_regression_coefficient_006_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-007
    ('mat-qbadv3-logistic-regression-coefficient-007', $hint_mat_qbadv3_logistic_regression_coefficient_007_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-007
    ('mat-qbadv3-logistic-regression-coefficient-007', $hint_mat_qbadv3_logistic_regression_coefficient_007_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-008
    ('mat-qbadv3-logistic-regression-coefficient-008', $hint_mat_qbadv3_logistic_regression_coefficient_008_1$Identify the exact statistical object or assumption in **Logistic Regression Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_logistic_regression_coefficient_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-008
    ('mat-qbadv3-logistic-regression-coefficient-008', $hint_mat_qbadv3_logistic_regression_coefficient_008_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-009
    ('mat-qbadv3-logistic-regression-coefficient-009', $hint_mat_qbadv3_logistic_regression_coefficient_009_1$Start from the defining equation/model for **Logistic Regression Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_logistic_regression_coefficient_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-009
    ('mat-qbadv3-logistic-regression-coefficient-009', $hint_mat_qbadv3_logistic_regression_coefficient_009_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-010
    ('mat-qbadv3-logistic-regression-coefficient-010', $hint_mat_qbadv3_logistic_regression_coefficient_010_1$Start from the defining equation/model for **Logistic Regression Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_logistic_regression_coefficient_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-010
    ('mat-qbadv3-logistic-regression-coefficient-010', $hint_mat_qbadv3_logistic_regression_coefficient_010_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-011
    ('mat-qbadv3-logistic-regression-coefficient-011', $hint_mat_qbadv3_logistic_regression_coefficient_011_1$Start from the defining equation/model for **Logistic Regression Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_logistic_regression_coefficient_011_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-011
    ('mat-qbadv3-logistic-regression-coefficient-011', $hint_mat_qbadv3_logistic_regression_coefficient_011_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_011_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-012
    ('mat-qbadv3-logistic-regression-coefficient-012', $hint_mat_qbadv3_logistic_regression_coefficient_012_1$Start from the defining equation/model for **Logistic Regression Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_logistic_regression_coefficient_012_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-logistic-regression-coefficient-012
    ('mat-qbadv3-logistic-regression-coefficient-012', $hint_mat_qbadv3_logistic_regression_coefficient_012_2$Use this governing principle: In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$hint_mat_qbadv3_logistic_regression_coefficient_012_2$, 2, 20)
)
insert into public.academic_question_hints (question_id, hint_text, hint_level, sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order from hints h
join public.academic_questions q on q.slug=h.question_slug
on conflict (question_id, sort_order) do nothing;

-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-001
    ('mat-qbadv3-two-way-contingency-table-001', $final_mat_qbadv3_two_way_contingency_table_001$B$final_mat_qbadv3_two_way_contingency_table_001$, $solution_mat_qbadv3_two_way_contingency_table_001$A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$solution_mat_qbadv3_two_way_contingency_table_001$, $marking_mat_qbadv3_two_way_contingency_table_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_two_way_contingency_table_001$, $errors_mat_qbadv3_two_way_contingency_table_001$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_001$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-002
    ('mat-qbadv3-two-way-contingency-table-002', $final_mat_qbadv3_two_way_contingency_table_002$A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$final_mat_qbadv3_two_way_contingency_table_002$, $solution_mat_qbadv3_two_way_contingency_table_002$A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$solution_mat_qbadv3_two_way_contingency_table_002$, $marking_mat_qbadv3_two_way_contingency_table_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_two_way_contingency_table_002$, $errors_mat_qbadv3_two_way_contingency_table_002$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_002$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-003
    ('mat-qbadv3-two-way-contingency-table-003', $final_mat_qbadv3_two_way_contingency_table_003$Risk exposed=30/100=0.30; risk unexposed=10/100=0.10; risk ratio=3. Risk difference=0.20. These are conditional outcome probabilities by exposure.$final_mat_qbadv3_two_way_contingency_table_003$, $solution_mat_qbadv3_two_way_contingency_table_003$Risk exposed=30/100=0.30; risk unexposed=10/100=0.10; risk ratio=3. Risk difference=0.20. These are conditional outcome probabilities by exposure.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_two_way_contingency_table_003$, $marking_mat_qbadv3_two_way_contingency_table_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_two_way_contingency_table_003$, $errors_mat_qbadv3_two_way_contingency_table_003$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_003$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-004
    ('mat-qbadv3-two-way-contingency-table-004', $final_mat_qbadv3_two_way_contingency_table_004$This is Simpson-type reversal caused by differing stratum composition. Marginal and conditional associations answer different questions; confounding/effect modification and target estimand determine which is relevant.$final_mat_qbadv3_two_way_contingency_table_004$, $solution_mat_qbadv3_two_way_contingency_table_004$This is Simpson-type reversal caused by differing stratum composition. Marginal and conditional associations answer different questions; confounding/effect modification and target estimand determine which is relevant.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_two_way_contingency_table_004$, $marking_mat_qbadv3_two_way_contingency_table_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_two_way_contingency_table_004$, $errors_mat_qbadv3_two_way_contingency_table_004$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_004$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-005
    ('mat-qbadv3-two-way-contingency-table-005', $final_mat_qbadv3_two_way_contingency_table_005$Under independence P(A=i,B=j)=P(A=i)P(B=j). Replacing probabilities by empirical marginals gives N*(row_i/N)*(col_j/N)=row_i*col_j/N.$final_mat_qbadv3_two_way_contingency_table_005$, $solution_mat_qbadv3_two_way_contingency_table_005$Under independence P(A=i,B=j)=P(A=i)P(B=j). Replacing probabilities by empirical marginals gives N*(row_i/N)*(col_j/N)=row_i*col_j/N.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_two_way_contingency_table_005$, $marking_mat_qbadv3_two_way_contingency_table_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_two_way_contingency_table_005$, $errors_mat_qbadv3_two_way_contingency_table_005$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_005$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-006
    ('mat-qbadv3-two-way-contingency-table-006', $final_mat_qbadv3_two_way_contingency_table_006$R table/prop.table(tab,1/2) and chisq.test(tab)$stdres; Python pandas.crosstab(normalize=...) and scipy/statmodels tools. Label denominators explicitly.$final_mat_qbadv3_two_way_contingency_table_006$, $solution_mat_qbadv3_two_way_contingency_table_006$R table/prop.table(tab,1/2) and chisq.test(tab)$stdres; Python pandas.crosstab(normalize=...) and scipy/statmodels tools. Label denominators explicitly.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_two_way_contingency_table_006$, $marking_mat_qbadv3_two_way_contingency_table_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_two_way_contingency_table_006$, $errors_mat_qbadv3_two_way_contingency_table_006$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_006$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-007
    ('mat-qbadv3-two-way-contingency-table-007', $final_mat_qbadv3_two_way_contingency_table_007$A p-value does not show direction/magnitude. Report risks/proportions and an effect measure with CI (RD, RR or OR as appropriate), plus counts and sampling design.$final_mat_qbadv3_two_way_contingency_table_007$, $solution_mat_qbadv3_two_way_contingency_table_007$A p-value does not show direction/magnitude. Report risks/proportions and an effect measure with CI (RD, RR or OR as appropriate), plus counts and sampling design.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_two_way_contingency_table_007$, $marking_mat_qbadv3_two_way_contingency_table_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_two_way_contingency_table_007$, $errors_mat_qbadv3_two_way_contingency_table_007$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_007$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-008
    ('mat-qbadv3-two-way-contingency-table-008', $final_mat_qbadv3_two_way_contingency_table_008$Different sampling schemes condition on different margins but can lead to related likelihoods for association. Poisson log-linear models represent cell counts; logistic regression can emerge by conditioning on relevant margins/outcome totals.$final_mat_qbadv3_two_way_contingency_table_008$, $solution_mat_qbadv3_two_way_contingency_table_008$Different sampling schemes condition on different margins but can lead to related likelihoods for association. Poisson log-linear models represent cell counts; logistic regression can emerge by conditioning on relevant margins/outcome totals.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_two_way_contingency_table_008$, $marking_mat_qbadv3_two_way_contingency_table_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_two_way_contingency_table_008$, $errors_mat_qbadv3_two_way_contingency_table_008$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_008$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-009
    ('mat-qbadv3-two-way-contingency-table-009', $final_mat_qbadv3_two_way_contingency_table_009$### Topic

Pearson/deviance residuals identify which cells contribute to lack of independence but require multiplicity/context when inspected post hoc.

### Connection to Two-Way Contingency Table

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Interpretation boundary

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$final_mat_qbadv3_two_way_contingency_table_009$, $solution_mat_qbadv3_two_way_contingency_table_009$### Topic

Pearson/deviance residuals identify which cells contribute to lack of independence but require multiplicity/context when inspected post hoc.

### Connection to Two-Way Contingency Table

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Interpretation boundary

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$solution_mat_qbadv3_two_way_contingency_table_009$, $marking_mat_qbadv3_two_way_contingency_table_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_two_way_contingency_table_009$, $errors_mat_qbadv3_two_way_contingency_table_009$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_009$),
-- QBADV3_SOLUTION mat-qbadv3-two-way-contingency-table-010
    ('mat-qbadv3-two-way-contingency-table-010', $final_mat_qbadv3_two_way_contingency_table_010$### Topic

Risk difference is additive and absolute, risk ratio is multiplicative on risk, odds ratio is multiplicative on odds; scientific interpretation differs.

### Connection to Two-Way Contingency Table

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Interpretation boundary

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$final_mat_qbadv3_two_way_contingency_table_010$, $solution_mat_qbadv3_two_way_contingency_table_010$### Topic

Risk difference is additive and absolute, risk ratio is multiplicative on risk, odds ratio is multiplicative on odds; scientific interpretation differs.

### Connection to Two-Way Contingency Table

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Interpretation boundary

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.

### Statistical interpretation

A two-way contingency table represents joint categorical counts; row/column totals give marginals and row/column normalisation gives conditional distributions.

### Boundary of the conclusion

Raw cell counts, row percentages and column percentages answer different questions. Association measures such as risk difference, risk ratio and odds ratio depend on which variable is outcome/exposure.$solution_mat_qbadv3_two_way_contingency_table_010$, $marking_mat_qbadv3_two_way_contingency_table_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_two_way_contingency_table_010$, $errors_mat_qbadv3_two_way_contingency_table_010$Confusing row/column denominators; ignoring sparse cells; causal interpretation of association; using only p-values; overlooking Simpson’s paradox. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_two_way_contingency_table_010$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-001
    ('mat-qbadv3-chi-square-independence-001', $final_mat_qbadv3_chi_square_independence_001$B$final_mat_qbadv3_chi_square_independence_001$, $solution_mat_qbadv3_chi_square_independence_001$The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$solution_mat_qbadv3_chi_square_independence_001$, $marking_mat_qbadv3_chi_square_independence_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_chi_square_independence_001$, $errors_mat_qbadv3_chi_square_independence_001$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_001$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-002
    ('mat-qbadv3-chi-square-independence-002', $final_mat_qbadv3_chi_square_independence_002$The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$final_mat_qbadv3_chi_square_independence_002$, $solution_mat_qbadv3_chi_square_independence_002$The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$solution_mat_qbadv3_chi_square_independence_002$, $marking_mat_qbadv3_chi_square_independence_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_chi_square_independence_002$, $errors_mat_qbadv3_chi_square_independence_002$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_002$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-003
    ('mat-qbadv3-chi-square-independence-003', $final_mat_qbadv3_chi_square_independence_003$Expected count=100*40/200=20. The other expected cells follow from margins: 80,20,80.$final_mat_qbadv3_chi_square_independence_003$, $solution_mat_qbadv3_chi_square_independence_003$Expected count=100*40/200=20. The other expected cells follow from margins: 80,20,80.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_chi_square_independence_003$, $marking_mat_qbadv3_chi_square_independence_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_chi_square_independence_003$, $errors_mat_qbadv3_chi_square_independence_003$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_003$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-004
    ('mat-qbadv3-chi-square-independence-004', $final_mat_qbadv3_chi_square_independence_004$Sparse expected counts can make chi-square approximation poor. Consider exact/Monte Carlo methods, collapsing categories only if scientifically defensible, or likelihood models suited to sparse counts. Precision in printed decimals does not fix calibration.$final_mat_qbadv3_chi_square_independence_004$, $solution_mat_qbadv3_chi_square_independence_004$Sparse expected counts can make chi-square approximation poor. Consider exact/Monte Carlo methods, collapsing categories only if scientifically defensible, or likelihood models suited to sparse counts. Precision in printed decimals does not fix calibration.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_chi_square_independence_004$, $marking_mat_qbadv3_chi_square_independence_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_chi_square_independence_004$, $errors_mat_qbadv3_chi_square_independence_004$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_004$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-005
    ('mat-qbadv3-chi-square-independence-005', $final_mat_qbadv3_chi_square_independence_005$There are rc cells. Once row and column margins are constrained, only (r-1)(c-1) cells can vary freely; remaining cells are determined by margins. This is also the dimension difference between saturated and independence models.$final_mat_qbadv3_chi_square_independence_005$, $solution_mat_qbadv3_chi_square_independence_005$There are rc cells. Once row and column margins are constrained, only (r-1)(c-1) cells can vary freely; remaining cells are determined by margins. This is also the dimension difference between saturated and independence models.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_chi_square_independence_005$, $marking_mat_qbadv3_chi_square_independence_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_chi_square_independence_005$, $errors_mat_qbadv3_chi_square_independence_005$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_005$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-006
    ('mat-qbadv3-chi-square-independence-006', $final_mat_qbadv3_chi_square_independence_006$R chisq.test(tab) returns expected counts and residuals; simulate.p.value can use Monte Carlo. Python scipy.stats.chi2_contingency gives expected counts. Inspect them before trusting asymptotics.$final_mat_qbadv3_chi_square_independence_006$, $solution_mat_qbadv3_chi_square_independence_006$R chisq.test(tab) returns expected counts and residuals; simulate.p.value can use Monte Carlo. Python scipy.stats.chi2_contingency gives expected counts. Inspect them before trusting asymptotics.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_chi_square_independence_006$, $marking_mat_qbadv3_chi_square_independence_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_chi_square_independence_006$, $errors_mat_qbadv3_chi_square_independence_006$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_006$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-007
    ('mat-qbadv3-chi-square-independence-007', $final_mat_qbadv3_chi_square_independence_007$Chi-square grows with sample size and table dimension as well as departure magnitude. Use effect measures such as Cramer’s V or interpretable 2x2 contrasts, with uncertainty, for strength.$final_mat_qbadv3_chi_square_independence_007$, $solution_mat_qbadv3_chi_square_independence_007$Chi-square grows with sample size and table dimension as well as departure magnitude. Use effect measures such as Cramer’s V or interpretable 2x2 contrasts, with uncertainty, for strength.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_chi_square_independence_007$, $marking_mat_qbadv3_chi_square_independence_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_chi_square_independence_007$, $errors_mat_qbadv3_chi_square_independence_007$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_007$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-008
    ('mat-qbadv3-chi-square-independence-008', $final_mat_qbadv3_chi_square_independence_008$G²=2ΣO log(O/E) is a likelihood-ratio/deviance statistic; Pearson X² is a quadratic approximation. Under regular large-sample null conditions both converge to chi-square with the same df and are asymptotically equivalent.$final_mat_qbadv3_chi_square_independence_008$, $solution_mat_qbadv3_chi_square_independence_008$G²=2ΣO log(O/E) is a likelihood-ratio/deviance statistic; Pearson X² is a quadratic approximation. Under regular large-sample null conditions both converge to chi-square with the same df and are asymptotically equivalent.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_chi_square_independence_008$, $marking_mat_qbadv3_chi_square_independence_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_chi_square_independence_008$, $errors_mat_qbadv3_chi_square_independence_008$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_008$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-009
    ('mat-qbadv3-chi-square-independence-009', $final_mat_qbadv3_chi_square_independence_009$### Topic

V=sqrt(X²/[N*min(r-1,c-1)]) standardises association strength but remains a table-level summary without direction.

### Connection to Chi-Square Test of Independence

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Interpretation boundary

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$final_mat_qbadv3_chi_square_independence_009$, $solution_mat_qbadv3_chi_square_independence_009$### Topic

V=sqrt(X²/[N*min(r-1,c-1)]) standardises association strength but remains a table-level summary without direction.

### Connection to Chi-Square Test of Independence

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Interpretation boundary

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$solution_mat_qbadv3_chi_square_independence_009$, $marking_mat_qbadv3_chi_square_independence_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_chi_square_independence_009$, $errors_mat_qbadv3_chi_square_independence_009$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_009$),
-- QBADV3_SOLUTION mat-qbadv3-chi-square-independence-010
    ('mat-qbadv3-chi-square-independence-010', $final_mat_qbadv3_chi_square_independence_010$### Topic

Fisher-type exact tests condition on margins in 2x2 tables; their estimand/calibration differ from unconditional methods and can be conservative.

### Connection to Chi-Square Test of Independence

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Interpretation boundary

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$final_mat_qbadv3_chi_square_independence_010$, $solution_mat_qbadv3_chi_square_independence_010$### Topic

Fisher-type exact tests condition on margins in 2x2 tables; their estimand/calibration differ from unconditional methods and can be conservative.

### Connection to Chi-Square Test of Independence

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Interpretation boundary

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.

### Statistical interpretation

The Pearson chi-square test compares observed and expected counts under a null of categorical independence; asymptotic calibration depends on adequate information and a correctly specified sampling structure.

### Boundary of the conclusion

Rejection shows departure from independence, not causal association, effect size, or which cells/groups are responsible without follow-up analysis.$solution_mat_qbadv3_chi_square_independence_010$, $marking_mat_qbadv3_chi_square_independence_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_chi_square_independence_010$, $errors_mat_qbadv3_chi_square_independence_010$Causal claims; ignoring sparse expected counts; treating p-value as effect size; post-hoc cell inspection without correction; incorrect df. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_chi_square_independence_010$),
-- QBADV3_SOLUTION mat-qbadv3-odds-001
    ('mat-qbadv3-odds-001', $final_mat_qbadv3_odds_001$B$final_mat_qbadv3_odds_001$, $solution_mat_qbadv3_odds_001$Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_001$, $marking_mat_qbadv3_odds_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_odds_001$, $errors_mat_qbadv3_odds_001$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_001$),
-- QBADV3_SOLUTION mat-qbadv3-odds-002
    ('mat-qbadv3-odds-002', $final_mat_qbadv3_odds_002$Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.$final_mat_qbadv3_odds_002$, $solution_mat_qbadv3_odds_002$Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_002$, $marking_mat_qbadv3_odds_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_002$, $errors_mat_qbadv3_odds_002$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_002$),
-- QBADV3_SOLUTION mat-qbadv3-odds-003
    ('mat-qbadv3-odds-003', $final_mat_qbadv3_odds_003$p=odds/(1+odds)=4/5=0.8.$final_mat_qbadv3_odds_003$, $solution_mat_qbadv3_odds_003$p=odds/(1+odds)=4/5=0.8.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_003$, $marking_mat_qbadv3_odds_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_odds_003$, $errors_mat_qbadv3_odds_003$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_003$),
-- QBADV3_SOLUTION mat-qbadv3-odds-004
    ('mat-qbadv3-odds-004', $final_mat_qbadv3_odds_004$Odds 2 mean success:failure ratio 2:1, corresponding to probability 2/(1+2)=2/3≈66.7%. Odds can exceed 1; probabilities cannot exceed 1.$final_mat_qbadv3_odds_004$, $solution_mat_qbadv3_odds_004$Odds 2 mean success:failure ratio 2:1, corresponding to probability 2/(1+2)=2/3≈66.7%. Odds can exceed 1; probabilities cannot exceed 1.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_004$, $marking_mat_qbadv3_odds_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_004$, $errors_mat_qbadv3_odds_004$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_004$),
-- QBADV3_SOLUTION mat-qbadv3-odds-005
    ('mat-qbadv3-odds-005', $final_mat_qbadv3_odds_005$Exponentiate η to obtain e^η=p/(1-p). Rearranging e^η(1-p)=p gives p=e^η/(1+e^η).$final_mat_qbadv3_odds_005$, $solution_mat_qbadv3_odds_005$Exponentiate η to obtain e^η=p/(1-p). Rearranging e^η(1-p)=p gives p=e^η/(1+e^η).

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_005$, $marking_mat_qbadv3_odds_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_odds_005$, $errors_mat_qbadv3_odds_005$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_005$),
-- QBADV3_SOLUTION mat-qbadv3-odds-006
    ('mat-qbadv3-odds-006', $final_mat_qbadv3_odds_006$Use p/(1-p) and qlogis(p) in R or np.log(p/(1-p)) / scipy.special.logit in Python, guarding p=0 or 1 because log-odds become ±infinity.$final_mat_qbadv3_odds_006$, $solution_mat_qbadv3_odds_006$Use p/(1-p) and qlogis(p) in R or np.log(p/(1-p)) / scipy.special.logit in Python, guarding p=0 or 1 because log-odds become ±infinity.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_006$, $marking_mat_qbadv3_odds_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_odds_006$, $errors_mat_qbadv3_odds_006$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_006$),
-- QBADV3_SOLUTION mat-qbadv3-odds-007
    ('mat-qbadv3-odds-007', $final_mat_qbadv3_odds_007$Odds are mathematically convenient but less intuitive. For common outcomes, odds ratios can look farther from 1 than risk ratios. Communicate absolute risks/probabilities where possible.$final_mat_qbadv3_odds_007$, $solution_mat_qbadv3_odds_007$Odds are mathematically convenient but less intuitive. For common outcomes, odds ratios can look farther from 1 than risk ratios. Communicate absolute risks/probabilities where possible.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_007$, $marking_mat_qbadv3_odds_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_007$, $errors_mat_qbadv3_odds_007$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_007$),
-- QBADV3_SOLUTION mat-qbadv3-odds-008
    ('mat-qbadv3-odds-008', $final_mat_qbadv3_odds_008$Probability is bounded but η∈R. The inverse-logit maps any real linear predictor to a valid probability and its derivative p(1-p) produces the Bernoulli GLM variance/IRLS structure.$final_mat_qbadv3_odds_008$, $solution_mat_qbadv3_odds_008$Probability is bounded but η∈R. The inverse-logit maps any real linear predictor to a valid probability and its derivative p(1-p) produces the Bernoulli GLM variance/IRLS structure.

### Statistical interpretation

Odds transform probability p into p/(1-p); log-odds log[p/(1-p)] map (0,1) to the real line and are the canonical scale of logistic regression.

### Boundary of the conclusion

Odds are not probabilities: odds 3 correspond to probability 0.75, not 3 or 300%.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_008$, $marking_mat_qbadv3_odds_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_008$, $errors_mat_qbadv3_odds_008$Confusing odds with probability; misreading odds 2 as 200%; ignoring boundary infinities; using odds in communication without translating to risk. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_008$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-001
    ('mat-qbadv3-odds-ratio-001', $final_mat_qbadv3_odds_ratio_001$B$final_mat_qbadv3_odds_ratio_001$, $solution_mat_qbadv3_odds_ratio_001$The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$solution_mat_qbadv3_odds_ratio_001$, $marking_mat_qbadv3_odds_ratio_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_odds_ratio_001$, $errors_mat_qbadv3_odds_ratio_001$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_001$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-002
    ('mat-qbadv3-odds-ratio-002', $final_mat_qbadv3_odds_ratio_002$The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$final_mat_qbadv3_odds_ratio_002$, $solution_mat_qbadv3_odds_ratio_002$The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$solution_mat_qbadv3_odds_ratio_002$, $marking_mat_qbadv3_odds_ratio_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_ratio_002$, $errors_mat_qbadv3_odds_ratio_002$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_002$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-003
    ('mat-qbadv3-odds-ratio-003', $final_mat_qbadv3_odds_ratio_003$Exposed odds=30/70; unexposed odds=10/90. OR=(30*90)/(70*10)=2700/700≈3.857.$final_mat_qbadv3_odds_ratio_003$, $solution_mat_qbadv3_odds_ratio_003$Exposed odds=30/70; unexposed odds=10/90. OR=(30*90)/(70*10)=2700/700≈3.857.

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_ratio_003$, $marking_mat_qbadv3_odds_ratio_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_odds_ratio_003$, $errors_mat_qbadv3_odds_ratio_003$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_003$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-004
    ('mat-qbadv3-odds-ratio-004', $final_mat_qbadv3_odds_ratio_004$Odds transform risks nonlinearly. Odds are .4/.6=.667 and .2/.8=.25, giving 2.67. RR=.4/.2=2. For rare outcomes odds approximate risk and OR approximates RR; not here.$final_mat_qbadv3_odds_ratio_004$, $solution_mat_qbadv3_odds_ratio_004$Odds transform risks nonlinearly. Odds are .4/.6=.667 and .2/.8=.25, giving 2.67. RR=.4/.2=2. For rare outcomes odds approximate risk and OR approximates RR; not here.

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$solution_mat_qbadv3_odds_ratio_004$, $marking_mat_qbadv3_odds_ratio_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_ratio_004$, $errors_mat_qbadv3_odds_ratio_004$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_004$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-005
    ('mat-qbadv3-odds-ratio-005', $final_mat_qbadv3_odds_ratio_005$log OR=log a+log d-log b-log c. Delta-method variance sums approximately 1/a+1/d+1/b+1/c when cell-count log variances are about 1/count; square root yields the standard SE.$final_mat_qbadv3_odds_ratio_005$, $solution_mat_qbadv3_odds_ratio_005$log OR=log a+log d-log b-log c. Delta-method variance sums approximately 1/a+1/d+1/b+1/c when cell-count log variances are about 1/count; square root yields the standard SE.

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$solution_mat_qbadv3_odds_ratio_005$, $marking_mat_qbadv3_odds_ratio_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_odds_ratio_005$, $errors_mat_qbadv3_odds_ratio_005$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_005$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-006
    ('mat-qbadv3-odds-ratio-006', $final_mat_qbadv3_odds_ratio_006$Use epi/statsmodels contingency tools or compute log OR and SE. Zero cells make raw cross-product OR zero/infinite and log undefined; exact methods or justified continuity corrections/model-based approaches may be needed.$final_mat_qbadv3_odds_ratio_006$, $solution_mat_qbadv3_odds_ratio_006$Use epi/statsmodels contingency tools or compute log OR and SE. Zero cells make raw cross-product OR zero/infinite and log undefined; exact methods or justified continuity corrections/model-based approaches may be needed.

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$solution_mat_qbadv3_odds_ratio_006$, $marking_mat_qbadv3_odds_ratio_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_odds_ratio_006$, $errors_mat_qbadv3_odds_ratio_006$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_006$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-007
    ('mat-qbadv3-odds-ratio-007', $final_mat_qbadv3_odds_ratio_007$It is conditional on modeled covariates, on the odds scale, and non-collapsible. Causal interpretation additionally requires identification assumptions. Standardised predicted risks can yield marginal RD/RR estimates.$final_mat_qbadv3_odds_ratio_007$, $solution_mat_qbadv3_odds_ratio_007$It is conditional on modeled covariates, on the odds scale, and non-collapsible. Causal interpretation additionally requires identification assumptions. Standardised predicted risks can yield marginal RD/RR estimates.

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_ratio_007$, $marking_mat_qbadv3_odds_ratio_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_ratio_007$, $errors_mat_qbadv3_odds_ratio_007$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_007$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-008
    ('mat-qbadv3-odds-ratio-008', $final_mat_qbadv3_odds_ratio_008$Conditional and marginal ORs can differ even when stratification variables are not confounders, because the odds ratio is non-collapsible. Therefore coefficient changes after adjustment do not necessarily diagnose confounding.$final_mat_qbadv3_odds_ratio_008$, $solution_mat_qbadv3_odds_ratio_008$Conditional and marginal ORs can differ even when stratification variables are not confounders, because the odds ratio is non-collapsible. Therefore coefficient changes after adjustment do not necessarily diagnose confounding.

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_odds_ratio_008$, $marking_mat_qbadv3_odds_ratio_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_ratio_008$, $errors_mat_qbadv3_odds_ratio_008$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_008$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-009
    ('mat-qbadv3-odds-ratio-009', $final_mat_qbadv3_odds_ratio_009$### Topic

In case-control sampling, risks cannot usually be estimated directly from sampled proportions, but the exposure OR estimates the population disease OR under standard sampling and can approximate RR for rare disease.

### Connection to Odds Ratio

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Interpretation boundary

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$final_mat_qbadv3_odds_ratio_009$, $solution_mat_qbadv3_odds_ratio_009$### Topic

In case-control sampling, risks cannot usually be estimated directly from sampled proportions, but the exposure OR estimates the population disease OR under standard sampling and can approximate RR for rare disease.

### Connection to Odds Ratio

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Interpretation boundary

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Boundary of the conclusion

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$solution_mat_qbadv3_odds_ratio_009$, $marking_mat_qbadv3_odds_ratio_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_ratio_009$, $errors_mat_qbadv3_odds_ratio_009$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_009$),
-- QBADV3_SOLUTION mat-qbadv3-odds-ratio-010
    ('mat-qbadv3-odds-ratio-010', $final_mat_qbadv3_odds_ratio_010$### Topic

A logistic interaction tests effect modification on log-odds/OR scale; absence of interaction there does not imply absence on risk-difference or risk-ratio scales.

### Connection to Odds Ratio

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Interpretation boundary

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”$final_mat_qbadv3_odds_ratio_010$, $solution_mat_qbadv3_odds_ratio_010$### Topic

A logistic interaction tests effect modification on log-odds/OR scale; absence of interaction there does not imply absence on risk-difference or risk-ratio scales.

### Connection to Odds Ratio

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.

### Interpretation boundary

An OR is not generally a risk ratio; “twice the odds” does not mean “twice the probability.”

### Statistical interpretation

The odds ratio compares odds between groups and equals ad/bc in a 2x2 table. It is symmetric to swapping outcome/exposure roles but non-collapsible and can differ substantially from risk ratio for common outcomes.$solution_mat_qbadv3_odds_ratio_010$, $marking_mat_qbadv3_odds_ratio_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_odds_ratio_010$, $errors_mat_qbadv3_odds_ratio_010$Calling OR a risk ratio; ignoring common-outcome divergence; zero-cell problems; causal interpretation without assumptions; confusing non-collapsibility with confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_odds_ratio_010$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-001
    ('mat-qbadv3-logistic-regression-coefficient-001', $final_mat_qbadv3_logistic_regression_coefficient_001$B$final_mat_qbadv3_logistic_regression_coefficient_001$, $solution_mat_qbadv3_logistic_regression_coefficient_001$In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_001$, $marking_mat_qbadv3_logistic_regression_coefficient_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_logistic_regression_coefficient_001$, $errors_mat_qbadv3_logistic_regression_coefficient_001$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_001$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-002
    ('mat-qbadv3-logistic-regression-coefficient-002', $final_mat_qbadv3_logistic_regression_coefficient_002$In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$final_mat_qbadv3_logistic_regression_coefficient_002$, $solution_mat_qbadv3_logistic_regression_coefficient_002$In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_002$, $marking_mat_qbadv3_logistic_regression_coefficient_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_002$, $errors_mat_qbadv3_logistic_regression_coefficient_002$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_002$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-003
    ('mat-qbadv3-logistic-regression-coefficient-003', $final_mat_qbadv3_logistic_regression_coefficient_003$η=-2+0.5*4=0, so p=exp(0)/(1+exp(0))=0.5.$final_mat_qbadv3_logistic_regression_coefficient_003$, $solution_mat_qbadv3_logistic_regression_coefficient_003$η=-2+0.5*4=0, so p=exp(0)/(1+exp(0))=0.5.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_logistic_regression_coefficient_003$, $marking_mat_qbadv3_logistic_regression_coefficient_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_logistic_regression_coefficient_003$, $errors_mat_qbadv3_logistic_regression_coefficient_003$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_003$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-004
    ('mat-qbadv3-logistic-regression-coefficient-004', $final_mat_qbadv3_logistic_regression_coefficient_004$0.04 is a log-odds change. OR per year=e^.04≈1.041. Probability change depends on baseline p: derivative is β p(1-p), so it varies across individuals/covariates.$final_mat_qbadv3_logistic_regression_coefficient_004$, $solution_mat_qbadv3_logistic_regression_coefficient_004$0.04 is a log-odds change. OR per year=e^.04≈1.041. Probability change depends on baseline p: derivative is β p(1-p), so it varies across individuals/covariates.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_004$, $marking_mat_qbadv3_logistic_regression_coefficient_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_004$, $errors_mat_qbadv3_logistic_regression_coefficient_004$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_004$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-005
    ('mat-qbadv3-logistic-regression-coefficient-005', $final_mat_qbadv3_logistic_regression_coefficient_005$ℓ=Σ[y_iη_i-log(1+e^{η_i})], η=Xβ. Differentiating gives Σx_i(y_i-p_i)=X^T(y-p). The Hessian is -X^T W X with W_i=p_i(1-p_i), leading to Newton/IRLS.$final_mat_qbadv3_logistic_regression_coefficient_005$, $solution_mat_qbadv3_logistic_regression_coefficient_005$ℓ=Σ[y_iη_i-log(1+e^{η_i})], η=Xβ. Differentiating gives Σx_i(y_i-p_i)=X^T(y-p). The Hessian is -X^T W X with W_i=p_i(1-p_i), leading to Newton/IRLS.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_005$, $marking_mat_qbadv3_logistic_regression_coefficient_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_logistic_regression_coefficient_005$, $errors_mat_qbadv3_logistic_regression_coefficient_005$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_005$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-006
    ('mat-qbadv3-logistic-regression-coefficient-006', $final_mat_qbadv3_logistic_regression_coefficient_006$Fit glm(...,family=binomial) in R or statsmodels Logit/GLM. Predict each subject twice with treatment set to 1 and 0, average predictions, and subtract. This standardises to the empirical covariate distribution.$final_mat_qbadv3_logistic_regression_coefficient_006$, $solution_mat_qbadv3_logistic_regression_coefficient_006$Fit glm(...,family=binomial) in R or statsmodels Logit/GLM. Predict each subject twice with treatment set to 1 and 0, average predictions, and subtract. This standardises to the empirical covariate distribution.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_006$, $marking_mat_qbadv3_logistic_regression_coefficient_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_logistic_regression_coefficient_006$, $errors_mat_qbadv3_logistic_regression_coefficient_006$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_006$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-007
    ('mat-qbadv3-logistic-regression-coefficient-007', $final_mat_qbadv3_logistic_regression_coefficient_007$OR 3 may correspond to a much smaller RR depending on baseline risk. Report predicted/observed risks or marginal contrasts alongside OR for interpretability; do not translate directly to “three times as likely.”$final_mat_qbadv3_logistic_regression_coefficient_007$, $solution_mat_qbadv3_logistic_regression_coefficient_007$OR 3 may correspond to a much smaller RR depending on baseline risk. Report predicted/observed risks or marginal contrasts alongside OR for interpretability; do not translate directly to “three times as likely.”

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_007$, $marking_mat_qbadv3_logistic_regression_coefficient_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_007$, $errors_mat_qbadv3_logistic_regression_coefficient_007$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_007$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-008
    ('mat-qbadv3-logistic-regression-coefficient-008', $final_mat_qbadv3_logistic_regression_coefficient_008$With complete/quasi-complete separation, coefficients can move toward ±infinity while likelihood improves because a hyperplane perfectly predicts outcomes. Firth bias-reduction or Bayesian/penalised methods give finite regularised estimates.$final_mat_qbadv3_logistic_regression_coefficient_008$, $solution_mat_qbadv3_logistic_regression_coefficient_008$With complete/quasi-complete separation, coefficients can move toward ±infinity while likelihood improves because a hyperplane perfectly predicts outcomes. Firth bias-reduction or Bayesian/penalised methods give finite regularised estimates.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_logistic_regression_coefficient_008$, $marking_mat_qbadv3_logistic_regression_coefficient_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_008$, $errors_mat_qbadv3_logistic_regression_coefficient_008$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_008$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-009
    ('mat-qbadv3-logistic-regression-coefficient-009', $final_mat_qbadv3_logistic_regression_coefficient_009$### Topic

These tests are asymptotically equivalent under regularity but can differ in small samples/boundaries; profile-likelihood intervals can outperform Wald intervals.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$final_mat_qbadv3_logistic_regression_coefficient_009$, $solution_mat_qbadv3_logistic_regression_coefficient_009$### Topic

These tests are asymptotically equivalent under regularity but can differ in small samples/boundaries; profile-likelihood intervals can outperform Wald intervals.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$solution_mat_qbadv3_logistic_regression_coefficient_009$, $marking_mat_qbadv3_logistic_regression_coefficient_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_009$, $errors_mat_qbadv3_logistic_regression_coefficient_009$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_009$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-010
    ('mat-qbadv3-logistic-regression-coefficient-010', $final_mat_qbadv3_logistic_regression_coefficient_010$### Topic

Restricted cubic splines let log-odds vary nonlinearly with continuous predictors; report predicted probabilities/contrasts rather than one slope.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$final_mat_qbadv3_logistic_regression_coefficient_010$, $solution_mat_qbadv3_logistic_regression_coefficient_010$### Topic

Restricted cubic splines let log-odds vary nonlinearly with continuous predictors; report predicted probabilities/contrasts rather than one slope.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$solution_mat_qbadv3_logistic_regression_coefficient_010$, $marking_mat_qbadv3_logistic_regression_coefficient_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_010$, $errors_mat_qbadv3_logistic_regression_coefficient_010$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_010$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-011
    ('mat-qbadv3-logistic-regression-coefficient-011', $final_mat_qbadv3_logistic_regression_coefficient_011$### Topic

Discrimination such as AUC does not guarantee calibrated probabilities; calibration intercept/slope and plots assess agreement between predicted and observed risks.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$final_mat_qbadv3_logistic_regression_coefficient_011$, $solution_mat_qbadv3_logistic_regression_coefficient_011$### Topic

Discrimination such as AUC does not guarantee calibrated probabilities; calibration intercept/slope and plots assess agreement between predicted and observed risks.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Statistical interpretation

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.$solution_mat_qbadv3_logistic_regression_coefficient_011$, $marking_mat_qbadv3_logistic_regression_coefficient_011$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_logistic_regression_coefficient_011$, $errors_mat_qbadv3_logistic_regression_coefficient_011$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_011$),
-- QBADV3_SOLUTION mat-qbadv3-logistic-regression-coefficient-012
    ('mat-qbadv3-logistic-regression-coefficient-012', $final_mat_qbadv3_logistic_regression_coefficient_012$### Topic

Retrospective case-control sampling can preserve slope/OR estimation under standard models while distorting the intercept and absolute risk unless sampling fractions/prevalence are handled.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$final_mat_qbadv3_logistic_regression_coefficient_012$, $solution_mat_qbadv3_logistic_regression_coefficient_012$### Topic

Retrospective case-control sampling can preserve slope/OR estimation under standard models while distorting the intercept and absolute risk unless sampling fractions/prevalence are handled.

### Connection to Logistic Regression Coefficient

In logistic regression logit P(Y=1|X)=Xβ, coefficient β_j is a conditional change in log-odds per unit predictor change; exp(β_j) is a conditional odds ratio under the specified coding and functional form.

### Interpretation boundary

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.

### Boundary of the conclusion

It is not an additive probability change, and adjusted odds ratios are non-collapsible. Marginal risk effects require prediction/standardisation.$solution_mat_qbadv3_logistic_regression_coefficient_012$, $marking_mat_qbadv3_logistic_regression_coefficient_012$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_logistic_regression_coefficient_012$, $errors_mat_qbadv3_logistic_regression_coefficient_012$Interpreting β as probability difference; OR=RR; ignoring nonlinearity in continuous predictors; separation; non-collapsibility; causal claims without adjustment logic. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_logistic_regression_coefficient_012$)
)
insert into public.academic_question_solutions (question_id, final_answer, solution_text, marking_guidance, common_errors)
select q.id,s.final_answer,s.solution_text,s.marking_guidance,s.common_errors from solutions s
join public.academic_questions q on q.slug=s.question_slug
on conflict (question_id) do nothing;

-- DOMAIN VERIFICATION + EXISTING QUALITY GATE
do $verify$
declare
  v_questions integer; v_concepts integer; v_objectives integer; v_options integer; v_hints integer; v_solutions integer; v_bad_mcq integer; v_not_ready integer;
begin
  select count(*) into v_questions from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    );
  select count(*) into v_concepts from public.academic_question_concepts aqc
  join public.academic_questions q on q.id=aqc.question_id
  join public.academic_concepts c on c.id=aqc.concept_id
  where aqc.is_primary and q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    );
  select count(*) into v_objectives from public.academic_question_objectives aqo
  join public.academic_questions q on q.id=aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    );
  select count(*) into v_options from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    );
  select count(*) into v_hints from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    );
  select count(*) into v_solutions from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    );
  select count(*) into v_bad_mcq from (
    select q.id from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
    join public.academic_concepts c on c.id=aqc.concept_id
    left join public.academic_question_options o on o.question_id=q.id
    where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    ) and q.question_type='multiple_choice'
    group by q.id having count(o.id)<>4 or count(o.id) filter (where o.is_correct)<>1
  ) bad;
  select count(*) into v_not_ready from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'two-way-contingency-table' or c.name = 'Two-Way Contingency Table')
      or (c.slug = 'chi-square-independence' or c.name = 'Chi-Square Test of Independence')
      or (c.slug = 'odds' or c.name = 'Odds')
      or (c.slug = 'odds-ratio' or c.name = 'Odds Ratio')
      or (c.slug = 'logistic-regression-coefficient' or c.name = 'Logistic Regression Coefficient')
    ) and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_questions <> 50 then raise exception 'MAT Advanced QB v3 Categorical Data Analysis: expected 50 questions, found %',v_questions; end if;
  if v_concepts <> 50 then raise exception 'MAT Advanced QB v3 Categorical Data Analysis: expected 50 concept mappings, found %',v_concepts; end if;
  if v_objectives <> 50 then raise exception 'MAT Advanced QB v3 Categorical Data Analysis: expected 50 objective mappings, found %',v_objectives; end if;
  if v_options <> 20 then raise exception 'MAT Advanced QB v3 Categorical Data Analysis: expected 20 options, found %',v_options; end if;
  if v_hints <> 100 then raise exception 'MAT Advanced QB v3 Categorical Data Analysis: expected 100 hints, found %',v_hints; end if;
  if v_solutions <> 50 then raise exception 'MAT Advanced QB v3 Categorical Data Analysis: expected 50 solutions, found %',v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT Advanced QB v3: % malformed MCQs',v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT Advanced QB v3: % questions fail existing quality gate',v_not_ready; end if;
end
$verify$;

commit;
