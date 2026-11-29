begin;

-- MAT ADVANCED QUESTION BANK V3 — SURVIVAL ANALYSIS
-- Adds new draft questions only. Existing questions, objectives and earlier QB v3 rows are preserved.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'right-censoring' or c.name = 'Right Censoring';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Right Censoring (right-censoring) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'right-censoring' or c.name = 'Right Censoring';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Right Censoring (right-censoring)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'survival-function' or c.name = 'Survival Function';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Survival Function (survival-function) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'survival-function' or c.name = 'Survival Function';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Survival Function (survival-function)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'hazard-function' or c.name = 'Hazard Function';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Hazard Function (hazard-function) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'hazard-function' or c.name = 'Hazard Function';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Hazard Function (hazard-function)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Kaplan–Meier Estimator (kaplan-meier-estimator) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Kaplan–Meier Estimator (kaplan-meier-estimator)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'log-rank-test' or c.name = 'Log-Rank Test';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Log-Rank Test (log-rank-test) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'log-rank-test' or c.name = 'Log-Rank Test';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Log-Rank Test (log-rank-test)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Proportional Hazards Assumption (proportional-hazards-assumption) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Proportional Hazards Assumption (proportional-hazards-assumption)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Cox Proportional Hazards Model (cox-proportional-hazards-model) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Cox Proportional Hazards Model (cox-proportional-hazards-model)'; end if;

end
$preflight$;

-- QUESTIONS
insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBADV3_QUESTION mat-qbadv3-right-censoring-001
  ('mat-qbadv3-right-censoring-001', $title_mat_qbadv3_right_censoring_001$Right Censoring · Misconception check$title_mat_qbadv3_right_censoring_001$, $prompt_mat_qbadv3_right_censoring_001$**Right Censoring** — Which statement is correct?$prompt_mat_qbadv3_right_censoring_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_right_censoring_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_001$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-002
  ('mat-qbadv3-right-censoring-002', $title_mat_qbadv3_right_censoring_002$Right Censoring · Conceptual distinction$title_mat_qbadv3_right_censoring_002$, $prompt_mat_qbadv3_right_censoring_002$**Right Censoring** — Explain the central meaning of **Right Censoring** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_right_censoring_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_right_censoring_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_002$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-003
  ('mat-qbadv3-right-censoring-003', $title_mat_qbadv3_right_censoring_003$Right Censoring · Applied problem$title_mat_qbadv3_right_censoring_003$, $prompt_mat_qbadv3_right_censoring_003$**Right Censoring** — For true event time 8 and censoring time 5, give observed (T,Δ). For event 3 and censoring 10, give observed pair.$prompt_mat_qbadv3_right_censoring_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_right_censoring_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_003$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-004
  ('mat-qbadv3-right-censoring-004', $title_mat_qbadv3_right_censoring_004$Right Censoring · Diagnose the analysis$title_mat_qbadv3_right_censoring_004$, $prompt_mat_qbadv3_right_censoring_004$**Right Censoring** — Patients with worsening disease are more likely to leave follow-up. What assumption fails and what can be done?$prompt_mat_qbadv3_right_censoring_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_right_censoring_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_004$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-005
  ('mat-qbadv3-right-censoring-005', $title_mat_qbadv3_right_censoring_005$Right Censoring · Derivation and justification$title_mat_qbadv3_right_censoring_005$, $prompt_mat_qbadv3_right_censoring_005$**Right Censoring** — Derive the standard right-censored likelihood contribution [f(t)]^δ[S(t)]^(1-δ).$prompt_mat_qbadv3_right_censoring_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_right_censoring_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_005$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-006
  ('mat-qbadv3-right-censoring-006', $title_mat_qbadv3_right_censoring_006$Right Censoring · Code and computation$title_mat_qbadv3_right_censoring_006$, $prompt_mat_qbadv3_right_censoring_006$**Right Censoring** — Give code structure for start-stop survival data and censoring summaries.$prompt_mat_qbadv3_right_censoring_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_right_censoring_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_006$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-007
  ('mat-qbadv3-right-censoring-007', $title_mat_qbadv3_right_censoring_007$Right Censoring · Critical evaluation$title_mat_qbadv3_right_censoring_007$, $prompt_mat_qbadv3_right_censoring_007$**Right Censoring** — Evaluate “censoring is harmless because censored subjects are simply removed.”$prompt_mat_qbadv3_right_censoring_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_right_censoring_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_007$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-008
  ('mat-qbadv3-right-censoring-008', $title_mat_qbadv3_right_censoring_008$Right Censoring · MSc/research extension$title_mat_qbadv3_right_censoring_008$, $prompt_mat_qbadv3_right_censoring_008$**Right Censoring** — Explain censoring identifiability and IPCW weights.$prompt_mat_qbadv3_right_censoring_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_right_censoring_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_008$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-009
  ('mat-qbadv3-right-censoring-009', $title_mat_qbadv3_right_censoring_009$Right Censoring · Advanced topic · left truncation$title_mat_qbadv3_right_censoring_009$, $prompt_mat_qbadv3_right_censoring_009$**Right Censoring** — Advanced integration: explain **left truncation** in the context of **Right Censoring**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_right_censoring_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_right_censoring_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_009$),
-- QBADV3_QUESTION mat-qbadv3-right-censoring-010
  ('mat-qbadv3-right-censoring-010', $title_mat_qbadv3_right_censoring_010$Right Censoring · Advanced topic · interval censoring$title_mat_qbadv3_right_censoring_010$, $prompt_mat_qbadv3_right_censoring_010$**Right Censoring** — Methods decision: a researcher is using **Right Censoring**. Explain how **interval censoring** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_right_censoring_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_right_censoring_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_right_censoring_010$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-001
  ('mat-qbadv3-survival-function-001', $title_mat_qbadv3_survival_function_001$Survival Function · Misconception check$title_mat_qbadv3_survival_function_001$, $prompt_mat_qbadv3_survival_function_001$**Survival Function** — Which identity is correct?$prompt_mat_qbadv3_survival_function_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_survival_function_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_001$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-002
  ('mat-qbadv3-survival-function-002', $title_mat_qbadv3_survival_function_002$Survival Function · Conceptual distinction$title_mat_qbadv3_survival_function_002$, $prompt_mat_qbadv3_survival_function_002$**Survival Function** — Explain the central meaning of **Survival Function** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_survival_function_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_survival_function_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_002$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-003
  ('mat-qbadv3-survival-function-003', $title_mat_qbadv3_survival_function_003$Survival Function · Applied problem$title_mat_qbadv3_survival_function_003$, $prompt_mat_qbadv3_survival_function_003$**Survival Function** — If S(2)=0.8 and S(5)=0.5, compute P(T>5 | T>2).$prompt_mat_qbadv3_survival_function_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_survival_function_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_003$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-004
  ('mat-qbadv3-survival-function-004', $title_mat_qbadv3_survival_function_004$Survival Function · Diagnose the analysis$title_mat_qbadv3_survival_function_004$, $prompt_mat_qbadv3_survival_function_004$**Survival Function** — A KM curve never falls below 0.5. Can median survival be reported as the last follow-up time?$prompt_mat_qbadv3_survival_function_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_survival_function_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_004$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-005
  ('mat-qbadv3-survival-function-005', $title_mat_qbadv3_survival_function_005$Survival Function · Derivation and justification$title_mat_qbadv3_survival_function_005$, $prompt_mat_qbadv3_survival_function_005$**Survival Function** — Derive S(t)=exp[-H(t)] from h(t)=f(t)/S(t).$prompt_mat_qbadv3_survival_function_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_survival_function_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_005$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-006
  ('mat-qbadv3-survival-function-006', $title_mat_qbadv3_survival_function_006$Survival Function · Code and computation$title_mat_qbadv3_survival_function_006$, $prompt_mat_qbadv3_survival_function_006$**Survival Function** — Give code to plot survival with confidence bands and numbers at risk.$prompt_mat_qbadv3_survival_function_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_survival_function_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_006$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-007
  ('mat-qbadv3-survival-function-007', $title_mat_qbadv3_survival_function_007$Survival Function · Critical evaluation$title_mat_qbadv3_survival_function_007$, $prompt_mat_qbadv3_survival_function_007$**Survival Function** — Evaluate reporting only median survival when curves differ mainly early but converge later.$prompt_mat_qbadv3_survival_function_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_survival_function_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_007$),
-- QBADV3_QUESTION mat-qbadv3-survival-function-008
  ('mat-qbadv3-survival-function-008', $title_mat_qbadv3_survival_function_008$Survival Function · MSc/research extension$title_mat_qbadv3_survival_function_008$, $prompt_mat_qbadv3_survival_function_008$**Survival Function** — Explain RMST as an integral of S and its role under non-proportional hazards.$prompt_mat_qbadv3_survival_function_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_survival_function_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_survival_function_008$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-001
  ('mat-qbadv3-hazard-function-001', $title_mat_qbadv3_hazard_function_001$Hazard Function · Misconception check$title_mat_qbadv3_hazard_function_001$, $prompt_mat_qbadv3_hazard_function_001$**Hazard Function** — Which statement is correct?$prompt_mat_qbadv3_hazard_function_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_hazard_function_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_001$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-002
  ('mat-qbadv3-hazard-function-002', $title_mat_qbadv3_hazard_function_002$Hazard Function · Conceptual distinction$title_mat_qbadv3_hazard_function_002$, $prompt_mat_qbadv3_hazard_function_002$**Hazard Function** — Explain the central meaning of **Hazard Function** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_hazard_function_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_hazard_function_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_002$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-003
  ('mat-qbadv3-hazard-function-003', $title_mat_qbadv3_hazard_function_003$Hazard Function · Applied problem$title_mat_qbadv3_hazard_function_003$, $prompt_mat_qbadv3_hazard_function_003$**Hazard Function** — If hazard is constant λ=0.2/year, compute 3-year survival.$prompt_mat_qbadv3_hazard_function_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_hazard_function_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_003$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-004
  ('mat-qbadv3-hazard-function-004', $title_mat_qbadv3_hazard_function_004$Hazard Function · Diagnose the analysis$title_mat_qbadv3_hazard_function_004$, $prompt_mat_qbadv3_hazard_function_004$**Hazard Function** — Treatment HR is 0.7 but 1-year absolute survival differs by only 1 percentage point. Is this inconsistent?$prompt_mat_qbadv3_hazard_function_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_hazard_function_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_004$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-005
  ('mat-qbadv3-hazard-function-005', $title_mat_qbadv3_hazard_function_005$Hazard Function · Derivation and justification$title_mat_qbadv3_hazard_function_005$, $prompt_mat_qbadv3_hazard_function_005$**Hazard Function** — Derive h=f/S and H=-log S for continuous survival times.$prompt_mat_qbadv3_hazard_function_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_hazard_function_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_005$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-006
  ('mat-qbadv3-hazard-function-006', $title_mat_qbadv3_hazard_function_006$Hazard Function · Code and computation$title_mat_qbadv3_hazard_function_006$, $prompt_mat_qbadv3_hazard_function_006$**Hazard Function** — Give code to estimate/display cumulative hazard and compare it with -log KM survival.$prompt_mat_qbadv3_hazard_function_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_hazard_function_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_006$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-007
  ('mat-qbadv3-hazard-function-007', $title_mat_qbadv3_hazard_function_007$Hazard Function · Critical evaluation$title_mat_qbadv3_hazard_function_007$, $prompt_mat_qbadv3_hazard_function_007$**Hazard Function** — Evaluate causal interpretation of a late hazard ratio in a randomised trial.$prompt_mat_qbadv3_hazard_function_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_hazard_function_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_007$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-008
  ('mat-qbadv3-hazard-function-008', $title_mat_qbadv3_hazard_function_008$Hazard Function · MSc/research extension$title_mat_qbadv3_hazard_function_008$, $prompt_mat_qbadv3_hazard_function_008$**Hazard Function** — Explain cause-specific versus subdistribution hazards in competing risks.$prompt_mat_qbadv3_hazard_function_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_hazard_function_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_008$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-009
  ('mat-qbadv3-hazard-function-009', $title_mat_qbadv3_hazard_function_009$Hazard Function · Advanced topic · hazard shapes$title_mat_qbadv3_hazard_function_009$, $prompt_mat_qbadv3_hazard_function_009$**Hazard Function** — Advanced integration: explain **hazard shapes** in the context of **Hazard Function**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_hazard_function_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_hazard_function_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_009$),
-- QBADV3_QUESTION mat-qbadv3-hazard-function-010
  ('mat-qbadv3-hazard-function-010', $title_mat_qbadv3_hazard_function_010$Hazard Function · Advanced topic · competing clocks$title_mat_qbadv3_hazard_function_010$, $prompt_mat_qbadv3_hazard_function_010$**Hazard Function** — Methods decision: a researcher is using **Hazard Function**. Explain how **competing clocks** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_hazard_function_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_hazard_function_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_hazard_function_010$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-001
  ('mat-qbadv3-kaplan-meier-estimator-001', $title_mat_qbadv3_kaplan_meier_estimator_001$Kaplan–Meier Estimator · Misconception check$title_mat_qbadv3_kaplan_meier_estimator_001$, $prompt_mat_qbadv3_kaplan_meier_estimator_001$**Kaplan–Meier Estimator** — At an event time with n=20 at risk and d=2 events, what is the conditional survival factor?$prompt_mat_qbadv3_kaplan_meier_estimator_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_001$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-002
  ('mat-qbadv3-kaplan-meier-estimator-002', $title_mat_qbadv3_kaplan_meier_estimator_002$Kaplan–Meier Estimator · Conceptual distinction$title_mat_qbadv3_kaplan_meier_estimator_002$, $prompt_mat_qbadv3_kaplan_meier_estimator_002$**Kaplan–Meier Estimator** — Explain the central meaning of **Kaplan–Meier Estimator** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_kaplan_meier_estimator_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_002$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-003
  ('mat-qbadv3-kaplan-meier-estimator-003', $title_mat_qbadv3_kaplan_meier_estimator_003$Kaplan–Meier Estimator · Applied problem$title_mat_qbadv3_kaplan_meier_estimator_003$, $prompt_mat_qbadv3_kaplan_meier_estimator_003$**Kaplan–Meier Estimator** — Risk sets/events at t1,t2: (n,d)=(10,2),(7,1). Compute KM survival after t2.$prompt_mat_qbadv3_kaplan_meier_estimator_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_003$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-004
  ('mat-qbadv3-kaplan-meier-estimator-004', $title_mat_qbadv3_kaplan_meier_estimator_004$Kaplan–Meier Estimator · Diagnose the analysis$title_mat_qbadv3_kaplan_meier_estimator_004$, $prompt_mat_qbadv3_kaplan_meier_estimator_004$**Kaplan–Meier Estimator** — A censored observation causes a visible downward step in a plotted KM curve. Diagnose.$prompt_mat_qbadv3_kaplan_meier_estimator_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_004$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-005
  ('mat-qbadv3-kaplan-meier-estimator-005', $title_mat_qbadv3_kaplan_meier_estimator_005$Kaplan–Meier Estimator · Derivation and justification$title_mat_qbadv3_kaplan_meier_estimator_005$, $prompt_mat_qbadv3_kaplan_meier_estimator_005$**Kaplan–Meier Estimator** — Derive the product-limit form from conditional survival across ordered event times.$prompt_mat_qbadv3_kaplan_meier_estimator_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_005$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-006
  ('mat-qbadv3-kaplan-meier-estimator-006', $title_mat_qbadv3_kaplan_meier_estimator_006$Kaplan–Meier Estimator · Code and computation$title_mat_qbadv3_kaplan_meier_estimator_006$, $prompt_mat_qbadv3_kaplan_meier_estimator_006$**Kaplan–Meier Estimator** — Give code to fit KM by treatment, obtain median survival and display numbers at risk.$prompt_mat_qbadv3_kaplan_meier_estimator_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_006$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-007
  ('mat-qbadv3-kaplan-meier-estimator-007', $title_mat_qbadv3_kaplan_meier_estimator_007$Kaplan–Meier Estimator · Critical evaluation$title_mat_qbadv3_kaplan_meier_estimator_007$, $prompt_mat_qbadv3_kaplan_meier_estimator_007$**Kaplan–Meier Estimator** — Evaluate comparing late tails when only 3 subjects remain at risk.$prompt_mat_qbadv3_kaplan_meier_estimator_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_007$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-008
  ('mat-qbadv3-kaplan-meier-estimator-008', $title_mat_qbadv3_kaplan_meier_estimator_008$Kaplan–Meier Estimator · MSc/research extension$title_mat_qbadv3_kaplan_meier_estimator_008$, $prompt_mat_qbadv3_kaplan_meier_estimator_008$**Kaplan–Meier Estimator** — Explain Greenwood variance and why log-log transformed intervals are used.$prompt_mat_qbadv3_kaplan_meier_estimator_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_008$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-009
  ('mat-qbadv3-kaplan-meier-estimator-009', $title_mat_qbadv3_kaplan_meier_estimator_009$Kaplan–Meier Estimator · Advanced topic · Nelson–Aalen comparison$title_mat_qbadv3_kaplan_meier_estimator_009$, $prompt_mat_qbadv3_kaplan_meier_estimator_009$**Kaplan–Meier Estimator** — Advanced integration: explain **Nelson–Aalen comparison** in the context of **Kaplan–Meier Estimator**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_kaplan_meier_estimator_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_009$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-010
  ('mat-qbadv3-kaplan-meier-estimator-010', $title_mat_qbadv3_kaplan_meier_estimator_010$Kaplan–Meier Estimator · Advanced topic · left truncation$title_mat_qbadv3_kaplan_meier_estimator_010$, $prompt_mat_qbadv3_kaplan_meier_estimator_010$**Kaplan–Meier Estimator** — Methods decision: a researcher is using **Kaplan–Meier Estimator**. Explain how **left truncation** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_kaplan_meier_estimator_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_010$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-011
  ('mat-qbadv3-kaplan-meier-estimator-011', $title_mat_qbadv3_kaplan_meier_estimator_011$Kaplan–Meier Estimator · Advanced topic · simultaneous bands$title_mat_qbadv3_kaplan_meier_estimator_011$, $prompt_mat_qbadv3_kaplan_meier_estimator_011$**Kaplan–Meier Estimator** — Design a computational or simulation check for **simultaneous bands** within **Kaplan–Meier Estimator**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_kaplan_meier_estimator_011$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_011$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_011$),
-- QBADV3_QUESTION mat-qbadv3-kaplan-meier-estimator-012
  ('mat-qbadv3-kaplan-meier-estimator-012', $title_mat_qbadv3_kaplan_meier_estimator_012$Kaplan–Meier Estimator · Advanced topic · influence-function view$title_mat_qbadv3_kaplan_meier_estimator_012$, $prompt_mat_qbadv3_kaplan_meier_estimator_012$**Kaplan–Meier Estimator** — Advanced integration: explain **influence-function view** in the context of **Kaplan–Meier Estimator**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_kaplan_meier_estimator_012$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_kaplan_meier_estimator_012$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_kaplan_meier_estimator_012$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-001
  ('mat-qbadv3-log-rank-test-001', $title_mat_qbadv3_log_rank_test_001$Log-Rank Test · Misconception check$title_mat_qbadv3_log_rank_test_001$, $prompt_mat_qbadv3_log_rank_test_001$**Log-Rank Test** — Which statement is correct?$prompt_mat_qbadv3_log_rank_test_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_log_rank_test_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_001$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-002
  ('mat-qbadv3-log-rank-test-002', $title_mat_qbadv3_log_rank_test_002$Log-Rank Test · Conceptual distinction$title_mat_qbadv3_log_rank_test_002$, $prompt_mat_qbadv3_log_rank_test_002$**Log-Rank Test** — Explain the central meaning of **Log-Rank Test** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_log_rank_test_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_log_rank_test_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_002$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-003
  ('mat-qbadv3-log-rank-test-003', $title_mat_qbadv3_log_rank_test_003$Log-Rank Test · Applied problem$title_mat_qbadv3_log_rank_test_003$, $prompt_mat_qbadv3_log_rank_test_003$**Log-Rank Test** — At one event time n1=30,n0=70,d=5. Compute expected events in group 1 under equal hazard.$prompt_mat_qbadv3_log_rank_test_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_log_rank_test_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_003$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-004
  ('mat-qbadv3-log-rank-test-004', $title_mat_qbadv3_log_rank_test_004$Log-Rank Test · Diagnose the analysis$title_mat_qbadv3_log_rank_test_004$, $prompt_mat_qbadv3_log_rank_test_004$**Log-Rank Test** — Survival curves separate early then cross and reverse. Standard log-rank p=0.8. Interpret.$prompt_mat_qbadv3_log_rank_test_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_log_rank_test_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_004$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-005
  ('mat-qbadv3-log-rank-test-005', $title_mat_qbadv3_log_rank_test_005$Log-Rank Test · Derivation and justification$title_mat_qbadv3_log_rank_test_005$, $prompt_mat_qbadv3_log_rank_test_005$**Log-Rank Test** — Derive the risk-set expected count and hypergeometric variance contribution for a two-group log-rank test.$prompt_mat_qbadv3_log_rank_test_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_log_rank_test_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_005$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-006
  ('mat-qbadv3-log-rank-test-006', $title_mat_qbadv3_log_rank_test_006$Log-Rank Test · Code and computation$title_mat_qbadv3_log_rank_test_006$, $prompt_mat_qbadv3_log_rank_test_006$**Log-Rank Test** — Give code for log-rank and a weighted/Fleming–Harrington alternative, with a warning about post-hoc choice.$prompt_mat_qbadv3_log_rank_test_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_log_rank_test_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_006$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-007
  ('mat-qbadv3-log-rank-test-007', $title_mat_qbadv3_log_rank_test_007$Log-Rank Test · Critical evaluation$title_mat_qbadv3_log_rank_test_007$, $prompt_mat_qbadv3_log_rank_test_007$**Log-Rank Test** — Evaluate reporting log-rank p-value without an effect estimate.$prompt_mat_qbadv3_log_rank_test_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_log_rank_test_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_007$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-008
  ('mat-qbadv3-log-rank-test-008', $title_mat_qbadv3_log_rank_test_008$Log-Rank Test · MSc/research extension$title_mat_qbadv3_log_rank_test_008$, $prompt_mat_qbadv3_log_rank_test_008$**Log-Rank Test** — Explain the log-rank/Cox score-test equivalence and local optimality under PH alternatives.$prompt_mat_qbadv3_log_rank_test_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_log_rank_test_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_008$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-009
  ('mat-qbadv3-log-rank-test-009', $title_mat_qbadv3_log_rank_test_009$Log-Rank Test · Advanced topic · weighted tests$title_mat_qbadv3_log_rank_test_009$, $prompt_mat_qbadv3_log_rank_test_009$**Log-Rank Test** — Advanced integration: explain **weighted tests** in the context of **Log-Rank Test**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_log_rank_test_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_log_rank_test_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_009$),
-- QBADV3_QUESTION mat-qbadv3-log-rank-test-010
  ('mat-qbadv3-log-rank-test-010', $title_mat_qbadv3_log_rank_test_010$Log-Rank Test · Advanced topic · max-combo$title_mat_qbadv3_log_rank_test_010$, $prompt_mat_qbadv3_log_rank_test_010$**Log-Rank Test** — Methods decision: a researcher is using **Log-Rank Test**. Explain how **max-combo** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_log_rank_test_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_log_rank_test_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_log_rank_test_010$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-001
  ('mat-qbadv3-proportional-hazards-assumption-001', $title_mat_qbadv3_proportional_hazards_assumption_001$Proportional Hazards Assumption · Misconception check$title_mat_qbadv3_proportional_hazards_assumption_001$, $prompt_mat_qbadv3_proportional_hazards_assumption_001$**Proportional Hazards Assumption** — Which statement expresses PH for binary exposure A?$prompt_mat_qbadv3_proportional_hazards_assumption_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_001$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-002
  ('mat-qbadv3-proportional-hazards-assumption-002', $title_mat_qbadv3_proportional_hazards_assumption_002$Proportional Hazards Assumption · Conceptual distinction$title_mat_qbadv3_proportional_hazards_assumption_002$, $prompt_mat_qbadv3_proportional_hazards_assumption_002$**Proportional Hazards Assumption** — Explain the central meaning of **Proportional Hazards Assumption** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_proportional_hazards_assumption_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_002$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-003
  ('mat-qbadv3-proportional-hazards-assumption-003', $title_mat_qbadv3_proportional_hazards_assumption_003$Proportional Hazards Assumption · Applied problem$title_mat_qbadv3_proportional_hazards_assumption_003$, $prompt_mat_qbadv3_proportional_hazards_assumption_003$**Proportional Hazards Assumption** — Hazard ratios are 0.5 early and 1.5 late. Can one constant Cox HR represent the full pattern?$prompt_mat_qbadv3_proportional_hazards_assumption_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_003$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-004
  ('mat-qbadv3-proportional-hazards-assumption-004', $title_mat_qbadv3_proportional_hazards_assumption_004$Proportional Hazards Assumption · Diagnose the analysis$title_mat_qbadv3_proportional_hazards_assumption_004$, $prompt_mat_qbadv3_proportional_hazards_assumption_004$**Proportional Hazards Assumption** — Schoenfeld residual test p=0.03 but smoothed effect is nearly flat and sample is huge. How should this be interpreted?$prompt_mat_qbadv3_proportional_hazards_assumption_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_004$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-005
  ('mat-qbadv3-proportional-hazards-assumption-005', $title_mat_qbadv3_proportional_hazards_assumption_005$Proportional Hazards Assumption · Derivation and justification$title_mat_qbadv3_proportional_hazards_assumption_005$, $prompt_mat_qbadv3_proportional_hazards_assumption_005$**Proportional Hazards Assumption** — Derive the log-minus-log relationship under PH: log[-log S(t|X)]=log H0(t)+Xβ.$prompt_mat_qbadv3_proportional_hazards_assumption_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_005$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-006
  ('mat-qbadv3-proportional-hazards-assumption-006', $title_mat_qbadv3_proportional_hazards_assumption_006$Proportional Hazards Assumption · Code and computation$title_mat_qbadv3_proportional_hazards_assumption_006$, $prompt_mat_qbadv3_proportional_hazards_assumption_006$**Proportional Hazards Assumption** — Give code for Schoenfeld diagnostics and a treatment×log(time) interaction.$prompt_mat_qbadv3_proportional_hazards_assumption_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_006$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-007
  ('mat-qbadv3-proportional-hazards-assumption-007', $title_mat_qbadv3_proportional_hazards_assumption_007$Proportional Hazards Assumption · Critical evaluation$title_mat_qbadv3_proportional_hazards_assumption_007$, $prompt_mat_qbadv3_proportional_hazards_assumption_007$**Proportional Hazards Assumption** — Evaluate stratifying on a variable that violates PH.$prompt_mat_qbadv3_proportional_hazards_assumption_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_007$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-008
  ('mat-qbadv3-proportional-hazards-assumption-008', $title_mat_qbadv3_proportional_hazards_assumption_008$Proportional Hazards Assumption · MSc/research extension$title_mat_qbadv3_proportional_hazards_assumption_008$, $prompt_mat_qbadv3_proportional_hazards_assumption_008$**Proportional Hazards Assumption** — Explain how time-scale choice can create or remove apparent non-PH.$prompt_mat_qbadv3_proportional_hazards_assumption_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_008$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-009
  ('mat-qbadv3-proportional-hazards-assumption-009', $title_mat_qbadv3_proportional_hazards_assumption_009$Proportional Hazards Assumption · Advanced topic · time-varying coefficients$title_mat_qbadv3_proportional_hazards_assumption_009$, $prompt_mat_qbadv3_proportional_hazards_assumption_009$**Proportional Hazards Assumption** — Advanced integration: explain **time-varying coefficients** in the context of **Proportional Hazards Assumption**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_proportional_hazards_assumption_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_009$),
-- QBADV3_QUESTION mat-qbadv3-proportional-hazards-assumption-010
  ('mat-qbadv3-proportional-hazards-assumption-010', $title_mat_qbadv3_proportional_hazards_assumption_010$Proportional Hazards Assumption · Advanced topic · RMST alternative$title_mat_qbadv3_proportional_hazards_assumption_010$, $prompt_mat_qbadv3_proportional_hazards_assumption_010$**Proportional Hazards Assumption** — Methods decision: a researcher is using **Proportional Hazards Assumption**. Explain how **RMST alternative** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_proportional_hazards_assumption_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_proportional_hazards_assumption_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_proportional_hazards_assumption_010$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-001
  ('mat-qbadv3-cox-proportional-hazards-model-001', $title_mat_qbadv3_cox_proportional_hazards_model_001$Cox Proportional Hazards Model · Misconception check$title_mat_qbadv3_cox_proportional_hazards_model_001$, $prompt_mat_qbadv3_cox_proportional_hazards_model_001$**Cox Proportional Hazards Model** — Which statement is correct about Cox partial likelihood?$prompt_mat_qbadv3_cox_proportional_hazards_model_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_001$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-002
  ('mat-qbadv3-cox-proportional-hazards-model-002', $title_mat_qbadv3_cox_proportional_hazards_model_002$Cox Proportional Hazards Model · Conceptual distinction$title_mat_qbadv3_cox_proportional_hazards_model_002$, $prompt_mat_qbadv3_cox_proportional_hazards_model_002$**Cox Proportional Hazards Model** — Explain the central meaning of **Cox Proportional Hazards Model** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_cox_proportional_hazards_model_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_002$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-003
  ('mat-qbadv3-cox-proportional-hazards-model-003', $title_mat_qbadv3_cox_proportional_hazards_model_003$Cox Proportional Hazards Model · Applied problem$title_mat_qbadv3_cox_proportional_hazards_model_003$, $prompt_mat_qbadv3_cox_proportional_hazards_model_003$**Cox Proportional Hazards Model** — If β_treatment=-0.4, compute HR and interpret under PH.$prompt_mat_qbadv3_cox_proportional_hazards_model_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_003$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-004
  ('mat-qbadv3-cox-proportional-hazards-model-004', $title_mat_qbadv3_cox_proportional_hazards_model_004$Cox Proportional Hazards Model · Diagnose the analysis$title_mat_qbadv3_cox_proportional_hazards_model_004$, $prompt_mat_qbadv3_cox_proportional_hazards_model_004$**Cox Proportional Hazards Model** — A Cox model includes a time-updated “received treatment” variable that becomes 1 only after treatment. The analyst instead codes ever-treated from baseline. Diagnose.$prompt_mat_qbadv3_cox_proportional_hazards_model_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_004$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-005
  ('mat-qbadv3-cox-proportional-hazards-model-005', $title_mat_qbadv3_cox_proportional_hazards_model_005$Cox Proportional Hazards Model · Derivation and justification$title_mat_qbadv3_cox_proportional_hazards_model_005$, $prompt_mat_qbadv3_cox_proportional_hazards_model_005$**Cox Proportional Hazards Model** — Derive the Cox partial-likelihood contribution for subject i failing at t_j from hazards within risk set R_j.$prompt_mat_qbadv3_cox_proportional_hazards_model_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_005$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-006
  ('mat-qbadv3-cox-proportional-hazards-model-006', $title_mat_qbadv3_cox_proportional_hazards_model_006$Cox Proportional Hazards Model · Code and computation$title_mat_qbadv3_cox_proportional_hazards_model_006$, $prompt_mat_qbadv3_cox_proportional_hazards_model_006$**Cox Proportional Hazards Model** — Give code to fit Cox, obtain Efron tie handling where applicable, test PH, and predict adjusted survival for covariate profiles.$prompt_mat_qbadv3_cox_proportional_hazards_model_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_006$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-007
  ('mat-qbadv3-cox-proportional-hazards-model-007', $title_mat_qbadv3_cox_proportional_hazards_model_007$Cox Proportional Hazards Model · Critical evaluation$title_mat_qbadv3_cox_proportional_hazards_model_007$, $prompt_mat_qbadv3_cox_proportional_hazards_model_007$**Cox Proportional Hazards Model** — Evaluate a Cox model that categorises age into <50,50–70,>70 solely to satisfy linearity.$prompt_mat_qbadv3_cox_proportional_hazards_model_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_007$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-008
  ('mat-qbadv3-cox-proportional-hazards-model-008', $title_mat_qbadv3_cox_proportional_hazards_model_008$Cox Proportional Hazards Model · MSc/research extension$title_mat_qbadv3_cox_proportional_hazards_model_008$, $prompt_mat_qbadv3_cox_proportional_hazards_model_008$**Cox Proportional Hazards Model** — Explain counting-process/martingale formulation and robust sandwich variance for Cox regression.$prompt_mat_qbadv3_cox_proportional_hazards_model_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_008$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-009
  ('mat-qbadv3-cox-proportional-hazards-model-009', $title_mat_qbadv3_cox_proportional_hazards_model_009$Cox Proportional Hazards Model · Advanced topic · ties: Breslow versus Efron$title_mat_qbadv3_cox_proportional_hazards_model_009$, $prompt_mat_qbadv3_cox_proportional_hazards_model_009$**Cox Proportional Hazards Model** — Advanced integration: explain **ties: Breslow versus Efron** in the context of **Cox Proportional Hazards Model**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_cox_proportional_hazards_model_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_009$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-010
  ('mat-qbadv3-cox-proportional-hazards-model-010', $title_mat_qbadv3_cox_proportional_hazards_model_010$Cox Proportional Hazards Model · Advanced topic · baseline hazard estimation$title_mat_qbadv3_cox_proportional_hazards_model_010$, $prompt_mat_qbadv3_cox_proportional_hazards_model_010$**Cox Proportional Hazards Model** — Methods decision: a researcher is using **Cox Proportional Hazards Model**. Explain how **baseline hazard estimation** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_cox_proportional_hazards_model_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_010$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-011
  ('mat-qbadv3-cox-proportional-hazards-model-011', $title_mat_qbadv3_cox_proportional_hazards_model_011$Cox Proportional Hazards Model · Advanced topic · splines$title_mat_qbadv3_cox_proportional_hazards_model_011$, $prompt_mat_qbadv3_cox_proportional_hazards_model_011$**Cox Proportional Hazards Model** — Design a computational or simulation check for **splines** within **Cox Proportional Hazards Model**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_cox_proportional_hazards_model_011$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_011$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_011$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-012
  ('mat-qbadv3-cox-proportional-hazards-model-012', $title_mat_qbadv3_cox_proportional_hazards_model_012$Cox Proportional Hazards Model · Advanced topic · standardisation$title_mat_qbadv3_cox_proportional_hazards_model_012$, $prompt_mat_qbadv3_cox_proportional_hazards_model_012$**Cox Proportional Hazards Model** — Advanced integration: explain **standardisation** in the context of **Cox Proportional Hazards Model**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_cox_proportional_hazards_model_012$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_012$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_012$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-013
  ('mat-qbadv3-cox-proportional-hazards-model-013', $title_mat_qbadv3_cox_proportional_hazards_model_013$Cox Proportional Hazards Model · Advanced topic · time-dependent confounding$title_mat_qbadv3_cox_proportional_hazards_model_013$, $prompt_mat_qbadv3_cox_proportional_hazards_model_013$**Cox Proportional Hazards Model** — Methods decision: a researcher is using **Cox Proportional Hazards Model**. Explain how **time-dependent confounding** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_cox_proportional_hazards_model_013$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_013$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_013$),
-- QBADV3_QUESTION mat-qbadv3-cox-proportional-hazards-model-014
  ('mat-qbadv3-cox-proportional-hazards-model-014', $title_mat_qbadv3_cox_proportional_hazards_model_014$Cox Proportional Hazards Model · Advanced topic · competing risks$title_mat_qbadv3_cox_proportional_hazards_model_014$, $prompt_mat_qbadv3_cox_proportional_hazards_model_014$**Cox Proportional Hazards Model** — Design a computational or simulation check for **competing risks** within **Cox Proportional Hazards Model**. State what you would vary, what output you would inspect, and what pattern would support or challenge the method.$prompt_mat_qbadv3_cox_proportional_hazards_model_014$, 'code', 5, 'create', 22, 12, 'draft', $source_mat_qbadv3_cox_proportional_hazards_model_014$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_cox_proportional_hazards_model_014$)
on conflict (slug) do nothing;

-- PRIMARY CONCEPT MAPPINGS
with mappings(question_slug, concept_slug, concept_name) as (
  values
    ('mat-qbadv3-right-censoring-001', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-002', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-003', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-004', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-005', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-006', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-007', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-008', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-009', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-right-censoring-010', 'right-censoring', 'Right Censoring'),
    ('mat-qbadv3-survival-function-001', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-002', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-003', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-004', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-005', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-006', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-007', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-survival-function-008', 'survival-function', 'Survival Function'),
    ('mat-qbadv3-hazard-function-001', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-002', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-003', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-004', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-005', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-006', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-007', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-008', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-009', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-hazard-function-010', 'hazard-function', 'Hazard Function'),
    ('mat-qbadv3-kaplan-meier-estimator-001', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-002', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-003', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-004', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-005', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-006', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-007', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-008', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-009', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-010', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-011', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-kaplan-meier-estimator-012', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator'),
    ('mat-qbadv3-log-rank-test-001', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-002', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-003', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-004', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-005', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-006', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-007', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-008', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-009', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-log-rank-test-010', 'log-rank-test', 'Log-Rank Test'),
    ('mat-qbadv3-proportional-hazards-assumption-001', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-002', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-003', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-004', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-005', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-006', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-007', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-008', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-009', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-proportional-hazards-assumption-010', 'proportional-hazards-assumption', 'Proportional Hazards Assumption'),
    ('mat-qbadv3-cox-proportional-hazards-model-001', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-002', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-003', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-004', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-005', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-006', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-007', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-008', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-009', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-010', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-011', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-012', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-013', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model'),
    ('mat-qbadv3-cox-proportional-hazards-model-014', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model')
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
    ('mat-qbadv3-right-censoring-001', 'right-censoring', 'Right Censoring', 'understand'),
    ('mat-qbadv3-right-censoring-002', 'right-censoring', 'Right Censoring', 'understand'),
    ('mat-qbadv3-right-censoring-003', 'right-censoring', 'Right Censoring', 'apply'),
    ('mat-qbadv3-right-censoring-004', 'right-censoring', 'Right Censoring', 'analyse'),
    ('mat-qbadv3-right-censoring-005', 'right-censoring', 'Right Censoring', 'analyse'),
    ('mat-qbadv3-right-censoring-006', 'right-censoring', 'Right Censoring', 'apply'),
    ('mat-qbadv3-right-censoring-007', 'right-censoring', 'Right Censoring', 'evaluate'),
    ('mat-qbadv3-right-censoring-008', 'right-censoring', 'Right Censoring', 'evaluate'),
    ('mat-qbadv3-right-censoring-009', 'right-censoring', 'Right Censoring', 'analyse'),
    ('mat-qbadv3-right-censoring-010', 'right-censoring', 'Right Censoring', 'evaluate'),
    ('mat-qbadv3-survival-function-001', 'survival-function', 'Survival Function', 'understand'),
    ('mat-qbadv3-survival-function-002', 'survival-function', 'Survival Function', 'understand'),
    ('mat-qbadv3-survival-function-003', 'survival-function', 'Survival Function', 'apply'),
    ('mat-qbadv3-survival-function-004', 'survival-function', 'Survival Function', 'analyse'),
    ('mat-qbadv3-survival-function-005', 'survival-function', 'Survival Function', 'analyse'),
    ('mat-qbadv3-survival-function-006', 'survival-function', 'Survival Function', 'apply'),
    ('mat-qbadv3-survival-function-007', 'survival-function', 'Survival Function', 'evaluate'),
    ('mat-qbadv3-survival-function-008', 'survival-function', 'Survival Function', 'evaluate'),
    ('mat-qbadv3-hazard-function-001', 'hazard-function', 'Hazard Function', 'understand'),
    ('mat-qbadv3-hazard-function-002', 'hazard-function', 'Hazard Function', 'understand'),
    ('mat-qbadv3-hazard-function-003', 'hazard-function', 'Hazard Function', 'apply'),
    ('mat-qbadv3-hazard-function-004', 'hazard-function', 'Hazard Function', 'analyse'),
    ('mat-qbadv3-hazard-function-005', 'hazard-function', 'Hazard Function', 'analyse'),
    ('mat-qbadv3-hazard-function-006', 'hazard-function', 'Hazard Function', 'apply'),
    ('mat-qbadv3-hazard-function-007', 'hazard-function', 'Hazard Function', 'evaluate'),
    ('mat-qbadv3-hazard-function-008', 'hazard-function', 'Hazard Function', 'evaluate'),
    ('mat-qbadv3-hazard-function-009', 'hazard-function', 'Hazard Function', 'analyse'),
    ('mat-qbadv3-hazard-function-010', 'hazard-function', 'Hazard Function', 'evaluate'),
    ('mat-qbadv3-kaplan-meier-estimator-001', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'understand'),
    ('mat-qbadv3-kaplan-meier-estimator-002', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'understand'),
    ('mat-qbadv3-kaplan-meier-estimator-003', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'apply'),
    ('mat-qbadv3-kaplan-meier-estimator-004', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'analyse'),
    ('mat-qbadv3-kaplan-meier-estimator-005', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'analyse'),
    ('mat-qbadv3-kaplan-meier-estimator-006', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'apply'),
    ('mat-qbadv3-kaplan-meier-estimator-007', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'evaluate'),
    ('mat-qbadv3-kaplan-meier-estimator-008', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'evaluate'),
    ('mat-qbadv3-kaplan-meier-estimator-009', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'analyse'),
    ('mat-qbadv3-kaplan-meier-estimator-010', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'evaluate'),
    ('mat-qbadv3-kaplan-meier-estimator-011', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'evaluate'),
    ('mat-qbadv3-kaplan-meier-estimator-012', 'kaplan-meier-estimator', 'Kaplan–Meier Estimator', 'analyse'),
    ('mat-qbadv3-log-rank-test-001', 'log-rank-test', 'Log-Rank Test', 'understand'),
    ('mat-qbadv3-log-rank-test-002', 'log-rank-test', 'Log-Rank Test', 'understand'),
    ('mat-qbadv3-log-rank-test-003', 'log-rank-test', 'Log-Rank Test', 'apply'),
    ('mat-qbadv3-log-rank-test-004', 'log-rank-test', 'Log-Rank Test', 'analyse'),
    ('mat-qbadv3-log-rank-test-005', 'log-rank-test', 'Log-Rank Test', 'analyse'),
    ('mat-qbadv3-log-rank-test-006', 'log-rank-test', 'Log-Rank Test', 'apply'),
    ('mat-qbadv3-log-rank-test-007', 'log-rank-test', 'Log-Rank Test', 'evaluate'),
    ('mat-qbadv3-log-rank-test-008', 'log-rank-test', 'Log-Rank Test', 'evaluate'),
    ('mat-qbadv3-log-rank-test-009', 'log-rank-test', 'Log-Rank Test', 'analyse'),
    ('mat-qbadv3-log-rank-test-010', 'log-rank-test', 'Log-Rank Test', 'evaluate'),
    ('mat-qbadv3-proportional-hazards-assumption-001', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'understand'),
    ('mat-qbadv3-proportional-hazards-assumption-002', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'understand'),
    ('mat-qbadv3-proportional-hazards-assumption-003', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'apply'),
    ('mat-qbadv3-proportional-hazards-assumption-004', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'analyse'),
    ('mat-qbadv3-proportional-hazards-assumption-005', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'analyse'),
    ('mat-qbadv3-proportional-hazards-assumption-006', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'apply'),
    ('mat-qbadv3-proportional-hazards-assumption-007', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'evaluate'),
    ('mat-qbadv3-proportional-hazards-assumption-008', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'evaluate'),
    ('mat-qbadv3-proportional-hazards-assumption-009', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'analyse'),
    ('mat-qbadv3-proportional-hazards-assumption-010', 'proportional-hazards-assumption', 'Proportional Hazards Assumption', 'evaluate'),
    ('mat-qbadv3-cox-proportional-hazards-model-001', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'understand'),
    ('mat-qbadv3-cox-proportional-hazards-model-002', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'understand'),
    ('mat-qbadv3-cox-proportional-hazards-model-003', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'apply'),
    ('mat-qbadv3-cox-proportional-hazards-model-004', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'analyse'),
    ('mat-qbadv3-cox-proportional-hazards-model-005', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'analyse'),
    ('mat-qbadv3-cox-proportional-hazards-model-006', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'apply'),
    ('mat-qbadv3-cox-proportional-hazards-model-007', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'evaluate'),
    ('mat-qbadv3-cox-proportional-hazards-model-008', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'evaluate'),
    ('mat-qbadv3-cox-proportional-hazards-model-009', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'analyse'),
    ('mat-qbadv3-cox-proportional-hazards-model-010', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'evaluate'),
    ('mat-qbadv3-cox-proportional-hazards-model-011', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'evaluate'),
    ('mat-qbadv3-cox-proportional-hazards-model-012', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'analyse'),
    ('mat-qbadv3-cox-proportional-hazards-model-013', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'evaluate'),
    ('mat-qbadv3-cox-proportional-hazards-model-014', 'cox-proportional-hazards-model', 'Cox Proportional Hazards Model', 'evaluate')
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
-- QBADV3_OPTION mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', 'A', $opt_mat_qbadv3_right_censoring_001_A$A censored subject has no information after enrolment.$opt_mat_qbadv3_right_censoring_001_A$, false, $opexp_mat_qbadv3_right_censoring_001_A$Incorrect. Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$opexp_mat_qbadv3_right_censoring_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', 'B', $opt_mat_qbadv3_right_censoring_001_B$Right censoring tells us T*>C for censored observations.$opt_mat_qbadv3_right_censoring_001_B$, true, $opexp_mat_qbadv3_right_censoring_001_B$Correct. With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$opexp_mat_qbadv3_right_censoring_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', 'C', $opt_mat_qbadv3_right_censoring_001_C$Censoring can always be ignored if below 20%.$opt_mat_qbadv3_right_censoring_001_C$, false, $opexp_mat_qbadv3_right_censoring_001_C$Incorrect. Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$opexp_mat_qbadv3_right_censoring_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', 'D', $opt_mat_qbadv3_right_censoring_001_D$Censoring and left truncation are identical.$opt_mat_qbadv3_right_censoring_001_D$, false, $opexp_mat_qbadv3_right_censoring_001_D$Incorrect. Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$opexp_mat_qbadv3_right_censoring_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', 'A', $opt_mat_qbadv3_survival_function_001_A$S(t)=F(t).$opt_mat_qbadv3_survival_function_001_A$, false, $opexp_mat_qbadv3_survival_function_001_A$Incorrect. Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$opexp_mat_qbadv3_survival_function_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', 'B', $opt_mat_qbadv3_survival_function_001_B$S(t)=1-F(t).$opt_mat_qbadv3_survival_function_001_B$, true, $opexp_mat_qbadv3_survival_function_001_B$Correct. The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$opexp_mat_qbadv3_survival_function_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', 'C', $opt_mat_qbadv3_survival_function_001_C$S(t)=h(t).$opt_mat_qbadv3_survival_function_001_C$, false, $opexp_mat_qbadv3_survival_function_001_C$Incorrect. Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$opexp_mat_qbadv3_survival_function_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', 'D', $opt_mat_qbadv3_survival_function_001_D$S(t) can exceed 1.$opt_mat_qbadv3_survival_function_001_D$, false, $opexp_mat_qbadv3_survival_function_001_D$Incorrect. Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$opexp_mat_qbadv3_survival_function_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', 'A', $opt_mat_qbadv3_hazard_function_001_A$Hazard must lie between 0 and 1.$opt_mat_qbadv3_hazard_function_001_A$, false, $opexp_mat_qbadv3_hazard_function_001_A$Incorrect. A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$opexp_mat_qbadv3_hazard_function_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', 'B', $opt_mat_qbadv3_hazard_function_001_B$Hazard has units of inverse time.$opt_mat_qbadv3_hazard_function_001_B$, true, $opexp_mat_qbadv3_hazard_function_001_B$Correct. The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$opexp_mat_qbadv3_hazard_function_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', 'C', $opt_mat_qbadv3_hazard_function_001_C$Hazard equals survival probability.$opt_mat_qbadv3_hazard_function_001_C$, false, $opexp_mat_qbadv3_hazard_function_001_C$Incorrect. A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$opexp_mat_qbadv3_hazard_function_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', 'D', $opt_mat_qbadv3_hazard_function_001_D$HR=2 means risk is exactly doubled at every horizon.$opt_mat_qbadv3_hazard_function_001_D$, false, $opexp_mat_qbadv3_hazard_function_001_D$Incorrect. A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$opexp_mat_qbadv3_hazard_function_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', 'A', $opt_mat_qbadv3_kaplan_meier_estimator_001_A$0.10$opt_mat_qbadv3_kaplan_meier_estimator_001_A$, false, $opexp_mat_qbadv3_kaplan_meier_estimator_001_A$Incorrect. KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$opexp_mat_qbadv3_kaplan_meier_estimator_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', 'B', $opt_mat_qbadv3_kaplan_meier_estimator_001_B$0.90$opt_mat_qbadv3_kaplan_meier_estimator_001_B$, true, $opexp_mat_qbadv3_kaplan_meier_estimator_001_B$Correct. The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$opexp_mat_qbadv3_kaplan_meier_estimator_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', 'C', $opt_mat_qbadv3_kaplan_meier_estimator_001_C$1.10$opt_mat_qbadv3_kaplan_meier_estimator_001_C$, false, $opexp_mat_qbadv3_kaplan_meier_estimator_001_C$Incorrect. KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$opexp_mat_qbadv3_kaplan_meier_estimator_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', 'D', $opt_mat_qbadv3_kaplan_meier_estimator_001_D$18.00$opt_mat_qbadv3_kaplan_meier_estimator_001_D$, false, $opexp_mat_qbadv3_kaplan_meier_estimator_001_D$Incorrect. KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$opexp_mat_qbadv3_kaplan_meier_estimator_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', 'A', $opt_mat_qbadv3_log_rank_test_001_A$Log-rank directly tests equality of medians only.$opt_mat_qbadv3_log_rank_test_001_A$, false, $opexp_mat_qbadv3_log_rank_test_001_A$Incorrect. It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$opexp_mat_qbadv3_log_rank_test_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', 'B', $opt_mat_qbadv3_log_rank_test_001_B$It compares observed and expected event counts across risk sets.$opt_mat_qbadv3_log_rank_test_001_B$, true, $opexp_mat_qbadv3_log_rank_test_001_B$Correct. The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$opexp_mat_qbadv3_log_rank_test_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', 'C', $opt_mat_qbadv3_log_rank_test_001_C$Censoring times are treated as events.$opt_mat_qbadv3_log_rank_test_001_C$, false, $opexp_mat_qbadv3_log_rank_test_001_C$Incorrect. It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$opexp_mat_qbadv3_log_rank_test_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', 'D', $opt_mat_qbadv3_log_rank_test_001_D$It gives a hazard-ratio estimate by itself.$opt_mat_qbadv3_log_rank_test_001_D$, false, $opexp_mat_qbadv3_log_rank_test_001_D$Incorrect. It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$opexp_mat_qbadv3_log_rank_test_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', 'A', $opt_mat_qbadv3_proportional_hazards_assumption_001_A$h1(t)-h0(t) is constant.$opt_mat_qbadv3_proportional_hazards_assumption_001_A$, false, $opexp_mat_qbadv3_proportional_hazards_assumption_001_A$Incorrect. PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$opexp_mat_qbadv3_proportional_hazards_assumption_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', 'B', $opt_mat_qbadv3_proportional_hazards_assumption_001_B$h1(t)/h0(t)=constant.$opt_mat_qbadv3_proportional_hazards_assumption_001_B$, true, $opexp_mat_qbadv3_proportional_hazards_assumption_001_B$Correct. Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$opexp_mat_qbadv3_proportional_hazards_assumption_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', 'C', $opt_mat_qbadv3_proportional_hazards_assumption_001_C$S1(t)-S0(t)=constant.$opt_mat_qbadv3_proportional_hazards_assumption_001_C$, false, $opexp_mat_qbadv3_proportional_hazards_assumption_001_C$Incorrect. PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$opexp_mat_qbadv3_proportional_hazards_assumption_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', 'D', $opt_mat_qbadv3_proportional_hazards_assumption_001_D$h0(t) itself is constant.$opt_mat_qbadv3_proportional_hazards_assumption_001_D$, false, $opexp_mat_qbadv3_proportional_hazards_assumption_001_D$Incorrect. PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$opexp_mat_qbadv3_proportional_hazards_assumption_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', 'A', $opt_mat_qbadv3_cox_proportional_hazards_model_001_A$It requires specifying a parametric baseline hazard.$opt_mat_qbadv3_cox_proportional_hazards_model_001_A$, false, $opexp_mat_qbadv3_cox_proportional_hazards_model_001_A$Incorrect. Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$opexp_mat_qbadv3_cox_proportional_hazards_model_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', 'B', $opt_mat_qbadv3_cox_proportional_hazards_model_001_B$Conditioning on the risk set allows h0(t) to cancel when estimating β.$opt_mat_qbadv3_cox_proportional_hazards_model_001_B$, true, $opexp_mat_qbadv3_cox_proportional_hazards_model_001_B$Correct. The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$opexp_mat_qbadv3_cox_proportional_hazards_model_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', 'C', $opt_mat_qbadv3_cox_proportional_hazards_model_001_C$It directly maximises a normal-error likelihood.$opt_mat_qbadv3_cox_proportional_hazards_model_001_C$, false, $opexp_mat_qbadv3_cox_proportional_hazards_model_001_C$Incorrect. Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$opexp_mat_qbadv3_cox_proportional_hazards_model_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', 'D', $opt_mat_qbadv3_cox_proportional_hazards_model_001_D$It is unaffected by how ties are handled.$opt_mat_qbadv3_cox_proportional_hazards_model_001_D$, false, $opexp_mat_qbadv3_cox_proportional_hazards_model_001_D$Incorrect. Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$opexp_mat_qbadv3_cox_proportional_hazards_model_001_D$, 40)
)
insert into public.academic_question_options (question_id, option_key, option_text, is_correct, explanation, sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order from options o
join public.academic_questions q on q.slug=o.question_slug
on conflict (question_id, option_key) do nothing;

-- PROGRESSIVE HINTS
with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBADV3_HINT mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', $hint_mat_qbadv3_right_censoring_001_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', $hint_mat_qbadv3_right_censoring_001_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-002
    ('mat-qbadv3-right-censoring-002', $hint_mat_qbadv3_right_censoring_002_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-002
    ('mat-qbadv3-right-censoring-002', $hint_mat_qbadv3_right_censoring_002_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-003
    ('mat-qbadv3-right-censoring-003', $hint_mat_qbadv3_right_censoring_003_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-003
    ('mat-qbadv3-right-censoring-003', $hint_mat_qbadv3_right_censoring_003_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-004
    ('mat-qbadv3-right-censoring-004', $hint_mat_qbadv3_right_censoring_004_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-004
    ('mat-qbadv3-right-censoring-004', $hint_mat_qbadv3_right_censoring_004_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-005
    ('mat-qbadv3-right-censoring-005', $hint_mat_qbadv3_right_censoring_005_1$Start from the defining equation/model for **Right Censoring** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_right_censoring_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-005
    ('mat-qbadv3-right-censoring-005', $hint_mat_qbadv3_right_censoring_005_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-006
    ('mat-qbadv3-right-censoring-006', $hint_mat_qbadv3_right_censoring_006_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-006
    ('mat-qbadv3-right-censoring-006', $hint_mat_qbadv3_right_censoring_006_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-007
    ('mat-qbadv3-right-censoring-007', $hint_mat_qbadv3_right_censoring_007_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-007
    ('mat-qbadv3-right-censoring-007', $hint_mat_qbadv3_right_censoring_007_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-008
    ('mat-qbadv3-right-censoring-008', $hint_mat_qbadv3_right_censoring_008_1$Identify the exact statistical object or assumption in **Right Censoring** before calculating or interpreting anything.$hint_mat_qbadv3_right_censoring_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-008
    ('mat-qbadv3-right-censoring-008', $hint_mat_qbadv3_right_censoring_008_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-009
    ('mat-qbadv3-right-censoring-009', $hint_mat_qbadv3_right_censoring_009_1$Start from the defining equation/model for **Right Censoring** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_right_censoring_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-009
    ('mat-qbadv3-right-censoring-009', $hint_mat_qbadv3_right_censoring_009_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-right-censoring-010
    ('mat-qbadv3-right-censoring-010', $hint_mat_qbadv3_right_censoring_010_1$Start from the defining equation/model for **Right Censoring** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_right_censoring_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-right-censoring-010
    ('mat-qbadv3-right-censoring-010', $hint_mat_qbadv3_right_censoring_010_2$Use this governing principle: With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.$hint_mat_qbadv3_right_censoring_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', $hint_mat_qbadv3_survival_function_001_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', $hint_mat_qbadv3_survival_function_001_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-002
    ('mat-qbadv3-survival-function-002', $hint_mat_qbadv3_survival_function_002_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-002
    ('mat-qbadv3-survival-function-002', $hint_mat_qbadv3_survival_function_002_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-003
    ('mat-qbadv3-survival-function-003', $hint_mat_qbadv3_survival_function_003_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-003
    ('mat-qbadv3-survival-function-003', $hint_mat_qbadv3_survival_function_003_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-004
    ('mat-qbadv3-survival-function-004', $hint_mat_qbadv3_survival_function_004_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-004
    ('mat-qbadv3-survival-function-004', $hint_mat_qbadv3_survival_function_004_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-005
    ('mat-qbadv3-survival-function-005', $hint_mat_qbadv3_survival_function_005_1$Start from the defining equation/model for **Survival Function** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_survival_function_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-005
    ('mat-qbadv3-survival-function-005', $hint_mat_qbadv3_survival_function_005_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-006
    ('mat-qbadv3-survival-function-006', $hint_mat_qbadv3_survival_function_006_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-006
    ('mat-qbadv3-survival-function-006', $hint_mat_qbadv3_survival_function_006_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-007
    ('mat-qbadv3-survival-function-007', $hint_mat_qbadv3_survival_function_007_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-007
    ('mat-qbadv3-survival-function-007', $hint_mat_qbadv3_survival_function_007_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-survival-function-008
    ('mat-qbadv3-survival-function-008', $hint_mat_qbadv3_survival_function_008_1$Identify the exact statistical object or assumption in **Survival Function** before calculating or interpreting anything.$hint_mat_qbadv3_survival_function_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-survival-function-008
    ('mat-qbadv3-survival-function-008', $hint_mat_qbadv3_survival_function_008_2$Use this governing principle: The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].$hint_mat_qbadv3_survival_function_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', $hint_mat_qbadv3_hazard_function_001_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', $hint_mat_qbadv3_hazard_function_001_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-002
    ('mat-qbadv3-hazard-function-002', $hint_mat_qbadv3_hazard_function_002_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-002
    ('mat-qbadv3-hazard-function-002', $hint_mat_qbadv3_hazard_function_002_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-003
    ('mat-qbadv3-hazard-function-003', $hint_mat_qbadv3_hazard_function_003_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-003
    ('mat-qbadv3-hazard-function-003', $hint_mat_qbadv3_hazard_function_003_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-004
    ('mat-qbadv3-hazard-function-004', $hint_mat_qbadv3_hazard_function_004_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-004
    ('mat-qbadv3-hazard-function-004', $hint_mat_qbadv3_hazard_function_004_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-005
    ('mat-qbadv3-hazard-function-005', $hint_mat_qbadv3_hazard_function_005_1$Start from the defining equation/model for **Hazard Function** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_hazard_function_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-005
    ('mat-qbadv3-hazard-function-005', $hint_mat_qbadv3_hazard_function_005_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-006
    ('mat-qbadv3-hazard-function-006', $hint_mat_qbadv3_hazard_function_006_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-006
    ('mat-qbadv3-hazard-function-006', $hint_mat_qbadv3_hazard_function_006_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-007
    ('mat-qbadv3-hazard-function-007', $hint_mat_qbadv3_hazard_function_007_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-007
    ('mat-qbadv3-hazard-function-007', $hint_mat_qbadv3_hazard_function_007_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-008
    ('mat-qbadv3-hazard-function-008', $hint_mat_qbadv3_hazard_function_008_1$Identify the exact statistical object or assumption in **Hazard Function** before calculating or interpreting anything.$hint_mat_qbadv3_hazard_function_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-008
    ('mat-qbadv3-hazard-function-008', $hint_mat_qbadv3_hazard_function_008_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-009
    ('mat-qbadv3-hazard-function-009', $hint_mat_qbadv3_hazard_function_009_1$Start from the defining equation/model for **Hazard Function** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_hazard_function_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-009
    ('mat-qbadv3-hazard-function-009', $hint_mat_qbadv3_hazard_function_009_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-hazard-function-010
    ('mat-qbadv3-hazard-function-010', $hint_mat_qbadv3_hazard_function_010_1$Start from the defining equation/model for **Hazard Function** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_hazard_function_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-hazard-function-010
    ('mat-qbadv3-hazard-function-010', $hint_mat_qbadv3_hazard_function_010_2$Use this governing principle: The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.$hint_mat_qbadv3_hazard_function_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', $hint_mat_qbadv3_kaplan_meier_estimator_001_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', $hint_mat_qbadv3_kaplan_meier_estimator_001_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-002
    ('mat-qbadv3-kaplan-meier-estimator-002', $hint_mat_qbadv3_kaplan_meier_estimator_002_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-002
    ('mat-qbadv3-kaplan-meier-estimator-002', $hint_mat_qbadv3_kaplan_meier_estimator_002_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-003
    ('mat-qbadv3-kaplan-meier-estimator-003', $hint_mat_qbadv3_kaplan_meier_estimator_003_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-003
    ('mat-qbadv3-kaplan-meier-estimator-003', $hint_mat_qbadv3_kaplan_meier_estimator_003_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-004
    ('mat-qbadv3-kaplan-meier-estimator-004', $hint_mat_qbadv3_kaplan_meier_estimator_004_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-004
    ('mat-qbadv3-kaplan-meier-estimator-004', $hint_mat_qbadv3_kaplan_meier_estimator_004_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-005
    ('mat-qbadv3-kaplan-meier-estimator-005', $hint_mat_qbadv3_kaplan_meier_estimator_005_1$Start from the defining equation/model for **Kaplan–Meier Estimator** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_kaplan_meier_estimator_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-005
    ('mat-qbadv3-kaplan-meier-estimator-005', $hint_mat_qbadv3_kaplan_meier_estimator_005_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-006
    ('mat-qbadv3-kaplan-meier-estimator-006', $hint_mat_qbadv3_kaplan_meier_estimator_006_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-006
    ('mat-qbadv3-kaplan-meier-estimator-006', $hint_mat_qbadv3_kaplan_meier_estimator_006_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-007
    ('mat-qbadv3-kaplan-meier-estimator-007', $hint_mat_qbadv3_kaplan_meier_estimator_007_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-007
    ('mat-qbadv3-kaplan-meier-estimator-007', $hint_mat_qbadv3_kaplan_meier_estimator_007_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-008
    ('mat-qbadv3-kaplan-meier-estimator-008', $hint_mat_qbadv3_kaplan_meier_estimator_008_1$Identify the exact statistical object or assumption in **Kaplan–Meier Estimator** before calculating or interpreting anything.$hint_mat_qbadv3_kaplan_meier_estimator_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-008
    ('mat-qbadv3-kaplan-meier-estimator-008', $hint_mat_qbadv3_kaplan_meier_estimator_008_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-009
    ('mat-qbadv3-kaplan-meier-estimator-009', $hint_mat_qbadv3_kaplan_meier_estimator_009_1$Start from the defining equation/model for **Kaplan–Meier Estimator** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_kaplan_meier_estimator_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-009
    ('mat-qbadv3-kaplan-meier-estimator-009', $hint_mat_qbadv3_kaplan_meier_estimator_009_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-010
    ('mat-qbadv3-kaplan-meier-estimator-010', $hint_mat_qbadv3_kaplan_meier_estimator_010_1$Start from the defining equation/model for **Kaplan–Meier Estimator** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_kaplan_meier_estimator_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-010
    ('mat-qbadv3-kaplan-meier-estimator-010', $hint_mat_qbadv3_kaplan_meier_estimator_010_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-011
    ('mat-qbadv3-kaplan-meier-estimator-011', $hint_mat_qbadv3_kaplan_meier_estimator_011_1$Start from the defining equation/model for **Kaplan–Meier Estimator** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_kaplan_meier_estimator_011_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-011
    ('mat-qbadv3-kaplan-meier-estimator-011', $hint_mat_qbadv3_kaplan_meier_estimator_011_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_011_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-012
    ('mat-qbadv3-kaplan-meier-estimator-012', $hint_mat_qbadv3_kaplan_meier_estimator_012_1$Start from the defining equation/model for **Kaplan–Meier Estimator** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_kaplan_meier_estimator_012_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-kaplan-meier-estimator-012
    ('mat-qbadv3-kaplan-meier-estimator-012', $hint_mat_qbadv3_kaplan_meier_estimator_012_2$Use this governing principle: The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.$hint_mat_qbadv3_kaplan_meier_estimator_012_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', $hint_mat_qbadv3_log_rank_test_001_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', $hint_mat_qbadv3_log_rank_test_001_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-002
    ('mat-qbadv3-log-rank-test-002', $hint_mat_qbadv3_log_rank_test_002_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-002
    ('mat-qbadv3-log-rank-test-002', $hint_mat_qbadv3_log_rank_test_002_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-003
    ('mat-qbadv3-log-rank-test-003', $hint_mat_qbadv3_log_rank_test_003_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-003
    ('mat-qbadv3-log-rank-test-003', $hint_mat_qbadv3_log_rank_test_003_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-004
    ('mat-qbadv3-log-rank-test-004', $hint_mat_qbadv3_log_rank_test_004_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-004
    ('mat-qbadv3-log-rank-test-004', $hint_mat_qbadv3_log_rank_test_004_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-005
    ('mat-qbadv3-log-rank-test-005', $hint_mat_qbadv3_log_rank_test_005_1$Start from the defining equation/model for **Log-Rank Test** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_log_rank_test_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-005
    ('mat-qbadv3-log-rank-test-005', $hint_mat_qbadv3_log_rank_test_005_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-006
    ('mat-qbadv3-log-rank-test-006', $hint_mat_qbadv3_log_rank_test_006_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-006
    ('mat-qbadv3-log-rank-test-006', $hint_mat_qbadv3_log_rank_test_006_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-007
    ('mat-qbadv3-log-rank-test-007', $hint_mat_qbadv3_log_rank_test_007_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-007
    ('mat-qbadv3-log-rank-test-007', $hint_mat_qbadv3_log_rank_test_007_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-008
    ('mat-qbadv3-log-rank-test-008', $hint_mat_qbadv3_log_rank_test_008_1$Identify the exact statistical object or assumption in **Log-Rank Test** before calculating or interpreting anything.$hint_mat_qbadv3_log_rank_test_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-008
    ('mat-qbadv3-log-rank-test-008', $hint_mat_qbadv3_log_rank_test_008_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-009
    ('mat-qbadv3-log-rank-test-009', $hint_mat_qbadv3_log_rank_test_009_1$Start from the defining equation/model for **Log-Rank Test** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_log_rank_test_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-009
    ('mat-qbadv3-log-rank-test-009', $hint_mat_qbadv3_log_rank_test_009_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-log-rank-test-010
    ('mat-qbadv3-log-rank-test-010', $hint_mat_qbadv3_log_rank_test_010_1$Start from the defining equation/model for **Log-Rank Test** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_log_rank_test_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-log-rank-test-010
    ('mat-qbadv3-log-rank-test-010', $hint_mat_qbadv3_log_rank_test_010_2$Use this governing principle: The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.$hint_mat_qbadv3_log_rank_test_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', $hint_mat_qbadv3_proportional_hazards_assumption_001_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', $hint_mat_qbadv3_proportional_hazards_assumption_001_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-002
    ('mat-qbadv3-proportional-hazards-assumption-002', $hint_mat_qbadv3_proportional_hazards_assumption_002_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-002
    ('mat-qbadv3-proportional-hazards-assumption-002', $hint_mat_qbadv3_proportional_hazards_assumption_002_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-003
    ('mat-qbadv3-proportional-hazards-assumption-003', $hint_mat_qbadv3_proportional_hazards_assumption_003_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-003
    ('mat-qbadv3-proportional-hazards-assumption-003', $hint_mat_qbadv3_proportional_hazards_assumption_003_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-004
    ('mat-qbadv3-proportional-hazards-assumption-004', $hint_mat_qbadv3_proportional_hazards_assumption_004_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-004
    ('mat-qbadv3-proportional-hazards-assumption-004', $hint_mat_qbadv3_proportional_hazards_assumption_004_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-005
    ('mat-qbadv3-proportional-hazards-assumption-005', $hint_mat_qbadv3_proportional_hazards_assumption_005_1$Start from the defining equation/model for **Proportional Hazards Assumption** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_proportional_hazards_assumption_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-005
    ('mat-qbadv3-proportional-hazards-assumption-005', $hint_mat_qbadv3_proportional_hazards_assumption_005_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-006
    ('mat-qbadv3-proportional-hazards-assumption-006', $hint_mat_qbadv3_proportional_hazards_assumption_006_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-006
    ('mat-qbadv3-proportional-hazards-assumption-006', $hint_mat_qbadv3_proportional_hazards_assumption_006_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-007
    ('mat-qbadv3-proportional-hazards-assumption-007', $hint_mat_qbadv3_proportional_hazards_assumption_007_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-007
    ('mat-qbadv3-proportional-hazards-assumption-007', $hint_mat_qbadv3_proportional_hazards_assumption_007_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-008
    ('mat-qbadv3-proportional-hazards-assumption-008', $hint_mat_qbadv3_proportional_hazards_assumption_008_1$Identify the exact statistical object or assumption in **Proportional Hazards Assumption** before calculating or interpreting anything.$hint_mat_qbadv3_proportional_hazards_assumption_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-008
    ('mat-qbadv3-proportional-hazards-assumption-008', $hint_mat_qbadv3_proportional_hazards_assumption_008_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-009
    ('mat-qbadv3-proportional-hazards-assumption-009', $hint_mat_qbadv3_proportional_hazards_assumption_009_1$Start from the defining equation/model for **Proportional Hazards Assumption** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_proportional_hazards_assumption_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-009
    ('mat-qbadv3-proportional-hazards-assumption-009', $hint_mat_qbadv3_proportional_hazards_assumption_009_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-010
    ('mat-qbadv3-proportional-hazards-assumption-010', $hint_mat_qbadv3_proportional_hazards_assumption_010_1$Start from the defining equation/model for **Proportional Hazards Assumption** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_proportional_hazards_assumption_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-proportional-hazards-assumption-010
    ('mat-qbadv3-proportional-hazards-assumption-010', $hint_mat_qbadv3_proportional_hazards_assumption_010_2$Use this governing principle: Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.$hint_mat_qbadv3_proportional_hazards_assumption_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', $hint_mat_qbadv3_cox_proportional_hazards_model_001_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', $hint_mat_qbadv3_cox_proportional_hazards_model_001_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-002
    ('mat-qbadv3-cox-proportional-hazards-model-002', $hint_mat_qbadv3_cox_proportional_hazards_model_002_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-002
    ('mat-qbadv3-cox-proportional-hazards-model-002', $hint_mat_qbadv3_cox_proportional_hazards_model_002_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-003
    ('mat-qbadv3-cox-proportional-hazards-model-003', $hint_mat_qbadv3_cox_proportional_hazards_model_003_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-003
    ('mat-qbadv3-cox-proportional-hazards-model-003', $hint_mat_qbadv3_cox_proportional_hazards_model_003_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-004
    ('mat-qbadv3-cox-proportional-hazards-model-004', $hint_mat_qbadv3_cox_proportional_hazards_model_004_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-004
    ('mat-qbadv3-cox-proportional-hazards-model-004', $hint_mat_qbadv3_cox_proportional_hazards_model_004_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-005
    ('mat-qbadv3-cox-proportional-hazards-model-005', $hint_mat_qbadv3_cox_proportional_hazards_model_005_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-005
    ('mat-qbadv3-cox-proportional-hazards-model-005', $hint_mat_qbadv3_cox_proportional_hazards_model_005_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-006
    ('mat-qbadv3-cox-proportional-hazards-model-006', $hint_mat_qbadv3_cox_proportional_hazards_model_006_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-006
    ('mat-qbadv3-cox-proportional-hazards-model-006', $hint_mat_qbadv3_cox_proportional_hazards_model_006_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-007
    ('mat-qbadv3-cox-proportional-hazards-model-007', $hint_mat_qbadv3_cox_proportional_hazards_model_007_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-007
    ('mat-qbadv3-cox-proportional-hazards-model-007', $hint_mat_qbadv3_cox_proportional_hazards_model_007_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-008
    ('mat-qbadv3-cox-proportional-hazards-model-008', $hint_mat_qbadv3_cox_proportional_hazards_model_008_1$Identify the exact statistical object or assumption in **Cox Proportional Hazards Model** before calculating or interpreting anything.$hint_mat_qbadv3_cox_proportional_hazards_model_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-008
    ('mat-qbadv3-cox-proportional-hazards-model-008', $hint_mat_qbadv3_cox_proportional_hazards_model_008_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-009
    ('mat-qbadv3-cox-proportional-hazards-model-009', $hint_mat_qbadv3_cox_proportional_hazards_model_009_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-009
    ('mat-qbadv3-cox-proportional-hazards-model-009', $hint_mat_qbadv3_cox_proportional_hazards_model_009_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-010
    ('mat-qbadv3-cox-proportional-hazards-model-010', $hint_mat_qbadv3_cox_proportional_hazards_model_010_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-010
    ('mat-qbadv3-cox-proportional-hazards-model-010', $hint_mat_qbadv3_cox_proportional_hazards_model_010_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-011
    ('mat-qbadv3-cox-proportional-hazards-model-011', $hint_mat_qbadv3_cox_proportional_hazards_model_011_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_011_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-011
    ('mat-qbadv3-cox-proportional-hazards-model-011', $hint_mat_qbadv3_cox_proportional_hazards_model_011_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_011_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-012
    ('mat-qbadv3-cox-proportional-hazards-model-012', $hint_mat_qbadv3_cox_proportional_hazards_model_012_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_012_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-012
    ('mat-qbadv3-cox-proportional-hazards-model-012', $hint_mat_qbadv3_cox_proportional_hazards_model_012_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_012_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-013
    ('mat-qbadv3-cox-proportional-hazards-model-013', $hint_mat_qbadv3_cox_proportional_hazards_model_013_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_013_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-013
    ('mat-qbadv3-cox-proportional-hazards-model-013', $hint_mat_qbadv3_cox_proportional_hazards_model_013_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_013_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-014
    ('mat-qbadv3-cox-proportional-hazards-model-014', $hint_mat_qbadv3_cox_proportional_hazards_model_014_1$Start from the defining equation/model for **Cox Proportional Hazards Model** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_cox_proportional_hazards_model_014_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-cox-proportional-hazards-model-014
    ('mat-qbadv3-cox-proportional-hazards-model-014', $hint_mat_qbadv3_cox_proportional_hazards_model_014_2$Use this governing principle: The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$hint_mat_qbadv3_cox_proportional_hazards_model_014_2$, 2, 20)
)
insert into public.academic_question_hints (question_id, hint_text, hint_level, sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order from hints h
join public.academic_questions q on q.slug=h.question_slug
on conflict (question_id, sort_order) do nothing;

-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-001
    ('mat-qbadv3-right-censoring-001', $final_mat_qbadv3_right_censoring_001$B$final_mat_qbadv3_right_censoring_001$, $solution_mat_qbadv3_right_censoring_001$With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$solution_mat_qbadv3_right_censoring_001$, $marking_mat_qbadv3_right_censoring_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_right_censoring_001$, $errors_mat_qbadv3_right_censoring_001$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_001$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-002
    ('mat-qbadv3-right-censoring-002', $final_mat_qbadv3_right_censoring_002$With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$final_mat_qbadv3_right_censoring_002$, $solution_mat_qbadv3_right_censoring_002$With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$solution_mat_qbadv3_right_censoring_002$, $marking_mat_qbadv3_right_censoring_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_right_censoring_002$, $errors_mat_qbadv3_right_censoring_002$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_002$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-003
    ('mat-qbadv3-right-censoring-003', $final_mat_qbadv3_right_censoring_003$First: T=5, Δ=0 because event is unobserved after censoring. Second: T=3, Δ=1 because event occurs before censoring.$final_mat_qbadv3_right_censoring_003$, $solution_mat_qbadv3_right_censoring_003$First: T=5, Δ=0 because event is unobserved after censoring. Second: T=3, Δ=1 because event occurs before censoring.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_right_censoring_003$, $marking_mat_qbadv3_right_censoring_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_right_censoring_003$, $errors_mat_qbadv3_right_censoring_003$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_003$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-004
    ('mat-qbadv3-right-censoring-004', $final_mat_qbadv3_right_censoring_004$Censoring may depend on future event risk even after measured covariates, violating independent censoring. Collect predictors/reasons, use IPCW under conditional independence/positivity, and perform sensitivity analyses for informative censoring.$final_mat_qbadv3_right_censoring_004$, $solution_mat_qbadv3_right_censoring_004$Censoring may depend on future event risk even after measured covariates, violating independent censoring. Collect predictors/reasons, use IPCW under conditional independence/positivity, and perform sensitivity analyses for informative censoring.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_right_censoring_004$, $marking_mat_qbadv3_right_censoring_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_right_censoring_004$, $errors_mat_qbadv3_right_censoring_004$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_004$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-005
    ('mat-qbadv3-right-censoring-005', $final_mat_qbadv3_right_censoring_005$If δ=1, event at t contributes density f(t). If δ=0, we know only T*>t, contributing survival S(t). Combining with indicator exponents gives the compact expression.$final_mat_qbadv3_right_censoring_005$, $solution_mat_qbadv3_right_censoring_005$If δ=1, event at t contributes density f(t). If δ=0, we know only T*>t, contributing survival S(t). Combining with indicator exponents gives the compact expression.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_right_censoring_005$, $marking_mat_qbadv3_right_censoring_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_right_censoring_005$, $errors_mat_qbadv3_right_censoring_005$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_005$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-006
    ('mat-qbadv3-right-censoring-006', $final_mat_qbadv3_right_censoring_006$R Surv(time,event) or Surv(start,stop,event); Python lifelines/sksurv equivalents. Summarise censoring by group and follow-up, and distinguish administrative censoring from loss to follow-up.$final_mat_qbadv3_right_censoring_006$, $solution_mat_qbadv3_right_censoring_006$R Surv(time,event) or Surv(start,stop,event); Python lifelines/sksurv equivalents. Summarise censoring by group and follow-up, and distinguish administrative censoring from loss to follow-up.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_right_censoring_006$, $marking_mat_qbadv3_right_censoring_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_right_censoring_006$, $errors_mat_qbadv3_right_censoring_006$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_006$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-007
    ('mat-qbadv3-right-censoring-007', $final_mat_qbadv3_right_censoring_007$Removing them entirely discards at-risk information before censoring and can bias estimation. Survival methods include them in risk sets until censoring and rely on assumptions about the censoring mechanism.$final_mat_qbadv3_right_censoring_007$, $solution_mat_qbadv3_right_censoring_007$Removing them entirely discards at-risk information before censoring and can bias estimation. Survival methods include them in risk sets until censoring and rely on assumptions about the censoring mechanism.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_right_censoring_007$, $marking_mat_qbadv3_right_censoring_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_right_censoring_007$, $errors_mat_qbadv3_right_censoring_007$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_007$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-008
    ('mat-qbadv3-right-censoring-008', $final_mat_qbadv3_right_censoring_008$Under conditional independent censoring given history, inverse probability of remaining uncensored reweights observed risk/event contributions to represent those who could have been censored. Positivity is required; unmeasured informative censoring is not identified without extra assumptions.$final_mat_qbadv3_right_censoring_008$, $solution_mat_qbadv3_right_censoring_008$Under conditional independent censoring given history, inverse probability of remaining uncensored reweights observed risk/event contributions to represent those who could have been censored. Positivity is required; unmeasured informative censoring is not identified without extra assumptions.

### Statistical interpretation

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$solution_mat_qbadv3_right_censoring_008$, $marking_mat_qbadv3_right_censoring_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_right_censoring_008$, $errors_mat_qbadv3_right_censoring_008$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_008$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-009
    ('mat-qbadv3-right-censoring-009', $final_mat_qbadv3_right_censoring_009$### Topic

Delayed-entry subjects contribute to risk sets only after entry L; analysis conditions on surviving/event-free to L and must use Y_i(t)=I(L_i≤t≤T_i).

### Connection to Right Censoring

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Interpretation boundary

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$final_mat_qbadv3_right_censoring_009$, $solution_mat_qbadv3_right_censoring_009$### Topic

Delayed-entry subjects contribute to risk sets only after entry L; analysis conditions on surviving/event-free to L and must use Y_i(t)=I(L_i≤t≤T_i).

### Connection to Right Censoring

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Interpretation boundary

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$solution_mat_qbadv3_right_censoring_009$, $marking_mat_qbadv3_right_censoring_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_right_censoring_009$, $errors_mat_qbadv3_right_censoring_009$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_009$),
-- QBADV3_SOLUTION mat-qbadv3-right-censoring-010
    ('mat-qbadv3-right-censoring-010', $final_mat_qbadv3_right_censoring_010$### Topic

If event is known only between L and R, likelihood contribution is S(L)-S(R), not a right-censored contribution or midpoint event by default.

### Connection to Right Censoring

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Interpretation boundary

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$final_mat_qbadv3_right_censoring_010$, $solution_mat_qbadv3_right_censoring_010$### Topic

If event is known only between L and R, likelihood contribution is S(L)-S(R), not a right-censored contribution or midpoint event by default.

### Connection to Right Censoring

With event time T* and censoring C, observed time T=min(T*,C) and indicator Δ=I(T*≤C). Right censoring tells us the event exceeds the censoring time; it is not ordinary missingness.

### Interpretation boundary

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.

### Boundary of the conclusion

Independent/conditionally independent censoring is an identification assumption. Informative censoring can bias KM/Cox results even with large n.$solution_mat_qbadv3_right_censoring_010$, $marking_mat_qbadv3_right_censoring_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_right_censoring_010$, $errors_mat_qbadv3_right_censoring_010$Complete-case deletion; confusing censoring/truncation; ignoring informative censoring; treating censoring percentage alone as validity criterion; forgetting event definition/time origin. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_right_censoring_010$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-001
    ('mat-qbadv3-survival-function-001', $final_mat_qbadv3_survival_function_001$B$final_mat_qbadv3_survival_function_001$, $solution_mat_qbadv3_survival_function_001$The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$solution_mat_qbadv3_survival_function_001$, $marking_mat_qbadv3_survival_function_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_survival_function_001$, $errors_mat_qbadv3_survival_function_001$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_001$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-002
    ('mat-qbadv3-survival-function-002', $final_mat_qbadv3_survival_function_002$The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$final_mat_qbadv3_survival_function_002$, $solution_mat_qbadv3_survival_function_002$The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$solution_mat_qbadv3_survival_function_002$, $marking_mat_qbadv3_survival_function_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_survival_function_002$, $errors_mat_qbadv3_survival_function_002$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_002$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-003
    ('mat-qbadv3-survival-function-003', $final_mat_qbadv3_survival_function_003$Conditional survival= S(5)/S(2)=0.5/0.8=0.625, assuming the same event-time definition.$final_mat_qbadv3_survival_function_003$, $solution_mat_qbadv3_survival_function_003$Conditional survival= S(5)/S(2)=0.5/0.8=0.625, assuming the same event-time definition.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_survival_function_003$, $marking_mat_qbadv3_survival_function_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_survival_function_003$, $errors_mat_qbadv3_survival_function_003$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_003$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-004
    ('mat-qbadv3-survival-function-004', $final_mat_qbadv3_survival_function_004$No. Median survival is not reached/estimable nonparametrically within observed support. Using last follow-up as the median understates survival and invents information.$final_mat_qbadv3_survival_function_004$, $solution_mat_qbadv3_survival_function_004$No. Median survival is not reached/estimable nonparametrically within observed support. Using last follow-up as the median understates survival and invents information.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_survival_function_004$, $marking_mat_qbadv3_survival_function_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_survival_function_004$, $errors_mat_qbadv3_survival_function_004$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_004$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-005
    ('mat-qbadv3-survival-function-005', $final_mat_qbadv3_survival_function_005$Because f=-S′, h=-S′/S=-d log S/dt. Integrating 0 to t with S(0)=1 gives log S(t)=-H(t), hence S=e^-H.$final_mat_qbadv3_survival_function_005$, $solution_mat_qbadv3_survival_function_005$Because f=-S′, h=-S′/S=-d log S/dt. Integrating 0 to t with S(0)=1 gives log S(t)=-H(t), hence S=e^-H.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$solution_mat_qbadv3_survival_function_005$, $marking_mat_qbadv3_survival_function_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_survival_function_005$, $errors_mat_qbadv3_survival_function_005$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_005$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-006
    ('mat-qbadv3-survival-function-006', $final_mat_qbadv3_survival_function_006$Use survfit/ggsurvplot in R or KaplanMeierFitter in Python and include at-risk counts. Tail estimates with tiny risk sets should be visually/verbally downweighted.$final_mat_qbadv3_survival_function_006$, $solution_mat_qbadv3_survival_function_006$Use survfit/ggsurvplot in R or KaplanMeierFitter in Python and include at-risk counts. Tail estimates with tiny risk sets should be visually/verbally downweighted.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_survival_function_006$, $marking_mat_qbadv3_survival_function_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_survival_function_006$, $errors_mat_qbadv3_survival_function_006$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_006$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-007
    ('mat-qbadv3-survival-function-007', $final_mat_qbadv3_survival_function_007$Median compresses the whole curve to one quantile and may miss timing. Report survival probabilities at clinically relevant times, RMST or full curves with uncertainty.$final_mat_qbadv3_survival_function_007$, $solution_mat_qbadv3_survival_function_007$Median compresses the whole curve to one quantile and may miss timing. Report survival probabilities at clinically relevant times, RMST or full curves with uncertainty.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_survival_function_007$, $marking_mat_qbadv3_survival_function_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_survival_function_007$, $errors_mat_qbadv3_survival_function_007$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_007$),
-- QBADV3_SOLUTION mat-qbadv3-survival-function-008
    ('mat-qbadv3-survival-function-008', $final_mat_qbadv3_survival_function_008$RMST(τ)=∫_0^τ S(t)dt=E[min(T,τ)], the expected event-free time up to τ. Differences in RMST give an absolute time-scale comparison without requiring proportional hazards.$final_mat_qbadv3_survival_function_008$, $solution_mat_qbadv3_survival_function_008$RMST(τ)=∫_0^τ S(t)dt=E[min(T,τ)], the expected event-free time up to τ. Differences in RMST give an absolute time-scale comparison without requiring proportional hazards.

### Statistical interpretation

The survival function S(t)=P(T>t)=1-F(t) is an absolute event-free probability. For continuous times f(t)=-S′(t), H(t)=-log S(t), and S(t)=exp[-H(t)].

### Boundary of the conclusion

Survival probability is not a hazard. Median survival and RMST are absolute time/probability summaries and may be more interpretable than relative hazards.$solution_mat_qbadv3_survival_function_008$, $marking_mat_qbadv3_survival_function_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_survival_function_008$, $errors_mat_qbadv3_survival_function_008$Confusing hazard and survival; extrapolating median; ignoring tail uncertainty; treating 1-S cause-specific KM as competing-risk cumulative incidence. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_survival_function_008$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-001
    ('mat-qbadv3-hazard-function-001', $final_mat_qbadv3_hazard_function_001$B$final_mat_qbadv3_hazard_function_001$, $solution_mat_qbadv3_hazard_function_001$The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$solution_mat_qbadv3_hazard_function_001$, $marking_mat_qbadv3_hazard_function_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_hazard_function_001$, $errors_mat_qbadv3_hazard_function_001$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_001$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-002
    ('mat-qbadv3-hazard-function-002', $final_mat_qbadv3_hazard_function_002$The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$final_mat_qbadv3_hazard_function_002$, $solution_mat_qbadv3_hazard_function_002$The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$solution_mat_qbadv3_hazard_function_002$, $marking_mat_qbadv3_hazard_function_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_hazard_function_002$, $errors_mat_qbadv3_hazard_function_002$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_002$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-003
    ('mat-qbadv3-hazard-function-003', $final_mat_qbadv3_hazard_function_003$S(t)=exp(-λt)=exp(-0.6)≈0.549.$final_mat_qbadv3_hazard_function_003$, $solution_mat_qbadv3_hazard_function_003$S(t)=exp(-λt)=exp(-0.6)≈0.549.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_hazard_function_003$, $marking_mat_qbadv3_hazard_function_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_hazard_function_003$, $errors_mat_qbadv3_hazard_function_003$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_003$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-004
    ('mat-qbadv3-hazard-function-004', $final_mat_qbadv3_hazard_function_004$No. A relative hazard effect combines with baseline hazard to determine absolute survival. When baseline risk is low, a substantial HR can correspond to small absolute risk difference.$final_mat_qbadv3_hazard_function_004$, $solution_mat_qbadv3_hazard_function_004$No. A relative hazard effect combines with baseline hazard to determine absolute survival. When baseline risk is low, a substantial HR can correspond to small absolute risk difference.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_hazard_function_004$, $marking_mat_qbadv3_hazard_function_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_hazard_function_004$, $errors_mat_qbadv3_hazard_function_004$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_004$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-005
    ('mat-qbadv3-hazard-function-005', $final_mat_qbadv3_hazard_function_005$Conditional event probability over dt is approximately f(t)dt/S(t), giving h=f/S. Since f=-S′, h=-S′/S=-d log S/dt; integrate to obtain H=-log S.$final_mat_qbadv3_hazard_function_005$, $solution_mat_qbadv3_hazard_function_005$Conditional event probability over dt is approximately f(t)dt/S(t), giving h=f/S. Since f=-S′, h=-S′/S=-d log S/dt; integrate to obtain H=-log S.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_hazard_function_005$, $marking_mat_qbadv3_hazard_function_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_hazard_function_005$, $errors_mat_qbadv3_hazard_function_005$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_005$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-006
    ('mat-qbadv3-hazard-function-006', $final_mat_qbadv3_hazard_function_006$R survfit then -log(surv) or Nelson–Aalen via suitable functions; Python NelsonAalenFitter. Under standard conditions NA cumulative hazard and -log KM are closely related but not identical finite-sample estimators.$final_mat_qbadv3_hazard_function_006$, $solution_mat_qbadv3_hazard_function_006$R survfit then -log(surv) or Nelson–Aalen via suitable functions; Python NelsonAalenFitter. Under standard conditions NA cumulative hazard and -log KM are closely related but not identical finite-sample estimators.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_hazard_function_006$, $marking_mat_qbadv3_hazard_function_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_hazard_function_006$, $errors_mat_qbadv3_hazard_function_006$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_006$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-007
    ('mat-qbadv3-hazard-function-007', $final_mat_qbadv3_hazard_function_007$Even randomisation does not make hazard ratios straightforward causal contrasts at each late time because conditioning on survival creates selected risk sets influenced by prior treatment effects. Marginal survival/RMST contrasts can be easier causal summaries.$final_mat_qbadv3_hazard_function_007$, $solution_mat_qbadv3_hazard_function_007$Even randomisation does not make hazard ratios straightforward causal contrasts at each late time because conditioning on survival creates selected risk sets influenced by prior treatment effects. Marginal survival/RMST contrasts can be easier causal summaries.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$solution_mat_qbadv3_hazard_function_007$, $marking_mat_qbadv3_hazard_function_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_hazard_function_007$, $errors_mat_qbadv3_hazard_function_007$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_007$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-008
    ('mat-qbadv3-hazard-function-008', $final_mat_qbadv3_hazard_function_008$Cause-specific hazard conditions on remaining free of all events; Fine–Gray subdistribution hazard uses a modified risk set linked to cumulative incidence. Their coefficients answer different questions and are not interchangeable.$final_mat_qbadv3_hazard_function_008$, $solution_mat_qbadv3_hazard_function_008$Cause-specific hazard conditions on remaining free of all events; Fine–Gray subdistribution hazard uses a modified risk set linked to cumulative incidence. Their coefficients answer different questions and are not interchangeable.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_hazard_function_008$, $marking_mat_qbadv3_hazard_function_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_hazard_function_008$, $errors_mat_qbadv3_hazard_function_008$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_008$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-009
    ('mat-qbadv3-hazard-function-009', $final_mat_qbadv3_hazard_function_009$### Topic

Exponential hazard is constant; Weibull can increase/decrease monotonically depending shape; flexible parametric models can represent richer shapes.

### Connection to Hazard Function

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Interpretation boundary

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$final_mat_qbadv3_hazard_function_009$, $solution_mat_qbadv3_hazard_function_009$### Topic

Exponential hazard is constant; Weibull can increase/decrease monotonically depending shape; flexible parametric models can represent richer shapes.

### Connection to Hazard Function

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Interpretation boundary

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$solution_mat_qbadv3_hazard_function_009$, $marking_mat_qbadv3_hazard_function_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_hazard_function_009$, $errors_mat_qbadv3_hazard_function_009$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_009$),
-- QBADV3_SOLUTION mat-qbadv3-hazard-function-010
    ('mat-qbadv3-hazard-function-010', $final_mat_qbadv3_hazard_function_010$### Topic

For independent exponential cause-specific times, overall hazard is sum of cause-specific hazards and probability of first cause j is λ_j/Σλ.

### Connection to Hazard Function

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Interpretation boundary

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$final_mat_qbadv3_hazard_function_010$, $solution_mat_qbadv3_hazard_function_010$### Topic

For independent exponential cause-specific times, overall hazard is sum of cause-specific hazards and probability of first cause j is λ_j/Σλ.

### Connection to Hazard Function

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Interpretation boundary

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.

### Statistical interpretation

The hazard h(t) is an instantaneous event rate conditional on surviving/event-free to t. It has units of inverse time and is not a probability.

### Boundary of the conclusion

A hazard ratio compares conditional instantaneous rates among evolving risk sets; it is not generally equal to a risk ratio or fixed absolute effect.$solution_mat_qbadv3_hazard_function_010$, $marking_mat_qbadv3_hazard_function_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_hazard_function_010$, $errors_mat_qbadv3_hazard_function_010$Calling hazard probability; equating HR with RR; ignoring units/risk-set selection; mixing cause-specific and subdistribution hazards. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_hazard_function_010$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-001
    ('mat-qbadv3-kaplan-meier-estimator-001', $final_mat_qbadv3_kaplan_meier_estimator_001$B$final_mat_qbadv3_kaplan_meier_estimator_001$, $solution_mat_qbadv3_kaplan_meier_estimator_001$The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$solution_mat_qbadv3_kaplan_meier_estimator_001$, $marking_mat_qbadv3_kaplan_meier_estimator_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_kaplan_meier_estimator_001$, $errors_mat_qbadv3_kaplan_meier_estimator_001$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_001$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-002
    ('mat-qbadv3-kaplan-meier-estimator-002', $final_mat_qbadv3_kaplan_meier_estimator_002$The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$final_mat_qbadv3_kaplan_meier_estimator_002$, $solution_mat_qbadv3_kaplan_meier_estimator_002$The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$solution_mat_qbadv3_kaplan_meier_estimator_002$, $marking_mat_qbadv3_kaplan_meier_estimator_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_002$, $errors_mat_qbadv3_kaplan_meier_estimator_002$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_002$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-003
    ('mat-qbadv3-kaplan-meier-estimator-003', $final_mat_qbadv3_kaplan_meier_estimator_003$After t1 factor=8/10=0.8. After t2 factor=6/7≈0.8571. Product=0.6857.$final_mat_qbadv3_kaplan_meier_estimator_003$, $solution_mat_qbadv3_kaplan_meier_estimator_003$After t1 factor=8/10=0.8. After t2 factor=6/7≈0.8571. Product=0.6857.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_kaplan_meier_estimator_003$, $marking_mat_qbadv3_kaplan_meier_estimator_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_kaplan_meier_estimator_003$, $errors_mat_qbadv3_kaplan_meier_estimator_003$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_003$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-004
    ('mat-qbadv3-kaplan-meier-estimator-004', $final_mat_qbadv3_kaplan_meier_estimator_004$Censoring should reduce future risk-set membership but does not itself cause a survival-probability drop because no event occurred. A drop at censoring indicates plotting/computation error.$final_mat_qbadv3_kaplan_meier_estimator_004$, $solution_mat_qbadv3_kaplan_meier_estimator_004$Censoring should reduce future risk-set membership but does not itself cause a survival-probability drop because no event occurred. A drop at censoring indicates plotting/computation error.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_kaplan_meier_estimator_004$, $marking_mat_qbadv3_kaplan_meier_estimator_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_004$, $errors_mat_qbadv3_kaplan_meier_estimator_004$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_004$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-005
    ('mat-qbadv3-kaplan-meier-estimator-005', $final_mat_qbadv3_kaplan_meier_estimator_005$To survive beyond t_k one must survive each event time. Chain conditional probabilities multiply. Empirical conditional survival at event j is 1-d_j/n_j, yielding the product over event times.$final_mat_qbadv3_kaplan_meier_estimator_005$, $solution_mat_qbadv3_kaplan_meier_estimator_005$To survive beyond t_k one must survive each event time. Chain conditional probabilities multiply. Empirical conditional survival at event j is 1-d_j/n_j, yielding the product over event times.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_kaplan_meier_estimator_005$, $marking_mat_qbadv3_kaplan_meier_estimator_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_kaplan_meier_estimator_005$, $errors_mat_qbadv3_kaplan_meier_estimator_005$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_005$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-006
    ('mat-qbadv3-kaplan-meier-estimator-006', $final_mat_qbadv3_kaplan_meier_estimator_006$R survfit(Surv(time,event)~group) and summary/plot packages; Python KaplanMeierFitter by group. Median can be infinite/not reached if curve never crosses 0.5.$final_mat_qbadv3_kaplan_meier_estimator_006$, $solution_mat_qbadv3_kaplan_meier_estimator_006$R survfit(Surv(time,event)~group) and summary/plot packages; Python KaplanMeierFitter by group. Median can be infinite/not reached if curve never crosses 0.5.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_kaplan_meier_estimator_006$, $marking_mat_qbadv3_kaplan_meier_estimator_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_kaplan_meier_estimator_006$, $errors_mat_qbadv3_kaplan_meier_estimator_006$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_006$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-007
    ('mat-qbadv3-kaplan-meier-estimator-007', $final_mat_qbadv3_kaplan_meier_estimator_007$Tail estimates become unstable; Greenwood uncertainty grows and a single event can cause a large step. Report risk counts/confidence intervals and avoid strong tail conclusions.$final_mat_qbadv3_kaplan_meier_estimator_007$, $solution_mat_qbadv3_kaplan_meier_estimator_007$Tail estimates become unstable; Greenwood uncertainty grows and a single event can cause a large step. Report risk counts/confidence intervals and avoid strong tail conclusions.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_kaplan_meier_estimator_007$, $marking_mat_qbadv3_kaplan_meier_estimator_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_007$, $errors_mat_qbadv3_kaplan_meier_estimator_007$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_007$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-008
    ('mat-qbadv3-kaplan-meier-estimator-008', $final_mat_qbadv3_kaplan_meier_estimator_008$Greenwood approximates Var[Ŝ(t)] via Ŝ² Σ d/[n(n-d)]. Direct Wald intervals can leave [0,1]; log[-log S] transformation respects probability bounds and yields asymmetric intervals.$final_mat_qbadv3_kaplan_meier_estimator_008$, $solution_mat_qbadv3_kaplan_meier_estimator_008$Greenwood approximates Var[Ŝ(t)] via Ŝ² Σ d/[n(n-d)]. Direct Wald intervals can leave [0,1]; log[-log S] transformation respects probability bounds and yields asymmetric intervals.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_kaplan_meier_estimator_008$, $marking_mat_qbadv3_kaplan_meier_estimator_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_008$, $errors_mat_qbadv3_kaplan_meier_estimator_008$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_008$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-009
    ('mat-qbadv3-kaplan-meier-estimator-009', $final_mat_qbadv3_kaplan_meier_estimator_009$### Topic

Ĥ_NA(t)=Σ d_j/n_j estimates cumulative hazard; exp(-Ĥ_NA) is close to but not exactly KM in finite samples.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$final_mat_qbadv3_kaplan_meier_estimator_009$, $solution_mat_qbadv3_kaplan_meier_estimator_009$### Topic

Ĥ_NA(t)=Σ d_j/n_j estimates cumulative hazard; exp(-Ĥ_NA) is close to but not exactly KM in finite samples.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$solution_mat_qbadv3_kaplan_meier_estimator_009$, $marking_mat_qbadv3_kaplan_meier_estimator_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_009$, $errors_mat_qbadv3_kaplan_meier_estimator_009$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_009$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-010
    ('mat-qbadv3-kaplan-meier-estimator-010', $final_mat_qbadv3_kaplan_meier_estimator_010$### Topic

With delayed entry, risk sets must exclude individuals before their entry time; ordinary KM risk sets from time zero are wrong.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$final_mat_qbadv3_kaplan_meier_estimator_010$, $solution_mat_qbadv3_kaplan_meier_estimator_010$### Topic

With delayed entry, risk sets must exclude individuals before their entry time; ordinary KM risk sets from time zero are wrong.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$solution_mat_qbadv3_kaplan_meier_estimator_010$, $marking_mat_qbadv3_kaplan_meier_estimator_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_010$, $errors_mat_qbadv3_kaplan_meier_estimator_010$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_010$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-011
    ('mat-qbadv3-kaplan-meier-estimator-011', $final_mat_qbadv3_kaplan_meier_estimator_011$### Topic

Pointwise 95% CIs at many times do not form a 95% simultaneous band; functional inference uses correlated process theory.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$final_mat_qbadv3_kaplan_meier_estimator_011$, $solution_mat_qbadv3_kaplan_meier_estimator_011$### Topic

Pointwise 95% CIs at many times do not form a 95% simultaneous band; functional inference uses correlated process theory.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$solution_mat_qbadv3_kaplan_meier_estimator_011$, $marking_mat_qbadv3_kaplan_meier_estimator_011$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_kaplan_meier_estimator_011$, $errors_mat_qbadv3_kaplan_meier_estimator_011$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_011$),
-- QBADV3_SOLUTION mat-qbadv3-kaplan-meier-estimator-012
    ('mat-qbadv3-kaplan-meier-estimator-012', $final_mat_qbadv3_kaplan_meier_estimator_012$### Topic

KM has an asymptotic martingale/influence representation enabling covariance calculations, two-sample theory and robust extensions.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$final_mat_qbadv3_kaplan_meier_estimator_012$, $solution_mat_qbadv3_kaplan_meier_estimator_012$### Topic

KM has an asymptotic martingale/influence representation enabling covariance calculations, two-sample theory and robust extensions.

### Connection to Kaplan–Meier Estimator

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Interpretation boundary

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.

### Statistical interpretation

The Kaplan–Meier estimator multiplies empirical conditional survival probabilities across event times: Ŝ(t)=∏_{t_j≤t}(1-d_j/n_j), using censored subjects in risk sets until censoring.

### Boundary of the conclusion

KM handles right censoring under independent-censoring assumptions. Treating competing events as ordinary censoring does not estimate real-world cause-specific cumulative incidence.$solution_mat_qbadv3_kaplan_meier_estimator_012$, $marking_mat_qbadv3_kaplan_meier_estimator_012$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_kaplan_meier_estimator_012$, $errors_mat_qbadv3_kaplan_meier_estimator_012$Letting censoring cause survival drops; ignoring risk-set definition/ties; overinterpreting tails; using KM for competing-risk incidence; assuming curves adjust for confounding. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_kaplan_meier_estimator_012$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-001
    ('mat-qbadv3-log-rank-test-001', $final_mat_qbadv3_log_rank_test_001$B$final_mat_qbadv3_log_rank_test_001$, $solution_mat_qbadv3_log_rank_test_001$The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$solution_mat_qbadv3_log_rank_test_001$, $marking_mat_qbadv3_log_rank_test_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_log_rank_test_001$, $errors_mat_qbadv3_log_rank_test_001$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_001$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-002
    ('mat-qbadv3-log-rank-test-002', $final_mat_qbadv3_log_rank_test_002$The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$final_mat_qbadv3_log_rank_test_002$, $solution_mat_qbadv3_log_rank_test_002$The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$solution_mat_qbadv3_log_rank_test_002$, $marking_mat_qbadv3_log_rank_test_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_log_rank_test_002$, $errors_mat_qbadv3_log_rank_test_002$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_002$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-003
    ('mat-qbadv3-log-rank-test-003', $final_mat_qbadv3_log_rank_test_003$E1=d*n1/(n1+n0)=5*30/100=1.5.$final_mat_qbadv3_log_rank_test_003$, $solution_mat_qbadv3_log_rank_test_003$E1=d*n1/(n1+n0)=5*30/100=1.5.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_log_rank_test_003$, $marking_mat_qbadv3_log_rank_test_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_log_rank_test_003$, $errors_mat_qbadv3_log_rank_test_003$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_003$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-004
    ('mat-qbadv3-log-rank-test-004', $final_mat_qbadv3_log_rank_test_004$Positive and negative time-specific score contributions can cancel. Non-significance does not mean curves were identical. Pre-specified weighted tests, RMST or time-varying effect models may better match the alternative.$final_mat_qbadv3_log_rank_test_004$, $solution_mat_qbadv3_log_rank_test_004$Positive and negative time-specific score contributions can cancel. Non-significance does not mean curves were identical. Pre-specified weighted tests, RMST or time-varying effect models may better match the alternative.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_log_rank_test_004$, $marking_mat_qbadv3_log_rank_test_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_log_rank_test_004$, $errors_mat_qbadv3_log_rank_test_004$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_004$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-005
    ('mat-qbadv3-log-rank-test-005', $final_mat_qbadv3_log_rank_test_005$Conditioning on d_j total events among n_j at risk, event allocation to group 1 follows hypergeometric under equal hazards: E=d n1/n and Var=n1 n0 d(n-d)/[n²(n-1)]. Summing observed-minus-expected scores gives the statistic.$final_mat_qbadv3_log_rank_test_005$, $solution_mat_qbadv3_log_rank_test_005$Conditioning on d_j total events among n_j at risk, event allocation to group 1 follows hypergeometric under equal hazards: E=d n1/n and Var=n1 n0 d(n-d)/[n²(n-1)]. Summing observed-minus-expected scores gives the statistic.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_log_rank_test_005$, $marking_mat_qbadv3_log_rank_test_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_log_rank_test_005$, $errors_mat_qbadv3_log_rank_test_005$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_005$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-006
    ('mat-qbadv3-log-rank-test-006', $final_mat_qbadv3_log_rank_test_006$Use survdiff or appropriate survival packages in R; lifelines logrank_test/multivariate tools in Python. Weighted tests must be pre-specified or multiplicity-adjusted; choosing weights after seeing curves invalidates nominal p-values.$final_mat_qbadv3_log_rank_test_006$, $solution_mat_qbadv3_log_rank_test_006$Use survdiff or appropriate survival packages in R; lifelines logrank_test/multivariate tools in Python. Weighted tests must be pre-specified or multiplicity-adjusted; choosing weights after seeing curves invalidates nominal p-values.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_log_rank_test_006$, $marking_mat_qbadv3_log_rank_test_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_log_rank_test_006$, $errors_mat_qbadv3_log_rank_test_006$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_006$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-007
    ('mat-qbadv3-log-rank-test-007', $final_mat_qbadv3_log_rank_test_007$The p-value addresses evidence of distributional difference, not magnitude or direction over time. Add survival probabilities, RMST or Cox/time-varying effect estimates with CIs.$final_mat_qbadv3_log_rank_test_007$, $solution_mat_qbadv3_log_rank_test_007$The p-value addresses evidence of distributional difference, not magnitude or direction over time. Add survival probabilities, RMST or Cox/time-varying effect estimates with CIs.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_log_rank_test_007$, $marking_mat_qbadv3_log_rank_test_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_log_rank_test_007$, $errors_mat_qbadv3_log_rank_test_007$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_007$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-008
    ('mat-qbadv3-log-rank-test-008', $final_mat_qbadv3_log_rank_test_008$For a Cox model with binary group, the partial-likelihood score at β=0 is Σ(observed group events - risk-set expected events), exactly the log-rank score. Its weighting gives good local power under proportional hazards.$final_mat_qbadv3_log_rank_test_008$, $solution_mat_qbadv3_log_rank_test_008$For a Cox model with binary group, the partial-likelihood score at β=0 is Σ(observed group events - risk-set expected events), exactly the log-rank score. Its weighting gives good local power under proportional hazards.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_log_rank_test_008$, $marking_mat_qbadv3_log_rank_test_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_log_rank_test_008$, $errors_mat_qbadv3_log_rank_test_008$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_008$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-009
    ('mat-qbadv3-log-rank-test-009', $final_mat_qbadv3_log_rank_test_009$### Topic

Fleming–Harrington weights S(t-)^ρ[1-S(t-)]^γ emphasise different time regions; no weight is uniformly optimal for arbitrary non-PH.

### Connection to Log-Rank Test

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Interpretation boundary

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$final_mat_qbadv3_log_rank_test_009$, $solution_mat_qbadv3_log_rank_test_009$### Topic

Fleming–Harrington weights S(t-)^ρ[1-S(t-)]^γ emphasise different time regions; no weight is uniformly optimal for arbitrary non-PH.

### Connection to Log-Rank Test

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Interpretation boundary

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$solution_mat_qbadv3_log_rank_test_009$, $marking_mat_qbadv3_log_rank_test_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_log_rank_test_009$, $errors_mat_qbadv3_log_rank_test_009$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_009$),
-- QBADV3_SOLUTION mat-qbadv3-log-rank-test-010
    ('mat-qbadv3-log-rank-test-010', $final_mat_qbadv3_log_rank_test_010$### Topic

Pre-specified multiple weighted log-rank statistics can be combined with joint calibration to gain robustness to uncertain effect timing while controlling Type I error.

### Connection to Log-Rank Test

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Interpretation boundary

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$final_mat_qbadv3_log_rank_test_010$, $solution_mat_qbadv3_log_rank_test_010$### Topic

Pre-specified multiple weighted log-rank statistics can be combined with joint calibration to gain robustness to uncertain effect timing while controlling Type I error.

### Connection to Log-Rank Test

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Interpretation boundary

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.

### Statistical interpretation

The log-rank test accumulates observed-minus-expected events across risk sets under a null of equal hazards/survival distributions; with a binary covariate it equals the Cox score test at β=0.

### Boundary of the conclusion

It is most naturally sensitive to sustained proportional-hazard-type differences and can lose power when hazards cross.$solution_mat_qbadv3_log_rank_test_010$, $marking_mat_qbadv3_log_rank_test_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_log_rank_test_010$, $errors_mat_qbadv3_log_rank_test_010$Calling it a median test; choosing weights post hoc; ignoring crossing hazards; no effect size; treating informative censoring as harmless. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_log_rank_test_010$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-001
    ('mat-qbadv3-proportional-hazards-assumption-001', $final_mat_qbadv3_proportional_hazards_assumption_001$B$final_mat_qbadv3_proportional_hazards_assumption_001$, $solution_mat_qbadv3_proportional_hazards_assumption_001$Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_001$, $marking_mat_qbadv3_proportional_hazards_assumption_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_proportional_hazards_assumption_001$, $errors_mat_qbadv3_proportional_hazards_assumption_001$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_001$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-002
    ('mat-qbadv3-proportional-hazards-assumption-002', $final_mat_qbadv3_proportional_hazards_assumption_002$Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$final_mat_qbadv3_proportional_hazards_assumption_002$, $solution_mat_qbadv3_proportional_hazards_assumption_002$Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_002$, $marking_mat_qbadv3_proportional_hazards_assumption_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_proportional_hazards_assumption_002$, $errors_mat_qbadv3_proportional_hazards_assumption_002$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_002$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-003
    ('mat-qbadv3-proportional-hazards-assumption-003', $final_mat_qbadv3_proportional_hazards_assumption_003$Not faithfully. The effect is time-varying and changes direction. A single coefficient is a weighted summary that can obscure clinically important timing; model β(t) or use alternative estimands.$final_mat_qbadv3_proportional_hazards_assumption_003$, $solution_mat_qbadv3_proportional_hazards_assumption_003$Not faithfully. The effect is time-varying and changes direction. A single coefficient is a weighted summary that can obscure clinically important timing; model β(t) or use alternative estimands.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_003$, $marking_mat_qbadv3_proportional_hazards_assumption_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_proportional_hazards_assumption_003$, $errors_mat_qbadv3_proportional_hazards_assumption_003$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_003$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-004
    ('mat-qbadv3-proportional-hazards-assumption-004', $final_mat_qbadv3_proportional_hazards_assumption_004$The test detects departures that may be practically minor. Inspect residual trend, effect estimates over time, scientific timing and whether a constant HR remains an adequate summary; do not use p=.05 as an automatic model switch.$final_mat_qbadv3_proportional_hazards_assumption_004$, $solution_mat_qbadv3_proportional_hazards_assumption_004$The test detects departures that may be practically minor. Inspect residual trend, effect estimates over time, scientific timing and whether a constant HR remains an adequate summary; do not use p=.05 as an automatic model switch.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_004$, $marking_mat_qbadv3_proportional_hazards_assumption_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_proportional_hazards_assumption_004$, $errors_mat_qbadv3_proportional_hazards_assumption_004$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_004$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-005
    ('mat-qbadv3-proportional-hazards-assumption-005', $final_mat_qbadv3_proportional_hazards_assumption_005$Under PH, H(t|X)=H0(t)exp(Xβ), and S=exp[-H]. Thus -log S=H0 exp(Xβ); taking log yields log H0+Xβ. Group curves differ by constant vertical amount on this transformed scale under PH.$final_mat_qbadv3_proportional_hazards_assumption_005$, $solution_mat_qbadv3_proportional_hazards_assumption_005$Under PH, H(t|X)=H0(t)exp(Xβ), and S=exp[-H]. Thus -log S=H0 exp(Xβ); taking log yields log H0+Xβ. Group curves differ by constant vertical amount on this transformed scale under PH.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_005$, $marking_mat_qbadv3_proportional_hazards_assumption_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_proportional_hazards_assumption_005$, $errors_mat_qbadv3_proportional_hazards_assumption_005$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_005$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-006
    ('mat-qbadv3-proportional-hazards-assumption-006', $final_mat_qbadv3_proportional_hazards_assumption_006$R cox.zph after coxph; fit tt() or explicit time interaction/start-stop model. Python lifelines check_assumptions/time-varying covariate tools. Plot estimated effect over time.$final_mat_qbadv3_proportional_hazards_assumption_006$, $solution_mat_qbadv3_proportional_hazards_assumption_006$R cox.zph after coxph; fit tt() or explicit time interaction/start-stop model. Python lifelines check_assumptions/time-varying covariate tools. Plot estimated effect over time.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_006$, $marking_mat_qbadv3_proportional_hazards_assumption_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_proportional_hazards_assumption_006$, $errors_mat_qbadv3_proportional_hazards_assumption_006$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_006$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-007
    ('mat-qbadv3-proportional-hazards-assumption-007', $final_mat_qbadv3_proportional_hazards_assumption_007$Stratification gives stratum-specific baseline hazards while retaining common coefficients for other covariates. It is useful when the stratifying variable is nuisance; it removes a single HR estimate for that variable.$final_mat_qbadv3_proportional_hazards_assumption_007$, $solution_mat_qbadv3_proportional_hazards_assumption_007$Stratification gives stratum-specific baseline hazards while retaining common coefficients for other covariates. It is useful when the stratifying variable is nuisance; it removes a single HR estimate for that variable.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_007$, $marking_mat_qbadv3_proportional_hazards_assumption_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_proportional_hazards_assumption_007$, $errors_mat_qbadv3_proportional_hazards_assumption_007$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_007$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-008
    ('mat-qbadv3-proportional-hazards-assumption-008', $final_mat_qbadv3_proportional_hazards_assumption_008$PH is defined relative to the analysis clock. Age, time since diagnosis and time since randomisation define different risk-set comparisons and baseline hazard structures; a biologically appropriate time scale can yield different proportionality behaviour.$final_mat_qbadv3_proportional_hazards_assumption_008$, $solution_mat_qbadv3_proportional_hazards_assumption_008$PH is defined relative to the analysis clock. Age, time since diagnosis and time since randomisation define different risk-set comparisons and baseline hazard structures; a biologically appropriate time scale can yield different proportionality behaviour.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_proportional_hazards_assumption_008$, $marking_mat_qbadv3_proportional_hazards_assumption_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_proportional_hazards_assumption_008$, $errors_mat_qbadv3_proportional_hazards_assumption_008$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_008$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-009
    ('mat-qbadv3-proportional-hazards-assumption-009', $final_mat_qbadv3_proportional_hazards_assumption_009$### Topic

Model h=h0 exp[Xβ(t)], e.g. β0+β1 log t; report HR(t) with uncertainty rather than one constant ratio.

### Connection to Proportional Hazards Assumption

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Interpretation boundary

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$final_mat_qbadv3_proportional_hazards_assumption_009$, $solution_mat_qbadv3_proportional_hazards_assumption_009$### Topic

Model h=h0 exp[Xβ(t)], e.g. β0+β1 log t; report HR(t) with uncertainty rather than one constant ratio.

### Connection to Proportional Hazards Assumption

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Interpretation boundary

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$solution_mat_qbadv3_proportional_hazards_assumption_009$, $marking_mat_qbadv3_proportional_hazards_assumption_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_proportional_hazards_assumption_009$, $errors_mat_qbadv3_proportional_hazards_assumption_009$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_009$),
-- QBADV3_SOLUTION mat-qbadv3-proportional-hazards-assumption-010
    ('mat-qbadv3-proportional-hazards-assumption-010', $final_mat_qbadv3_proportional_hazards_assumption_010$### Topic

RMST contrasts provide marginal absolute time differences through a chosen horizon and do not require PH.

### Connection to Proportional Hazards Assumption

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Interpretation boundary

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$final_mat_qbadv3_proportional_hazards_assumption_010$, $solution_mat_qbadv3_proportional_hazards_assumption_010$### Topic

RMST contrasts provide marginal absolute time differences through a chosen horizon and do not require PH.

### Connection to Proportional Hazards Assumption

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Interpretation boundary

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.

### Statistical interpretation

Proportional hazards requires covariate hazard ratios to be constant over analysis time: h(t|X)=h0(t)exp(Xβ). The baseline hazard can vary arbitrarily.

### Boundary of the conclusion

PH does not mean constant hazard, parallel survival curves, or constant absolute risk differences.$solution_mat_qbadv3_proportional_hazards_assumption_010$, $marking_mat_qbadv3_proportional_hazards_assumption_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_proportional_hazards_assumption_010$, $errors_mat_qbadv3_proportional_hazards_assumption_010$Confusing PH with constant hazard; mechanical cox.zph thresholding; ignoring time scale; reporting one HR after strong crossing effects; overusing stratification. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_proportional_hazards_assumption_010$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-001
    ('mat-qbadv3-cox-proportional-hazards-model-001', $final_mat_qbadv3_cox_proportional_hazards_model_001$B$final_mat_qbadv3_cox_proportional_hazards_model_001$, $solution_mat_qbadv3_cox_proportional_hazards_model_001$The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$solution_mat_qbadv3_cox_proportional_hazards_model_001$, $marking_mat_qbadv3_cox_proportional_hazards_model_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_cox_proportional_hazards_model_001$, $errors_mat_qbadv3_cox_proportional_hazards_model_001$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_001$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-002
    ('mat-qbadv3-cox-proportional-hazards-model-002', $final_mat_qbadv3_cox_proportional_hazards_model_002$The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_002$, $solution_mat_qbadv3_cox_proportional_hazards_model_002$The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$solution_mat_qbadv3_cox_proportional_hazards_model_002$, $marking_mat_qbadv3_cox_proportional_hazards_model_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_002$, $errors_mat_qbadv3_cox_proportional_hazards_model_002$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_002$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-003
    ('mat-qbadv3-cox-proportional-hazards-model-003', $final_mat_qbadv3_cox_proportional_hazards_model_003$HR=exp(-0.4)≈0.670. Conditional on covariates and PH, treatment has about 33% lower instantaneous hazard at each time; this is not automatically a 33% lower cumulative risk.$final_mat_qbadv3_cox_proportional_hazards_model_003$, $solution_mat_qbadv3_cox_proportional_hazards_model_003$HR=exp(-0.4)≈0.670. Conditional on covariates and PH, treatment has about 33% lower instantaneous hazard at each time; this is not automatically a 33% lower cumulative risk.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_cox_proportional_hazards_model_003$, $marking_mat_qbadv3_cox_proportional_hazards_model_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_cox_proportional_hazards_model_003$, $errors_mat_qbadv3_cox_proportional_hazards_model_003$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_003$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-004
    ('mat-qbadv3-cox-proportional-hazards-model-004', $final_mat_qbadv3_cox_proportional_hazards_model_004$Ever-treated coding creates immortal-time bias because eventual treated subjects must survive until treatment. Use time-varying exposure in start-stop data with correct risk-set history or emulate a target trial.$final_mat_qbadv3_cox_proportional_hazards_model_004$, $solution_mat_qbadv3_cox_proportional_hazards_model_004$Ever-treated coding creates immortal-time bias because eventual treated subjects must survive until treatment. Use time-varying exposure in start-stop data with correct risk-set history or emulate a target trial.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_cox_proportional_hazards_model_004$, $marking_mat_qbadv3_cox_proportional_hazards_model_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_004$, $errors_mat_qbadv3_cox_proportional_hazards_model_004$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_004$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-005
    ('mat-qbadv3-cox-proportional-hazards-model-005', $final_mat_qbadv3_cox_proportional_hazards_model_005$Given one failure at t_j, conditional probability it is i is h0(t)e^{x_iβ}/Σ_{k∈R}h0(t)e^{x_kβ}=e^{x_iβ}/Σe^{x_kβ}. Multiplying these conditional terms across failures yields partial likelihood.$final_mat_qbadv3_cox_proportional_hazards_model_005$, $solution_mat_qbadv3_cox_proportional_hazards_model_005$Given one failure at t_j, conditional probability it is i is h0(t)e^{x_iβ}/Σ_{k∈R}h0(t)e^{x_kβ}=e^{x_iβ}/Σe^{x_kβ}. Multiplying these conditional terms across failures yields partial likelihood.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$solution_mat_qbadv3_cox_proportional_hazards_model_005$, $marking_mat_qbadv3_cox_proportional_hazards_model_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_cox_proportional_hazards_model_005$, $errors_mat_qbadv3_cox_proportional_hazards_model_005$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_005$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-006
    ('mat-qbadv3-cox-proportional-hazards-model-006', $final_mat_qbadv3_cox_proportional_hazards_model_006$R coxph(Surv(time,event)~x, ties="efron"), cox.zph, survfit(fit,newdata=...). Python lifelines CoxPHFitter supports analogous fitting/prediction. Always inspect PH and functional form.$final_mat_qbadv3_cox_proportional_hazards_model_006$, $solution_mat_qbadv3_cox_proportional_hazards_model_006$R coxph(Surv(time,event)~x, ties="efron"), cox.zph, survfit(fit,newdata=...). Python lifelines CoxPHFitter supports analogous fitting/prediction. Always inspect PH and functional form.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_cox_proportional_hazards_model_006$, $marking_mat_qbadv3_cox_proportional_hazards_model_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_cox_proportional_hazards_model_006$, $errors_mat_qbadv3_cox_proportional_hazards_model_006$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_006$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-007
    ('mat-qbadv3-cox-proportional-hazards-model-007', $final_mat_qbadv3_cox_proportional_hazards_model_007$Categorisation discards information and creates arbitrary discontinuities. Prefer restricted cubic splines or other smooth functions, then report contrasts/predicted survival. Categorisation may be defensible only for pre-defined clinical categories.$final_mat_qbadv3_cox_proportional_hazards_model_007$, $solution_mat_qbadv3_cox_proportional_hazards_model_007$Categorisation discards information and creates arbitrary discontinuities. Prefer restricted cubic splines or other smooth functions, then report contrasts/predicted survival. Categorisation may be defensible only for pre-defined clinical categories.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_cox_proportional_hazards_model_007$, $marking_mat_qbadv3_cox_proportional_hazards_model_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_007$, $errors_mat_qbadv3_cox_proportional_hazards_model_007$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_007$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-008
    ('mat-qbadv3-cox-proportional-hazards-model-008', $final_mat_qbadv3_cox_proportional_hazards_model_008$Risk indicator Y_i(t), counting process N_i(t), intensity Y_i(t)h0(t)e^{X_iβ}, and martingale M_i=N_i-∫intensity provide score/asymptotic theory. Cluster-robust sandwich covariance aggregates score residuals when clusters are independent.$final_mat_qbadv3_cox_proportional_hazards_model_008$, $solution_mat_qbadv3_cox_proportional_hazards_model_008$Risk indicator Y_i(t), counting process N_i(t), intensity Y_i(t)h0(t)e^{X_iβ}, and martingale M_i=N_i-∫intensity provide score/asymptotic theory. Cluster-robust sandwich covariance aggregates score residuals when clusters are independent.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Boundary of the conclusion

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$solution_mat_qbadv3_cox_proportional_hazards_model_008$, $marking_mat_qbadv3_cox_proportional_hazards_model_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_008$, $errors_mat_qbadv3_cox_proportional_hazards_model_008$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_008$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-009
    ('mat-qbadv3-cox-proportional-hazards-model-009', $final_mat_qbadv3_cox_proportional_hazards_model_009$### Topic

Breslow approximates tied failures with a common denominator; Efron progressively accounts for tied-event risk contributions and is generally more accurate when ties are common.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_009$, $solution_mat_qbadv3_cox_proportional_hazards_model_009$### Topic

Breslow approximates tied failures with a common denominator; Efron progressively accounts for tied-event risk contributions and is generally more accurate when ties are common.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$solution_mat_qbadv3_cox_proportional_hazards_model_009$, $marking_mat_qbadv3_cox_proportional_hazards_model_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_009$, $errors_mat_qbadv3_cox_proportional_hazards_model_009$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_009$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-010
    ('mat-qbadv3-cox-proportional-hazards-model-010', $final_mat_qbadv3_cox_proportional_hazards_model_010$### Topic

Breslow cumulative baseline hazard sums d_j/Σ_{R_j} exp(xβhat), enabling Ŝ(t|x)=exp[-Ĥ0(t)exp(xβhat)].

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_010$, $solution_mat_qbadv3_cox_proportional_hazards_model_010$### Topic

Breslow cumulative baseline hazard sums d_j/Σ_{R_j} exp(xβhat), enabling Ŝ(t|x)=exp[-Ĥ0(t)exp(xβhat)].

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$solution_mat_qbadv3_cox_proportional_hazards_model_010$, $marking_mat_qbadv3_cox_proportional_hazards_model_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_010$, $errors_mat_qbadv3_cox_proportional_hazards_model_010$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_010$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-011
    ('mat-qbadv3-cox-proportional-hazards-model-011', $final_mat_qbadv3_cox_proportional_hazards_model_011$### Topic

Restricted cubic splines model nonlinear covariate effects on log hazard while keeping smoothness; likelihood tests or plots assess nonlinearity.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_011$, $solution_mat_qbadv3_cox_proportional_hazards_model_011$### Topic

Restricted cubic splines model nonlinear covariate effects on log hazard while keeping smoothness; likelihood tests or plots assess nonlinearity.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$solution_mat_qbadv3_cox_proportional_hazards_model_011$, $marking_mat_qbadv3_cox_proportional_hazards_model_011$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_cox_proportional_hazards_model_011$, $errors_mat_qbadv3_cox_proportional_hazards_model_011$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_011$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-012
    ('mat-qbadv3-cox-proportional-hazards-model-012', $final_mat_qbadv3_cox_proportional_hazards_model_012$### Topic

Predict S(t|A=a,X_i) for each subject and average over X_i to obtain a marginal survival curve under causal identification assumptions.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_012$, $solution_mat_qbadv3_cox_proportional_hazards_model_012$### Topic

Predict S(t|A=a,X_i) for each subject and average over X_i to obtain a marginal survival curve under causal identification assumptions.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$solution_mat_qbadv3_cox_proportional_hazards_model_012$, $marking_mat_qbadv3_cox_proportional_hazards_model_012$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_012$, $errors_mat_qbadv3_cox_proportional_hazards_model_012$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_012$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-013
    ('mat-qbadv3-cox-proportional-hazards-model-013', $final_mat_qbadv3_cox_proportional_hazards_model_013$### Topic

When time-varying confounders are affected by prior treatment, ordinary time-dependent Cox adjustment can block mediation/create bias; marginal structural models may be needed.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_013$, $solution_mat_qbadv3_cox_proportional_hazards_model_013$### Topic

When time-varying confounders are affected by prior treatment, ordinary time-dependent Cox adjustment can block mediation/create bias; marginal structural models may be needed.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$solution_mat_qbadv3_cox_proportional_hazards_model_013$, $marking_mat_qbadv3_cox_proportional_hazards_model_013$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_cox_proportional_hazards_model_013$, $errors_mat_qbadv3_cox_proportional_hazards_model_013$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_013$),
-- QBADV3_SOLUTION mat-qbadv3-cox-proportional-hazards-model-014
    ('mat-qbadv3-cox-proportional-hazards-model-014', $final_mat_qbadv3_cox_proportional_hazards_model_014$### Topic

Cause-specific Cox models estimate covariate effects on cause-specific hazard; cumulative incidence requires all cause-specific processes and is not obtained by censoring competitors and taking 1-KM.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.$final_mat_qbadv3_cox_proportional_hazards_model_014$, $solution_mat_qbadv3_cox_proportional_hazards_model_014$### Topic

Cause-specific Cox models estimate covariate effects on cause-specific hazard; cumulative incidence requires all cause-specific processes and is not obtained by censoring competitors and taking 1-KM.

### Connection to Cox Proportional Hazards Model

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.

### Interpretation boundary

Exp(β) is a conditional hazard ratio, not a risk ratio or constant survival-probability ratio; causal interpretation requires additional assumptions.

### Statistical interpretation

The Cox model h(t|x)=h0(t)exp(x^Tβ) is semiparametric: baseline hazard is unspecified while covariates act multiplicatively on hazard. Partial likelihood estimates β from risk-set comparisons.$solution_mat_qbadv3_cox_proportional_hazards_model_014$, $marking_mat_qbadv3_cox_proportional_hazards_model_014$12 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_cox_proportional_hazards_model_014$, $errors_mat_qbadv3_cox_proportional_hazards_model_014$Treating HR as risk ratio; ignoring PH/nonlinearity; immortal-time bias; causal claims from adjustment alone; unstable ties/separation; reporting only HR without absolute survival. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_cox_proportional_hazards_model_014$)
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
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    );
  select count(*) into v_concepts from public.academic_question_concepts aqc
  join public.academic_questions q on q.id=aqc.question_id
  join public.academic_concepts c on c.id=aqc.concept_id
  where aqc.is_primary and q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    );
  select count(*) into v_objectives from public.academic_question_objectives aqo
  join public.academic_questions q on q.id=aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    );
  select count(*) into v_options from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    );
  select count(*) into v_hints from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    );
  select count(*) into v_solutions from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    );
  select count(*) into v_bad_mcq from (
    select q.id from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
    join public.academic_concepts c on c.id=aqc.concept_id
    left join public.academic_question_options o on o.question_id=q.id
    where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    ) and q.question_type='multiple_choice'
    group by q.id having count(o.id)<>4 or count(o.id) filter (where o.is_correct)<>1
  ) bad;
  select count(*) into v_not_ready from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'right-censoring' or c.name = 'Right Censoring')
      or (c.slug = 'survival-function' or c.name = 'Survival Function')
      or (c.slug = 'hazard-function' or c.name = 'Hazard Function')
      or (c.slug = 'kaplan-meier-estimator' or c.name = 'Kaplan–Meier Estimator')
      or (c.slug = 'log-rank-test' or c.name = 'Log-Rank Test')
      or (c.slug = 'proportional-hazards-assumption' or c.name = 'Proportional Hazards Assumption')
      or (c.slug = 'cox-proportional-hazards-model' or c.name = 'Cox Proportional Hazards Model')
    ) and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_questions <> 74 then raise exception 'MAT Advanced QB v3 Survival Analysis: expected 74 questions, found %',v_questions; end if;
  if v_concepts <> 74 then raise exception 'MAT Advanced QB v3 Survival Analysis: expected 74 concept mappings, found %',v_concepts; end if;
  if v_objectives <> 74 then raise exception 'MAT Advanced QB v3 Survival Analysis: expected 74 objective mappings, found %',v_objectives; end if;
  if v_options <> 28 then raise exception 'MAT Advanced QB v3 Survival Analysis: expected 28 options, found %',v_options; end if;
  if v_hints <> 148 then raise exception 'MAT Advanced QB v3 Survival Analysis: expected 148 hints, found %',v_hints; end if;
  if v_solutions <> 74 then raise exception 'MAT Advanced QB v3 Survival Analysis: expected 74 solutions, found %',v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT Advanced QB v3: % malformed MCQs',v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT Advanced QB v3: % questions fail existing quality gate',v_not_ready; end if;
end
$verify$;

commit;
