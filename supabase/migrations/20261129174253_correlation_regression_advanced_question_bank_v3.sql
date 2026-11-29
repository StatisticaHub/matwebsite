begin;

-- MAT ADVANCED QUESTION BANK V3 — CORRELATION & REGRESSION
-- Adds new draft questions only. Existing questions, objectives and earlier QB v3 rows are preserved.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Pearson Correlation (pearson-correlation) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Pearson Correlation (pearson-correlation)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Spearman Correlation (spearman-correlation) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Spearman Correlation (spearman-correlation)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'least-squares' or c.name = 'Least Squares';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Least Squares (least-squares) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'least-squares' or c.name = 'Least Squares';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Least Squares (least-squares)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'regression-intercept' or c.name = 'Regression Intercept';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Regression Intercept (regression-intercept) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'regression-intercept' or c.name = 'Regression Intercept';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Regression Intercept (regression-intercept)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'regression-slope' or c.name = 'Regression Slope';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Regression Slope (regression-slope) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'regression-slope' or c.name = 'Regression Slope';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Regression Slope (regression-slope)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: OLS Sampling Properties (ols-sampling-properties) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for OLS Sampling Properties (ols-sampling-properties)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Adjusted Coefficient (adjusted-coefficient) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Adjusted Coefficient (adjusted-coefficient)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'multicollinearity' or c.name = 'Multicollinearity';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Multicollinearity (multicollinearity) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'multicollinearity' or c.name = 'Multicollinearity';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Multicollinearity (multicollinearity)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'residual-analysis' or c.name = 'Residual Analysis';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Residual Analysis (residual-analysis) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'residual-analysis' or c.name = 'Residual Analysis';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Residual Analysis (residual-analysis)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Heteroskedasticity (heteroskedasticity) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Heteroskedasticity (heteroskedasticity)'; end if;

end
$preflight$;

-- QUESTIONS
insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-001
  ('mat-qbadv3-pearson-correlation-001', $title_mat_qbadv3_pearson_correlation_001$Pearson Correlation · Misconception check$title_mat_qbadv3_pearson_correlation_001$, $prompt_mat_qbadv3_pearson_correlation_001$**Pearson Correlation** — Which statement about Pearson correlation is correct?$prompt_mat_qbadv3_pearson_correlation_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_pearson_correlation_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_001$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-002
  ('mat-qbadv3-pearson-correlation-002', $title_mat_qbadv3_pearson_correlation_002$Pearson Correlation · Conceptual distinction$title_mat_qbadv3_pearson_correlation_002$, $prompt_mat_qbadv3_pearson_correlation_002$**Pearson Correlation** — Explain the central meaning of **Pearson Correlation** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_pearson_correlation_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_pearson_correlation_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_002$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-003
  ('mat-qbadv3-pearson-correlation-003', $title_mat_qbadv3_pearson_correlation_003$Pearson Correlation · Applied problem$title_mat_qbadv3_pearson_correlation_003$, $prompt_mat_qbadv3_pearson_correlation_003$**Pearson Correlation** — For data X=(1,2,3) and Y=(2,4,5), compute the sample Pearson correlation to three decimals and interpret its direction and strength without causal language.$prompt_mat_qbadv3_pearson_correlation_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_pearson_correlation_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_003$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-004
  ('mat-qbadv3-pearson-correlation-004', $title_mat_qbadv3_pearson_correlation_004$Pearson Correlation · Diagnose the analysis$title_mat_qbadv3_pearson_correlation_004$, $prompt_mat_qbadv3_pearson_correlation_004$**Pearson Correlation** — A scatterplot is U-shaped but the reported Pearson r is near zero. Diagnose the conclusion “there is no relationship.”$prompt_mat_qbadv3_pearson_correlation_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_pearson_correlation_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_004$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-005
  ('mat-qbadv3-pearson-correlation-005', $title_mat_qbadv3_pearson_correlation_005$Pearson Correlation · Derivation and justification$title_mat_qbadv3_pearson_correlation_005$, $prompt_mat_qbadv3_pearson_correlation_005$**Pearson Correlation** — Derive the Cauchy–Schwarz argument showing |Corr(X,Y)|≤1 and state the equality condition.$prompt_mat_qbadv3_pearson_correlation_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_pearson_correlation_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_005$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-006
  ('mat-qbadv3-pearson-correlation-006', $title_mat_qbadv3_pearson_correlation_006$Pearson Correlation · Code and computation$title_mat_qbadv3_pearson_correlation_006$, $prompt_mat_qbadv3_pearson_correlation_006$**Pearson Correlation** — Give R or Python code to compute Pearson correlation, draw a scatterplot, and assess how one high-leverage point changes r.$prompt_mat_qbadv3_pearson_correlation_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_pearson_correlation_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_006$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-007
  ('mat-qbadv3-pearson-correlation-007', $title_mat_qbadv3_pearson_correlation_007$Pearson Correlation · Critical evaluation$title_mat_qbadv3_pearson_correlation_007$, $prompt_mat_qbadv3_pearson_correlation_007$**Pearson Correlation** — Evaluate the claim “Pearson r=0.7 is always a stronger scientific relationship than r=0.5.”$prompt_mat_qbadv3_pearson_correlation_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_pearson_correlation_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_007$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-008
  ('mat-qbadv3-pearson-correlation-008', $title_mat_qbadv3_pearson_correlation_008$Pearson Correlation · MSc/research extension$title_mat_qbadv3_pearson_correlation_008$, $prompt_mat_qbadv3_pearson_correlation_008$**Pearson Correlation** — Explain the connection between Pearson correlation, simple-regression R², covariance geometry and partial correlation.$prompt_mat_qbadv3_pearson_correlation_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_pearson_correlation_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_008$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-009
  ('mat-qbadv3-pearson-correlation-009', $title_mat_qbadv3_pearson_correlation_009$Pearson Correlation · Advanced topic · Fisher z transformation$title_mat_qbadv3_pearson_correlation_009$, $prompt_mat_qbadv3_pearson_correlation_009$**Pearson Correlation** — Advanced integration: explain **Fisher z transformation** in the context of **Pearson Correlation**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_pearson_correlation_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_pearson_correlation_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_009$),
-- QBADV3_QUESTION mat-qbadv3-pearson-correlation-010
  ('mat-qbadv3-pearson-correlation-010', $title_mat_qbadv3_pearson_correlation_010$Pearson Correlation · Advanced topic · range restriction and measurement error$title_mat_qbadv3_pearson_correlation_010$, $prompt_mat_qbadv3_pearson_correlation_010$**Pearson Correlation** — Methods decision: a researcher is using **Pearson Correlation**. Explain how **range restriction and measurement error** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_pearson_correlation_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_pearson_correlation_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_pearson_correlation_010$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-001
  ('mat-qbadv3-spearman-correlation-001', $title_mat_qbadv3_spearman_correlation_001$Spearman Correlation · Misconception check$title_mat_qbadv3_spearman_correlation_001$, $prompt_mat_qbadv3_spearman_correlation_001$**Spearman Correlation** — Which statement is correct about Spearman correlation?$prompt_mat_qbadv3_spearman_correlation_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_spearman_correlation_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_001$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-002
  ('mat-qbadv3-spearman-correlation-002', $title_mat_qbadv3_spearman_correlation_002$Spearman Correlation · Conceptual distinction$title_mat_qbadv3_spearman_correlation_002$, $prompt_mat_qbadv3_spearman_correlation_002$**Spearman Correlation** — Explain the central meaning of **Spearman Correlation** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_spearman_correlation_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_spearman_correlation_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_002$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-003
  ('mat-qbadv3-spearman-correlation-003', $title_mat_qbadv3_spearman_correlation_003$Spearman Correlation · Applied problem$title_mat_qbadv3_spearman_correlation_003$, $prompt_mat_qbadv3_spearman_correlation_003$**Spearman Correlation** — Rank X=(10,20,30,40) and Y=(1,4,3,8) and compute Spearman correlation.$prompt_mat_qbadv3_spearman_correlation_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_spearman_correlation_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_003$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-004
  ('mat-qbadv3-spearman-correlation-004', $title_mat_qbadv3_spearman_correlation_004$Spearman Correlation · Diagnose the analysis$title_mat_qbadv3_spearman_correlation_004$, $prompt_mat_qbadv3_spearman_correlation_004$**Spearman Correlation** — A monotone exponential relationship has poor linear fit but Spearman rho≈0.98. Explain.$prompt_mat_qbadv3_spearman_correlation_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_spearman_correlation_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_004$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-005
  ('mat-qbadv3-spearman-correlation-005', $title_mat_qbadv3_spearman_correlation_005$Spearman Correlation · Derivation and justification$title_mat_qbadv3_spearman_correlation_005$, $prompt_mat_qbadv3_spearman_correlation_005$**Spearman Correlation** — Derive the no-ties formula rho_s = 1 - 6 sum d_i²/[n(n²-1)] from Pearson correlation of ranks.$prompt_mat_qbadv3_spearman_correlation_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_spearman_correlation_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_005$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-006
  ('mat-qbadv3-spearman-correlation-006', $title_mat_qbadv3_spearman_correlation_006$Spearman Correlation · Code and computation$title_mat_qbadv3_spearman_correlation_006$, $prompt_mat_qbadv3_spearman_correlation_006$**Spearman Correlation** — Write code to compute Spearman correlation with ties and explain why software should be used rather than the no-ties shortcut formula.$prompt_mat_qbadv3_spearman_correlation_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_spearman_correlation_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_006$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-007
  ('mat-qbadv3-spearman-correlation-007', $title_mat_qbadv3_spearman_correlation_007$Spearman Correlation · Critical evaluation$title_mat_qbadv3_spearman_correlation_007$, $prompt_mat_qbadv3_spearman_correlation_007$**Spearman Correlation** — Compare Pearson and Spearman for heavy-tailed measurements with a monotone relationship.$prompt_mat_qbadv3_spearman_correlation_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_spearman_correlation_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_007$),
-- QBADV3_QUESTION mat-qbadv3-spearman-correlation-008
  ('mat-qbadv3-spearman-correlation-008', $title_mat_qbadv3_spearman_correlation_008$Spearman Correlation · MSc/research extension$title_mat_qbadv3_spearman_correlation_008$, $prompt_mat_qbadv3_spearman_correlation_008$**Spearman Correlation** — Explain Spearman correlation as a copula/rank measure and distinguish it from Kendall tau.$prompt_mat_qbadv3_spearman_correlation_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_spearman_correlation_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_spearman_correlation_008$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-001
  ('mat-qbadv3-least-squares-001', $title_mat_qbadv3_least_squares_001$Least Squares · Misconception check$title_mat_qbadv3_least_squares_001$, $prompt_mat_qbadv3_least_squares_001$**Least Squares** — Which statement about ordinary least squares is correct?$prompt_mat_qbadv3_least_squares_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_least_squares_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_001$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-002
  ('mat-qbadv3-least-squares-002', $title_mat_qbadv3_least_squares_002$Least Squares · Conceptual distinction$title_mat_qbadv3_least_squares_002$, $prompt_mat_qbadv3_least_squares_002$**Least Squares** — Explain the central meaning of **Least Squares** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_least_squares_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_least_squares_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_002$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-003
  ('mat-qbadv3-least-squares-003', $title_mat_qbadv3_least_squares_003$Least Squares · Applied problem$title_mat_qbadv3_least_squares_003$, $prompt_mat_qbadv3_least_squares_003$**Least Squares** — Fit y=a+bx by hand for points (1,2),(2,3),(3,5) using b=Sxy/Sxx and a=ybar-b*xbar.$prompt_mat_qbadv3_least_squares_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_least_squares_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_003$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-004
  ('mat-qbadv3-least-squares-004', $title_mat_qbadv3_least_squares_004$Least Squares · Diagnose the analysis$title_mat_qbadv3_least_squares_004$, $prompt_mat_qbadv3_least_squares_004$**Least Squares** — A student says “because OLS found the best-fitting line, the linear model is correct.” Diagnose.$prompt_mat_qbadv3_least_squares_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_least_squares_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_004$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-005
  ('mat-qbadv3-least-squares-005', $title_mat_qbadv3_least_squares_005$Least Squares · Derivation and justification$title_mat_qbadv3_least_squares_005$, $prompt_mat_qbadv3_least_squares_005$**Least Squares** — Differentiate RSS=(y-Xβ)^T(y-Xβ) and derive the normal equations and full-rank solution.$prompt_mat_qbadv3_least_squares_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_least_squares_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_005$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-006
  ('mat-qbadv3-least-squares-006', $title_mat_qbadv3_least_squares_006$Least Squares · Code and computation$title_mat_qbadv3_least_squares_006$, $prompt_mat_qbadv3_least_squares_006$**Least Squares** — Give R/Python code to fit the same model both with built-in regression and with matrix algebra, and verify the coefficients match.$prompt_mat_qbadv3_least_squares_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_least_squares_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_006$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-007
  ('mat-qbadv3-least-squares-007', $title_mat_qbadv3_least_squares_007$Least Squares · Critical evaluation$title_mat_qbadv3_least_squares_007$, $prompt_mat_qbadv3_least_squares_007$**Least Squares** — Evaluate least squares under one severe vertical outlier and compare with LAD/robust regression.$prompt_mat_qbadv3_least_squares_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_least_squares_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_007$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-008
  ('mat-qbadv3-least-squares-008', $title_mat_qbadv3_least_squares_008$Least Squares · MSc/research extension$title_mat_qbadv3_least_squares_008$, $prompt_mat_qbadv3_least_squares_008$**Least Squares** — Explain projection matrices, hat matrix idempotence and the decomposition y=Hy+(I-H)y.$prompt_mat_qbadv3_least_squares_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_least_squares_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_008$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-009
  ('mat-qbadv3-least-squares-009', $title_mat_qbadv3_least_squares_009$Least Squares · Advanced topic · weighted least squares$title_mat_qbadv3_least_squares_009$, $prompt_mat_qbadv3_least_squares_009$**Least Squares** — Advanced integration: explain **weighted least squares** in the context of **Least Squares**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_least_squares_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_least_squares_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_009$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-010
  ('mat-qbadv3-least-squares-010', $title_mat_qbadv3_least_squares_010$Least Squares · Advanced topic · QR and numerical stability$title_mat_qbadv3_least_squares_010$, $prompt_mat_qbadv3_least_squares_010$**Least Squares** — Methods decision: a researcher is using **Least Squares**. Explain how **QR and numerical stability** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_least_squares_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_least_squares_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_010$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-011
  ('mat-qbadv3-least-squares-011', $title_mat_qbadv3_least_squares_011$Least Squares · Advanced topic · Frisch–Waugh–Lovell theorem$title_mat_qbadv3_least_squares_011$, $prompt_mat_qbadv3_least_squares_011$**Least Squares** — Design a computational or simulation check for **Frisch–Waugh–Lovell theorem** within **Least Squares**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_least_squares_011$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_least_squares_011$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_011$),
-- QBADV3_QUESTION mat-qbadv3-least-squares-012
  ('mat-qbadv3-least-squares-012', $title_mat_qbadv3_least_squares_012$Least Squares · Advanced topic · ridge comparison$title_mat_qbadv3_least_squares_012$, $prompt_mat_qbadv3_least_squares_012$**Least Squares** — Advanced integration: explain **ridge comparison** in the context of **Least Squares**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_least_squares_012$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_least_squares_012$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_least_squares_012$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-001
  ('mat-qbadv3-regression-intercept-001', $title_mat_qbadv3_regression_intercept_001$Regression Intercept · Misconception check$title_mat_qbadv3_regression_intercept_001$, $prompt_mat_qbadv3_regression_intercept_001$**Regression Intercept** — Which interpretation of an intercept is generally correct?$prompt_mat_qbadv3_regression_intercept_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_regression_intercept_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_001$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-002
  ('mat-qbadv3-regression-intercept-002', $title_mat_qbadv3_regression_intercept_002$Regression Intercept · Conceptual distinction$title_mat_qbadv3_regression_intercept_002$, $prompt_mat_qbadv3_regression_intercept_002$**Regression Intercept** — Explain the central meaning of **Regression Intercept** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_regression_intercept_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_regression_intercept_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_002$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-003
  ('mat-qbadv3-regression-intercept-003', $title_mat_qbadv3_regression_intercept_003$Regression Intercept · Applied problem$title_mat_qbadv3_regression_intercept_003$, $prompt_mat_qbadv3_regression_intercept_003$**Regression Intercept** — If yhat=12+2.5x, interpret the intercept when x is years since diagnosis and x=0 is diagnosis time.$prompt_mat_qbadv3_regression_intercept_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_regression_intercept_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_003$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-004
  ('mat-qbadv3-regression-intercept-004', $title_mat_qbadv3_regression_intercept_004$Regression Intercept · Diagnose the analysis$title_mat_qbadv3_regression_intercept_004$, $prompt_mat_qbadv3_regression_intercept_004$**Regression Intercept** — A model of adult blood pressure on age uses age in years and reports intercept at age 0. Evaluate.$prompt_mat_qbadv3_regression_intercept_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_regression_intercept_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_004$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-005
  ('mat-qbadv3-regression-intercept-005', $title_mat_qbadv3_regression_intercept_005$Regression Intercept · Derivation and justification$title_mat_qbadv3_regression_intercept_005$, $prompt_mat_qbadv3_regression_intercept_005$**Regression Intercept** — Show how centring X at c changes the intercept but leaves fitted values and slope unchanged.$prompt_mat_qbadv3_regression_intercept_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_regression_intercept_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_005$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-006
  ('mat-qbadv3-regression-intercept-006', $title_mat_qbadv3_regression_intercept_006$Regression Intercept · Code and computation$title_mat_qbadv3_regression_intercept_006$, $prompt_mat_qbadv3_regression_intercept_006$**Regression Intercept** — Show code to centre a predictor and verify predictions are unchanged while the intercept changes.$prompt_mat_qbadv3_regression_intercept_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_regression_intercept_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_006$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-007
  ('mat-qbadv3-regression-intercept-007', $title_mat_qbadv3_regression_intercept_007$Regression Intercept · Critical evaluation$title_mat_qbadv3_regression_intercept_007$, $prompt_mat_qbadv3_regression_intercept_007$**Regression Intercept** — Evaluate dropping the intercept solely because it is not statistically significant.$prompt_mat_qbadv3_regression_intercept_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_regression_intercept_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_007$),
-- QBADV3_QUESTION mat-qbadv3-regression-intercept-008
  ('mat-qbadv3-regression-intercept-008', $title_mat_qbadv3_regression_intercept_008$Regression Intercept · MSc/research extension$title_mat_qbadv3_regression_intercept_008$, $prompt_mat_qbadv3_regression_intercept_008$**Regression Intercept** — Explain intercept interpretation in models with interactions, dummy coding and transformed predictors.$prompt_mat_qbadv3_regression_intercept_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_regression_intercept_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_intercept_008$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-001
  ('mat-qbadv3-regression-slope-001', $title_mat_qbadv3_regression_slope_001$Regression Slope · Misconception check$title_mat_qbadv3_regression_slope_001$, $prompt_mat_qbadv3_regression_slope_001$**Regression Slope** — Which statement about a multiple-regression slope is correct?$prompt_mat_qbadv3_regression_slope_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_regression_slope_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_001$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-002
  ('mat-qbadv3-regression-slope-002', $title_mat_qbadv3_regression_slope_002$Regression Slope · Conceptual distinction$title_mat_qbadv3_regression_slope_002$, $prompt_mat_qbadv3_regression_slope_002$**Regression Slope** — Explain the central meaning of **Regression Slope** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_regression_slope_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_regression_slope_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_002$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-003
  ('mat-qbadv3-regression-slope-003', $title_mat_qbadv3_regression_slope_003$Regression Slope · Applied problem$title_mat_qbadv3_regression_slope_003$, $prompt_mat_qbadv3_regression_slope_003$**Regression Slope** — In yhat=8+1.2x, compute predicted difference between x=5 and x=9 and interpret.$prompt_mat_qbadv3_regression_slope_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_regression_slope_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_003$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-004
  ('mat-qbadv3-regression-slope-004', $title_mat_qbadv3_regression_slope_004$Regression Slope · Diagnose the analysis$title_mat_qbadv3_regression_slope_004$, $prompt_mat_qbadv3_regression_slope_004$**Regression Slope** — A coefficient is 0.05 per year and highly significant. The report says “age has a large effect.” Diagnose.$prompt_mat_qbadv3_regression_slope_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_regression_slope_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_004$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-005
  ('mat-qbadv3-regression-slope-005', $title_mat_qbadv3_regression_slope_005$Regression Slope · Derivation and justification$title_mat_qbadv3_regression_slope_005$, $prompt_mat_qbadv3_regression_slope_005$**Regression Slope** — Derive the simple-regression slope βhat1=Sxy/Sxx and show βhat1=r sy/sx.$prompt_mat_qbadv3_regression_slope_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_regression_slope_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_005$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-006
  ('mat-qbadv3-regression-slope-006', $title_mat_qbadv3_regression_slope_006$Regression Slope · Code and computation$title_mat_qbadv3_regression_slope_006$, $prompt_mat_qbadv3_regression_slope_006$**Regression Slope** — Give code to fit a linear spline or polynomial and explain how slope interpretation changes.$prompt_mat_qbadv3_regression_slope_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_regression_slope_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_006$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-007
  ('mat-qbadv3-regression-slope-007', $title_mat_qbadv3_regression_slope_007$Regression Slope · Critical evaluation$title_mat_qbadv3_regression_slope_007$, $prompt_mat_qbadv3_regression_slope_007$**Regression Slope** — Evaluate interpreting a slope when X has been standardised.$prompt_mat_qbadv3_regression_slope_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_regression_slope_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_007$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-008
  ('mat-qbadv3-regression-slope-008', $title_mat_qbadv3_regression_slope_008$Regression Slope · MSc/research extension$title_mat_qbadv3_regression_slope_008$, $prompt_mat_qbadv3_regression_slope_008$**Regression Slope** — Explain omitted-variable bias in the simple two-regressor linear setting and its relationship to slope interpretation.$prompt_mat_qbadv3_regression_slope_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_regression_slope_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_008$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-009
  ('mat-qbadv3-regression-slope-009', $title_mat_qbadv3_regression_slope_009$Regression Slope · Advanced topic · standardised coefficients$title_mat_qbadv3_regression_slope_009$, $prompt_mat_qbadv3_regression_slope_009$**Regression Slope** — Advanced integration: explain **standardised coefficients** in the context of **Regression Slope**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_regression_slope_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_regression_slope_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_009$),
-- QBADV3_QUESTION mat-qbadv3-regression-slope-010
  ('mat-qbadv3-regression-slope-010', $title_mat_qbadv3_regression_slope_010$Regression Slope · Advanced topic · interaction slopes$title_mat_qbadv3_regression_slope_010$, $prompt_mat_qbadv3_regression_slope_010$**Regression Slope** — Methods decision: a researcher is using **Regression Slope**. Explain how **interaction slopes** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_regression_slope_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_regression_slope_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_regression_slope_010$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-001
  ('mat-qbadv3-ols-sampling-properties-001', $title_mat_qbadv3_ols_sampling_properties_001$OLS Sampling Properties · Misconception check$title_mat_qbadv3_ols_sampling_properties_001$, $prompt_mat_qbadv3_ols_sampling_properties_001$**OLS Sampling Properties** — Which assumption is central to conditional unbiasedness of OLS?$prompt_mat_qbadv3_ols_sampling_properties_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_ols_sampling_properties_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_001$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-002
  ('mat-qbadv3-ols-sampling-properties-002', $title_mat_qbadv3_ols_sampling_properties_002$OLS Sampling Properties · Conceptual distinction$title_mat_qbadv3_ols_sampling_properties_002$, $prompt_mat_qbadv3_ols_sampling_properties_002$**OLS Sampling Properties** — Explain the central meaning of **OLS Sampling Properties** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_ols_sampling_properties_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_ols_sampling_properties_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_002$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-003
  ('mat-qbadv3-ols-sampling-properties-003', $title_mat_qbadv3_ols_sampling_properties_003$OLS Sampling Properties · Applied problem$title_mat_qbadv3_ols_sampling_properties_003$, $prompt_mat_qbadv3_ols_sampling_properties_003$**OLS Sampling Properties** — For simple regression with fixed X and σ²=9, Sxx=36, compute Var(βhat1) and its SD.$prompt_mat_qbadv3_ols_sampling_properties_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_ols_sampling_properties_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_003$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-004
  ('mat-qbadv3-ols-sampling-properties-004', $title_mat_qbadv3_ols_sampling_properties_004$OLS Sampling Properties · Diagnose the analysis$title_mat_qbadv3_ols_sampling_properties_004$, $prompt_mat_qbadv3_ols_sampling_properties_004$**OLS Sampling Properties** — A regression has heteroskedastic errors but E(ε|X)=0. A student says coefficients are biased. Diagnose.$prompt_mat_qbadv3_ols_sampling_properties_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_ols_sampling_properties_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_004$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-005
  ('mat-qbadv3-ols-sampling-properties-005', $title_mat_qbadv3_ols_sampling_properties_005$OLS Sampling Properties · Derivation and justification$title_mat_qbadv3_ols_sampling_properties_005$, $prompt_mat_qbadv3_ols_sampling_properties_005$**OLS Sampling Properties** — Derive βhat=β+(X^TX)^-1X^Tε and use it to obtain conditional expectation and variance.$prompt_mat_qbadv3_ols_sampling_properties_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_ols_sampling_properties_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_005$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-006
  ('mat-qbadv3-ols-sampling-properties-006', $title_mat_qbadv3_ols_sampling_properties_006$OLS Sampling Properties · Code and computation$title_mat_qbadv3_ols_sampling_properties_006$, $prompt_mat_qbadv3_ols_sampling_properties_006$**OLS Sampling Properties** — Give code to compare classical and HC3 robust standard errors for the same OLS coefficients.$prompt_mat_qbadv3_ols_sampling_properties_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_ols_sampling_properties_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_006$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-007
  ('mat-qbadv3-ols-sampling-properties-007', $title_mat_qbadv3_ols_sampling_properties_007$OLS Sampling Properties · Critical evaluation$title_mat_qbadv3_ols_sampling_properties_007$, $prompt_mat_qbadv3_ols_sampling_properties_007$**OLS Sampling Properties** — Evaluate the statement “Gauss–Markov proves OLS is the best estimator.”$prompt_mat_qbadv3_ols_sampling_properties_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_ols_sampling_properties_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_007$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-008
  ('mat-qbadv3-ols-sampling-properties-008', $title_mat_qbadv3_ols_sampling_properties_008$OLS Sampling Properties · MSc/research extension$title_mat_qbadv3_ols_sampling_properties_008$, $prompt_mat_qbadv3_ols_sampling_properties_008$**OLS Sampling Properties** — Explain asymptotic normality of OLS under random design and why sandwich covariance appears under heteroskedasticity.$prompt_mat_qbadv3_ols_sampling_properties_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_ols_sampling_properties_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_008$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-009
  ('mat-qbadv3-ols-sampling-properties-009', $title_mat_qbadv3_ols_sampling_properties_009$OLS Sampling Properties · Advanced topic · finite-sample t and F theory$title_mat_qbadv3_ols_sampling_properties_009$, $prompt_mat_qbadv3_ols_sampling_properties_009$**OLS Sampling Properties** — Advanced integration: explain **finite-sample t and F theory** in the context of **OLS Sampling Properties**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_ols_sampling_properties_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_ols_sampling_properties_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_009$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-010
  ('mat-qbadv3-ols-sampling-properties-010', $title_mat_qbadv3_ols_sampling_properties_010$OLS Sampling Properties · Advanced topic · endogeneity$title_mat_qbadv3_ols_sampling_properties_010$, $prompt_mat_qbadv3_ols_sampling_properties_010$**OLS Sampling Properties** — Methods decision: a researcher is using **OLS Sampling Properties**. Explain how **endogeneity** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_ols_sampling_properties_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_ols_sampling_properties_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_010$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-011
  ('mat-qbadv3-ols-sampling-properties-011', $title_mat_qbadv3_ols_sampling_properties_011$OLS Sampling Properties · Advanced topic · cluster dependence$title_mat_qbadv3_ols_sampling_properties_011$, $prompt_mat_qbadv3_ols_sampling_properties_011$**OLS Sampling Properties** — Design a computational or simulation check for **cluster dependence** within **OLS Sampling Properties**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_ols_sampling_properties_011$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_ols_sampling_properties_011$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_011$),
-- QBADV3_QUESTION mat-qbadv3-ols-sampling-properties-012
  ('mat-qbadv3-ols-sampling-properties-012', $title_mat_qbadv3_ols_sampling_properties_012$OLS Sampling Properties · Advanced topic · best linear projection$title_mat_qbadv3_ols_sampling_properties_012$, $prompt_mat_qbadv3_ols_sampling_properties_012$**OLS Sampling Properties** — Advanced integration: explain **best linear projection** in the context of **OLS Sampling Properties**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_ols_sampling_properties_012$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_ols_sampling_properties_012$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_ols_sampling_properties_012$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-001
  ('mat-qbadv3-adjusted-coefficient-001', $title_mat_qbadv3_adjusted_coefficient_001$Adjusted Coefficient · Misconception check$title_mat_qbadv3_adjusted_coefficient_001$, $prompt_mat_qbadv3_adjusted_coefficient_001$**Adjusted Coefficient** — Which statement is most defensible?$prompt_mat_qbadv3_adjusted_coefficient_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_adjusted_coefficient_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_001$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-002
  ('mat-qbadv3-adjusted-coefficient-002', $title_mat_qbadv3_adjusted_coefficient_002$Adjusted Coefficient · Conceptual distinction$title_mat_qbadv3_adjusted_coefficient_002$, $prompt_mat_qbadv3_adjusted_coefficient_002$**Adjusted Coefficient** — Explain the central meaning of **Adjusted Coefficient** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_adjusted_coefficient_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_adjusted_coefficient_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_002$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-003
  ('mat-qbadv3-adjusted-coefficient-003', $title_mat_qbadv3_adjusted_coefficient_003$Adjusted Coefficient · Applied problem$title_mat_qbadv3_adjusted_coefficient_003$, $prompt_mat_qbadv3_adjusted_coefficient_003$**Adjusted Coefficient** — A crude slope is 2.0 and adjusted slope is 1.2 after including age. Give two possible explanations besides “age is a confounder.”$prompt_mat_qbadv3_adjusted_coefficient_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_adjusted_coefficient_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_003$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-004
  ('mat-qbadv3-adjusted-coefficient-004', $title_mat_qbadv3_adjusted_coefficient_004$Adjusted Coefficient · Diagnose the analysis$title_mat_qbadv3_adjusted_coefficient_004$, $prompt_mat_qbadv3_adjusted_coefficient_004$**Adjusted Coefficient** — A researcher adjusts for a post-treatment biomarker and calls the treatment coefficient the total effect. Diagnose.$prompt_mat_qbadv3_adjusted_coefficient_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_adjusted_coefficient_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_004$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-005
  ('mat-qbadv3-adjusted-coefficient-005', $title_mat_qbadv3_adjusted_coefficient_005$Adjusted Coefficient · Derivation and justification$title_mat_qbadv3_adjusted_coefficient_005$, $prompt_mat_qbadv3_adjusted_coefficient_005$**Adjusted Coefficient** — Use the Frisch–Waugh–Lovell theorem to explain the adjusted coefficient for X in regression of Y on X and Z.$prompt_mat_qbadv3_adjusted_coefficient_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_adjusted_coefficient_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_005$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-006
  ('mat-qbadv3-adjusted-coefficient-006', $title_mat_qbadv3_adjusted_coefficient_006$Adjusted Coefficient · Code and computation$title_mat_qbadv3_adjusted_coefficient_006$, $prompt_mat_qbadv3_adjusted_coefficient_006$**Adjusted Coefficient** — Give code to fit crude and adjusted models and then standardise predictions to obtain a marginal adjusted contrast.$prompt_mat_qbadv3_adjusted_coefficient_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_adjusted_coefficient_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_006$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-007
  ('mat-qbadv3-adjusted-coefficient-007', $title_mat_qbadv3_adjusted_coefficient_007$Adjusted Coefficient · Critical evaluation$title_mat_qbadv3_adjusted_coefficient_007$, $prompt_mat_qbadv3_adjusted_coefficient_007$**Adjusted Coefficient** — Evaluate “adjusted is always better than unadjusted.”$prompt_mat_qbadv3_adjusted_coefficient_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_adjusted_coefficient_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_007$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-008
  ('mat-qbadv3-adjusted-coefficient-008', $title_mat_qbadv3_adjusted_coefficient_008$Adjusted Coefficient · MSc/research extension$title_mat_qbadv3_adjusted_coefficient_008$, $prompt_mat_qbadv3_adjusted_coefficient_008$**Adjusted Coefficient** — Explain collapsibility/non-collapsibility and why logistic or Cox adjusted coefficients can change without confounding.$prompt_mat_qbadv3_adjusted_coefficient_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_adjusted_coefficient_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_008$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-009
  ('mat-qbadv3-adjusted-coefficient-009', $title_mat_qbadv3_adjusted_coefficient_009$Adjusted Coefficient · Advanced topic · causal adjustment sets$title_mat_qbadv3_adjusted_coefficient_009$, $prompt_mat_qbadv3_adjusted_coefficient_009$**Adjusted Coefficient** — Advanced integration: explain **causal adjustment sets** in the context of **Adjusted Coefficient**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_adjusted_coefficient_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_adjusted_coefficient_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_009$),
-- QBADV3_QUESTION mat-qbadv3-adjusted-coefficient-010
  ('mat-qbadv3-adjusted-coefficient-010', $title_mat_qbadv3_adjusted_coefficient_010$Adjusted Coefficient · Advanced topic · standardisation versus conditional coefficients$title_mat_qbadv3_adjusted_coefficient_010$, $prompt_mat_qbadv3_adjusted_coefficient_010$**Adjusted Coefficient** — Methods decision: a researcher is using **Adjusted Coefficient**. Explain how **standardisation versus conditional coefficients** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_adjusted_coefficient_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_adjusted_coefficient_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_adjusted_coefficient_010$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-001
  ('mat-qbadv3-multicollinearity-001', $title_mat_qbadv3_multicollinearity_001$Multicollinearity · Misconception check$title_mat_qbadv3_multicollinearity_001$, $prompt_mat_qbadv3_multicollinearity_001$**Multicollinearity** — Which statement is correct?$prompt_mat_qbadv3_multicollinearity_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_multicollinearity_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_001$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-002
  ('mat-qbadv3-multicollinearity-002', $title_mat_qbadv3_multicollinearity_002$Multicollinearity · Conceptual distinction$title_mat_qbadv3_multicollinearity_002$, $prompt_mat_qbadv3_multicollinearity_002$**Multicollinearity** — Explain the central meaning of **Multicollinearity** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_multicollinearity_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_multicollinearity_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_002$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-003
  ('mat-qbadv3-multicollinearity-003', $title_mat_qbadv3_multicollinearity_003$Multicollinearity · Applied problem$title_mat_qbadv3_multicollinearity_003$, $prompt_mat_qbadv3_multicollinearity_003$**Multicollinearity** — If R_j²=0.90 from regressing X_j on other predictors, compute VIF_j.$prompt_mat_qbadv3_multicollinearity_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_multicollinearity_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_003$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-004
  ('mat-qbadv3-multicollinearity-004', $title_mat_qbadv3_multicollinearity_004$Multicollinearity · Diagnose the analysis$title_mat_qbadv3_multicollinearity_004$, $prompt_mat_qbadv3_multicollinearity_004$**Multicollinearity** — Two biomarkers correlate 0.99; individual coefficients change signs across bootstrap samples but combined prediction is stable. Explain.$prompt_mat_qbadv3_multicollinearity_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_multicollinearity_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_004$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-005
  ('mat-qbadv3-multicollinearity-005', $title_mat_qbadv3_multicollinearity_005$Multicollinearity · Derivation and justification$title_mat_qbadv3_multicollinearity_005$, $prompt_mat_qbadv3_multicollinearity_005$**Multicollinearity** — Derive VIF_j=1/(1-R_j²) for the variance of a slope coefficient.$prompt_mat_qbadv3_multicollinearity_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_multicollinearity_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_005$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-006
  ('mat-qbadv3-multicollinearity-006', $title_mat_qbadv3_multicollinearity_006$Multicollinearity · Code and computation$title_mat_qbadv3_multicollinearity_006$, $prompt_mat_qbadv3_multicollinearity_006$**Multicollinearity** — Give code for VIF, condition number and coefficient bootstrap diagnostics.$prompt_mat_qbadv3_multicollinearity_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_multicollinearity_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_006$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-007
  ('mat-qbadv3-multicollinearity-007', $title_mat_qbadv3_multicollinearity_007$Multicollinearity · Critical evaluation$title_mat_qbadv3_multicollinearity_007$, $prompt_mat_qbadv3_multicollinearity_007$**Multicollinearity** — Evaluate deleting whichever variable has the highest VIF until all VIFs are below 5.$prompt_mat_qbadv3_multicollinearity_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_multicollinearity_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_007$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-008
  ('mat-qbadv3-multicollinearity-008', $title_mat_qbadv3_multicollinearity_008$Multicollinearity · MSc/research extension$title_mat_qbadv3_multicollinearity_008$, $prompt_mat_qbadv3_multicollinearity_008$**Multicollinearity** — Explain multicollinearity through singular values and the geometry of X^TX.$prompt_mat_qbadv3_multicollinearity_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_multicollinearity_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_008$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-009
  ('mat-qbadv3-multicollinearity-009', $title_mat_qbadv3_multicollinearity_009$Multicollinearity · Advanced topic · ridge regularisation$title_mat_qbadv3_multicollinearity_009$, $prompt_mat_qbadv3_multicollinearity_009$**Multicollinearity** — Advanced integration: explain **ridge regularisation** in the context of **Multicollinearity**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_multicollinearity_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_multicollinearity_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_009$),
-- QBADV3_QUESTION mat-qbadv3-multicollinearity-010
  ('mat-qbadv3-multicollinearity-010', $title_mat_qbadv3_multicollinearity_010$Multicollinearity · Advanced topic · designed experiments$title_mat_qbadv3_multicollinearity_010$, $prompt_mat_qbadv3_multicollinearity_010$**Multicollinearity** — Methods decision: a researcher is using **Multicollinearity**. Explain how **designed experiments** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_multicollinearity_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_multicollinearity_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_multicollinearity_010$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-001
  ('mat-qbadv3-residual-analysis-001', $title_mat_qbadv3_residual_analysis_001$Residual Analysis · Misconception check$title_mat_qbadv3_residual_analysis_001$, $prompt_mat_qbadv3_residual_analysis_001$**Residual Analysis** — Which statement is correct?$prompt_mat_qbadv3_residual_analysis_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_residual_analysis_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_001$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-002
  ('mat-qbadv3-residual-analysis-002', $title_mat_qbadv3_residual_analysis_002$Residual Analysis · Conceptual distinction$title_mat_qbadv3_residual_analysis_002$, $prompt_mat_qbadv3_residual_analysis_002$**Residual Analysis** — Explain the central meaning of **Residual Analysis** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_residual_analysis_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_residual_analysis_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_002$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-003
  ('mat-qbadv3-residual-analysis-003', $title_mat_qbadv3_residual_analysis_003$Residual Analysis · Applied problem$title_mat_qbadv3_residual_analysis_003$, $prompt_mat_qbadv3_residual_analysis_003$**Residual Analysis** — Given observed y=(2,5,5) and fitted values=(3,4,5), compute residuals and RSS.$prompt_mat_qbadv3_residual_analysis_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_residual_analysis_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_003$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-004
  ('mat-qbadv3-residual-analysis-004', $title_mat_qbadv3_residual_analysis_004$Residual Analysis · Diagnose the analysis$title_mat_qbadv3_residual_analysis_004$, $prompt_mat_qbadv3_residual_analysis_004$**Residual Analysis** — A residual-vs-fitted plot shows a clear U-shape. What assumption/problem does it suggest and what should be done?$prompt_mat_qbadv3_residual_analysis_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_residual_analysis_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_004$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-005
  ('mat-qbadv3-residual-analysis-005', $title_mat_qbadv3_residual_analysis_005$Residual Analysis · Derivation and justification$title_mat_qbadv3_residual_analysis_005$, $prompt_mat_qbadv3_residual_analysis_005$**Residual Analysis** — Show that OLS residuals are orthogonal to every column of X and hence sum to zero when an intercept is included.$prompt_mat_qbadv3_residual_analysis_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_residual_analysis_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_005$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-006
  ('mat-qbadv3-residual-analysis-006', $title_mat_qbadv3_residual_analysis_006$Residual Analysis · Code and computation$title_mat_qbadv3_residual_analysis_006$, $prompt_mat_qbadv3_residual_analysis_006$**Residual Analysis** — Give code to obtain residual-vs-fitted, Q–Q, leverage and Cook’s-distance diagnostics.$prompt_mat_qbadv3_residual_analysis_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_residual_analysis_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_006$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-007
  ('mat-qbadv3-residual-analysis-007', $title_mat_qbadv3_residual_analysis_007$Residual Analysis · Critical evaluation$title_mat_qbadv3_residual_analysis_007$, $prompt_mat_qbadv3_residual_analysis_007$**Residual Analysis** — Evaluate deleting all observations with |studentised residual|>2.$prompt_mat_qbadv3_residual_analysis_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_residual_analysis_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_007$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-008
  ('mat-qbadv3-residual-analysis-008', $title_mat_qbadv3_residual_analysis_008$Residual Analysis · MSc/research extension$title_mat_qbadv3_residual_analysis_008$, $prompt_mat_qbadv3_residual_analysis_008$**Residual Analysis** — Explain externally studentised residuals, leverage-adjusted variance and influence diagnostics.$prompt_mat_qbadv3_residual_analysis_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_residual_analysis_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_008$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-009
  ('mat-qbadv3-residual-analysis-009', $title_mat_qbadv3_residual_analysis_009$Residual Analysis · Advanced topic · partial residuals$title_mat_qbadv3_residual_analysis_009$, $prompt_mat_qbadv3_residual_analysis_009$**Residual Analysis** — Advanced integration: explain **partial residuals** in the context of **Residual Analysis**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_residual_analysis_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_residual_analysis_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_009$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-010
  ('mat-qbadv3-residual-analysis-010', $title_mat_qbadv3_residual_analysis_010$Residual Analysis · Advanced topic · cross-validation residuals$title_mat_qbadv3_residual_analysis_010$, $prompt_mat_qbadv3_residual_analysis_010$**Residual Analysis** — Methods decision: a researcher is using **Residual Analysis**. Explain how **cross-validation residuals** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_residual_analysis_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_residual_analysis_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_010$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-011
  ('mat-qbadv3-residual-analysis-011', $title_mat_qbadv3_residual_analysis_011$Residual Analysis · Advanced topic · GLM residuals$title_mat_qbadv3_residual_analysis_011$, $prompt_mat_qbadv3_residual_analysis_011$**Residual Analysis** — Design a computational or simulation check for **GLM residuals** within **Residual Analysis**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_residual_analysis_011$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_residual_analysis_011$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_011$),
-- QBADV3_QUESTION mat-qbadv3-residual-analysis-012
  ('mat-qbadv3-residual-analysis-012', $title_mat_qbadv3_residual_analysis_012$Residual Analysis · Advanced topic · time-series dependence$title_mat_qbadv3_residual_analysis_012$, $prompt_mat_qbadv3_residual_analysis_012$**Residual Analysis** — Advanced integration: explain **time-series dependence** in the context of **Residual Analysis**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_residual_analysis_012$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_residual_analysis_012$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_residual_analysis_012$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-001
  ('mat-qbadv3-heteroskedasticity-001', $title_mat_qbadv3_heteroskedasticity_001$Heteroskedasticity · Misconception check$title_mat_qbadv3_heteroskedasticity_001$, $prompt_mat_qbadv3_heteroskedasticity_001$**Heteroskedasticity** — Which statement is correct under E(ε|X)=0?$prompt_mat_qbadv3_heteroskedasticity_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_heteroskedasticity_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_001$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-002
  ('mat-qbadv3-heteroskedasticity-002', $title_mat_qbadv3_heteroskedasticity_002$Heteroskedasticity · Conceptual distinction$title_mat_qbadv3_heteroskedasticity_002$, $prompt_mat_qbadv3_heteroskedasticity_002$**Heteroskedasticity** — Explain the central meaning of **Heteroskedasticity** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_heteroskedasticity_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_heteroskedasticity_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_002$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-003
  ('mat-qbadv3-heteroskedasticity-003', $title_mat_qbadv3_heteroskedasticity_003$Heteroskedasticity · Applied problem$title_mat_qbadv3_heteroskedasticity_003$, $prompt_mat_qbadv3_heteroskedasticity_003$**Heteroskedasticity** — If residual variance is four times larger in one region of X, what happens to the standard deviation of errors there?$prompt_mat_qbadv3_heteroskedasticity_003$, 'interpretation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_heteroskedasticity_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_003$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-004
  ('mat-qbadv3-heteroskedasticity-004', $title_mat_qbadv3_heteroskedasticity_004$Heteroskedasticity · Diagnose the analysis$title_mat_qbadv3_heteroskedasticity_004$, $prompt_mat_qbadv3_heteroskedasticity_004$**Heteroskedasticity** — A funnel-shaped residual-vs-fitted plot appears. The analyst keeps classical SEs because “n is large.” Evaluate.$prompt_mat_qbadv3_heteroskedasticity_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_heteroskedasticity_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_004$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-005
  ('mat-qbadv3-heteroskedasticity-005', $title_mat_qbadv3_heteroskedasticity_005$Heteroskedasticity · Derivation and justification$title_mat_qbadv3_heteroskedasticity_005$, $prompt_mat_qbadv3_heteroskedasticity_005$**Heteroskedasticity** — Derive the general OLS covariance (X^TX)^-1 X^T Ω X (X^TX)^-1 and show the homoskedastic simplification.$prompt_mat_qbadv3_heteroskedasticity_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_heteroskedasticity_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_005$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-006
  ('mat-qbadv3-heteroskedasticity-006', $title_mat_qbadv3_heteroskedasticity_006$Heteroskedasticity · Code and computation$title_mat_qbadv3_heteroskedasticity_006$, $prompt_mat_qbadv3_heteroskedasticity_006$**Heteroskedasticity** — Give code for Breusch–Pagan diagnostics and HC3 standard errors, and explain why a formal test is not enough.$prompt_mat_qbadv3_heteroskedasticity_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_heteroskedasticity_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_006$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-007
  ('mat-qbadv3-heteroskedasticity-007', $title_mat_qbadv3_heteroskedasticity_007$Heteroskedasticity · Critical evaluation$title_mat_qbadv3_heteroskedasticity_007$, $prompt_mat_qbadv3_heteroskedasticity_007$**Heteroskedasticity** — Compare robust SEs, weighted least squares and variance-stabilising transformations.$prompt_mat_qbadv3_heteroskedasticity_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_heteroskedasticity_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_007$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-008
  ('mat-qbadv3-heteroskedasticity-008', $title_mat_qbadv3_heteroskedasticity_008$Heteroskedasticity · MSc/research extension$title_mat_qbadv3_heteroskedasticity_008$, $prompt_mat_qbadv3_heteroskedasticity_008$**Heteroskedasticity** — Explain White/HC sandwich estimators and why HC3 is often preferred in smaller samples.$prompt_mat_qbadv3_heteroskedasticity_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_heteroskedasticity_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_008$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-009
  ('mat-qbadv3-heteroskedasticity-009', $title_mat_qbadv3_heteroskedasticity_009$Heteroskedasticity · Advanced topic · GLS efficiency$title_mat_qbadv3_heteroskedasticity_009$, $prompt_mat_qbadv3_heteroskedasticity_009$**Heteroskedasticity** — Advanced integration: explain **GLS efficiency** in the context of **Heteroskedasticity**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_heteroskedasticity_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_heteroskedasticity_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_009$),
-- QBADV3_QUESTION mat-qbadv3-heteroskedasticity-010
  ('mat-qbadv3-heteroskedasticity-010', $title_mat_qbadv3_heteroskedasticity_010$Heteroskedasticity · Advanced topic · heteroskedasticity and prediction$title_mat_qbadv3_heteroskedasticity_010$, $prompt_mat_qbadv3_heteroskedasticity_010$**Heteroskedasticity** — Methods decision: a researcher is using **Heteroskedasticity**. Explain how **heteroskedasticity and prediction** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_heteroskedasticity_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_heteroskedasticity_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_heteroskedasticity_010$)
on conflict (slug) do nothing;

-- PRIMARY CONCEPT MAPPINGS
with mappings(question_slug, concept_slug, concept_name) as (
  values
    ('mat-qbadv3-pearson-correlation-001', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-002', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-003', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-004', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-005', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-006', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-007', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-008', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-009', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-pearson-correlation-010', 'pearson-correlation', 'Pearson Correlation'),
    ('mat-qbadv3-spearman-correlation-001', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-002', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-003', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-004', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-005', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-006', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-007', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-spearman-correlation-008', 'spearman-correlation', 'Spearman Correlation'),
    ('mat-qbadv3-least-squares-001', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-002', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-003', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-004', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-005', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-006', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-007', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-008', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-009', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-010', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-011', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-least-squares-012', 'least-squares', 'Least Squares'),
    ('mat-qbadv3-regression-intercept-001', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-002', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-003', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-004', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-005', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-006', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-007', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-intercept-008', 'regression-intercept', 'Regression Intercept'),
    ('mat-qbadv3-regression-slope-001', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-002', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-003', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-004', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-005', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-006', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-007', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-008', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-009', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-regression-slope-010', 'regression-slope', 'Regression Slope'),
    ('mat-qbadv3-ols-sampling-properties-001', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-002', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-003', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-004', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-005', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-006', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-007', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-008', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-009', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-010', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-011', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-ols-sampling-properties-012', 'ols-sampling-properties', 'OLS Sampling Properties'),
    ('mat-qbadv3-adjusted-coefficient-001', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-002', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-003', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-004', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-005', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-006', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-007', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-008', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-009', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-adjusted-coefficient-010', 'adjusted-coefficient', 'Adjusted Coefficient'),
    ('mat-qbadv3-multicollinearity-001', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-002', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-003', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-004', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-005', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-006', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-007', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-008', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-009', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-multicollinearity-010', 'multicollinearity', 'Multicollinearity'),
    ('mat-qbadv3-residual-analysis-001', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-002', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-003', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-004', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-005', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-006', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-007', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-008', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-009', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-010', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-011', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-residual-analysis-012', 'residual-analysis', 'Residual Analysis'),
    ('mat-qbadv3-heteroskedasticity-001', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-002', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-003', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-004', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-005', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-006', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-007', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-008', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-009', 'heteroskedasticity', 'Heteroskedasticity'),
    ('mat-qbadv3-heteroskedasticity-010', 'heteroskedasticity', 'Heteroskedasticity')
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
    ('mat-qbadv3-pearson-correlation-001', 'pearson-correlation', 'Pearson Correlation', 'understand'),
    ('mat-qbadv3-pearson-correlation-002', 'pearson-correlation', 'Pearson Correlation', 'understand'),
    ('mat-qbadv3-pearson-correlation-003', 'pearson-correlation', 'Pearson Correlation', 'apply'),
    ('mat-qbadv3-pearson-correlation-004', 'pearson-correlation', 'Pearson Correlation', 'analyse'),
    ('mat-qbadv3-pearson-correlation-005', 'pearson-correlation', 'Pearson Correlation', 'analyse'),
    ('mat-qbadv3-pearson-correlation-006', 'pearson-correlation', 'Pearson Correlation', 'apply'),
    ('mat-qbadv3-pearson-correlation-007', 'pearson-correlation', 'Pearson Correlation', 'evaluate'),
    ('mat-qbadv3-pearson-correlation-008', 'pearson-correlation', 'Pearson Correlation', 'evaluate'),
    ('mat-qbadv3-pearson-correlation-009', 'pearson-correlation', 'Pearson Correlation', 'analyse'),
    ('mat-qbadv3-pearson-correlation-010', 'pearson-correlation', 'Pearson Correlation', 'evaluate'),
    ('mat-qbadv3-spearman-correlation-001', 'spearman-correlation', 'Spearman Correlation', 'understand'),
    ('mat-qbadv3-spearman-correlation-002', 'spearman-correlation', 'Spearman Correlation', 'understand'),
    ('mat-qbadv3-spearman-correlation-003', 'spearman-correlation', 'Spearman Correlation', 'apply'),
    ('mat-qbadv3-spearman-correlation-004', 'spearman-correlation', 'Spearman Correlation', 'analyse'),
    ('mat-qbadv3-spearman-correlation-005', 'spearman-correlation', 'Spearman Correlation', 'analyse'),
    ('mat-qbadv3-spearman-correlation-006', 'spearman-correlation', 'Spearman Correlation', 'apply'),
    ('mat-qbadv3-spearman-correlation-007', 'spearman-correlation', 'Spearman Correlation', 'evaluate'),
    ('mat-qbadv3-spearman-correlation-008', 'spearman-correlation', 'Spearman Correlation', 'evaluate'),
    ('mat-qbadv3-least-squares-001', 'least-squares', 'Least Squares', 'understand'),
    ('mat-qbadv3-least-squares-002', 'least-squares', 'Least Squares', 'understand'),
    ('mat-qbadv3-least-squares-003', 'least-squares', 'Least Squares', 'apply'),
    ('mat-qbadv3-least-squares-004', 'least-squares', 'Least Squares', 'analyse'),
    ('mat-qbadv3-least-squares-005', 'least-squares', 'Least Squares', 'analyse'),
    ('mat-qbadv3-least-squares-006', 'least-squares', 'Least Squares', 'apply'),
    ('mat-qbadv3-least-squares-007', 'least-squares', 'Least Squares', 'evaluate'),
    ('mat-qbadv3-least-squares-008', 'least-squares', 'Least Squares', 'evaluate'),
    ('mat-qbadv3-least-squares-009', 'least-squares', 'Least Squares', 'analyse'),
    ('mat-qbadv3-least-squares-010', 'least-squares', 'Least Squares', 'evaluate'),
    ('mat-qbadv3-least-squares-011', 'least-squares', 'Least Squares', 'evaluate'),
    ('mat-qbadv3-least-squares-012', 'least-squares', 'Least Squares', 'analyse'),
    ('mat-qbadv3-regression-intercept-001', 'regression-intercept', 'Regression Intercept', 'understand'),
    ('mat-qbadv3-regression-intercept-002', 'regression-intercept', 'Regression Intercept', 'understand'),
    ('mat-qbadv3-regression-intercept-003', 'regression-intercept', 'Regression Intercept', 'apply'),
    ('mat-qbadv3-regression-intercept-004', 'regression-intercept', 'Regression Intercept', 'analyse'),
    ('mat-qbadv3-regression-intercept-005', 'regression-intercept', 'Regression Intercept', 'analyse'),
    ('mat-qbadv3-regression-intercept-006', 'regression-intercept', 'Regression Intercept', 'apply'),
    ('mat-qbadv3-regression-intercept-007', 'regression-intercept', 'Regression Intercept', 'evaluate'),
    ('mat-qbadv3-regression-intercept-008', 'regression-intercept', 'Regression Intercept', 'evaluate'),
    ('mat-qbadv3-regression-slope-001', 'regression-slope', 'Regression Slope', 'understand'),
    ('mat-qbadv3-regression-slope-002', 'regression-slope', 'Regression Slope', 'understand'),
    ('mat-qbadv3-regression-slope-003', 'regression-slope', 'Regression Slope', 'apply'),
    ('mat-qbadv3-regression-slope-004', 'regression-slope', 'Regression Slope', 'analyse'),
    ('mat-qbadv3-regression-slope-005', 'regression-slope', 'Regression Slope', 'analyse'),
    ('mat-qbadv3-regression-slope-006', 'regression-slope', 'Regression Slope', 'apply'),
    ('mat-qbadv3-regression-slope-007', 'regression-slope', 'Regression Slope', 'evaluate'),
    ('mat-qbadv3-regression-slope-008', 'regression-slope', 'Regression Slope', 'evaluate'),
    ('mat-qbadv3-regression-slope-009', 'regression-slope', 'Regression Slope', 'analyse'),
    ('mat-qbadv3-regression-slope-010', 'regression-slope', 'Regression Slope', 'evaluate'),
    ('mat-qbadv3-ols-sampling-properties-001', 'ols-sampling-properties', 'OLS Sampling Properties', 'understand'),
    ('mat-qbadv3-ols-sampling-properties-002', 'ols-sampling-properties', 'OLS Sampling Properties', 'understand'),
    ('mat-qbadv3-ols-sampling-properties-003', 'ols-sampling-properties', 'OLS Sampling Properties', 'apply'),
    ('mat-qbadv3-ols-sampling-properties-004', 'ols-sampling-properties', 'OLS Sampling Properties', 'analyse'),
    ('mat-qbadv3-ols-sampling-properties-005', 'ols-sampling-properties', 'OLS Sampling Properties', 'analyse'),
    ('mat-qbadv3-ols-sampling-properties-006', 'ols-sampling-properties', 'OLS Sampling Properties', 'apply'),
    ('mat-qbadv3-ols-sampling-properties-007', 'ols-sampling-properties', 'OLS Sampling Properties', 'evaluate'),
    ('mat-qbadv3-ols-sampling-properties-008', 'ols-sampling-properties', 'OLS Sampling Properties', 'evaluate'),
    ('mat-qbadv3-ols-sampling-properties-009', 'ols-sampling-properties', 'OLS Sampling Properties', 'analyse'),
    ('mat-qbadv3-ols-sampling-properties-010', 'ols-sampling-properties', 'OLS Sampling Properties', 'evaluate'),
    ('mat-qbadv3-ols-sampling-properties-011', 'ols-sampling-properties', 'OLS Sampling Properties', 'evaluate'),
    ('mat-qbadv3-ols-sampling-properties-012', 'ols-sampling-properties', 'OLS Sampling Properties', 'analyse'),
    ('mat-qbadv3-adjusted-coefficient-001', 'adjusted-coefficient', 'Adjusted Coefficient', 'understand'),
    ('mat-qbadv3-adjusted-coefficient-002', 'adjusted-coefficient', 'Adjusted Coefficient', 'understand'),
    ('mat-qbadv3-adjusted-coefficient-003', 'adjusted-coefficient', 'Adjusted Coefficient', 'apply'),
    ('mat-qbadv3-adjusted-coefficient-004', 'adjusted-coefficient', 'Adjusted Coefficient', 'analyse'),
    ('mat-qbadv3-adjusted-coefficient-005', 'adjusted-coefficient', 'Adjusted Coefficient', 'analyse'),
    ('mat-qbadv3-adjusted-coefficient-006', 'adjusted-coefficient', 'Adjusted Coefficient', 'apply'),
    ('mat-qbadv3-adjusted-coefficient-007', 'adjusted-coefficient', 'Adjusted Coefficient', 'evaluate'),
    ('mat-qbadv3-adjusted-coefficient-008', 'adjusted-coefficient', 'Adjusted Coefficient', 'evaluate'),
    ('mat-qbadv3-adjusted-coefficient-009', 'adjusted-coefficient', 'Adjusted Coefficient', 'analyse'),
    ('mat-qbadv3-adjusted-coefficient-010', 'adjusted-coefficient', 'Adjusted Coefficient', 'evaluate'),
    ('mat-qbadv3-multicollinearity-001', 'multicollinearity', 'Multicollinearity', 'understand'),
    ('mat-qbadv3-multicollinearity-002', 'multicollinearity', 'Multicollinearity', 'understand'),
    ('mat-qbadv3-multicollinearity-003', 'multicollinearity', 'Multicollinearity', 'apply'),
    ('mat-qbadv3-multicollinearity-004', 'multicollinearity', 'Multicollinearity', 'analyse'),
    ('mat-qbadv3-multicollinearity-005', 'multicollinearity', 'Multicollinearity', 'analyse'),
    ('mat-qbadv3-multicollinearity-006', 'multicollinearity', 'Multicollinearity', 'apply'),
    ('mat-qbadv3-multicollinearity-007', 'multicollinearity', 'Multicollinearity', 'evaluate'),
    ('mat-qbadv3-multicollinearity-008', 'multicollinearity', 'Multicollinearity', 'evaluate'),
    ('mat-qbadv3-multicollinearity-009', 'multicollinearity', 'Multicollinearity', 'analyse'),
    ('mat-qbadv3-multicollinearity-010', 'multicollinearity', 'Multicollinearity', 'evaluate'),
    ('mat-qbadv3-residual-analysis-001', 'residual-analysis', 'Residual Analysis', 'understand'),
    ('mat-qbadv3-residual-analysis-002', 'residual-analysis', 'Residual Analysis', 'understand'),
    ('mat-qbadv3-residual-analysis-003', 'residual-analysis', 'Residual Analysis', 'apply'),
    ('mat-qbadv3-residual-analysis-004', 'residual-analysis', 'Residual Analysis', 'analyse'),
    ('mat-qbadv3-residual-analysis-005', 'residual-analysis', 'Residual Analysis', 'analyse'),
    ('mat-qbadv3-residual-analysis-006', 'residual-analysis', 'Residual Analysis', 'apply'),
    ('mat-qbadv3-residual-analysis-007', 'residual-analysis', 'Residual Analysis', 'evaluate'),
    ('mat-qbadv3-residual-analysis-008', 'residual-analysis', 'Residual Analysis', 'evaluate'),
    ('mat-qbadv3-residual-analysis-009', 'residual-analysis', 'Residual Analysis', 'analyse'),
    ('mat-qbadv3-residual-analysis-010', 'residual-analysis', 'Residual Analysis', 'evaluate'),
    ('mat-qbadv3-residual-analysis-011', 'residual-analysis', 'Residual Analysis', 'evaluate'),
    ('mat-qbadv3-residual-analysis-012', 'residual-analysis', 'Residual Analysis', 'analyse'),
    ('mat-qbadv3-heteroskedasticity-001', 'heteroskedasticity', 'Heteroskedasticity', 'understand'),
    ('mat-qbadv3-heteroskedasticity-002', 'heteroskedasticity', 'Heteroskedasticity', 'understand'),
    ('mat-qbadv3-heteroskedasticity-003', 'heteroskedasticity', 'Heteroskedasticity', 'apply'),
    ('mat-qbadv3-heteroskedasticity-004', 'heteroskedasticity', 'Heteroskedasticity', 'analyse'),
    ('mat-qbadv3-heteroskedasticity-005', 'heteroskedasticity', 'Heteroskedasticity', 'analyse'),
    ('mat-qbadv3-heteroskedasticity-006', 'heteroskedasticity', 'Heteroskedasticity', 'apply'),
    ('mat-qbadv3-heteroskedasticity-007', 'heteroskedasticity', 'Heteroskedasticity', 'evaluate'),
    ('mat-qbadv3-heteroskedasticity-008', 'heteroskedasticity', 'Heteroskedasticity', 'evaluate'),
    ('mat-qbadv3-heteroskedasticity-009', 'heteroskedasticity', 'Heteroskedasticity', 'analyse'),
    ('mat-qbadv3-heteroskedasticity-010', 'heteroskedasticity', 'Heteroskedasticity', 'evaluate')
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
-- QBADV3_OPTION mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', 'A', $opt_mat_qbadv3_pearson_correlation_001_A$r=0 proves X and Y are independent.$opt_mat_qbadv3_pearson_correlation_001_A$, false, $opexp_mat_qbadv3_pearson_correlation_001_A$Incorrect. Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$opexp_mat_qbadv3_pearson_correlation_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', 'B', $opt_mat_qbadv3_pearson_correlation_001_B$r=0 rules out any nonlinear relationship.$opt_mat_qbadv3_pearson_correlation_001_B$, false, $opexp_mat_qbadv3_pearson_correlation_001_B$Incorrect. Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$opexp_mat_qbadv3_pearson_correlation_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', 'C', $opt_mat_qbadv3_pearson_correlation_001_C$r is unchanged by positive affine rescaling of either variable.$opt_mat_qbadv3_pearson_correlation_001_C$, true, $opexp_mat_qbadv3_pearson_correlation_001_C$Correct. Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$opexp_mat_qbadv3_pearson_correlation_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', 'D', $opt_mat_qbadv3_pearson_correlation_001_D$r=0.8 means an 80% causal effect.$opt_mat_qbadv3_pearson_correlation_001_D$, false, $opexp_mat_qbadv3_pearson_correlation_001_D$Incorrect. Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$opexp_mat_qbadv3_pearson_correlation_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', 'A', $opt_mat_qbadv3_spearman_correlation_001_A$It measures only linear association on the raw scale.$opt_mat_qbadv3_spearman_correlation_001_A$, false, $opexp_mat_qbadv3_spearman_correlation_001_A$Incorrect. It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$opexp_mat_qbadv3_spearman_correlation_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', 'B', $opt_mat_qbadv3_spearman_correlation_001_B$It is unchanged by strictly increasing transformations.$opt_mat_qbadv3_spearman_correlation_001_B$, true, $opexp_mat_qbadv3_spearman_correlation_001_B$Correct. Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$opexp_mat_qbadv3_spearman_correlation_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', 'C', $opt_mat_qbadv3_spearman_correlation_001_C$It always equals Pearson correlation.$opt_mat_qbadv3_spearman_correlation_001_C$, false, $opexp_mat_qbadv3_spearman_correlation_001_C$Incorrect. It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$opexp_mat_qbadv3_spearman_correlation_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', 'D', $opt_mat_qbadv3_spearman_correlation_001_D$It proves causality when close to one.$opt_mat_qbadv3_spearman_correlation_001_D$, false, $opexp_mat_qbadv3_spearman_correlation_001_D$Incorrect. It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$opexp_mat_qbadv3_spearman_correlation_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', 'A', $opt_mat_qbadv3_least_squares_001_A$Normal errors are required for βhat to exist.$opt_mat_qbadv3_least_squares_001_A$, false, $opexp_mat_qbadv3_least_squares_001_A$Incorrect. Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$opexp_mat_qbadv3_least_squares_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', 'B', $opt_mat_qbadv3_least_squares_001_B$OLS minimises the sum of absolute residuals.$opt_mat_qbadv3_least_squares_001_B$, false, $opexp_mat_qbadv3_least_squares_001_B$Incorrect. Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$opexp_mat_qbadv3_least_squares_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', 'C', $opt_mat_qbadv3_least_squares_001_C$With full column rank, the fitted vector is the orthogonal projection of y onto col(X).$opt_mat_qbadv3_least_squares_001_C$, true, $opexp_mat_qbadv3_least_squares_001_C$Correct. Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$opexp_mat_qbadv3_least_squares_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', 'D', $opt_mat_qbadv3_least_squares_001_D$OLS is automatically robust to extreme y values.$opt_mat_qbadv3_least_squares_001_D$, false, $opexp_mat_qbadv3_least_squares_001_D$Incorrect. Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$opexp_mat_qbadv3_least_squares_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', 'A', $opt_mat_qbadv3_regression_intercept_001_A$It is always the population mean of Y.$opt_mat_qbadv3_regression_intercept_001_A$, false, $opexp_mat_qbadv3_regression_intercept_001_A$Incorrect. An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$opexp_mat_qbadv3_regression_intercept_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', 'B', $opt_mat_qbadv3_regression_intercept_001_B$It is the fitted conditional mean when all predictors are zero on their coded scales.$opt_mat_qbadv3_regression_intercept_001_B$, true, $opexp_mat_qbadv3_regression_intercept_001_B$Correct. The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$opexp_mat_qbadv3_regression_intercept_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', 'C', $opt_mat_qbadv3_regression_intercept_001_C$It is always a causal baseline effect.$opt_mat_qbadv3_regression_intercept_001_C$, false, $opexp_mat_qbadv3_regression_intercept_001_C$Incorrect. An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$opexp_mat_qbadv3_regression_intercept_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', 'D', $opt_mat_qbadv3_regression_intercept_001_D$It is unchanged when predictors are centred.$opt_mat_qbadv3_regression_intercept_001_D$, false, $opexp_mat_qbadv3_regression_intercept_001_D$Incorrect. An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$opexp_mat_qbadv3_regression_intercept_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', 'A', $opt_mat_qbadv3_regression_slope_001_A$It is always a causal effect.$opt_mat_qbadv3_regression_slope_001_A$, false, $opexp_mat_qbadv3_regression_slope_001_A$Incorrect. A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$opexp_mat_qbadv3_regression_slope_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', 'B', $opt_mat_qbadv3_regression_slope_001_B$It describes the fitted mean change per one-unit X increase, conditional on other included predictors.$opt_mat_qbadv3_regression_slope_001_B$, true, $opexp_mat_qbadv3_regression_slope_001_B$Correct. A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$opexp_mat_qbadv3_regression_slope_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', 'C', $opt_mat_qbadv3_regression_slope_001_C$It is invariant to rescaling X.$opt_mat_qbadv3_regression_slope_001_C$, false, $opexp_mat_qbadv3_regression_slope_001_C$Incorrect. A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$opexp_mat_qbadv3_regression_slope_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', 'D', $opt_mat_qbadv3_regression_slope_001_D$It equals Pearson r.$opt_mat_qbadv3_regression_slope_001_D$, false, $opexp_mat_qbadv3_regression_slope_001_D$Incorrect. A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$opexp_mat_qbadv3_regression_slope_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', 'A', $opt_mat_qbadv3_ols_sampling_properties_001_A$Errors are exactly normal.$opt_mat_qbadv3_ols_sampling_properties_001_A$, false, $opexp_mat_qbadv3_ols_sampling_properties_001_A$Incorrect. Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$opexp_mat_qbadv3_ols_sampling_properties_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', 'B', $opt_mat_qbadv3_ols_sampling_properties_001_B$E(ε|X)=0.$opt_mat_qbadv3_ols_sampling_properties_001_B$, true, $opexp_mat_qbadv3_ols_sampling_properties_001_B$Correct. Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$opexp_mat_qbadv3_ols_sampling_properties_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', 'C', $opt_mat_qbadv3_ols_sampling_properties_001_C$Every predictor is normally distributed.$opt_mat_qbadv3_ols_sampling_properties_001_C$, false, $opexp_mat_qbadv3_ols_sampling_properties_001_C$Incorrect. Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$opexp_mat_qbadv3_ols_sampling_properties_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', 'D', $opt_mat_qbadv3_ols_sampling_properties_001_D$Residuals have equal sample variance in every subgroup.$opt_mat_qbadv3_ols_sampling_properties_001_D$, false, $opexp_mat_qbadv3_ols_sampling_properties_001_D$Incorrect. Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$opexp_mat_qbadv3_ols_sampling_properties_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', 'A', $opt_mat_qbadv3_adjusted_coefficient_001_A$Any coefficient change after adjustment proves confounding.$opt_mat_qbadv3_adjusted_coefficient_001_A$, false, $opexp_mat_qbadv3_adjusted_coefficient_001_A$Incorrect. Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$opexp_mat_qbadv3_adjusted_coefficient_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', 'B', $opt_mat_qbadv3_adjusted_coefficient_001_B$An adjusted coefficient is always causal.$opt_mat_qbadv3_adjusted_coefficient_001_B$, false, $opexp_mat_qbadv3_adjusted_coefficient_001_B$Incorrect. Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$opexp_mat_qbadv3_adjusted_coefficient_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', 'C', $opt_mat_qbadv3_adjusted_coefficient_001_C$Its interpretation is conditional on the included covariates and adjustment strategy.$opt_mat_qbadv3_adjusted_coefficient_001_C$, true, $opexp_mat_qbadv3_adjusted_coefficient_001_C$Correct. An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$opexp_mat_qbadv3_adjusted_coefficient_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', 'D', $opt_mat_qbadv3_adjusted_coefficient_001_D$Adding every available covariate always reduces bias.$opt_mat_qbadv3_adjusted_coefficient_001_D$, false, $opexp_mat_qbadv3_adjusted_coefficient_001_D$Incorrect. Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$opexp_mat_qbadv3_adjusted_coefficient_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', 'A', $opt_mat_qbadv3_multicollinearity_001_A$Multicollinearity always biases OLS coefficients.$opt_mat_qbadv3_multicollinearity_001_A$, false, $opexp_mat_qbadv3_multicollinearity_001_A$Incorrect. It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$opexp_mat_qbadv3_multicollinearity_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', 'B', $opt_mat_qbadv3_multicollinearity_001_B$Perfect collinearity makes the usual coefficient vector non-unique.$opt_mat_qbadv3_multicollinearity_001_B$, true, $opexp_mat_qbadv3_multicollinearity_001_B$Correct. Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$opexp_mat_qbadv3_multicollinearity_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', 'C', $opt_mat_qbadv3_multicollinearity_001_C$A high VIF proves causation.$opt_mat_qbadv3_multicollinearity_001_C$, false, $opexp_mat_qbadv3_multicollinearity_001_C$Incorrect. It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$opexp_mat_qbadv3_multicollinearity_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', 'D', $opt_mat_qbadv3_multicollinearity_001_D$Removing a collinear predictor can never change the estimand.$opt_mat_qbadv3_multicollinearity_001_D$, false, $opexp_mat_qbadv3_multicollinearity_001_D$Incorrect. It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$opexp_mat_qbadv3_multicollinearity_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', 'A', $opt_mat_qbadv3_residual_analysis_001_A$Residuals are identical to true errors.$opt_mat_qbadv3_residual_analysis_001_A$, false, $opexp_mat_qbadv3_residual_analysis_001_A$Incorrect. A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$opexp_mat_qbadv3_residual_analysis_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', 'B', $opt_mat_qbadv3_residual_analysis_001_B$A random residual-vs-fitted cloud supports but does not prove model adequacy.$opt_mat_qbadv3_residual_analysis_001_B$, true, $opexp_mat_qbadv3_residual_analysis_001_B$Correct. Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$opexp_mat_qbadv3_residual_analysis_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', 'C', $opt_mat_qbadv3_residual_analysis_001_C$Every residual should be normally distributed individually.$opt_mat_qbadv3_residual_analysis_001_C$, false, $opexp_mat_qbadv3_residual_analysis_001_C$Incorrect. A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$opexp_mat_qbadv3_residual_analysis_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', 'D', $opt_mat_qbadv3_residual_analysis_001_D$A large residual always has high leverage.$opt_mat_qbadv3_residual_analysis_001_D$, false, $opexp_mat_qbadv3_residual_analysis_001_D$Incorrect. A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$opexp_mat_qbadv3_residual_analysis_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', 'A', $opt_mat_qbadv3_heteroskedasticity_001_A$Heteroskedasticity necessarily biases OLS slopes.$opt_mat_qbadv3_heteroskedasticity_001_A$, false, $opexp_mat_qbadv3_heteroskedasticity_001_A$Incorrect. It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$opexp_mat_qbadv3_heteroskedasticity_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', 'B', $opt_mat_qbadv3_heteroskedasticity_001_B$Classical OLS SEs can be inconsistent under heteroskedasticity.$opt_mat_qbadv3_heteroskedasticity_001_B$, true, $opexp_mat_qbadv3_heteroskedasticity_001_B$Correct. Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$opexp_mat_qbadv3_heteroskedasticity_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', 'C', $opt_mat_qbadv3_heteroskedasticity_001_C$Robust SEs change OLS coefficients.$opt_mat_qbadv3_heteroskedasticity_001_C$, false, $opexp_mat_qbadv3_heteroskedasticity_001_C$Incorrect. It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$opexp_mat_qbadv3_heteroskedasticity_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', 'D', $opt_mat_qbadv3_heteroskedasticity_001_D$A log transform always fixes the problem.$opt_mat_qbadv3_heteroskedasticity_001_D$, false, $opexp_mat_qbadv3_heteroskedasticity_001_D$Incorrect. It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$opexp_mat_qbadv3_heteroskedasticity_001_D$, 40)
)
insert into public.academic_question_options (question_id, option_key, option_text, is_correct, explanation, sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order from options o
join public.academic_questions q on q.slug=o.question_slug
on conflict (question_id, option_key) do nothing;

-- PROGRESSIVE HINTS
with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBADV3_HINT mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', $hint_mat_qbadv3_pearson_correlation_001_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', $hint_mat_qbadv3_pearson_correlation_001_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-002
    ('mat-qbadv3-pearson-correlation-002', $hint_mat_qbadv3_pearson_correlation_002_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-002
    ('mat-qbadv3-pearson-correlation-002', $hint_mat_qbadv3_pearson_correlation_002_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-003
    ('mat-qbadv3-pearson-correlation-003', $hint_mat_qbadv3_pearson_correlation_003_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-003
    ('mat-qbadv3-pearson-correlation-003', $hint_mat_qbadv3_pearson_correlation_003_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-004
    ('mat-qbadv3-pearson-correlation-004', $hint_mat_qbadv3_pearson_correlation_004_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-004
    ('mat-qbadv3-pearson-correlation-004', $hint_mat_qbadv3_pearson_correlation_004_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-005
    ('mat-qbadv3-pearson-correlation-005', $hint_mat_qbadv3_pearson_correlation_005_1$Start from the defining equation/model for **Pearson Correlation** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_pearson_correlation_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-005
    ('mat-qbadv3-pearson-correlation-005', $hint_mat_qbadv3_pearson_correlation_005_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-006
    ('mat-qbadv3-pearson-correlation-006', $hint_mat_qbadv3_pearson_correlation_006_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-006
    ('mat-qbadv3-pearson-correlation-006', $hint_mat_qbadv3_pearson_correlation_006_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-007
    ('mat-qbadv3-pearson-correlation-007', $hint_mat_qbadv3_pearson_correlation_007_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-007
    ('mat-qbadv3-pearson-correlation-007', $hint_mat_qbadv3_pearson_correlation_007_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-008
    ('mat-qbadv3-pearson-correlation-008', $hint_mat_qbadv3_pearson_correlation_008_1$Identify the exact statistical object or assumption in **Pearson Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_pearson_correlation_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-008
    ('mat-qbadv3-pearson-correlation-008', $hint_mat_qbadv3_pearson_correlation_008_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-009
    ('mat-qbadv3-pearson-correlation-009', $hint_mat_qbadv3_pearson_correlation_009_1$Start from the defining equation/model for **Pearson Correlation** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_pearson_correlation_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-009
    ('mat-qbadv3-pearson-correlation-009', $hint_mat_qbadv3_pearson_correlation_009_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-010
    ('mat-qbadv3-pearson-correlation-010', $hint_mat_qbadv3_pearson_correlation_010_1$Start from the defining equation/model for **Pearson Correlation** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_pearson_correlation_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-pearson-correlation-010
    ('mat-qbadv3-pearson-correlation-010', $hint_mat_qbadv3_pearson_correlation_010_2$Use this governing principle: Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.$hint_mat_qbadv3_pearson_correlation_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', $hint_mat_qbadv3_spearman_correlation_001_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', $hint_mat_qbadv3_spearman_correlation_001_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-002
    ('mat-qbadv3-spearman-correlation-002', $hint_mat_qbadv3_spearman_correlation_002_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-002
    ('mat-qbadv3-spearman-correlation-002', $hint_mat_qbadv3_spearman_correlation_002_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-003
    ('mat-qbadv3-spearman-correlation-003', $hint_mat_qbadv3_spearman_correlation_003_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-003
    ('mat-qbadv3-spearman-correlation-003', $hint_mat_qbadv3_spearman_correlation_003_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-004
    ('mat-qbadv3-spearman-correlation-004', $hint_mat_qbadv3_spearman_correlation_004_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-004
    ('mat-qbadv3-spearman-correlation-004', $hint_mat_qbadv3_spearman_correlation_004_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-005
    ('mat-qbadv3-spearman-correlation-005', $hint_mat_qbadv3_spearman_correlation_005_1$Start from the defining equation/model for **Spearman Correlation** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_spearman_correlation_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-005
    ('mat-qbadv3-spearman-correlation-005', $hint_mat_qbadv3_spearman_correlation_005_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-006
    ('mat-qbadv3-spearman-correlation-006', $hint_mat_qbadv3_spearman_correlation_006_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-006
    ('mat-qbadv3-spearman-correlation-006', $hint_mat_qbadv3_spearman_correlation_006_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-007
    ('mat-qbadv3-spearman-correlation-007', $hint_mat_qbadv3_spearman_correlation_007_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-007
    ('mat-qbadv3-spearman-correlation-007', $hint_mat_qbadv3_spearman_correlation_007_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-008
    ('mat-qbadv3-spearman-correlation-008', $hint_mat_qbadv3_spearman_correlation_008_1$Identify the exact statistical object or assumption in **Spearman Correlation** before calculating or interpreting anything.$hint_mat_qbadv3_spearman_correlation_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-spearman-correlation-008
    ('mat-qbadv3-spearman-correlation-008', $hint_mat_qbadv3_spearman_correlation_008_2$Use this governing principle: Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.$hint_mat_qbadv3_spearman_correlation_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', $hint_mat_qbadv3_least_squares_001_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', $hint_mat_qbadv3_least_squares_001_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-002
    ('mat-qbadv3-least-squares-002', $hint_mat_qbadv3_least_squares_002_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-002
    ('mat-qbadv3-least-squares-002', $hint_mat_qbadv3_least_squares_002_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-003
    ('mat-qbadv3-least-squares-003', $hint_mat_qbadv3_least_squares_003_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-003
    ('mat-qbadv3-least-squares-003', $hint_mat_qbadv3_least_squares_003_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-004
    ('mat-qbadv3-least-squares-004', $hint_mat_qbadv3_least_squares_004_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-004
    ('mat-qbadv3-least-squares-004', $hint_mat_qbadv3_least_squares_004_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-005
    ('mat-qbadv3-least-squares-005', $hint_mat_qbadv3_least_squares_005_1$Start from the defining equation/model for **Least Squares** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_least_squares_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-005
    ('mat-qbadv3-least-squares-005', $hint_mat_qbadv3_least_squares_005_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-006
    ('mat-qbadv3-least-squares-006', $hint_mat_qbadv3_least_squares_006_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-006
    ('mat-qbadv3-least-squares-006', $hint_mat_qbadv3_least_squares_006_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-007
    ('mat-qbadv3-least-squares-007', $hint_mat_qbadv3_least_squares_007_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-007
    ('mat-qbadv3-least-squares-007', $hint_mat_qbadv3_least_squares_007_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-008
    ('mat-qbadv3-least-squares-008', $hint_mat_qbadv3_least_squares_008_1$Identify the exact statistical object or assumption in **Least Squares** before calculating or interpreting anything.$hint_mat_qbadv3_least_squares_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-008
    ('mat-qbadv3-least-squares-008', $hint_mat_qbadv3_least_squares_008_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-009
    ('mat-qbadv3-least-squares-009', $hint_mat_qbadv3_least_squares_009_1$Start from the defining equation/model for **Least Squares** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_least_squares_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-009
    ('mat-qbadv3-least-squares-009', $hint_mat_qbadv3_least_squares_009_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-010
    ('mat-qbadv3-least-squares-010', $hint_mat_qbadv3_least_squares_010_1$Start from the defining equation/model for **Least Squares** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_least_squares_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-010
    ('mat-qbadv3-least-squares-010', $hint_mat_qbadv3_least_squares_010_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-011
    ('mat-qbadv3-least-squares-011', $hint_mat_qbadv3_least_squares_011_1$Start from the defining equation/model for **Least Squares** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_least_squares_011_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-011
    ('mat-qbadv3-least-squares-011', $hint_mat_qbadv3_least_squares_011_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_011_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-least-squares-012
    ('mat-qbadv3-least-squares-012', $hint_mat_qbadv3_least_squares_012_1$Start from the defining equation/model for **Least Squares** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_least_squares_012_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-least-squares-012
    ('mat-qbadv3-least-squares-012', $hint_mat_qbadv3_least_squares_012_2$Use this governing principle: Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$hint_mat_qbadv3_least_squares_012_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', $hint_mat_qbadv3_regression_intercept_001_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', $hint_mat_qbadv3_regression_intercept_001_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-002
    ('mat-qbadv3-regression-intercept-002', $hint_mat_qbadv3_regression_intercept_002_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-002
    ('mat-qbadv3-regression-intercept-002', $hint_mat_qbadv3_regression_intercept_002_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-003
    ('mat-qbadv3-regression-intercept-003', $hint_mat_qbadv3_regression_intercept_003_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-003
    ('mat-qbadv3-regression-intercept-003', $hint_mat_qbadv3_regression_intercept_003_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-004
    ('mat-qbadv3-regression-intercept-004', $hint_mat_qbadv3_regression_intercept_004_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-004
    ('mat-qbadv3-regression-intercept-004', $hint_mat_qbadv3_regression_intercept_004_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-005
    ('mat-qbadv3-regression-intercept-005', $hint_mat_qbadv3_regression_intercept_005_1$Start from the defining equation/model for **Regression Intercept** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_regression_intercept_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-005
    ('mat-qbadv3-regression-intercept-005', $hint_mat_qbadv3_regression_intercept_005_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-006
    ('mat-qbadv3-regression-intercept-006', $hint_mat_qbadv3_regression_intercept_006_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-006
    ('mat-qbadv3-regression-intercept-006', $hint_mat_qbadv3_regression_intercept_006_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-007
    ('mat-qbadv3-regression-intercept-007', $hint_mat_qbadv3_regression_intercept_007_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-007
    ('mat-qbadv3-regression-intercept-007', $hint_mat_qbadv3_regression_intercept_007_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-intercept-008
    ('mat-qbadv3-regression-intercept-008', $hint_mat_qbadv3_regression_intercept_008_1$Identify the exact statistical object or assumption in **Regression Intercept** before calculating or interpreting anything.$hint_mat_qbadv3_regression_intercept_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-intercept-008
    ('mat-qbadv3-regression-intercept-008', $hint_mat_qbadv3_regression_intercept_008_2$Use this governing principle: The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.$hint_mat_qbadv3_regression_intercept_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', $hint_mat_qbadv3_regression_slope_001_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', $hint_mat_qbadv3_regression_slope_001_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-002
    ('mat-qbadv3-regression-slope-002', $hint_mat_qbadv3_regression_slope_002_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-002
    ('mat-qbadv3-regression-slope-002', $hint_mat_qbadv3_regression_slope_002_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-003
    ('mat-qbadv3-regression-slope-003', $hint_mat_qbadv3_regression_slope_003_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-003
    ('mat-qbadv3-regression-slope-003', $hint_mat_qbadv3_regression_slope_003_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-004
    ('mat-qbadv3-regression-slope-004', $hint_mat_qbadv3_regression_slope_004_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-004
    ('mat-qbadv3-regression-slope-004', $hint_mat_qbadv3_regression_slope_004_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-005
    ('mat-qbadv3-regression-slope-005', $hint_mat_qbadv3_regression_slope_005_1$Start from the defining equation/model for **Regression Slope** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_regression_slope_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-005
    ('mat-qbadv3-regression-slope-005', $hint_mat_qbadv3_regression_slope_005_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-006
    ('mat-qbadv3-regression-slope-006', $hint_mat_qbadv3_regression_slope_006_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-006
    ('mat-qbadv3-regression-slope-006', $hint_mat_qbadv3_regression_slope_006_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-007
    ('mat-qbadv3-regression-slope-007', $hint_mat_qbadv3_regression_slope_007_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-007
    ('mat-qbadv3-regression-slope-007', $hint_mat_qbadv3_regression_slope_007_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-008
    ('mat-qbadv3-regression-slope-008', $hint_mat_qbadv3_regression_slope_008_1$Identify the exact statistical object or assumption in **Regression Slope** before calculating or interpreting anything.$hint_mat_qbadv3_regression_slope_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-008
    ('mat-qbadv3-regression-slope-008', $hint_mat_qbadv3_regression_slope_008_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-009
    ('mat-qbadv3-regression-slope-009', $hint_mat_qbadv3_regression_slope_009_1$Start from the defining equation/model for **Regression Slope** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_regression_slope_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-009
    ('mat-qbadv3-regression-slope-009', $hint_mat_qbadv3_regression_slope_009_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-regression-slope-010
    ('mat-qbadv3-regression-slope-010', $hint_mat_qbadv3_regression_slope_010_1$Start from the defining equation/model for **Regression Slope** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_regression_slope_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-regression-slope-010
    ('mat-qbadv3-regression-slope-010', $hint_mat_qbadv3_regression_slope_010_2$Use this governing principle: A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$hint_mat_qbadv3_regression_slope_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', $hint_mat_qbadv3_ols_sampling_properties_001_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', $hint_mat_qbadv3_ols_sampling_properties_001_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-002
    ('mat-qbadv3-ols-sampling-properties-002', $hint_mat_qbadv3_ols_sampling_properties_002_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-002
    ('mat-qbadv3-ols-sampling-properties-002', $hint_mat_qbadv3_ols_sampling_properties_002_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-003
    ('mat-qbadv3-ols-sampling-properties-003', $hint_mat_qbadv3_ols_sampling_properties_003_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-003
    ('mat-qbadv3-ols-sampling-properties-003', $hint_mat_qbadv3_ols_sampling_properties_003_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-004
    ('mat-qbadv3-ols-sampling-properties-004', $hint_mat_qbadv3_ols_sampling_properties_004_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-004
    ('mat-qbadv3-ols-sampling-properties-004', $hint_mat_qbadv3_ols_sampling_properties_004_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-005
    ('mat-qbadv3-ols-sampling-properties-005', $hint_mat_qbadv3_ols_sampling_properties_005_1$Start from the defining equation/model for **OLS Sampling Properties** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_ols_sampling_properties_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-005
    ('mat-qbadv3-ols-sampling-properties-005', $hint_mat_qbadv3_ols_sampling_properties_005_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-006
    ('mat-qbadv3-ols-sampling-properties-006', $hint_mat_qbadv3_ols_sampling_properties_006_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-006
    ('mat-qbadv3-ols-sampling-properties-006', $hint_mat_qbadv3_ols_sampling_properties_006_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-007
    ('mat-qbadv3-ols-sampling-properties-007', $hint_mat_qbadv3_ols_sampling_properties_007_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-007
    ('mat-qbadv3-ols-sampling-properties-007', $hint_mat_qbadv3_ols_sampling_properties_007_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-008
    ('mat-qbadv3-ols-sampling-properties-008', $hint_mat_qbadv3_ols_sampling_properties_008_1$Identify the exact statistical object or assumption in **OLS Sampling Properties** before calculating or interpreting anything.$hint_mat_qbadv3_ols_sampling_properties_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-008
    ('mat-qbadv3-ols-sampling-properties-008', $hint_mat_qbadv3_ols_sampling_properties_008_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-009
    ('mat-qbadv3-ols-sampling-properties-009', $hint_mat_qbadv3_ols_sampling_properties_009_1$Start from the defining equation/model for **OLS Sampling Properties** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_ols_sampling_properties_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-009
    ('mat-qbadv3-ols-sampling-properties-009', $hint_mat_qbadv3_ols_sampling_properties_009_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-010
    ('mat-qbadv3-ols-sampling-properties-010', $hint_mat_qbadv3_ols_sampling_properties_010_1$Start from the defining equation/model for **OLS Sampling Properties** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_ols_sampling_properties_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-010
    ('mat-qbadv3-ols-sampling-properties-010', $hint_mat_qbadv3_ols_sampling_properties_010_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-011
    ('mat-qbadv3-ols-sampling-properties-011', $hint_mat_qbadv3_ols_sampling_properties_011_1$Start from the defining equation/model for **OLS Sampling Properties** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_ols_sampling_properties_011_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-011
    ('mat-qbadv3-ols-sampling-properties-011', $hint_mat_qbadv3_ols_sampling_properties_011_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_011_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-012
    ('mat-qbadv3-ols-sampling-properties-012', $hint_mat_qbadv3_ols_sampling_properties_012_1$Start from the defining equation/model for **OLS Sampling Properties** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_ols_sampling_properties_012_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-ols-sampling-properties-012
    ('mat-qbadv3-ols-sampling-properties-012', $hint_mat_qbadv3_ols_sampling_properties_012_2$Use this governing principle: Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.$hint_mat_qbadv3_ols_sampling_properties_012_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', $hint_mat_qbadv3_adjusted_coefficient_001_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', $hint_mat_qbadv3_adjusted_coefficient_001_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-002
    ('mat-qbadv3-adjusted-coefficient-002', $hint_mat_qbadv3_adjusted_coefficient_002_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-002
    ('mat-qbadv3-adjusted-coefficient-002', $hint_mat_qbadv3_adjusted_coefficient_002_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-003
    ('mat-qbadv3-adjusted-coefficient-003', $hint_mat_qbadv3_adjusted_coefficient_003_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-003
    ('mat-qbadv3-adjusted-coefficient-003', $hint_mat_qbadv3_adjusted_coefficient_003_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-004
    ('mat-qbadv3-adjusted-coefficient-004', $hint_mat_qbadv3_adjusted_coefficient_004_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-004
    ('mat-qbadv3-adjusted-coefficient-004', $hint_mat_qbadv3_adjusted_coefficient_004_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-005
    ('mat-qbadv3-adjusted-coefficient-005', $hint_mat_qbadv3_adjusted_coefficient_005_1$Start from the defining equation/model for **Adjusted Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_adjusted_coefficient_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-005
    ('mat-qbadv3-adjusted-coefficient-005', $hint_mat_qbadv3_adjusted_coefficient_005_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-006
    ('mat-qbadv3-adjusted-coefficient-006', $hint_mat_qbadv3_adjusted_coefficient_006_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-006
    ('mat-qbadv3-adjusted-coefficient-006', $hint_mat_qbadv3_adjusted_coefficient_006_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-007
    ('mat-qbadv3-adjusted-coefficient-007', $hint_mat_qbadv3_adjusted_coefficient_007_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-007
    ('mat-qbadv3-adjusted-coefficient-007', $hint_mat_qbadv3_adjusted_coefficient_007_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-008
    ('mat-qbadv3-adjusted-coefficient-008', $hint_mat_qbadv3_adjusted_coefficient_008_1$Identify the exact statistical object or assumption in **Adjusted Coefficient** before calculating or interpreting anything.$hint_mat_qbadv3_adjusted_coefficient_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-008
    ('mat-qbadv3-adjusted-coefficient-008', $hint_mat_qbadv3_adjusted_coefficient_008_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-009
    ('mat-qbadv3-adjusted-coefficient-009', $hint_mat_qbadv3_adjusted_coefficient_009_1$Start from the defining equation/model for **Adjusted Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_adjusted_coefficient_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-009
    ('mat-qbadv3-adjusted-coefficient-009', $hint_mat_qbadv3_adjusted_coefficient_009_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-010
    ('mat-qbadv3-adjusted-coefficient-010', $hint_mat_qbadv3_adjusted_coefficient_010_1$Start from the defining equation/model for **Adjusted Coefficient** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_adjusted_coefficient_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-adjusted-coefficient-010
    ('mat-qbadv3-adjusted-coefficient-010', $hint_mat_qbadv3_adjusted_coefficient_010_2$Use this governing principle: An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.$hint_mat_qbadv3_adjusted_coefficient_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', $hint_mat_qbadv3_multicollinearity_001_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', $hint_mat_qbadv3_multicollinearity_001_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-002
    ('mat-qbadv3-multicollinearity-002', $hint_mat_qbadv3_multicollinearity_002_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-002
    ('mat-qbadv3-multicollinearity-002', $hint_mat_qbadv3_multicollinearity_002_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-003
    ('mat-qbadv3-multicollinearity-003', $hint_mat_qbadv3_multicollinearity_003_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-003
    ('mat-qbadv3-multicollinearity-003', $hint_mat_qbadv3_multicollinearity_003_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-004
    ('mat-qbadv3-multicollinearity-004', $hint_mat_qbadv3_multicollinearity_004_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-004
    ('mat-qbadv3-multicollinearity-004', $hint_mat_qbadv3_multicollinearity_004_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-005
    ('mat-qbadv3-multicollinearity-005', $hint_mat_qbadv3_multicollinearity_005_1$Start from the defining equation/model for **Multicollinearity** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_multicollinearity_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-005
    ('mat-qbadv3-multicollinearity-005', $hint_mat_qbadv3_multicollinearity_005_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-006
    ('mat-qbadv3-multicollinearity-006', $hint_mat_qbadv3_multicollinearity_006_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-006
    ('mat-qbadv3-multicollinearity-006', $hint_mat_qbadv3_multicollinearity_006_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-007
    ('mat-qbadv3-multicollinearity-007', $hint_mat_qbadv3_multicollinearity_007_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-007
    ('mat-qbadv3-multicollinearity-007', $hint_mat_qbadv3_multicollinearity_007_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-008
    ('mat-qbadv3-multicollinearity-008', $hint_mat_qbadv3_multicollinearity_008_1$Identify the exact statistical object or assumption in **Multicollinearity** before calculating or interpreting anything.$hint_mat_qbadv3_multicollinearity_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-008
    ('mat-qbadv3-multicollinearity-008', $hint_mat_qbadv3_multicollinearity_008_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-009
    ('mat-qbadv3-multicollinearity-009', $hint_mat_qbadv3_multicollinearity_009_1$Start from the defining equation/model for **Multicollinearity** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_multicollinearity_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-009
    ('mat-qbadv3-multicollinearity-009', $hint_mat_qbadv3_multicollinearity_009_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-multicollinearity-010
    ('mat-qbadv3-multicollinearity-010', $hint_mat_qbadv3_multicollinearity_010_1$Start from the defining equation/model for **Multicollinearity** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_multicollinearity_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-multicollinearity-010
    ('mat-qbadv3-multicollinearity-010', $hint_mat_qbadv3_multicollinearity_010_2$Use this governing principle: Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.$hint_mat_qbadv3_multicollinearity_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', $hint_mat_qbadv3_residual_analysis_001_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', $hint_mat_qbadv3_residual_analysis_001_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-002
    ('mat-qbadv3-residual-analysis-002', $hint_mat_qbadv3_residual_analysis_002_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-002
    ('mat-qbadv3-residual-analysis-002', $hint_mat_qbadv3_residual_analysis_002_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-003
    ('mat-qbadv3-residual-analysis-003', $hint_mat_qbadv3_residual_analysis_003_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-003
    ('mat-qbadv3-residual-analysis-003', $hint_mat_qbadv3_residual_analysis_003_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-004
    ('mat-qbadv3-residual-analysis-004', $hint_mat_qbadv3_residual_analysis_004_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-004
    ('mat-qbadv3-residual-analysis-004', $hint_mat_qbadv3_residual_analysis_004_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-005
    ('mat-qbadv3-residual-analysis-005', $hint_mat_qbadv3_residual_analysis_005_1$Start from the defining equation/model for **Residual Analysis** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_residual_analysis_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-005
    ('mat-qbadv3-residual-analysis-005', $hint_mat_qbadv3_residual_analysis_005_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-006
    ('mat-qbadv3-residual-analysis-006', $hint_mat_qbadv3_residual_analysis_006_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-006
    ('mat-qbadv3-residual-analysis-006', $hint_mat_qbadv3_residual_analysis_006_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-007
    ('mat-qbadv3-residual-analysis-007', $hint_mat_qbadv3_residual_analysis_007_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-007
    ('mat-qbadv3-residual-analysis-007', $hint_mat_qbadv3_residual_analysis_007_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-008
    ('mat-qbadv3-residual-analysis-008', $hint_mat_qbadv3_residual_analysis_008_1$Identify the exact statistical object or assumption in **Residual Analysis** before calculating or interpreting anything.$hint_mat_qbadv3_residual_analysis_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-008
    ('mat-qbadv3-residual-analysis-008', $hint_mat_qbadv3_residual_analysis_008_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-009
    ('mat-qbadv3-residual-analysis-009', $hint_mat_qbadv3_residual_analysis_009_1$Start from the defining equation/model for **Residual Analysis** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_residual_analysis_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-009
    ('mat-qbadv3-residual-analysis-009', $hint_mat_qbadv3_residual_analysis_009_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-010
    ('mat-qbadv3-residual-analysis-010', $hint_mat_qbadv3_residual_analysis_010_1$Start from the defining equation/model for **Residual Analysis** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_residual_analysis_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-010
    ('mat-qbadv3-residual-analysis-010', $hint_mat_qbadv3_residual_analysis_010_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-011
    ('mat-qbadv3-residual-analysis-011', $hint_mat_qbadv3_residual_analysis_011_1$Start from the defining equation/model for **Residual Analysis** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_residual_analysis_011_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-011
    ('mat-qbadv3-residual-analysis-011', $hint_mat_qbadv3_residual_analysis_011_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_011_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-residual-analysis-012
    ('mat-qbadv3-residual-analysis-012', $hint_mat_qbadv3_residual_analysis_012_1$Start from the defining equation/model for **Residual Analysis** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_residual_analysis_012_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-residual-analysis-012
    ('mat-qbadv3-residual-analysis-012', $hint_mat_qbadv3_residual_analysis_012_2$Use this governing principle: Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.$hint_mat_qbadv3_residual_analysis_012_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', $hint_mat_qbadv3_heteroskedasticity_001_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', $hint_mat_qbadv3_heteroskedasticity_001_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-002
    ('mat-qbadv3-heteroskedasticity-002', $hint_mat_qbadv3_heteroskedasticity_002_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-002
    ('mat-qbadv3-heteroskedasticity-002', $hint_mat_qbadv3_heteroskedasticity_002_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-003
    ('mat-qbadv3-heteroskedasticity-003', $hint_mat_qbadv3_heteroskedasticity_003_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-003
    ('mat-qbadv3-heteroskedasticity-003', $hint_mat_qbadv3_heteroskedasticity_003_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-004
    ('mat-qbadv3-heteroskedasticity-004', $hint_mat_qbadv3_heteroskedasticity_004_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-004
    ('mat-qbadv3-heteroskedasticity-004', $hint_mat_qbadv3_heteroskedasticity_004_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-005
    ('mat-qbadv3-heteroskedasticity-005', $hint_mat_qbadv3_heteroskedasticity_005_1$Start from the defining equation/model for **Heteroskedasticity** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_heteroskedasticity_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-005
    ('mat-qbadv3-heteroskedasticity-005', $hint_mat_qbadv3_heteroskedasticity_005_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-006
    ('mat-qbadv3-heteroskedasticity-006', $hint_mat_qbadv3_heteroskedasticity_006_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-006
    ('mat-qbadv3-heteroskedasticity-006', $hint_mat_qbadv3_heteroskedasticity_006_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-007
    ('mat-qbadv3-heteroskedasticity-007', $hint_mat_qbadv3_heteroskedasticity_007_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-007
    ('mat-qbadv3-heteroskedasticity-007', $hint_mat_qbadv3_heteroskedasticity_007_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-008
    ('mat-qbadv3-heteroskedasticity-008', $hint_mat_qbadv3_heteroskedasticity_008_1$Identify the exact statistical object or assumption in **Heteroskedasticity** before calculating or interpreting anything.$hint_mat_qbadv3_heteroskedasticity_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-008
    ('mat-qbadv3-heteroskedasticity-008', $hint_mat_qbadv3_heteroskedasticity_008_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-009
    ('mat-qbadv3-heteroskedasticity-009', $hint_mat_qbadv3_heteroskedasticity_009_1$Start from the defining equation/model for **Heteroskedasticity** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_heteroskedasticity_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-009
    ('mat-qbadv3-heteroskedasticity-009', $hint_mat_qbadv3_heteroskedasticity_009_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-010
    ('mat-qbadv3-heteroskedasticity-010', $hint_mat_qbadv3_heteroskedasticity_010_1$Start from the defining equation/model for **Heteroskedasticity** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_heteroskedasticity_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-heteroskedasticity-010
    ('mat-qbadv3-heteroskedasticity-010', $hint_mat_qbadv3_heteroskedasticity_010_2$Use this governing principle: Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.$hint_mat_qbadv3_heteroskedasticity_010_2$, 2, 20)
)
insert into public.academic_question_hints (question_id, hint_text, hint_level, sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order from hints h
join public.academic_questions q on q.slug=h.question_slug
on conflict (question_id, sort_order) do nothing;

-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-001
    ('mat-qbadv3-pearson-correlation-001', $final_mat_qbadv3_pearson_correlation_001$C$final_mat_qbadv3_pearson_correlation_001$, $solution_mat_qbadv3_pearson_correlation_001$Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_001$, $marking_mat_qbadv3_pearson_correlation_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_pearson_correlation_001$, $errors_mat_qbadv3_pearson_correlation_001$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_001$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-002
    ('mat-qbadv3-pearson-correlation-002', $final_mat_qbadv3_pearson_correlation_002$Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$final_mat_qbadv3_pearson_correlation_002$, $solution_mat_qbadv3_pearson_correlation_002$Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_002$, $marking_mat_qbadv3_pearson_correlation_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_pearson_correlation_002$, $errors_mat_qbadv3_pearson_correlation_002$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_002$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-003
    ('mat-qbadv3-pearson-correlation-003', $final_mat_qbadv3_pearson_correlation_003$Using centred values, Sxy=4.5, Sxx=2, Syy=4.667 under the same denominator convention, so r=4.5/sqrt(2*4.667)≈0.982. This is a very strong positive linear association in this tiny sample; it is not evidence by itself that changing X causes Y.$final_mat_qbadv3_pearson_correlation_003$, $solution_mat_qbadv3_pearson_correlation_003$Using centred values, Sxy=4.5, Sxx=2, Syy=4.667 under the same denominator convention, so r=4.5/sqrt(2*4.667)≈0.982. This is a very strong positive linear association in this tiny sample; it is not evidence by itself that changing X causes Y.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_003$, $marking_mat_qbadv3_pearson_correlation_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_pearson_correlation_003$, $errors_mat_qbadv3_pearson_correlation_003$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_003$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-004
    ('mat-qbadv3-pearson-correlation-004', $final_mat_qbadv3_pearson_correlation_004$Pearson r targets linear association. In a symmetric U-shaped relationship positive and negative linear contributions can cancel, giving r≈0 despite strong dependence. The analyst should inspect the scatterplot and consider nonlinear modelling or dependence measures rather than equating zero correlation with no relationship.$final_mat_qbadv3_pearson_correlation_004$, $solution_mat_qbadv3_pearson_correlation_004$Pearson r targets linear association. In a symmetric U-shaped relationship positive and negative linear contributions can cancel, giving r≈0 despite strong dependence. The analyst should inspect the scatterplot and consider nonlinear modelling or dependence measures rather than equating zero correlation with no relationship.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_004$, $marking_mat_qbadv3_pearson_correlation_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_pearson_correlation_004$, $errors_mat_qbadv3_pearson_correlation_004$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_004$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-005
    ('mat-qbadv3-pearson-correlation-005', $final_mat_qbadv3_pearson_correlation_005$Cov(X,Y)=E[(X-μX)(Y-μY)]. Cauchy–Schwarz gives Cov²≤Var(X)Var(Y), hence |ρ|≤1. Equality occurs when the centred variables are linearly dependent almost surely, Y-μY=a(X-μX).$final_mat_qbadv3_pearson_correlation_005$, $solution_mat_qbadv3_pearson_correlation_005$Cov(X,Y)=E[(X-μX)(Y-μY)]. Cauchy–Schwarz gives Cov²≤Var(X)Var(Y), hence |ρ|≤1. Equality occurs when the centred variables are linearly dependent almost surely, Y-μY=a(X-μX).

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_pearson_correlation_005$, $marking_mat_qbadv3_pearson_correlation_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_pearson_correlation_005$, $errors_mat_qbadv3_pearson_correlation_005$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_005$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-006
    ('mat-qbadv3-pearson-correlation-006', $final_mat_qbadv3_pearson_correlation_006$In R use cor(x,y,method="pearson") and plot(x,y); recompute after deleting or perturbing the candidate point. In Python use np.corrcoef or scipy.stats.pearsonr and a scatterplot. The comparison is a sensitivity analysis; deleting a valid point solely because it changes r is not justified.$final_mat_qbadv3_pearson_correlation_006$, $solution_mat_qbadv3_pearson_correlation_006$In R use cor(x,y,method="pearson") and plot(x,y); recompute after deleting or perturbing the candidate point. In Python use np.corrcoef or scipy.stats.pearsonr and a scatterplot. The comparison is a sensitivity analysis; deleting a valid point solely because it changes r is not justified.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_006$, $marking_mat_qbadv3_pearson_correlation_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_pearson_correlation_006$, $errors_mat_qbadv3_pearson_correlation_006$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_006$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-007
    ('mat-qbadv3-pearson-correlation-007', $final_mat_qbadv3_pearson_correlation_007$Magnitude is not comparable without context. Measurement reliability, range restriction, nonlinear structure, sampling design and scientific scale matter. A smaller correlation can be more consequential or more reproducible. r is a standardised linear association, not a universal measure of importance.$final_mat_qbadv3_pearson_correlation_007$, $solution_mat_qbadv3_pearson_correlation_007$Magnitude is not comparable without context. Measurement reliability, range restriction, nonlinear structure, sampling design and scientific scale matter. A smaller correlation can be more consequential or more reproducible. r is a standardised linear association, not a universal measure of importance.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_007$, $marking_mat_qbadv3_pearson_correlation_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_pearson_correlation_007$, $errors_mat_qbadv3_pearson_correlation_007$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_007$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-008
    ('mat-qbadv3-pearson-correlation-008', $final_mat_qbadv3_pearson_correlation_008$In simple regression with an intercept, R²=r². Both arise from projection geometry: covariance is an inner product of centred vectors and correlation is its cosine after normalisation. Partial correlation removes linear effects of conditioning variables from both X and Y and correlates the residuals.$final_mat_qbadv3_pearson_correlation_008$, $solution_mat_qbadv3_pearson_correlation_008$In simple regression with an intercept, R²=r². Both arise from projection geometry: covariance is an inner product of centred vectors and correlation is its cosine after normalisation. Partial correlation removes linear effects of conditioning variables from both X and Y and correlates the residuals.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_008$, $marking_mat_qbadv3_pearson_correlation_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_pearson_correlation_008$, $errors_mat_qbadv3_pearson_correlation_008$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_008$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-009
    ('mat-qbadv3-pearson-correlation-009', $final_mat_qbadv3_pearson_correlation_009$### Topic

For approximately bivariate-normal iid data, z=atanh(r) is approximately normal with SE about 1/sqrt(n-3), supporting confidence intervals for ρ.

### Connection to Pearson Correlation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Interpretation boundary

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$final_mat_qbadv3_pearson_correlation_009$, $solution_mat_qbadv3_pearson_correlation_009$### Topic

For approximately bivariate-normal iid data, z=atanh(r) is approximately normal with SE about 1/sqrt(n-3), supporting confidence intervals for ρ.

### Connection to Pearson Correlation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Interpretation boundary

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_009$, $marking_mat_qbadv3_pearson_correlation_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_pearson_correlation_009$, $errors_mat_qbadv3_pearson_correlation_009$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_009$),
-- QBADV3_SOLUTION mat-qbadv3-pearson-correlation-010
    ('mat-qbadv3-pearson-correlation-010', $final_mat_qbadv3_pearson_correlation_010$### Topic

Restricting X range generally attenuates observed correlation; classical measurement error can also attenuate association, so observed r can understate latent linear relation.

### Connection to Pearson Correlation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Interpretation boundary

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$final_mat_qbadv3_pearson_correlation_010$, $solution_mat_qbadv3_pearson_correlation_010$### Topic

Restricting X range generally attenuates observed correlation; classical measurement error can also attenuate association, so observed r can understate latent linear relation.

### Connection to Pearson Correlation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Interpretation boundary

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.

### Statistical interpretation

Pearson correlation is the standardised covariance r = cov(X,Y)/(s_X s_Y), measuring linear association on [-1,1] but not causation or general dependence.

### Boundary of the conclusion

Zero Pearson correlation rules out linear covariance, not nonlinear dependence. Correlation is symmetric and unit-free, whereas a regression slope is directional and scale-dependent.$solution_mat_qbadv3_pearson_correlation_010$, $marking_mat_qbadv3_pearson_correlation_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_pearson_correlation_010$, $errors_mat_qbadv3_pearson_correlation_010$Inferring causation; treating zero correlation as independence; ignoring outliers/range restriction; comparing correlations across radically different designs without context; confusing r with slope or R². Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_pearson_correlation_010$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-001
    ('mat-qbadv3-spearman-correlation-001', $final_mat_qbadv3_spearman_correlation_001$B$final_mat_qbadv3_spearman_correlation_001$, $solution_mat_qbadv3_spearman_correlation_001$Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$solution_mat_qbadv3_spearman_correlation_001$, $marking_mat_qbadv3_spearman_correlation_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_spearman_correlation_001$, $errors_mat_qbadv3_spearman_correlation_001$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_001$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-002
    ('mat-qbadv3-spearman-correlation-002', $final_mat_qbadv3_spearman_correlation_002$Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$final_mat_qbadv3_spearman_correlation_002$, $solution_mat_qbadv3_spearman_correlation_002$Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$solution_mat_qbadv3_spearman_correlation_002$, $marking_mat_qbadv3_spearman_correlation_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_spearman_correlation_002$, $errors_mat_qbadv3_spearman_correlation_002$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_002$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-003
    ('mat-qbadv3-spearman-correlation-003', $final_mat_qbadv3_spearman_correlation_003$X ranks are 1,2,3,4; Y ranks are 1,3,2,4. Rank differences are 0,-1,1,0, so sum d²=2. With no ties, rho_s=1-6*2/[4(16-1)]=0.8.$final_mat_qbadv3_spearman_correlation_003$, $solution_mat_qbadv3_spearman_correlation_003$X ranks are 1,2,3,4; Y ranks are 1,3,2,4. Rank differences are 0,-1,1,0, so sum d²=2. With no ties, rho_s=1-6*2/[4(16-1)]=0.8.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_spearman_correlation_003$, $marking_mat_qbadv3_spearman_correlation_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_spearman_correlation_003$, $errors_mat_qbadv3_spearman_correlation_003$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_003$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-004
    ('mat-qbadv3-spearman-correlation-004', $final_mat_qbadv3_spearman_correlation_004$Ranking discards metric spacing and retains order. A strictly increasing nonlinear relationship preserves nearly identical rank ordering, so Spearman can be near one even when raw-scale Pearson correlation or a linear regression fit is less suitable.$final_mat_qbadv3_spearman_correlation_004$, $solution_mat_qbadv3_spearman_correlation_004$Ranking discards metric spacing and retains order. A strictly increasing nonlinear relationship preserves nearly identical rank ordering, so Spearman can be near one even when raw-scale Pearson correlation or a linear regression fit is less suitable.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_spearman_correlation_004$, $marking_mat_qbadv3_spearman_correlation_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_spearman_correlation_004$, $errors_mat_qbadv3_spearman_correlation_004$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_004$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-005
    ('mat-qbadv3-spearman-correlation-005', $final_mat_qbadv3_spearman_correlation_005$Ranks 1..n have common mean (n+1)/2 and sum squared centred ranks n(n²-1)/12. Expanding the squared rank differences relates the cross-product of the two rank vectors to sum d², yielding the stated formula after standardisation.$final_mat_qbadv3_spearman_correlation_005$, $solution_mat_qbadv3_spearman_correlation_005$Ranks 1..n have common mean (n+1)/2 and sum squared centred ranks n(n²-1)/12. Expanding the squared rank differences relates the cross-product of the two rank vectors to sum d², yielding the stated formula after standardisation.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$solution_mat_qbadv3_spearman_correlation_005$, $marking_mat_qbadv3_spearman_correlation_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_spearman_correlation_005$, $errors_mat_qbadv3_spearman_correlation_005$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_005$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-006
    ('mat-qbadv3-spearman-correlation-006', $final_mat_qbadv3_spearman_correlation_006$Use cor(x,y,method="spearman") in R or scipy.stats.spearmanr in Python. Ties receive average or otherwise defined ranks and change the variance/covariance calculation; the elementary 1-6Σd²/[n(n²-1)] expression assumes no ties.$final_mat_qbadv3_spearman_correlation_006$, $solution_mat_qbadv3_spearman_correlation_006$Use cor(x,y,method="spearman") in R or scipy.stats.spearmanr in Python. Ties receive average or otherwise defined ranks and change the variance/covariance calculation; the elementary 1-6Σd²/[n(n²-1)] expression assumes no ties.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_spearman_correlation_006$, $marking_mat_qbadv3_spearman_correlation_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_spearman_correlation_006$, $errors_mat_qbadv3_spearman_correlation_006$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_006$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-007
    ('mat-qbadv3-spearman-correlation-007', $final_mat_qbadv3_spearman_correlation_007$Spearman is typically less sensitive to extreme magnitudes because it uses ranks, while Pearson uses raw distances and can be dominated by outliers. But Spearman also discards metric information and answers a monotonic association question rather than a raw-scale linear one.$final_mat_qbadv3_spearman_correlation_007$, $solution_mat_qbadv3_spearman_correlation_007$Spearman is typically less sensitive to extreme magnitudes because it uses ranks, while Pearson uses raw distances and can be dominated by outliers. But Spearman also discards metric information and answers a monotonic association question rather than a raw-scale linear one.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$solution_mat_qbadv3_spearman_correlation_007$, $marking_mat_qbadv3_spearman_correlation_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_spearman_correlation_007$, $errors_mat_qbadv3_spearman_correlation_007$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_007$),
-- QBADV3_SOLUTION mat-qbadv3-spearman-correlation-008
    ('mat-qbadv3-spearman-correlation-008', $final_mat_qbadv3_spearman_correlation_008$For continuous variables ranks are functions of marginal CDFs, so Spearman depends on the copula rather than measurement units. Kendall tau is based on probabilities of concordant versus discordant pairs; the two have different population definitions and efficiency/robustness properties.$final_mat_qbadv3_spearman_correlation_008$, $solution_mat_qbadv3_spearman_correlation_008$For continuous variables ranks are functions of marginal CDFs, so Spearman depends on the copula rather than measurement units. Kendall tau is based on probabilities of concordant versus discordant pairs; the two have different population definitions and efficiency/robustness properties.

### Statistical interpretation

Spearman correlation is Pearson correlation applied to ranks; it measures monotonic association and is invariant to strictly monotone transformations of the variables.

### Boundary of the conclusion

It is not a universal nonlinear dependence measure: a strong U-shaped relationship can still have Spearman correlation near zero because the relation is not monotone.$solution_mat_qbadv3_spearman_correlation_008$, $marking_mat_qbadv3_spearman_correlation_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_spearman_correlation_008$, $errors_mat_qbadv3_spearman_correlation_008$Using the no-ties formula with ties; claiming it captures any nonlinear dependence; causal interpretation; assuming rank transformation removes all influence problems. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_spearman_correlation_008$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-001
    ('mat-qbadv3-least-squares-001', $final_mat_qbadv3_least_squares_001$C$final_mat_qbadv3_least_squares_001$, $solution_mat_qbadv3_least_squares_001$Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_001$, $marking_mat_qbadv3_least_squares_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_least_squares_001$, $errors_mat_qbadv3_least_squares_001$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_001$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-002
    ('mat-qbadv3-least-squares-002', $final_mat_qbadv3_least_squares_002$Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$final_mat_qbadv3_least_squares_002$, $solution_mat_qbadv3_least_squares_002$Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_002$, $marking_mat_qbadv3_least_squares_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_002$, $errors_mat_qbadv3_least_squares_002$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_002$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-003
    ('mat-qbadv3-least-squares-003', $final_mat_qbadv3_least_squares_003$xbar=2, ybar=10/3. Sxx=2 and Sxy=3, so b=1.5 and a=1/3. Fitted values are 1.833,3.333,4.833. Residuals sum to zero because an intercept is present.$final_mat_qbadv3_least_squares_003$, $solution_mat_qbadv3_least_squares_003$xbar=2, ybar=10/3. Sxx=2 and Sxy=3, so b=1.5 and a=1/3. Fitted values are 1.833,3.333,4.833. Residuals sum to zero because an intercept is present.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_003$, $marking_mat_qbadv3_least_squares_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_least_squares_003$, $errors_mat_qbadv3_least_squares_003$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_003$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-004
    ('mat-qbadv3-least-squares-004', $final_mat_qbadv3_least_squares_004$OLS finds the best coefficient vector within the chosen linear-span criterion under squared loss. It does not establish linearity, causal validity, homoskedasticity, independence or appropriate variables. Residual/model diagnostics and scientific design remain necessary.$final_mat_qbadv3_least_squares_004$, $solution_mat_qbadv3_least_squares_004$OLS finds the best coefficient vector within the chosen linear-span criterion under squared loss. It does not establish linearity, causal validity, homoskedasticity, independence or appropriate variables. Residual/model diagnostics and scientific design remain necessary.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_004$, $marking_mat_qbadv3_least_squares_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_004$, $errors_mat_qbadv3_least_squares_004$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_004$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-005
    ('mat-qbadv3-least-squares-005', $final_mat_qbadv3_least_squares_005$Expanding and differentiating gives ∂RSS/∂β=-2X^T(y-Xβ). Setting to zero yields X^TX βhat=X^Ty. If X has full column rank, X^TX is invertible, giving βhat=(X^TX)^(-1)X^Ty.$final_mat_qbadv3_least_squares_005$, $solution_mat_qbadv3_least_squares_005$Expanding and differentiating gives ∂RSS/∂β=-2X^T(y-Xβ). Setting to zero yields X^TX βhat=X^Ty. If X has full column rank, X^TX is invertible, giving βhat=(X^TX)^(-1)X^Ty.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_005$, $marking_mat_qbadv3_least_squares_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_least_squares_005$, $errors_mat_qbadv3_least_squares_005$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_005$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-006
    ('mat-qbadv3-least-squares-006', $final_mat_qbadv3_least_squares_006$R: fit<-lm(y~x); solve(t(X)%*%X)%*%t(X)%*%y. Python: sm.OLS(y,X).fit() and np.linalg.lstsq(X,y,rcond=None). Matching coefficients verify computation, not assumptions.$final_mat_qbadv3_least_squares_006$, $solution_mat_qbadv3_least_squares_006$R: fit<-lm(y~x); solve(t(X)%*%X)%*%t(X)%*%y. Python: sm.OLS(y,X).fit() and np.linalg.lstsq(X,y,rcond=None). Matching coefficients verify computation, not assumptions.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_006$, $marking_mat_qbadv3_least_squares_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_least_squares_006$, $errors_mat_qbadv3_least_squares_006$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_006$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-007
    ('mat-qbadv3-least-squares-007', $final_mat_qbadv3_least_squares_007$Squared residuals give extreme y deviations quadratic weight, so one outlier can strongly move OLS. Least absolute deviations targets conditional medians and is more resistant to vertical contamination; Huber methods interpolate. Choice depends on estimand and contamination model.$final_mat_qbadv3_least_squares_007$, $solution_mat_qbadv3_least_squares_007$Squared residuals give extreme y deviations quadratic weight, so one outlier can strongly move OLS. Least absolute deviations targets conditional medians and is more resistant to vertical contamination; Huber methods interpolate. Choice depends on estimand and contamination model.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_007$, $marking_mat_qbadv3_least_squares_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_007$, $errors_mat_qbadv3_least_squares_007$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_007$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-008
    ('mat-qbadv3-least-squares-008', $final_mat_qbadv3_least_squares_008$H=X(X^TX)^(-1)X^T is symmetric and idempotent. Hy lies in col(X), while residual e=(I-H)y is orthogonal to that column space because X^Te=0. This projection geometry yields orthogonal sums-of-squares decompositions.$final_mat_qbadv3_least_squares_008$, $solution_mat_qbadv3_least_squares_008$H=X(X^TX)^(-1)X^T is symmetric and idempotent. Hy lies in col(X), while residual e=(I-H)y is orthogonal to that column space because X^Te=0. This projection geometry yields orthogonal sums-of-squares decompositions.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_008$, $marking_mat_qbadv3_least_squares_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_008$, $errors_mat_qbadv3_least_squares_008$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_008$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-009
    ('mat-qbadv3-least-squares-009', $final_mat_qbadv3_least_squares_009$### Topic

When error variances differ but are known up to scale, minimising (y-Xβ)^T W (y-Xβ) with W≈Σ^-1 yields GLS/WLS and can improve efficiency.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$final_mat_qbadv3_least_squares_009$, $solution_mat_qbadv3_least_squares_009$### Topic

When error variances differ but are known up to scale, minimising (y-Xβ)^T W (y-Xβ) with W≈Σ^-1 yields GLS/WLS and can improve efficiency.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_009$, $marking_mat_qbadv3_least_squares_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_009$, $errors_mat_qbadv3_least_squares_009$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_009$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-010
    ('mat-qbadv3-least-squares-010', $final_mat_qbadv3_least_squares_010$### Topic

Computing (X^TX)^-1 explicitly can magnify conditioning problems; QR or SVD solves least squares more stably and handles rank diagnostics.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$final_mat_qbadv3_least_squares_010$, $solution_mat_qbadv3_least_squares_010$### Topic

Computing (X^TX)^-1 explicitly can magnify conditioning problems; QR or SVD solves least squares more stably and handles rank diagnostics.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.$solution_mat_qbadv3_least_squares_010$, $marking_mat_qbadv3_least_squares_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_010$, $errors_mat_qbadv3_least_squares_010$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_010$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-011
    ('mat-qbadv3-least-squares-011', $final_mat_qbadv3_least_squares_011$### Topic

A coefficient on X_j can be obtained by residualising both y and X_j on the other regressors and regressing residualised y on residualised X_j.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$final_mat_qbadv3_least_squares_011$, $solution_mat_qbadv3_least_squares_011$### Topic

A coefficient on X_j can be obtained by residualising both y and X_j on the other regressors and regressing residualised y on residualised X_j.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_011$, $marking_mat_qbadv3_least_squares_011$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_least_squares_011$, $errors_mat_qbadv3_least_squares_011$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_011$),
-- QBADV3_SOLUTION mat-qbadv3-least-squares-012
    ('mat-qbadv3-least-squares-012', $final_mat_qbadv3_least_squares_012$### Topic

Ridge minimises RSS+λ||β||², introducing shrinkage bias to stabilise ill-conditioned estimation and prediction.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$final_mat_qbadv3_least_squares_012$, $solution_mat_qbadv3_least_squares_012$### Topic

Ridge minimises RSS+λ||β||², introducing shrinkage bias to stabilise ill-conditioned estimation and prediction.

### Connection to Least Squares

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Interpretation boundary

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.

### Statistical interpretation

Least squares estimates coefficients by minimising residual sum of squares RSS=(y-Xβ)^T(y-Xβ); with full column rank the solution is βhat=(X^T X)^{-1}X^T y.

### Boundary of the conclusion

Least squares is an optimisation criterion and projection geometry. Normality is not required to define OLS; it is used for particular exact likelihood/inference results.$solution_mat_qbadv3_least_squares_012$, $marking_mat_qbadv3_least_squares_012$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_least_squares_012$, $errors_mat_qbadv3_least_squares_012$Believing normality is needed to compute OLS; confusing least squares with least absolute deviations; ignoring rank deficiency; causal interpretation of coefficients without design; treating minimum RSS as model validation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_least_squares_012$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-001
    ('mat-qbadv3-regression-intercept-001', $final_mat_qbadv3_regression_intercept_001$B$final_mat_qbadv3_regression_intercept_001$, $solution_mat_qbadv3_regression_intercept_001$The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$solution_mat_qbadv3_regression_intercept_001$, $marking_mat_qbadv3_regression_intercept_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_regression_intercept_001$, $errors_mat_qbadv3_regression_intercept_001$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_001$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-002
    ('mat-qbadv3-regression-intercept-002', $final_mat_qbadv3_regression_intercept_002$The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$final_mat_qbadv3_regression_intercept_002$, $solution_mat_qbadv3_regression_intercept_002$The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$solution_mat_qbadv3_regression_intercept_002$, $marking_mat_qbadv3_regression_intercept_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_intercept_002$, $errors_mat_qbadv3_regression_intercept_002$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_002$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-003
    ('mat-qbadv3-regression-intercept-003', $final_mat_qbadv3_regression_intercept_003$The fitted mean outcome at diagnosis (x=0) is 12, assuming the linear model is meaningful there. If x=0 is observed/meaningful, the intercept has a direct baseline interpretation.$final_mat_qbadv3_regression_intercept_003$, $solution_mat_qbadv3_regression_intercept_003$The fitted mean outcome at diagnosis (x=0) is 12, assuming the linear model is meaningful there. If x=0 is observed/meaningful, the intercept has a direct baseline interpretation.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$solution_mat_qbadv3_regression_intercept_003$, $marking_mat_qbadv3_regression_intercept_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_regression_intercept_003$, $errors_mat_qbadv3_regression_intercept_003$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_003$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-004
    ('mat-qbadv3-regression-intercept-004', $final_mat_qbadv3_regression_intercept_004$The numerical intercept may be required algebraically but is an extrapolated prediction far outside adult data and has little direct scientific meaning. Centre age at a meaningful value such as 50 years to obtain an interpretable reference.$final_mat_qbadv3_regression_intercept_004$, $solution_mat_qbadv3_regression_intercept_004$The numerical intercept may be required algebraically but is an extrapolated prediction far outside adult data and has little direct scientific meaning. Centre age at a meaningful value such as 50 years to obtain an interpretable reference.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$solution_mat_qbadv3_regression_intercept_004$, $marking_mat_qbadv3_regression_intercept_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_intercept_004$, $errors_mat_qbadv3_regression_intercept_004$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_004$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-005
    ('mat-qbadv3-regression-intercept-005', $final_mat_qbadv3_regression_intercept_005$Write X*=X-c. Then β0+β1X=(β0+β1c)+β1X*. The new intercept is β0*=β0+β1c while slope is unchanged. Predictions for every original X are identical.$final_mat_qbadv3_regression_intercept_005$, $solution_mat_qbadv3_regression_intercept_005$Write X*=X-c. Then β0+β1X=(β0+β1c)+β1X*. The new intercept is β0*=β0+β1c while slope is unchanged. Predictions for every original X are identical.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_regression_intercept_005$, $marking_mat_qbadv3_regression_intercept_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_regression_intercept_005$, $errors_mat_qbadv3_regression_intercept_005$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_005$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-006
    ('mat-qbadv3-regression-intercept-006', $final_mat_qbadv3_regression_intercept_006$R: dat$age50<-dat$age-50; compare lm(y~age) and lm(y~age50). Python similarly create age50. The slope and fitted values remain the same; new intercept is predicted mean at age 50.$final_mat_qbadv3_regression_intercept_006$, $solution_mat_qbadv3_regression_intercept_006$R: dat$age50<-dat$age-50; compare lm(y~age) and lm(y~age50). Python similarly create age50. The slope and fitted values remain the same; new intercept is predicted mean at age 50.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$solution_mat_qbadv3_regression_intercept_006$, $marking_mat_qbadv3_regression_intercept_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_regression_intercept_006$, $errors_mat_qbadv3_regression_intercept_006$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_006$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-007
    ('mat-qbadv3-regression-intercept-007', $final_mat_qbadv3_regression_intercept_007$Dropping the intercept forces the fitted hyperplane through the origin and changes slope estimates and residual structure. It should follow scientific/model constraints, not significance of β0.$final_mat_qbadv3_regression_intercept_007$, $solution_mat_qbadv3_regression_intercept_007$Dropping the intercept forces the fitted hyperplane through the origin and changes slope estimates and residual structure. It should follow scientific/model constraints, not significance of β0.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_regression_intercept_007$, $marking_mat_qbadv3_regression_intercept_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_intercept_007$, $errors_mat_qbadv3_regression_intercept_007$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_007$),
-- QBADV3_SOLUTION mat-qbadv3-regression-intercept-008
    ('mat-qbadv3-regression-intercept-008', $final_mat_qbadv3_regression_intercept_008$With interactions, β0 is the predicted mean for the reference-category/zero-predictor combination; with centred variables it targets the chosen reference; after log or polynomial transforms it remains tied to the transformed design vector. Interpretation must follow coding exactly.$final_mat_qbadv3_regression_intercept_008$, $solution_mat_qbadv3_regression_intercept_008$With interactions, β0 is the predicted mean for the reference-category/zero-predictor combination; with centred variables it targets the chosen reference; after log or polynomial transforms it remains tied to the transformed design vector. Interpretation must follow coding exactly.

### Statistical interpretation

The regression intercept β0 is the conditional mean prediction when all coded predictors equal zero; its scientific meaning depends entirely on coding, centring and whether zero lies in a relevant range.

### Boundary of the conclusion

An intercept is not automatically a baseline causal outcome and can be meaningless when zero is impossible or far outside the observed data.$solution_mat_qbadv3_regression_intercept_008$, $marking_mat_qbadv3_regression_intercept_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_intercept_008$, $errors_mat_qbadv3_regression_intercept_008$Interpreting an extrapolated zero; deleting intercept by p-value; confusing coding reference with causal baseline; forgetting interactions change reference conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_intercept_008$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-001
    ('mat-qbadv3-regression-slope-001', $final_mat_qbadv3_regression_slope_001$B$final_mat_qbadv3_regression_slope_001$, $solution_mat_qbadv3_regression_slope_001$A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_001$, $marking_mat_qbadv3_regression_slope_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_regression_slope_001$, $errors_mat_qbadv3_regression_slope_001$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_001$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-002
    ('mat-qbadv3-regression-slope-002', $final_mat_qbadv3_regression_slope_002$A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$final_mat_qbadv3_regression_slope_002$, $solution_mat_qbadv3_regression_slope_002$A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_002$, $marking_mat_qbadv3_regression_slope_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_slope_002$, $errors_mat_qbadv3_regression_slope_002$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_002$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-003
    ('mat-qbadv3-regression-slope-003', $final_mat_qbadv3_regression_slope_003$The change is 1.2*(9-5)=4.8 outcome units. Under the linear model, the fitted conditional mean is 4.8 units higher at x=9 than x=5.$final_mat_qbadv3_regression_slope_003$, $solution_mat_qbadv3_regression_slope_003$The change is 1.2*(9-5)=4.8 outcome units. Under the linear model, the fitted conditional mean is 4.8 units higher at x=9 than x=5.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_003$, $marking_mat_qbadv3_regression_slope_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_regression_slope_003$, $errors_mat_qbadv3_regression_slope_003$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_003$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-004
    ('mat-qbadv3-regression-slope-004', $final_mat_qbadv3_regression_slope_004$Statistical significance does not establish practical magnitude or causality. The unit matters: 0.05 per year may correspond to 0.5 over a decade. Confounding and functional form also matter.$final_mat_qbadv3_regression_slope_004$, $solution_mat_qbadv3_regression_slope_004$Statistical significance does not establish practical magnitude or causality. The unit matters: 0.05 per year may correspond to 0.5 over a decade. Confounding and functional form also matter.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_004$, $marking_mat_qbadv3_regression_slope_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_slope_004$, $errors_mat_qbadv3_regression_slope_004$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_004$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-005
    ('mat-qbadv3-regression-slope-005', $final_mat_qbadv3_regression_slope_005$Normal equations with an intercept yield Σ(x-xbar)(y-ybar)-β1Σ(x-xbar)^2=0, hence βhat1=Sxy/Sxx. Since r=Sxy/sqrt(Sxx Syy), rearrangement gives βhat1=r sqrt(Syy/Sxx)=r sy/sx under matching denominator conventions.$final_mat_qbadv3_regression_slope_005$, $solution_mat_qbadv3_regression_slope_005$Normal equations with an intercept yield Σ(x-xbar)(y-ybar)-β1Σ(x-xbar)^2=0, hence βhat1=Sxy/Sxx. Since r=Sxy/sqrt(Sxx Syy), rearrangement gives βhat1=r sqrt(Syy/Sxx)=r sy/sx under matching denominator conventions.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_005$, $marking_mat_qbadv3_regression_slope_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_regression_slope_005$, $errors_mat_qbadv3_regression_slope_005$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_005$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-006
    ('mat-qbadv3-regression-slope-006', $final_mat_qbadv3_regression_slope_006$Use splines::ns(x,df=...) in R or patsy spline bases in Python. With nonlinear basis terms there is no single constant slope; marginal derivative or predicted contrasts should be reported at relevant x values.$final_mat_qbadv3_regression_slope_006$, $solution_mat_qbadv3_regression_slope_006$Use splines::ns(x,df=...) in R or patsy spline bases in Python. With nonlinear basis terms there is no single constant slope; marginal derivative or predicted contrasts should be reported at relevant x values.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_006$, $marking_mat_qbadv3_regression_slope_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_regression_slope_006$, $errors_mat_qbadv3_regression_slope_006$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_006$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-007
    ('mat-qbadv3-regression-slope-007', $final_mat_qbadv3_regression_slope_007$The coefficient becomes change in fitted outcome per one SD increase in X (if only X standardised). This can aid comparability but depends on the sample/reference SD and does not create causal comparability across predictors.$final_mat_qbadv3_regression_slope_007$, $solution_mat_qbadv3_regression_slope_007$The coefficient becomes change in fitted outcome per one SD increase in X (if only X standardised). This can aid comparability but depends on the sample/reference SD and does not create causal comparability across predictors.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_007$, $marking_mat_qbadv3_regression_slope_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_slope_007$, $errors_mat_qbadv3_regression_slope_007$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_007$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-008
    ('mat-qbadv3-regression-slope-008', $final_mat_qbadv3_regression_slope_008$If true Y=β0+β1X+β2Z+ε but Z is omitted, the simple slope targets β1+β2 Cov(X,Z)/Var(X) under standard linear projection conditions. Bias requires both association of omitted Z with X and an effect/projection contribution of Z to Y.$final_mat_qbadv3_regression_slope_008$, $solution_mat_qbadv3_regression_slope_008$If true Y=β0+β1X+β2Z+ε but Z is omitted, the simple slope targets β1+β2 Cov(X,Z)/Var(X) under standard linear projection conditions. Bias requires both association of omitted Z with X and an effect/projection contribution of Z to Y.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Boundary of the conclusion

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$solution_mat_qbadv3_regression_slope_008$, $marking_mat_qbadv3_regression_slope_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_slope_008$, $errors_mat_qbadv3_regression_slope_008$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_008$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-009
    ('mat-qbadv3-regression-slope-009', $final_mat_qbadv3_regression_slope_009$### Topic

Standardising variables changes units and can make coefficients dimensionless, but comparisons still depend on measurement reliability, covariate distribution and model context.

### Connection to Regression Slope

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Interpretation boundary

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$final_mat_qbadv3_regression_slope_009$, $solution_mat_qbadv3_regression_slope_009$### Topic

Standardising variables changes units and can make coefficients dimensionless, but comparisons still depend on measurement reliability, covariate distribution and model context.

### Connection to Regression Slope

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Interpretation boundary

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$solution_mat_qbadv3_regression_slope_009$, $marking_mat_qbadv3_regression_slope_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_slope_009$, $errors_mat_qbadv3_regression_slope_009$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_009$),
-- QBADV3_SOLUTION mat-qbadv3-regression-slope-010
    ('mat-qbadv3-regression-slope-010', $final_mat_qbadv3_regression_slope_010$### Topic

With Y=β0+β1X+β2Z+β3XZ, the slope for X is β1+β3Z, so main effects are conditional reference effects.

### Connection to Regression Slope

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Interpretation boundary

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.$final_mat_qbadv3_regression_slope_010$, $solution_mat_qbadv3_regression_slope_010$### Topic

With Y=β0+β1X+β2Z+β3XZ, the slope for X is β1+β3Z, so main effects are conditional reference effects.

### Connection to Regression Slope

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.

### Interpretation boundary

A slope is not automatically causal. In nonlinear or interaction models the effect of X can vary with X or other variables, so one constant slope may not exist.

### Statistical interpretation

A regression slope β1 is the change in conditional mean associated with a one-unit predictor increase holding other included predictors fixed, under the specified functional form.$solution_mat_qbadv3_regression_slope_010$, $marking_mat_qbadv3_regression_slope_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_regression_slope_010$, $errors_mat_qbadv3_regression_slope_010$Equating slope with correlation; ignoring units; causal claims without exchangeability; interpreting coefficients outside data range; forgetting interactions/nonlinearity. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_regression_slope_010$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-001
    ('mat-qbadv3-ols-sampling-properties-001', $final_mat_qbadv3_ols_sampling_properties_001$B$final_mat_qbadv3_ols_sampling_properties_001$, $solution_mat_qbadv3_ols_sampling_properties_001$Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_001$, $marking_mat_qbadv3_ols_sampling_properties_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_ols_sampling_properties_001$, $errors_mat_qbadv3_ols_sampling_properties_001$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_001$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-002
    ('mat-qbadv3-ols-sampling-properties-002', $final_mat_qbadv3_ols_sampling_properties_002$Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$final_mat_qbadv3_ols_sampling_properties_002$, $solution_mat_qbadv3_ols_sampling_properties_002$Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_002$, $marking_mat_qbadv3_ols_sampling_properties_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_002$, $errors_mat_qbadv3_ols_sampling_properties_002$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_002$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-003
    ('mat-qbadv3-ols-sampling-properties-003', $final_mat_qbadv3_ols_sampling_properties_003$Var(βhat1|X)=σ²/Sxx=9/36=0.25, so SD=0.5.$final_mat_qbadv3_ols_sampling_properties_003$, $solution_mat_qbadv3_ols_sampling_properties_003$Var(βhat1|X)=σ²/Sxx=9/36=0.25, so SD=0.5.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_ols_sampling_properties_003$, $marking_mat_qbadv3_ols_sampling_properties_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_ols_sampling_properties_003$, $errors_mat_qbadv3_ols_sampling_properties_003$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_003$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-004
    ('mat-qbadv3-ols-sampling-properties-004', $final_mat_qbadv3_ols_sampling_properties_004$Heteroskedasticity alone does not bias OLS coefficients under conditional mean zero. It changes their variance and generally invalidates classical homoskedastic SE formulas; heteroskedasticity-robust covariance can provide asymptotic inference.$final_mat_qbadv3_ols_sampling_properties_004$, $solution_mat_qbadv3_ols_sampling_properties_004$Heteroskedasticity alone does not bias OLS coefficients under conditional mean zero. It changes their variance and generally invalidates classical homoskedastic SE formulas; heteroskedasticity-robust covariance can provide asymptotic inference.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_004$, $marking_mat_qbadv3_ols_sampling_properties_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_004$, $errors_mat_qbadv3_ols_sampling_properties_004$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_004$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-005
    ('mat-qbadv3-ols-sampling-properties-005', $final_mat_qbadv3_ols_sampling_properties_005$Substitute Y=Xβ+ε into OLS: βhat=(X^TX)^-1X^T(Xβ+ε)=β+(X^TX)^-1X^Tε. Conditional mean is β if E(ε|X)=0. Conditional variance is (X^TX)^-1X^TΣX(X^TX)^-1, reducing to σ²(X^TX)^-1 under spherical errors.$final_mat_qbadv3_ols_sampling_properties_005$, $solution_mat_qbadv3_ols_sampling_properties_005$Substitute Y=Xβ+ε into OLS: βhat=(X^TX)^-1X^T(Xβ+ε)=β+(X^TX)^-1X^Tε. Conditional mean is β if E(ε|X)=0. Conditional variance is (X^TX)^-1X^TΣX(X^TX)^-1, reducing to σ²(X^TX)^-1 under spherical errors.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_005$, $marking_mat_qbadv3_ols_sampling_properties_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_ols_sampling_properties_005$, $errors_mat_qbadv3_ols_sampling_properties_005$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_005$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-006
    ('mat-qbadv3-ols-sampling-properties-006', $final_mat_qbadv3_ols_sampling_properties_006$R can use sandwich::vcovHC(fit,type="HC3") with lmtest::coeftest; Python statsmodels fit.get_robustcov_results(cov_type="HC3"). Coefficients remain identical; covariance estimates and tests change.$final_mat_qbadv3_ols_sampling_properties_006$, $solution_mat_qbadv3_ols_sampling_properties_006$R can use sandwich::vcovHC(fit,type="HC3") with lmtest::coeftest; Python statsmodels fit.get_robustcov_results(cov_type="HC3"). Coefficients remain identical; covariance estimates and tests change.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_006$, $marking_mat_qbadv3_ols_sampling_properties_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_ols_sampling_properties_006$, $errors_mat_qbadv3_ols_sampling_properties_006$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_006$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-007
    ('mat-qbadv3-ols-sampling-properties-007', $final_mat_qbadv3_ols_sampling_properties_007$Gauss–Markov says OLS has minimum variance among linear unbiased estimators under its assumptions. It does not dominate biased estimators, nonlinear estimators, robust estimators or prediction methods under every loss/model.$final_mat_qbadv3_ols_sampling_properties_007$, $solution_mat_qbadv3_ols_sampling_properties_007$Gauss–Markov says OLS has minimum variance among linear unbiased estimators under its assumptions. It does not dominate biased estimators, nonlinear estimators, robust estimators or prediction methods under every loss/model.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_007$, $marking_mat_qbadv3_ols_sampling_properties_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_007$, $errors_mat_qbadv3_ols_sampling_properties_007$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_007$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-008
    ('mat-qbadv3-ols-sampling-properties-008', $final_mat_qbadv3_ols_sampling_properties_008$OLS can be written as sample moment matrices: βhat=(n^-1ΣXiXi^T)^-1(n^-1ΣXiYi). LLN gives consistency and a CLT for n^-1/2ΣXiεi gives asymptotic normality. The covariance contains E[XX^Tε²] between inverse moment matrices, producing sandwich form.$final_mat_qbadv3_ols_sampling_properties_008$, $solution_mat_qbadv3_ols_sampling_properties_008$OLS can be written as sample moment matrices: βhat=(n^-1ΣXiXi^T)^-1(n^-1ΣXiYi). LLN gives consistency and a CLT for n^-1/2ΣXiεi gives asymptotic normality. The covariance contains E[XX^Tε²] between inverse moment matrices, producing sandwich form.

### Statistical interpretation

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_008$, $marking_mat_qbadv3_ols_sampling_properties_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_008$, $errors_mat_qbadv3_ols_sampling_properties_008$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_008$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-009
    ('mat-qbadv3-ols-sampling-properties-009', $final_mat_qbadv3_ols_sampling_properties_009$### Topic

Under iid Gaussian errors, βhat is normal, residual variance is independent scaled chi-square, and studentisation produces exact t/F distributions.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$final_mat_qbadv3_ols_sampling_properties_009$, $solution_mat_qbadv3_ols_sampling_properties_009$### Topic

Under iid Gaussian errors, βhat is normal, residual variance is independent scaled chi-square, and studentisation produces exact t/F distributions.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_009$, $marking_mat_qbadv3_ols_sampling_properties_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_009$, $errors_mat_qbadv3_ols_sampling_properties_009$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_009$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-010
    ('mat-qbadv3-ols-sampling-properties-010', $final_mat_qbadv3_ols_sampling_properties_010$### Topic

If E(ε|X)≠0 because of omitted confounders, simultaneity or measurement error, OLS generally targets a biased/inconsistent coefficient for the structural parameter.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$final_mat_qbadv3_ols_sampling_properties_010$, $solution_mat_qbadv3_ols_sampling_properties_010$### Topic

If E(ε|X)≠0 because of omitted confounders, simultaneity or measurement error, OLS generally targets a biased/inconsistent coefficient for the structural parameter.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_010$, $marking_mat_qbadv3_ols_sampling_properties_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_010$, $errors_mat_qbadv3_ols_sampling_properties_010$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_010$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-011
    ('mat-qbadv3-ols-sampling-properties-011', $final_mat_qbadv3_ols_sampling_properties_011$### Topic

With independent clusters but within-cluster correlation, cluster-robust sandwich covariance aggregates score contributions by cluster; asymptotics rely on the number of clusters.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$final_mat_qbadv3_ols_sampling_properties_011$, $solution_mat_qbadv3_ols_sampling_properties_011$### Topic

With independent clusters but within-cluster correlation, cluster-robust sandwich covariance aggregates score contributions by cluster; asymptotics rely on the number of clusters.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_011$, $marking_mat_qbadv3_ols_sampling_properties_011$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_ols_sampling_properties_011$, $errors_mat_qbadv3_ols_sampling_properties_011$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_011$),
-- QBADV3_SOLUTION mat-qbadv3-ols-sampling-properties-012
    ('mat-qbadv3-ols-sampling-properties-012', $final_mat_qbadv3_ols_sampling_properties_012$### Topic

Even under mean misspecification, OLS may estimate the best linear projection coefficient, which is descriptive/predictive rather than the true nonlinear conditional-mean parameter.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$final_mat_qbadv3_ols_sampling_properties_012$, $solution_mat_qbadv3_ols_sampling_properties_012$### Topic

Even under mean misspecification, OLS may estimate the best linear projection coefficient, which is descriptive/predictive rather than the true nonlinear conditional-mean parameter.

### Connection to OLS Sampling Properties

Under the linear model Y=Xβ+ε with E(ε|X)=0, OLS is conditionally unbiased; with homoskedastic uncorrelated errors Var(βhat|X)=σ²(X^TX)^-1. Gauss–Markov gives BLUE among linear unbiased estimators.

### Interpretation boundary

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.

### Boundary of the conclusion

Normality is not needed for unbiasedness or Gauss–Markov. It is used for exact finite-sample t/F inference; robust/asymptotic inference can work under weaker conditions.$solution_mat_qbadv3_ols_sampling_properties_012$, $marking_mat_qbadv3_ols_sampling_properties_012$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_ols_sampling_properties_012$, $errors_mat_qbadv3_ols_sampling_properties_012$Claiming normality is required for unbiasedness; confusing heteroskedasticity with coefficient bias; ignoring dependence/endogeneity; overreading Gauss–Markov; using classical SEs after assumptions fail. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_ols_sampling_properties_012$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-001
    ('mat-qbadv3-adjusted-coefficient-001', $final_mat_qbadv3_adjusted_coefficient_001$C$final_mat_qbadv3_adjusted_coefficient_001$, $solution_mat_qbadv3_adjusted_coefficient_001$An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_001$, $marking_mat_qbadv3_adjusted_coefficient_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_adjusted_coefficient_001$, $errors_mat_qbadv3_adjusted_coefficient_001$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_001$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-002
    ('mat-qbadv3-adjusted-coefficient-002', $final_mat_qbadv3_adjusted_coefficient_002$An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$final_mat_qbadv3_adjusted_coefficient_002$, $solution_mat_qbadv3_adjusted_coefficient_002$An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_002$, $marking_mat_qbadv3_adjusted_coefficient_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_adjusted_coefficient_002$, $errors_mat_qbadv3_adjusted_coefficient_002$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_002$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-003
    ('mat-qbadv3-adjusted-coefficient-003', $final_mat_qbadv3_adjusted_coefficient_003$Possible explanations include model nonlinearity/interaction changing the estimand, conditioning on a mediator/collider, non-collapsibility for nonlinear models, or chance/measurement effects. Causal confounding requires a causal-structure argument.$final_mat_qbadv3_adjusted_coefficient_003$, $solution_mat_qbadv3_adjusted_coefficient_003$Possible explanations include model nonlinearity/interaction changing the estimand, conditioning on a mediator/collider, non-collapsibility for nonlinear models, or chance/measurement effects. Causal confounding requires a causal-structure argument.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_adjusted_coefficient_003$, $marking_mat_qbadv3_adjusted_coefficient_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_adjusted_coefficient_003$, $errors_mat_qbadv3_adjusted_coefficient_003$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_003$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-004
    ('mat-qbadv3-adjusted-coefficient-004', $final_mat_qbadv3_adjusted_coefficient_004$If the biomarker lies on the treatment-to-outcome pathway, adjustment blocks part of the total effect and may induce collider bias if it has other causes. The resulting coefficient targets a different conditional/direct-effect-type quantity under stronger assumptions.$final_mat_qbadv3_adjusted_coefficient_004$, $solution_mat_qbadv3_adjusted_coefficient_004$If the biomarker lies on the treatment-to-outcome pathway, adjustment blocks part of the total effect and may induce collider bias if it has other causes. The resulting coefficient targets a different conditional/direct-effect-type quantity under stronger assumptions.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_004$, $marking_mat_qbadv3_adjusted_coefficient_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_adjusted_coefficient_004$, $errors_mat_qbadv3_adjusted_coefficient_004$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_004$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-005
    ('mat-qbadv3-adjusted-coefficient-005', $final_mat_qbadv3_adjusted_coefficient_005$Residualise X on Z and Y on Z. The coefficient of X in the full regression equals the simple regression slope of residualised Y on residualised X. Thus adjustment compares variation in X orthogonal to the linear span of Z.$final_mat_qbadv3_adjusted_coefficient_005$, $solution_mat_qbadv3_adjusted_coefficient_005$Residualise X on Z and Y on Z. The coefficient of X in the full regression equals the simple regression slope of residualised Y on residualised X. Thus adjustment compares variation in X orthogonal to the linear span of Z.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_005$, $marking_mat_qbadv3_adjusted_coefficient_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_adjusted_coefficient_005$, $errors_mat_qbadv3_adjusted_coefficient_005$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_005$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-006
    ('mat-qbadv3-adjusted-coefficient-006', $final_mat_qbadv3_adjusted_coefficient_006$Fit outcome models with and without covariates, then predict every individual under exposure A=1 and A=0 while retaining their covariates and average the predictions. This standardisation yields a marginal contrast distinct from a conditional coefficient.$final_mat_qbadv3_adjusted_coefficient_006$, $solution_mat_qbadv3_adjusted_coefficient_006$Fit outcome models with and without covariates, then predict every individual under exposure A=1 and A=0 while retaining their covariates and average the predictions. This standardisation yields a marginal contrast distinct from a conditional coefficient.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_006$, $marking_mat_qbadv3_adjusted_coefficient_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_adjusted_coefficient_006$, $errors_mat_qbadv3_adjusted_coefficient_006$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_006$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-007
    ('mat-qbadv3-adjusted-coefficient-007', $final_mat_qbadv3_adjusted_coefficient_007$Adjustment can improve confounding control but can also reduce precision, induce collider bias, change estimands or add model dependence. Randomised trials may use prognostic adjustment for efficiency, but covariate choice should be principled.$final_mat_qbadv3_adjusted_coefficient_007$, $solution_mat_qbadv3_adjusted_coefficient_007$Adjustment can improve confounding control but can also reduce precision, induce collider bias, change estimands or add model dependence. Randomised trials may use prognostic adjustment for efficiency, but covariate choice should be principled.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_adjusted_coefficient_007$, $marking_mat_qbadv3_adjusted_coefficient_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_adjusted_coefficient_007$, $errors_mat_qbadv3_adjusted_coefficient_007$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_007$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-008
    ('mat-qbadv3-adjusted-coefficient-008', $final_mat_qbadv3_adjusted_coefficient_008$For non-collapsible measures such as odds ratios and hazard ratios, conditional and marginal association measures can differ even when covariates are not confounders. A coefficient change therefore cannot be used as a pure diagnostic of confounding.$final_mat_qbadv3_adjusted_coefficient_008$, $solution_mat_qbadv3_adjusted_coefficient_008$For non-collapsible measures such as odds ratios and hazard ratios, conditional and marginal association measures can differ even when covariates are not confounders. A coefficient change therefore cannot be used as a pure diagnostic of confounding.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_008$, $marking_mat_qbadv3_adjusted_coefficient_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_adjusted_coefficient_008$, $errors_mat_qbadv3_adjusted_coefficient_008$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_008$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-009
    ('mat-qbadv3-adjusted-coefficient-009', $final_mat_qbadv3_adjusted_coefficient_009$### Topic

DAG/backdoor reasoning identifies sufficient sets that block noncausal paths without opening colliders; statistical significance is not the criterion.

### Connection to Adjusted Coefficient

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Interpretation boundary

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$final_mat_qbadv3_adjusted_coefficient_009$, $solution_mat_qbadv3_adjusted_coefficient_009$### Topic

DAG/backdoor reasoning identifies sufficient sets that block noncausal paths without opening colliders; statistical significance is not the criterion.

### Connection to Adjusted Coefficient

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Interpretation boundary

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_009$, $marking_mat_qbadv3_adjusted_coefficient_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_adjusted_coefficient_009$, $errors_mat_qbadv3_adjusted_coefficient_009$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_009$),
-- QBADV3_SOLUTION mat-qbadv3-adjusted-coefficient-010
    ('mat-qbadv3-adjusted-coefficient-010', $final_mat_qbadv3_adjusted_coefficient_010$### Topic

G-computation averages model-based counterfactual predictions over a target covariate distribution, producing marginal effects that need not equal regression coefficients.

### Connection to Adjusted Coefficient

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Interpretation boundary

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$final_mat_qbadv3_adjusted_coefficient_010$, $solution_mat_qbadv3_adjusted_coefficient_010$### Topic

G-computation averages model-based counterfactual predictions over a target covariate distribution, producing marginal effects that need not equal regression coefficients.

### Connection to Adjusted Coefficient

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Interpretation boundary

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.

### Statistical interpretation

An adjusted regression coefficient is conditional on the other covariates in the model and its meaning depends on the chosen adjustment set, coding, functional form and estimand.

### Boundary of the conclusion

Change from crude to adjusted coefficient does not by itself prove confounding; non-collapsibility, mediation, collider conditioning and model form can also change coefficients.$solution_mat_qbadv3_adjusted_coefficient_010$, $marking_mat_qbadv3_adjusted_coefficient_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_adjusted_coefficient_010$, $errors_mat_qbadv3_adjusted_coefficient_010$Automatic change-in-estimate rules; adjusting for mediators/colliders; causal interpretation without design; confusing conditional and marginal effects; ignoring interactions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_adjusted_coefficient_010$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-001
    ('mat-qbadv3-multicollinearity-001', $final_mat_qbadv3_multicollinearity_001$B$final_mat_qbadv3_multicollinearity_001$, $solution_mat_qbadv3_multicollinearity_001$Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$solution_mat_qbadv3_multicollinearity_001$, $marking_mat_qbadv3_multicollinearity_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_multicollinearity_001$, $errors_mat_qbadv3_multicollinearity_001$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_001$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-002
    ('mat-qbadv3-multicollinearity-002', $final_mat_qbadv3_multicollinearity_002$Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$final_mat_qbadv3_multicollinearity_002$, $solution_mat_qbadv3_multicollinearity_002$Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$solution_mat_qbadv3_multicollinearity_002$, $marking_mat_qbadv3_multicollinearity_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_multicollinearity_002$, $errors_mat_qbadv3_multicollinearity_002$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_002$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-003
    ('mat-qbadv3-multicollinearity-003', $final_mat_qbadv3_multicollinearity_003$VIF=1/(1-R_j²)=1/0.10=10. The variance of that coefficient is inflated tenfold relative to an orthogonalised design with the same residual scale and X_j variation.$final_mat_qbadv3_multicollinearity_003$, $solution_mat_qbadv3_multicollinearity_003$VIF=1/(1-R_j²)=1/0.10=10. The variance of that coefficient is inflated tenfold relative to an orthogonalised design with the same residual scale and X_j variation.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_multicollinearity_003$, $marking_mat_qbadv3_multicollinearity_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_multicollinearity_003$, $errors_mat_qbadv3_multicollinearity_003$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_003$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-004
    ('mat-qbadv3-multicollinearity-004', $final_mat_qbadv3_multicollinearity_004$The model can identify a direction/combination associated with outcome while allocating effect between nearly redundant predictors unstably. Large standard errors and sign instability are expected even if fitted values in the observed predictor manifold are stable.$final_mat_qbadv3_multicollinearity_004$, $solution_mat_qbadv3_multicollinearity_004$The model can identify a direction/combination associated with outcome while allocating effect between nearly redundant predictors unstably. Large standard errors and sign instability are expected even if fitted values in the observed predictor manifold are stable.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$solution_mat_qbadv3_multicollinearity_004$, $marking_mat_qbadv3_multicollinearity_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_multicollinearity_004$, $errors_mat_qbadv3_multicollinearity_004$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_004$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-005
    ('mat-qbadv3-multicollinearity-005', $final_mat_qbadv3_multicollinearity_005$Using residualised X_j from regressing it on other predictors, Var(βhat_j|X)=σ²/[SST_j(1-R_j²)]. Relative to no correlation with other predictors, the inflation factor is 1/(1-R_j²).$final_mat_qbadv3_multicollinearity_005$, $solution_mat_qbadv3_multicollinearity_005$Using residualised X_j from regressing it on other predictors, Var(βhat_j|X)=σ²/[SST_j(1-R_j²)]. Relative to no correlation with other predictors, the inflation factor is 1/(1-R_j²).

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_multicollinearity_005$, $marking_mat_qbadv3_multicollinearity_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_multicollinearity_005$, $errors_mat_qbadv3_multicollinearity_005$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_005$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-006
    ('mat-qbadv3-multicollinearity-006', $final_mat_qbadv3_multicollinearity_006$R: car::vif(fit), kappa(model.matrix(fit)); Python: variance_inflation_factor and np.linalg.cond(X). Bootstrap coefficient distributions reveal instability. Diagnostics should be interpreted with design/scaling context.$final_mat_qbadv3_multicollinearity_006$, $solution_mat_qbadv3_multicollinearity_006$R: car::vif(fit), kappa(model.matrix(fit)); Python: variance_inflation_factor and np.linalg.cond(X). Bootstrap coefficient distributions reveal instability. Diagnostics should be interpreted with design/scaling context.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_multicollinearity_006$, $marking_mat_qbadv3_multicollinearity_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_multicollinearity_006$, $errors_mat_qbadv3_multicollinearity_006$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_006$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-007
    ('mat-qbadv3-multicollinearity-007', $final_mat_qbadv3_multicollinearity_007$This mechanical procedure can alter scientific estimands, omit confounders and create selection instability. VIF thresholds are heuristics. Design, prediction goal, causal role and regularisation alternatives should guide decisions.$final_mat_qbadv3_multicollinearity_007$, $solution_mat_qbadv3_multicollinearity_007$This mechanical procedure can alter scientific estimands, omit confounders and create selection instability. VIF thresholds are heuristics. Design, prediction goal, causal role and regularisation alternatives should guide decisions.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_multicollinearity_007$, $marking_mat_qbadv3_multicollinearity_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_multicollinearity_007$, $errors_mat_qbadv3_multicollinearity_007$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_007$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-008
    ('mat-qbadv3-multicollinearity-008', $final_mat_qbadv3_multicollinearity_008$Small singular values of X correspond to directions in coefficient space weakly informed by data. Since covariance involves (X^TX)^-1, small eigenvalues produce large variance along those directions. Ridge adds λI, stabilising inversion by lifting small eigenvalues.$final_mat_qbadv3_multicollinearity_008$, $solution_mat_qbadv3_multicollinearity_008$Small singular values of X correspond to directions in coefficient space weakly informed by data. Since covariance involves (X^TX)^-1, small eigenvalues produce large variance along those directions. Ridge adds λI, stabilising inversion by lifting small eigenvalues.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$solution_mat_qbadv3_multicollinearity_008$, $marking_mat_qbadv3_multicollinearity_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_multicollinearity_008$, $errors_mat_qbadv3_multicollinearity_008$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_008$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-009
    ('mat-qbadv3-multicollinearity-009', $final_mat_qbadv3_multicollinearity_009$### Topic

Ridge shrinks unstable coefficient directions and can improve prediction at the cost of bias; it does not restore a unique causal interpretation to redundant variables.

### Connection to Multicollinearity

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Interpretation boundary

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$final_mat_qbadv3_multicollinearity_009$, $solution_mat_qbadv3_multicollinearity_009$### Topic

Ridge shrinks unstable coefficient directions and can improve prediction at the cost of bias; it does not restore a unique causal interpretation to redundant variables.

### Connection to Multicollinearity

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Interpretation boundary

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$solution_mat_qbadv3_multicollinearity_009$, $marking_mat_qbadv3_multicollinearity_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_multicollinearity_009$, $errors_mat_qbadv3_multicollinearity_009$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_009$),
-- QBADV3_SOLUTION mat-qbadv3-multicollinearity-010
    ('mat-qbadv3-multicollinearity-010', $final_mat_qbadv3_multicollinearity_010$### Topic

Orthogonal or near-orthogonal experimental designs reduce predictor correlation by construction, separating effects more efficiently than post hoc diagnostics.

### Connection to Multicollinearity

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Interpretation boundary

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$final_mat_qbadv3_multicollinearity_010$, $solution_mat_qbadv3_multicollinearity_010$### Topic

Orthogonal or near-orthogonal experimental designs reduce predictor correlation by construction, separating effects more efficiently than post hoc diagnostics.

### Connection to Multicollinearity

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Interpretation boundary

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.

### Statistical interpretation

Multicollinearity means predictors contain nearly redundant linear information; it inflates coefficient variance and makes individual effects unstable without necessarily harming fitted predictions in the observed predictor region.

### Boundary of the conclusion

It does not bias OLS by itself when the model is otherwise valid. Perfect collinearity causes non-identifiability; near-collinearity causes instability.$solution_mat_qbadv3_multicollinearity_010$, $marking_mat_qbadv3_multicollinearity_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_multicollinearity_010$, $errors_mat_qbadv3_multicollinearity_010$Calling collinearity bias; using universal VIF cutoffs; deleting essential confounders; ignoring scaling/interaction structure; assuming prediction must be poor. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_multicollinearity_010$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-001
    ('mat-qbadv3-residual-analysis-001', $final_mat_qbadv3_residual_analysis_001$B$final_mat_qbadv3_residual_analysis_001$, $solution_mat_qbadv3_residual_analysis_001$Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$solution_mat_qbadv3_residual_analysis_001$, $marking_mat_qbadv3_residual_analysis_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_residual_analysis_001$, $errors_mat_qbadv3_residual_analysis_001$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_001$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-002
    ('mat-qbadv3-residual-analysis-002', $final_mat_qbadv3_residual_analysis_002$Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$final_mat_qbadv3_residual_analysis_002$, $solution_mat_qbadv3_residual_analysis_002$Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$solution_mat_qbadv3_residual_analysis_002$, $marking_mat_qbadv3_residual_analysis_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_002$, $errors_mat_qbadv3_residual_analysis_002$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_002$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-003
    ('mat-qbadv3-residual-analysis-003', $final_mat_qbadv3_residual_analysis_003$Residuals are (-1,1,0), and RSS=1+1+0=2.$final_mat_qbadv3_residual_analysis_003$, $solution_mat_qbadv3_residual_analysis_003$Residuals are (-1,1,0), and RSS=1+1+0=2.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_residual_analysis_003$, $marking_mat_qbadv3_residual_analysis_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_residual_analysis_003$, $errors_mat_qbadv3_residual_analysis_003$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_003$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-004
    ('mat-qbadv3-residual-analysis-004', $final_mat_qbadv3_residual_analysis_004$The mean function is likely misspecified/nonlinear. Consider transformations, polynomial/spline terms or scientifically motivated nonlinear models, then reassess residuals. A robust SE alone will not correct wrong conditional mean structure.$final_mat_qbadv3_residual_analysis_004$, $solution_mat_qbadv3_residual_analysis_004$The mean function is likely misspecified/nonlinear. Consider transformations, polynomial/spline terms or scientifically motivated nonlinear models, then reassess residuals. A robust SE alone will not correct wrong conditional mean structure.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_residual_analysis_004$, $marking_mat_qbadv3_residual_analysis_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_004$, $errors_mat_qbadv3_residual_analysis_004$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_004$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-005
    ('mat-qbadv3-residual-analysis-005', $final_mat_qbadv3_residual_analysis_005$Normal equations give X^T(y-Xβhat)=X^Te=0. If a column of X is the vector of ones, its inner product with e is Σe_i=0.$final_mat_qbadv3_residual_analysis_005$, $solution_mat_qbadv3_residual_analysis_005$Normal equations give X^T(y-Xβhat)=X^Te=0. If a column of X is the vector of ones, its inner product with e is Σe_i=0.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_residual_analysis_005$, $marking_mat_qbadv3_residual_analysis_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_residual_analysis_005$, $errors_mat_qbadv3_residual_analysis_005$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_005$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-006
    ('mat-qbadv3-residual-analysis-006', $final_mat_qbadv3_residual_analysis_006$R plot(lm_fit) provides standard panels; influence.measures and cooks.distance add influence metrics. Python statsmodels graphics/influence_summary_frame provide analogous diagnostics. Examine patterns jointly rather than applying one threshold mechanically.$final_mat_qbadv3_residual_analysis_006$, $solution_mat_qbadv3_residual_analysis_006$R plot(lm_fit) provides standard panels; influence.measures and cooks.distance add influence metrics. Python statsmodels graphics/influence_summary_frame provide analogous diagnostics. Examine patterns jointly rather than applying one threshold mechanically.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_residual_analysis_006$, $marking_mat_qbadv3_residual_analysis_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_residual_analysis_006$, $errors_mat_qbadv3_residual_analysis_006$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_006$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-007
    ('mat-qbadv3-residual-analysis-007', $final_mat_qbadv3_residual_analysis_007$Under a correct model, some values beyond 2 occur by chance, especially with many observations. Residual magnitude alone does not prove error. Verify provenance, leverage/influence and sensitivity; pre-specified robust methods are preferable to outcome-driven deletion.$final_mat_qbadv3_residual_analysis_007$, $solution_mat_qbadv3_residual_analysis_007$Under a correct model, some values beyond 2 occur by chance, especially with many observations. Residual magnitude alone does not prove error. Verify provenance, leverage/influence and sensitivity; pre-specified robust methods are preferable to outcome-driven deletion.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_residual_analysis_007$, $marking_mat_qbadv3_residual_analysis_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_007$, $errors_mat_qbadv3_residual_analysis_007$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_007$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-008
    ('mat-qbadv3-residual-analysis-008', $final_mat_qbadv3_residual_analysis_008$Raw residual variance is σ²(1-h_ii). Studentising divides by an estimate of this scale; externally studentised residuals estimate σ without observation i, reducing masking. Cook’s distance combines residual size and leverage to approximate impact on fitted coefficients.$final_mat_qbadv3_residual_analysis_008$, $solution_mat_qbadv3_residual_analysis_008$Raw residual variance is σ²(1-h_ii). Studentising divides by an estimate of this scale; externally studentised residuals estimate σ without observation i, reducing masking. Cook’s distance combines residual size and leverage to approximate impact on fitted coefficients.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_residual_analysis_008$, $marking_mat_qbadv3_residual_analysis_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_008$, $errors_mat_qbadv3_residual_analysis_008$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_008$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-009
    ('mat-qbadv3-residual-analysis-009', $final_mat_qbadv3_residual_analysis_009$### Topic

Component-plus-residual plots help assess functional form for a predictor while accounting for others, though interpretation can be difficult under strong interactions/collinearity.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$final_mat_qbadv3_residual_analysis_009$, $solution_mat_qbadv3_residual_analysis_009$### Topic

Component-plus-residual plots help assess functional form for a predictor while accounting for others, though interpretation can be difficult under strong interactions/collinearity.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$solution_mat_qbadv3_residual_analysis_009$, $marking_mat_qbadv3_residual_analysis_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_009$, $errors_mat_qbadv3_residual_analysis_009$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_009$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-010
    ('mat-qbadv3-residual-analysis-010', $final_mat_qbadv3_residual_analysis_010$### Topic

Out-of-sample residuals assess predictive performance and can expose overfitting that in-sample residuals conceal.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$final_mat_qbadv3_residual_analysis_010$, $solution_mat_qbadv3_residual_analysis_010$### Topic

Out-of-sample residuals assess predictive performance and can expose overfitting that in-sample residuals conceal.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$solution_mat_qbadv3_residual_analysis_010$, $marking_mat_qbadv3_residual_analysis_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_010$, $errors_mat_qbadv3_residual_analysis_010$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_010$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-011
    ('mat-qbadv3-residual-analysis-011', $final_mat_qbadv3_residual_analysis_011$### Topic

Deviance and Pearson residuals replace ordinary raw residual logic when variance depends on the mean or outcomes are non-Gaussian.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$final_mat_qbadv3_residual_analysis_011$, $solution_mat_qbadv3_residual_analysis_011$### Topic

Deviance and Pearson residuals replace ordinary raw residual logic when variance depends on the mean or outcomes are non-Gaussian.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$solution_mat_qbadv3_residual_analysis_011$, $marking_mat_qbadv3_residual_analysis_011$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_residual_analysis_011$, $errors_mat_qbadv3_residual_analysis_011$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_011$),
-- QBADV3_SOLUTION mat-qbadv3-residual-analysis-012
    ('mat-qbadv3-residual-analysis-012', $final_mat_qbadv3_residual_analysis_012$### Topic

Residual autocorrelation violates independent-error assumptions and can make conventional SEs/tests invalid even if marginal residual histograms look acceptable.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$final_mat_qbadv3_residual_analysis_012$, $solution_mat_qbadv3_residual_analysis_012$### Topic

Residual autocorrelation violates independent-error assumptions and can make conventional SEs/tests invalid even if marginal residual histograms look acceptable.

### Connection to Residual Analysis

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Interpretation boundary

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.

### Statistical interpretation

Residual analysis examines discrepancies between observed outcomes and fitted values to diagnose functional form, variance structure, dependence, outliers and influential observations.

### Boundary of the conclusion

A residual is not the true unobserved error. Raw residuals have model-dependent variances and correlations; studentised, deviance or other residuals serve different diagnostics.$solution_mat_qbadv3_residual_analysis_012$, $marking_mat_qbadv3_residual_analysis_012$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_residual_analysis_012$, $errors_mat_qbadv3_residual_analysis_012$Equating residuals with errors; threshold-based deletion; ignoring leverage; using normal Q–Q alone as a model verdict; overlooking dependence/time order. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_residual_analysis_012$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-001
    ('mat-qbadv3-heteroskedasticity-001', $final_mat_qbadv3_heteroskedasticity_001$B$final_mat_qbadv3_heteroskedasticity_001$, $solution_mat_qbadv3_heteroskedasticity_001$Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$solution_mat_qbadv3_heteroskedasticity_001$, $marking_mat_qbadv3_heteroskedasticity_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_heteroskedasticity_001$, $errors_mat_qbadv3_heteroskedasticity_001$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_001$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-002
    ('mat-qbadv3-heteroskedasticity-002', $final_mat_qbadv3_heteroskedasticity_002$Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$final_mat_qbadv3_heteroskedasticity_002$, $solution_mat_qbadv3_heteroskedasticity_002$Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$solution_mat_qbadv3_heteroskedasticity_002$, $marking_mat_qbadv3_heteroskedasticity_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_002$, $errors_mat_qbadv3_heteroskedasticity_002$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_002$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-003
    ('mat-qbadv3-heteroskedasticity-003', $final_mat_qbadv3_heteroskedasticity_003$Variance multiplied by four means standard deviation is multiplied by two, because SD is the square root of variance.$final_mat_qbadv3_heteroskedasticity_003$, $solution_mat_qbadv3_heteroskedasticity_003$Variance multiplied by four means standard deviation is multiplied by two, because SD is the square root of variance.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_heteroskedasticity_003$, $marking_mat_qbadv3_heteroskedasticity_003$6 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_003$, $errors_mat_qbadv3_heteroskedasticity_003$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_003$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-004
    ('mat-qbadv3-heteroskedasticity-004', $final_mat_qbadv3_heteroskedasticity_004$Large n does not make the wrong homoskedastic variance formula consistent. Use HC-type robust covariance if independence and other conditions support it, or model the variance/weights when efficiency and conditional distribution matter.$final_mat_qbadv3_heteroskedasticity_004$, $solution_mat_qbadv3_heteroskedasticity_004$Large n does not make the wrong homoskedastic variance formula consistent. Use HC-type robust covariance if independence and other conditions support it, or model the variance/weights when efficiency and conditional distribution matter.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_heteroskedasticity_004$, $marking_mat_qbadv3_heteroskedasticity_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_004$, $errors_mat_qbadv3_heteroskedasticity_004$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_004$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-005
    ('mat-qbadv3-heteroskedasticity-005', $final_mat_qbadv3_heteroskedasticity_005$From βhat-β=(X^TX)^-1X^Tε and Var(ε|X)=Ω, covariance follows by AΩA^T. If Ω=σ²I, the middle product is σ²X^TX, leaving σ²(X^TX)^-1.$final_mat_qbadv3_heteroskedasticity_005$, $solution_mat_qbadv3_heteroskedasticity_005$From βhat-β=(X^TX)^-1X^Tε and Var(ε|X)=Ω, covariance follows by AΩA^T. If Ω=σ²I, the middle product is σ²X^TX, leaving σ²(X^TX)^-1.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_heteroskedasticity_005$, $marking_mat_qbadv3_heteroskedasticity_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_heteroskedasticity_005$, $errors_mat_qbadv3_heteroskedasticity_005$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_005$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-006
    ('mat-qbadv3-heteroskedasticity-006', $final_mat_qbadv3_heteroskedasticity_006$R lmtest::bptest and sandwich::vcovHC(type="HC3"); Python statsmodels het_breuschpagan and cov_type="HC3". With large n, tiny departures can be significant; plots and practical impact on inference matter.$final_mat_qbadv3_heteroskedasticity_006$, $solution_mat_qbadv3_heteroskedasticity_006$R lmtest::bptest and sandwich::vcovHC(type="HC3"); Python statsmodels het_breuschpagan and cov_type="HC3". With large n, tiny departures can be significant; plots and practical impact on inference matter.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_heteroskedasticity_006$, $marking_mat_qbadv3_heteroskedasticity_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_heteroskedasticity_006$, $errors_mat_qbadv3_heteroskedasticity_006$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_006$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-007
    ('mat-qbadv3-heteroskedasticity-007', $final_mat_qbadv3_heteroskedasticity_007$Robust SEs retain OLS point estimates and adjust asymptotic covariance; WLS can improve efficiency if weights approximate inverse variance; transformations alter both mean interpretation and variance structure. Choice depends on estimand and model knowledge.$final_mat_qbadv3_heteroskedasticity_007$, $solution_mat_qbadv3_heteroskedasticity_007$Robust SEs retain OLS point estimates and adjust asymptotic covariance; WLS can improve efficiency if weights approximate inverse variance; transformations alter both mean interpretation and variance structure. Choice depends on estimand and model knowledge.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_heteroskedasticity_007$, $marking_mat_qbadv3_heteroskedasticity_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_007$, $errors_mat_qbadv3_heteroskedasticity_007$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_007$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-008
    ('mat-qbadv3-heteroskedasticity-008', $final_mat_qbadv3_heteroskedasticity_008$HC covariance replaces unknown diagonal Ω with functions of squared residuals. HC3 inflates residual contributions by leverage factors roughly (1-h_ii)^-2, reducing finite-sample downward bias associated with high leverage.$final_mat_qbadv3_heteroskedasticity_008$, $solution_mat_qbadv3_heteroskedasticity_008$HC covariance replaces unknown diagonal Ω with functions of squared residuals. HC3 inflates residual contributions by leverage factors roughly (1-h_ii)^-2, reducing finite-sample downward bias associated with high leverage.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_heteroskedasticity_008$, $marking_mat_qbadv3_heteroskedasticity_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_008$, $errors_mat_qbadv3_heteroskedasticity_008$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_008$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-009
    ('mat-qbadv3-heteroskedasticity-009', $final_mat_qbadv3_heteroskedasticity_009$### Topic

If Ω is known, GLS using Ω^-1 is BLUE under the transformed spherical-error model; feasible GLS estimates the variance structure and can be sensitive to misspecification.

### Connection to Heteroskedasticity

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Interpretation boundary

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$final_mat_qbadv3_heteroskedasticity_009$, $solution_mat_qbadv3_heteroskedasticity_009$### Topic

If Ω is known, GLS using Ω^-1 is BLUE under the transformed spherical-error model; feasible GLS estimates the variance structure and can be sensitive to misspecification.

### Connection to Heteroskedasticity

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Interpretation boundary

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$solution_mat_qbadv3_heteroskedasticity_009$, $marking_mat_qbadv3_heteroskedasticity_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_009$, $errors_mat_qbadv3_heteroskedasticity_009$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_009$),
-- QBADV3_SOLUTION mat-qbadv3-heteroskedasticity-010
    ('mat-qbadv3-heteroskedasticity-010', $final_mat_qbadv3_heteroskedasticity_010$### Topic

Prediction intervals require modelling conditional variance if uncertainty changes with X; robust coefficient SEs alone do not create heteroskedastic predictive intervals.

### Connection to Heteroskedasticity

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Interpretation boundary

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$final_mat_qbadv3_heteroskedasticity_010$, $solution_mat_qbadv3_heteroskedasticity_010$### Topic

Prediction intervals require modelling conditional variance if uncertainty changes with X; robust coefficient SEs alone do not create heteroskedastic predictive intervals.

### Connection to Heteroskedasticity

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Interpretation boundary

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.

### Statistical interpretation

Heteroskedasticity means Var(ε|X) varies with predictors. With E(ε|X)=0, OLS coefficients can remain unbiased/consistent while classical homoskedastic standard errors become wrong and OLS may lose efficiency.

### Boundary of the conclusion

It is a variance-model problem, not automatically a mean-model or coefficient-bias problem.$solution_mat_qbadv3_heteroskedasticity_010$, $marking_mat_qbadv3_heteroskedasticity_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_heteroskedasticity_010$, $errors_mat_qbadv3_heteroskedasticity_010$Assuming bias of coefficients; believing large n fixes classical SEs; transforming automatically; using BP p-value as sole decision rule; ignoring clustering/dependence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_heteroskedasticity_010$)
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
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    );
  select count(*) into v_concepts from public.academic_question_concepts aqc
  join public.academic_questions q on q.id=aqc.question_id
  join public.academic_concepts c on c.id=aqc.concept_id
  where aqc.is_primary and q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    );
  select count(*) into v_objectives from public.academic_question_objectives aqo
  join public.academic_questions q on q.id=aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    );
  select count(*) into v_options from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    );
  select count(*) into v_hints from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    );
  select count(*) into v_solutions from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    );
  select count(*) into v_bad_mcq from (
    select q.id from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
    join public.academic_concepts c on c.id=aqc.concept_id
    left join public.academic_question_options o on o.question_id=q.id
    where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    ) and q.question_type='multiple_choice'
    group by q.id having count(o.id)<>4 or count(o.id) filter (where o.is_correct)<>1
  ) bad;
  select count(*) into v_not_ready from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'pearson-correlation' or c.name = 'Pearson Correlation')
      or (c.slug = 'spearman-correlation' or c.name = 'Spearman Correlation')
      or (c.slug = 'least-squares' or c.name = 'Least Squares')
      or (c.slug = 'regression-intercept' or c.name = 'Regression Intercept')
      or (c.slug = 'regression-slope' or c.name = 'Regression Slope')
      or (c.slug = 'ols-sampling-properties' or c.name = 'OLS Sampling Properties')
      or (c.slug = 'adjusted-coefficient' or c.name = 'Adjusted Coefficient')
      or (c.slug = 'multicollinearity' or c.name = 'Multicollinearity')
      or (c.slug = 'residual-analysis' or c.name = 'Residual Analysis')
      or (c.slug = 'heteroskedasticity' or c.name = 'Heteroskedasticity')
    ) and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_questions <> 102 then raise exception 'MAT Advanced QB v3 Correlation & Regression: expected 102 questions, found %',v_questions; end if;
  if v_concepts <> 102 then raise exception 'MAT Advanced QB v3 Correlation & Regression: expected 102 concept mappings, found %',v_concepts; end if;
  if v_objectives <> 102 then raise exception 'MAT Advanced QB v3 Correlation & Regression: expected 102 objective mappings, found %',v_objectives; end if;
  if v_options <> 40 then raise exception 'MAT Advanced QB v3 Correlation & Regression: expected 40 options, found %',v_options; end if;
  if v_hints <> 204 then raise exception 'MAT Advanced QB v3 Correlation & Regression: expected 204 hints, found %',v_hints; end if;
  if v_solutions <> 102 then raise exception 'MAT Advanced QB v3 Correlation & Regression: expected 102 solutions, found %',v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT Advanced QB v3: % malformed MCQs',v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT Advanced QB v3: % questions fail existing quality gate',v_not_ready; end if;
end
$verify$;

commit;
