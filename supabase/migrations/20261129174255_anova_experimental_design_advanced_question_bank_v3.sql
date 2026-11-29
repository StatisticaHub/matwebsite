begin;

-- MAT ADVANCED QUESTION BANK V3 — ANOVA & EXPERIMENTAL DESIGN
-- Adds new draft questions only. Existing questions, objectives and earlier QB v3 rows are preserved.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: ANOVA F-statistic (anova-f-statistic) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for ANOVA F-statistic (anova-f-statistic)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'randomisation' or c.name = 'Randomisation';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Randomisation (randomisation) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'randomisation' or c.name = 'Randomisation';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Randomisation (randomisation)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'blocking' or c.name = 'Blocking';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Blocking (blocking) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'blocking' or c.name = 'Blocking';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Blocking (blocking)'; end if;

end
$preflight$;

-- QUESTIONS
insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-001
  ('mat-qbadv3-anova-f-statistic-001', $title_mat_qbadv3_anova_f_statistic_001$ANOVA F-statistic · Misconception check$title_mat_qbadv3_anova_f_statistic_001$, $prompt_mat_qbadv3_anova_f_statistic_001$**ANOVA F-statistic** — Which statement about one-way ANOVA is correct?$prompt_mat_qbadv3_anova_f_statistic_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_anova_f_statistic_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_001$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-002
  ('mat-qbadv3-anova-f-statistic-002', $title_mat_qbadv3_anova_f_statistic_002$ANOVA F-statistic · Conceptual distinction$title_mat_qbadv3_anova_f_statistic_002$, $prompt_mat_qbadv3_anova_f_statistic_002$**ANOVA F-statistic** — Explain the central meaning of **ANOVA F-statistic** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_anova_f_statistic_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_anova_f_statistic_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_002$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-003
  ('mat-qbadv3-anova-f-statistic-003', $title_mat_qbadv3_anova_f_statistic_003$ANOVA F-statistic · Applied problem$title_mat_qbadv3_anova_f_statistic_003$, $prompt_mat_qbadv3_anova_f_statistic_003$**ANOVA F-statistic** — Groups have SS_between=24 with df=2 and SS_within=60 with df=15. Compute F.$prompt_mat_qbadv3_anova_f_statistic_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_anova_f_statistic_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_003$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-004
  ('mat-qbadv3-anova-f-statistic-004', $title_mat_qbadv3_anova_f_statistic_004$ANOVA F-statistic · Diagnose the analysis$title_mat_qbadv3_anova_f_statistic_004$, $prompt_mat_qbadv3_anova_f_statistic_004$**ANOVA F-statistic** — ANOVA is significant with four groups. A report concludes group 4 is higher than every other group. Diagnose.$prompt_mat_qbadv3_anova_f_statistic_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_anova_f_statistic_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_004$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-005
  ('mat-qbadv3-anova-f-statistic-005', $title_mat_qbadv3_anova_f_statistic_005$ANOVA F-statistic · Derivation and justification$title_mat_qbadv3_anova_f_statistic_005$, $prompt_mat_qbadv3_anova_f_statistic_005$**ANOVA F-statistic** — Derive SST=SSB+SSW using deviations y_ij-ybar=(ybar_j-ybar)+(y_ij-ybar_j) and show the cross-term vanishes.$prompt_mat_qbadv3_anova_f_statistic_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_anova_f_statistic_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_005$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-006
  ('mat-qbadv3-anova-f-statistic-006', $title_mat_qbadv3_anova_f_statistic_006$ANOVA F-statistic · Code and computation$title_mat_qbadv3_anova_f_statistic_006$, $prompt_mat_qbadv3_anova_f_statistic_006$**ANOVA F-statistic** — Give code for one-way ANOVA plus residual diagnostics and a Welch ANOVA alternative.$prompt_mat_qbadv3_anova_f_statistic_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_anova_f_statistic_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_006$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-007
  ('mat-qbadv3-anova-f-statistic-007', $title_mat_qbadv3_anova_f_statistic_007$ANOVA F-statistic · Critical evaluation$title_mat_qbadv3_anova_f_statistic_007$, $prompt_mat_qbadv3_anova_f_statistic_007$**ANOVA F-statistic** — Evaluate ordinary ANOVA when variances are very unequal and group sizes are highly unbalanced.$prompt_mat_qbadv3_anova_f_statistic_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_anova_f_statistic_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_007$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-008
  ('mat-qbadv3-anova-f-statistic-008', $title_mat_qbadv3_anova_f_statistic_008$ANOVA F-statistic · MSc/research extension$title_mat_qbadv3_anova_f_statistic_008$, $prompt_mat_qbadv3_anova_f_statistic_008$**ANOVA F-statistic** — Explain ANOVA as a nested linear-model F test and connect it to projection matrices.$prompt_mat_qbadv3_anova_f_statistic_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_anova_f_statistic_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_008$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-009
  ('mat-qbadv3-anova-f-statistic-009', $title_mat_qbadv3_anova_f_statistic_009$ANOVA F-statistic · Advanced topic · planned contrasts$title_mat_qbadv3_anova_f_statistic_009$, $prompt_mat_qbadv3_anova_f_statistic_009$**ANOVA F-statistic** — Advanced integration: explain **planned contrasts** in the context of **ANOVA F-statistic**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_anova_f_statistic_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_anova_f_statistic_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_009$),
-- QBADV3_QUESTION mat-qbadv3-anova-f-statistic-010
  ('mat-qbadv3-anova-f-statistic-010', $title_mat_qbadv3_anova_f_statistic_010$ANOVA F-statistic · Advanced topic · effect size$title_mat_qbadv3_anova_f_statistic_010$, $prompt_mat_qbadv3_anova_f_statistic_010$**ANOVA F-statistic** — Methods decision: a researcher is using **ANOVA F-statistic**. Explain how **effect size** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_anova_f_statistic_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_anova_f_statistic_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_anova_f_statistic_010$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-001
  ('mat-qbadv3-randomisation-001', $title_mat_qbadv3_randomisation_001$Randomisation · Misconception check$title_mat_qbadv3_randomisation_001$, $prompt_mat_qbadv3_randomisation_001$**Randomisation** — Which statement is correct?$prompt_mat_qbadv3_randomisation_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_randomisation_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_001$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-002
  ('mat-qbadv3-randomisation-002', $title_mat_qbadv3_randomisation_002$Randomisation · Conceptual distinction$title_mat_qbadv3_randomisation_002$, $prompt_mat_qbadv3_randomisation_002$**Randomisation** — Explain the central meaning of **Randomisation** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_randomisation_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_randomisation_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_002$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-003
  ('mat-qbadv3-randomisation-003', $title_mat_qbadv3_randomisation_003$Randomisation · Applied problem$title_mat_qbadv3_randomisation_003$, $prompt_mat_qbadv3_randomisation_003$**Randomisation** — In a completely randomised trial with 20 participants and 10 treatment slots, how many possible assignments are there?$prompt_mat_qbadv3_randomisation_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_randomisation_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_003$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-004
  ('mat-qbadv3-randomisation-004', $title_mat_qbadv3_randomisation_004$Randomisation · Diagnose the analysis$title_mat_qbadv3_randomisation_004$, $prompt_mat_qbadv3_randomisation_004$**Randomisation** — Baseline age differs with p=0.03 between randomised arms. Does this prove randomisation failed?$prompt_mat_qbadv3_randomisation_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_randomisation_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_004$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-005
  ('mat-qbadv3-randomisation-005', $title_mat_qbadv3_randomisation_005$Randomisation · Derivation and justification$title_mat_qbadv3_randomisation_005$, $prompt_mat_qbadv3_randomisation_005$**Randomisation** — Explain why, under a sharp null of no individual treatment effect, permuting treatment labels according to the original assignment mechanism yields an exact randomisation distribution.$prompt_mat_qbadv3_randomisation_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_randomisation_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_005$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-006
  ('mat-qbadv3-randomisation-006', $title_mat_qbadv3_randomisation_006$Randomisation · Code and computation$title_mat_qbadv3_randomisation_006$, $prompt_mat_qbadv3_randomisation_006$**Randomisation** — Give pseudo-code to reproduce a blocked randomisation list with a stored seed and explain security/reproducibility trade-offs.$prompt_mat_qbadv3_randomisation_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_randomisation_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_006$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-007
  ('mat-qbadv3-randomisation-007', $title_mat_qbadv3_randomisation_007$Randomisation · Critical evaluation$title_mat_qbadv3_randomisation_007$, $prompt_mat_qbadv3_randomisation_007$**Randomisation** — Evaluate re-randomising repeatedly until all baseline p-values exceed .05 without incorporating that rule into inference.$prompt_mat_qbadv3_randomisation_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_randomisation_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_007$),
-- QBADV3_QUESTION mat-qbadv3-randomisation-008
  ('mat-qbadv3-randomisation-008', $title_mat_qbadv3_randomisation_008$Randomisation · MSc/research extension$title_mat_qbadv3_randomisation_008$, $prompt_mat_qbadv3_randomisation_008$**Randomisation** — Explain how covariate-adaptive randomisation, minimisation and stratified randomisation differ from simple randomisation.$prompt_mat_qbadv3_randomisation_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_randomisation_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_randomisation_008$),
-- QBADV3_QUESTION mat-qbadv3-blocking-001
  ('mat-qbadv3-blocking-001', $title_mat_qbadv3_blocking_001$Blocking · Misconception check$title_mat_qbadv3_blocking_001$, $prompt_mat_qbadv3_blocking_001$**Blocking** — Which statement is correct?$prompt_mat_qbadv3_blocking_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_blocking_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_001$),
-- QBADV3_QUESTION mat-qbadv3-blocking-002
  ('mat-qbadv3-blocking-002', $title_mat_qbadv3_blocking_002$Blocking · Conceptual distinction$title_mat_qbadv3_blocking_002$, $prompt_mat_qbadv3_blocking_002$**Blocking** — Explain the central meaning of **Blocking** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_blocking_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_blocking_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_002$),
-- QBADV3_QUESTION mat-qbadv3-blocking-003
  ('mat-qbadv3-blocking-003', $title_mat_qbadv3_blocking_003$Blocking · Applied problem$title_mat_qbadv3_blocking_003$, $prompt_mat_qbadv3_blocking_003$**Blocking** — Suppose paired/block differences have SD 4 instead of marginal outcome SD 10. Explain why a blocked/paired comparison may need fewer subjects.$prompt_mat_qbadv3_blocking_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_blocking_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_003$),
-- QBADV3_QUESTION mat-qbadv3-blocking-004
  ('mat-qbadv3-blocking-004', $title_mat_qbadv3_blocking_004$Blocking · Diagnose the analysis$title_mat_qbadv3_blocking_004$, $prompt_mat_qbadv3_blocking_004$**Blocking** — A trial blocks on site but analysis ignores site. Is the treatment estimate biased?$prompt_mat_qbadv3_blocking_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_blocking_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_004$),
-- QBADV3_QUESTION mat-qbadv3-blocking-005
  ('mat-qbadv3-blocking-005', $title_mat_qbadv3_blocking_005$Blocking · Derivation and justification$title_mat_qbadv3_blocking_005$, $prompt_mat_qbadv3_blocking_005$**Blocking** — Derive the additive blocked model y_ij=μ+τ_i+β_j+ε_ij and explain how orthogonal design separates treatment and block sums of squares.$prompt_mat_qbadv3_blocking_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_blocking_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_005$),
-- QBADV3_QUESTION mat-qbadv3-blocking-006
  ('mat-qbadv3-blocking-006', $title_mat_qbadv3_blocking_006$Blocking · Code and computation$title_mat_qbadv3_blocking_006$, $prompt_mat_qbadv3_blocking_006$**Blocking** — Give code structure for a randomised-block ANOVA or regression with block fixed effects.$prompt_mat_qbadv3_blocking_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_blocking_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_006$),
-- QBADV3_QUESTION mat-qbadv3-blocking-007
  ('mat-qbadv3-blocking-007', $title_mat_qbadv3_blocking_007$Blocking · Critical evaluation$title_mat_qbadv3_blocking_007$, $prompt_mat_qbadv3_blocking_007$**Blocking** — Evaluate blocking on dozens of weak predictors in a small trial.$prompt_mat_qbadv3_blocking_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_blocking_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_007$),
-- QBADV3_QUESTION mat-qbadv3-blocking-008
  ('mat-qbadv3-blocking-008', $title_mat_qbadv3_blocking_008$Blocking · MSc/research extension$title_mat_qbadv3_blocking_008$, $prompt_mat_qbadv3_blocking_008$**Blocking** — Explain blocking in experimental design versus blocking in cross-validation.$prompt_mat_qbadv3_blocking_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_blocking_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_blocking_008$)
on conflict (slug) do nothing;

-- PRIMARY CONCEPT MAPPINGS
with mappings(question_slug, concept_slug, concept_name) as (
  values
    ('mat-qbadv3-anova-f-statistic-001', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-002', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-003', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-004', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-005', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-006', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-007', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-008', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-009', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-anova-f-statistic-010', 'anova-f-statistic', 'ANOVA F-statistic'),
    ('mat-qbadv3-randomisation-001', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-002', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-003', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-004', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-005', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-006', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-007', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-randomisation-008', 'randomisation', 'Randomisation'),
    ('mat-qbadv3-blocking-001', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-002', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-003', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-004', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-005', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-006', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-007', 'blocking', 'Blocking'),
    ('mat-qbadv3-blocking-008', 'blocking', 'Blocking')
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
    ('mat-qbadv3-anova-f-statistic-001', 'anova-f-statistic', 'ANOVA F-statistic', 'understand'),
    ('mat-qbadv3-anova-f-statistic-002', 'anova-f-statistic', 'ANOVA F-statistic', 'understand'),
    ('mat-qbadv3-anova-f-statistic-003', 'anova-f-statistic', 'ANOVA F-statistic', 'apply'),
    ('mat-qbadv3-anova-f-statistic-004', 'anova-f-statistic', 'ANOVA F-statistic', 'analyse'),
    ('mat-qbadv3-anova-f-statistic-005', 'anova-f-statistic', 'ANOVA F-statistic', 'analyse'),
    ('mat-qbadv3-anova-f-statistic-006', 'anova-f-statistic', 'ANOVA F-statistic', 'apply'),
    ('mat-qbadv3-anova-f-statistic-007', 'anova-f-statistic', 'ANOVA F-statistic', 'evaluate'),
    ('mat-qbadv3-anova-f-statistic-008', 'anova-f-statistic', 'ANOVA F-statistic', 'evaluate'),
    ('mat-qbadv3-anova-f-statistic-009', 'anova-f-statistic', 'ANOVA F-statistic', 'analyse'),
    ('mat-qbadv3-anova-f-statistic-010', 'anova-f-statistic', 'ANOVA F-statistic', 'evaluate'),
    ('mat-qbadv3-randomisation-001', 'randomisation', 'Randomisation', 'understand'),
    ('mat-qbadv3-randomisation-002', 'randomisation', 'Randomisation', 'understand'),
    ('mat-qbadv3-randomisation-003', 'randomisation', 'Randomisation', 'apply'),
    ('mat-qbadv3-randomisation-004', 'randomisation', 'Randomisation', 'analyse'),
    ('mat-qbadv3-randomisation-005', 'randomisation', 'Randomisation', 'analyse'),
    ('mat-qbadv3-randomisation-006', 'randomisation', 'Randomisation', 'apply'),
    ('mat-qbadv3-randomisation-007', 'randomisation', 'Randomisation', 'evaluate'),
    ('mat-qbadv3-randomisation-008', 'randomisation', 'Randomisation', 'evaluate'),
    ('mat-qbadv3-blocking-001', 'blocking', 'Blocking', 'understand'),
    ('mat-qbadv3-blocking-002', 'blocking', 'Blocking', 'understand'),
    ('mat-qbadv3-blocking-003', 'blocking', 'Blocking', 'apply'),
    ('mat-qbadv3-blocking-004', 'blocking', 'Blocking', 'analyse'),
    ('mat-qbadv3-blocking-005', 'blocking', 'Blocking', 'analyse'),
    ('mat-qbadv3-blocking-006', 'blocking', 'Blocking', 'apply'),
    ('mat-qbadv3-blocking-007', 'blocking', 'Blocking', 'evaluate'),
    ('mat-qbadv3-blocking-008', 'blocking', 'Blocking', 'evaluate')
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
-- QBADV3_OPTION mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', 'A', $opt_mat_qbadv3_anova_f_statistic_001_A$A significant F test identifies every pair that differs.$opt_mat_qbadv3_anova_f_statistic_001_A$, false, $opexp_mat_qbadv3_anova_f_statistic_001_A$Incorrect. A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$opexp_mat_qbadv3_anova_f_statistic_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', 'B', $opt_mat_qbadv3_anova_f_statistic_001_B$F=MS_between/MS_within.$opt_mat_qbadv3_anova_f_statistic_001_B$, true, $opexp_mat_qbadv3_anova_f_statistic_001_B$Correct. The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$opexp_mat_qbadv3_anova_f_statistic_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', 'C', $opt_mat_qbadv3_anova_f_statistic_001_C$ANOVA requires equal sample sizes.$opt_mat_qbadv3_anova_f_statistic_001_C$, false, $opexp_mat_qbadv3_anova_f_statistic_001_C$Incorrect. A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$opexp_mat_qbadv3_anova_f_statistic_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', 'D', $opt_mat_qbadv3_anova_f_statistic_001_D$A non-significant F proves all group distributions are identical.$opt_mat_qbadv3_anova_f_statistic_001_D$, false, $opexp_mat_qbadv3_anova_f_statistic_001_D$Incorrect. A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$opexp_mat_qbadv3_anova_f_statistic_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', 'A', $opt_mat_qbadv3_randomisation_001_A$Randomisation guarantees every covariate is exactly balanced.$opt_mat_qbadv3_randomisation_001_A$, false, $opexp_mat_qbadv3_randomisation_001_A$Incorrect. Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.$opexp_mat_qbadv3_randomisation_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', 'B', $opt_mat_qbadv3_randomisation_001_B$Randomisation makes treatment assignment independent of potential outcomes by design under the randomisation mechanism.$opt_mat_qbadv3_randomisation_001_B$, true, $opexp_mat_qbadv3_randomisation_001_B$Correct. Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$opexp_mat_qbadv3_randomisation_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', 'C', $opt_mat_qbadv3_randomisation_001_C$It eliminates all missing data.$opt_mat_qbadv3_randomisation_001_C$, false, $opexp_mat_qbadv3_randomisation_001_C$Incorrect. Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.$opexp_mat_qbadv3_randomisation_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', 'D', $opt_mat_qbadv3_randomisation_001_D$It makes blinding unnecessary.$opt_mat_qbadv3_randomisation_001_D$, false, $opexp_mat_qbadv3_randomisation_001_D$Incorrect. Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.$opexp_mat_qbadv3_randomisation_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', 'A', $opt_mat_qbadv3_blocking_001_A$Blocking and randomisation are mutually exclusive.$opt_mat_qbadv3_blocking_001_A$, false, $opexp_mat_qbadv3_blocking_001_A$Incorrect. Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.$opexp_mat_qbadv3_blocking_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', 'B', $opt_mat_qbadv3_blocking_001_B$Blocking can improve precision by controlling known heterogeneity before randomisation.$opt_mat_qbadv3_blocking_001_B$, true, $opexp_mat_qbadv3_blocking_001_B$Correct. Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$opexp_mat_qbadv3_blocking_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', 'C', $opt_mat_qbadv3_blocking_001_C$Blocking always increases degrees of freedom for error.$opt_mat_qbadv3_blocking_001_C$, false, $opexp_mat_qbadv3_blocking_001_C$Incorrect. Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.$opexp_mat_qbadv3_blocking_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', 'D', $opt_mat_qbadv3_blocking_001_D$A block factor must be a treatment of scientific interest.$opt_mat_qbadv3_blocking_001_D$, false, $opexp_mat_qbadv3_blocking_001_D$Incorrect. Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.$opexp_mat_qbadv3_blocking_001_D$, 40)
)
insert into public.academic_question_options (question_id, option_key, option_text, is_correct, explanation, sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order from options o
join public.academic_questions q on q.slug=o.question_slug
on conflict (question_id, option_key) do nothing;

-- PROGRESSIVE HINTS
with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', $hint_mat_qbadv3_anova_f_statistic_001_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', $hint_mat_qbadv3_anova_f_statistic_001_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-002
    ('mat-qbadv3-anova-f-statistic-002', $hint_mat_qbadv3_anova_f_statistic_002_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-002
    ('mat-qbadv3-anova-f-statistic-002', $hint_mat_qbadv3_anova_f_statistic_002_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-003
    ('mat-qbadv3-anova-f-statistic-003', $hint_mat_qbadv3_anova_f_statistic_003_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-003
    ('mat-qbadv3-anova-f-statistic-003', $hint_mat_qbadv3_anova_f_statistic_003_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-004
    ('mat-qbadv3-anova-f-statistic-004', $hint_mat_qbadv3_anova_f_statistic_004_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-004
    ('mat-qbadv3-anova-f-statistic-004', $hint_mat_qbadv3_anova_f_statistic_004_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-005
    ('mat-qbadv3-anova-f-statistic-005', $hint_mat_qbadv3_anova_f_statistic_005_1$Start from the defining equation/model for **ANOVA F-statistic** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_anova_f_statistic_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-005
    ('mat-qbadv3-anova-f-statistic-005', $hint_mat_qbadv3_anova_f_statistic_005_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-006
    ('mat-qbadv3-anova-f-statistic-006', $hint_mat_qbadv3_anova_f_statistic_006_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-006
    ('mat-qbadv3-anova-f-statistic-006', $hint_mat_qbadv3_anova_f_statistic_006_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-007
    ('mat-qbadv3-anova-f-statistic-007', $hint_mat_qbadv3_anova_f_statistic_007_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-007
    ('mat-qbadv3-anova-f-statistic-007', $hint_mat_qbadv3_anova_f_statistic_007_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-008
    ('mat-qbadv3-anova-f-statistic-008', $hint_mat_qbadv3_anova_f_statistic_008_1$Identify the exact statistical object or assumption in **ANOVA F-statistic** before calculating or interpreting anything.$hint_mat_qbadv3_anova_f_statistic_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-008
    ('mat-qbadv3-anova-f-statistic-008', $hint_mat_qbadv3_anova_f_statistic_008_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-009
    ('mat-qbadv3-anova-f-statistic-009', $hint_mat_qbadv3_anova_f_statistic_009_1$Start from the defining equation/model for **ANOVA F-statistic** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_anova_f_statistic_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-009
    ('mat-qbadv3-anova-f-statistic-009', $hint_mat_qbadv3_anova_f_statistic_009_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-010
    ('mat-qbadv3-anova-f-statistic-010', $hint_mat_qbadv3_anova_f_statistic_010_1$Start from the defining equation/model for **ANOVA F-statistic** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_anova_f_statistic_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-anova-f-statistic-010
    ('mat-qbadv3-anova-f-statistic-010', $hint_mat_qbadv3_anova_f_statistic_010_2$Use this governing principle: The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.$hint_mat_qbadv3_anova_f_statistic_010_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', $hint_mat_qbadv3_randomisation_001_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', $hint_mat_qbadv3_randomisation_001_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-002
    ('mat-qbadv3-randomisation-002', $hint_mat_qbadv3_randomisation_002_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-002
    ('mat-qbadv3-randomisation-002', $hint_mat_qbadv3_randomisation_002_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-003
    ('mat-qbadv3-randomisation-003', $hint_mat_qbadv3_randomisation_003_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-003
    ('mat-qbadv3-randomisation-003', $hint_mat_qbadv3_randomisation_003_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-004
    ('mat-qbadv3-randomisation-004', $hint_mat_qbadv3_randomisation_004_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-004
    ('mat-qbadv3-randomisation-004', $hint_mat_qbadv3_randomisation_004_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-005
    ('mat-qbadv3-randomisation-005', $hint_mat_qbadv3_randomisation_005_1$Start from the defining equation/model for **Randomisation** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_randomisation_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-005
    ('mat-qbadv3-randomisation-005', $hint_mat_qbadv3_randomisation_005_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-006
    ('mat-qbadv3-randomisation-006', $hint_mat_qbadv3_randomisation_006_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-006
    ('mat-qbadv3-randomisation-006', $hint_mat_qbadv3_randomisation_006_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-007
    ('mat-qbadv3-randomisation-007', $hint_mat_qbadv3_randomisation_007_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-007
    ('mat-qbadv3-randomisation-007', $hint_mat_qbadv3_randomisation_007_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-randomisation-008
    ('mat-qbadv3-randomisation-008', $hint_mat_qbadv3_randomisation_008_1$Identify the exact statistical object or assumption in **Randomisation** before calculating or interpreting anything.$hint_mat_qbadv3_randomisation_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-randomisation-008
    ('mat-qbadv3-randomisation-008', $hint_mat_qbadv3_randomisation_008_2$Use this governing principle: Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.$hint_mat_qbadv3_randomisation_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', $hint_mat_qbadv3_blocking_001_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', $hint_mat_qbadv3_blocking_001_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-002
    ('mat-qbadv3-blocking-002', $hint_mat_qbadv3_blocking_002_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-002
    ('mat-qbadv3-blocking-002', $hint_mat_qbadv3_blocking_002_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-003
    ('mat-qbadv3-blocking-003', $hint_mat_qbadv3_blocking_003_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-003
    ('mat-qbadv3-blocking-003', $hint_mat_qbadv3_blocking_003_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-004
    ('mat-qbadv3-blocking-004', $hint_mat_qbadv3_blocking_004_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-004
    ('mat-qbadv3-blocking-004', $hint_mat_qbadv3_blocking_004_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-005
    ('mat-qbadv3-blocking-005', $hint_mat_qbadv3_blocking_005_1$Start from the defining equation/model for **Blocking** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_blocking_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-005
    ('mat-qbadv3-blocking-005', $hint_mat_qbadv3_blocking_005_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-006
    ('mat-qbadv3-blocking-006', $hint_mat_qbadv3_blocking_006_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-006
    ('mat-qbadv3-blocking-006', $hint_mat_qbadv3_blocking_006_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-007
    ('mat-qbadv3-blocking-007', $hint_mat_qbadv3_blocking_007_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-007
    ('mat-qbadv3-blocking-007', $hint_mat_qbadv3_blocking_007_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-blocking-008
    ('mat-qbadv3-blocking-008', $hint_mat_qbadv3_blocking_008_1$Identify the exact statistical object or assumption in **Blocking** before calculating or interpreting anything.$hint_mat_qbadv3_blocking_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-blocking-008
    ('mat-qbadv3-blocking-008', $hint_mat_qbadv3_blocking_008_2$Use this governing principle: Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.$hint_mat_qbadv3_blocking_008_2$, 2, 20)
)
insert into public.academic_question_hints (question_id, hint_text, hint_level, sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order from hints h
join public.academic_questions q on q.slug=h.question_slug
on conflict (question_id, sort_order) do nothing;

-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-001
    ('mat-qbadv3-anova-f-statistic-001', $final_mat_qbadv3_anova_f_statistic_001$B$final_mat_qbadv3_anova_f_statistic_001$, $solution_mat_qbadv3_anova_f_statistic_001$The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$solution_mat_qbadv3_anova_f_statistic_001$, $marking_mat_qbadv3_anova_f_statistic_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_anova_f_statistic_001$, $errors_mat_qbadv3_anova_f_statistic_001$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_001$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-002
    ('mat-qbadv3-anova-f-statistic-002', $final_mat_qbadv3_anova_f_statistic_002$The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$final_mat_qbadv3_anova_f_statistic_002$, $solution_mat_qbadv3_anova_f_statistic_002$The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$solution_mat_qbadv3_anova_f_statistic_002$, $marking_mat_qbadv3_anova_f_statistic_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_anova_f_statistic_002$, $errors_mat_qbadv3_anova_f_statistic_002$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_002$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-003
    ('mat-qbadv3-anova-f-statistic-003', $final_mat_qbadv3_anova_f_statistic_003$MS_between=24/2=12; MS_within=60/15=4; F=12/4=3.$final_mat_qbadv3_anova_f_statistic_003$, $solution_mat_qbadv3_anova_f_statistic_003$MS_between=24/2=12; MS_within=60/15=4; F=12/4=3.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_anova_f_statistic_003$, $marking_mat_qbadv3_anova_f_statistic_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_anova_f_statistic_003$, $errors_mat_qbadv3_anova_f_statistic_003$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_003$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-004
    ('mat-qbadv3-anova-f-statistic-004', $final_mat_qbadv3_anova_f_statistic_004$The omnibus null is rejected, but it does not specify contrasts. Planned contrasts or multiplicity-adjusted post-hoc comparisons are required, with effect estimates and uncertainty.$final_mat_qbadv3_anova_f_statistic_004$, $solution_mat_qbadv3_anova_f_statistic_004$The omnibus null is rejected, but it does not specify contrasts. Planned contrasts or multiplicity-adjusted post-hoc comparisons are required, with effect estimates and uncertainty.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_anova_f_statistic_004$, $marking_mat_qbadv3_anova_f_statistic_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_anova_f_statistic_004$, $errors_mat_qbadv3_anova_f_statistic_004$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_004$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-005
    ('mat-qbadv3-anova-f-statistic-005', $final_mat_qbadv3_anova_f_statistic_005$Expanding squares yields between, within and twice the cross-product. Within each group Σ_i(y_ij-ybar_j)=0, so the cross-term sums to zero. Hence total corrected sum of squares decomposes exactly.$final_mat_qbadv3_anova_f_statistic_005$, $solution_mat_qbadv3_anova_f_statistic_005$Expanding squares yields between, within and twice the cross-product. Within each group Σ_i(y_ij-ybar_j)=0, so the cross-term sums to zero. Hence total corrected sum of squares decomposes exactly.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_anova_f_statistic_005$, $marking_mat_qbadv3_anova_f_statistic_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_anova_f_statistic_005$, $errors_mat_qbadv3_anova_f_statistic_005$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_005$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-006
    ('mat-qbadv3-anova-f-statistic-006', $final_mat_qbadv3_anova_f_statistic_006$R aov/lm and one-way diagnostics; oneway.test(...,var.equal=FALSE) for Welch. Python statsmodels OLS/anova_lm and appropriate Welch implementations. Report effect sizes and contrasts, not only p-value.$final_mat_qbadv3_anova_f_statistic_006$, $solution_mat_qbadv3_anova_f_statistic_006$R aov/lm and one-way diagnostics; oneway.test(...,var.equal=FALSE) for Welch. Python statsmodels OLS/anova_lm and appropriate Welch implementations. Report effect sizes and contrasts, not only p-value.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_anova_f_statistic_006$, $marking_mat_qbadv3_anova_f_statistic_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_anova_f_statistic_006$, $errors_mat_qbadv3_anova_f_statistic_006$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_006$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-007
    ('mat-qbadv3-anova-f-statistic-007', $final_mat_qbadv3_anova_f_statistic_007$Classical F calibration can be sensitive, especially when small groups have large variances. Welch ANOVA relaxes equal variance. Robust/model-based alternatives should match the design.$final_mat_qbadv3_anova_f_statistic_007$, $solution_mat_qbadv3_anova_f_statistic_007$Classical F calibration can be sensitive, especially when small groups have large variances. Welch ANOVA relaxes equal variance. Robust/model-based alternatives should match the design.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_anova_f_statistic_007$, $marking_mat_qbadv3_anova_f_statistic_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_anova_f_statistic_007$, $errors_mat_qbadv3_anova_f_statistic_007$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_007$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-008
    ('mat-qbadv3-anova-f-statistic-008', $final_mat_qbadv3_anova_f_statistic_008$Indicator-coded group means form a regression design. The F statistic compares reduction in RSS from adding group columns against residual variance. Under Gaussian spherical errors, orthogonal quadratic forms yield an exact F distribution.$final_mat_qbadv3_anova_f_statistic_008$, $solution_mat_qbadv3_anova_f_statistic_008$Indicator-coded group means form a regression design. The F statistic compares reduction in RSS from adding group columns against residual variance. Under Gaussian spherical errors, orthogonal quadratic forms yield an exact F distribution.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_anova_f_statistic_008$, $marking_mat_qbadv3_anova_f_statistic_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_anova_f_statistic_008$, $errors_mat_qbadv3_anova_f_statistic_008$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_008$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-009
    ('mat-qbadv3-anova-f-statistic-009', $final_mat_qbadv3_anova_f_statistic_009$### Topic

Pre-specified contrasts test scientifically meaningful linear combinations of group means and can be more powerful/interpretable than all-pairs comparisons.

### Connection to ANOVA F-statistic

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Interpretation boundary

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$final_mat_qbadv3_anova_f_statistic_009$, $solution_mat_qbadv3_anova_f_statistic_009$### Topic

Pre-specified contrasts test scientifically meaningful linear combinations of group means and can be more powerful/interpretable than all-pairs comparisons.

### Connection to ANOVA F-statistic

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Interpretation boundary

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$solution_mat_qbadv3_anova_f_statistic_009$, $marking_mat_qbadv3_anova_f_statistic_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_anova_f_statistic_009$, $errors_mat_qbadv3_anova_f_statistic_009$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_009$),
-- QBADV3_SOLUTION mat-qbadv3-anova-f-statistic-010
    ('mat-qbadv3-anova-f-statistic-010', $final_mat_qbadv3_anova_f_statistic_010$### Topic

η² and partial η² quantify proportions of sums of squares but are design/model dependent; confidence intervals and raw-scale contrasts remain important.

### Connection to ANOVA F-statistic

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Interpretation boundary

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$final_mat_qbadv3_anova_f_statistic_010$, $solution_mat_qbadv3_anova_f_statistic_010$### Topic

η² and partial η² quantify proportions of sums of squares but are design/model dependent; confidence intervals and raw-scale contrasts remain important.

### Connection to ANOVA F-statistic

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Interpretation boundary

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.

### Statistical interpretation

The one-way ANOVA F statistic compares between-group mean-square variation with within-group residual mean-square variation under a null of equal group means and specified error assumptions.

### Boundary of the conclusion

A significant F test is an omnibus result: it does not identify which groups differ, and equal means do not imply identical distributions.$solution_mat_qbadv3_anova_f_statistic_010$, $marking_mat_qbadv3_anova_f_statistic_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_anova_f_statistic_010$, $errors_mat_qbadv3_anova_f_statistic_010$Interpreting omnibus rejection as pairwise conclusions; treating normality of raw data as sole assumption; ignoring variance imbalance; post-hoc testing without multiplicity control. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_anova_f_statistic_010$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-001
    ('mat-qbadv3-randomisation-001', $final_mat_qbadv3_randomisation_001$B$final_mat_qbadv3_randomisation_001$, $solution_mat_qbadv3_randomisation_001$Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.$solution_mat_qbadv3_randomisation_001$, $marking_mat_qbadv3_randomisation_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_randomisation_001$, $errors_mat_qbadv3_randomisation_001$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_001$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-002
    ('mat-qbadv3-randomisation-002', $final_mat_qbadv3_randomisation_002$Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.$final_mat_qbadv3_randomisation_002$, $solution_mat_qbadv3_randomisation_002$Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.$solution_mat_qbadv3_randomisation_002$, $marking_mat_qbadv3_randomisation_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_randomisation_002$, $errors_mat_qbadv3_randomisation_002$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_002$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-003
    ('mat-qbadv3-randomisation-003', $final_mat_qbadv3_randomisation_003$The number is C(20,10)=184756. Randomisation tests can compare the observed statistic with its distribution over such assignments (or a Monte Carlo sample of them).$final_mat_qbadv3_randomisation_003$, $solution_mat_qbadv3_randomisation_003$The number is C(20,10)=184756. Randomisation tests can compare the observed statistic with its distribution over such assignments (or a Monte Carlo sample of them).

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_randomisation_003$, $marking_mat_qbadv3_randomisation_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_randomisation_003$, $errors_mat_qbadv3_randomisation_003$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_003$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-004
    ('mat-qbadv3-randomisation-004', $final_mat_qbadv3_randomisation_004$No. Chance imbalances are expected across many baseline variables. Audit the actual assignment procedure rather than using significance tests of baseline balance. Adjustment for prognostic variables can improve precision if pre-specified.$final_mat_qbadv3_randomisation_004$, $solution_mat_qbadv3_randomisation_004$No. Chance imbalances are expected across many baseline variables. Audit the actual assignment procedure rather than using significance tests of baseline balance. Adjustment for prognostic variables can improve precision if pre-specified.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_randomisation_004$, $marking_mat_qbadv3_randomisation_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_randomisation_004$, $errors_mat_qbadv3_randomisation_004$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_004$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-005
    ('mat-qbadv3-randomisation-005', $final_mat_qbadv3_randomisation_005$Under the sharp null, every participant’s outcome would be unchanged under either assignment, so all potential outcomes are known from observed outcomes. The only randomness is the assignment mechanism, allowing exact recalculation of the statistic over permissible assignments.$final_mat_qbadv3_randomisation_005$, $solution_mat_qbadv3_randomisation_005$Under the sharp null, every participant’s outcome would be unchanged under either assignment, so all potential outcomes are known from observed outcomes. The only randomness is the assignment mechanism, allowing exact recalculation of the statistic over permissible assignments.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_randomisation_005$, $marking_mat_qbadv3_randomisation_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_randomisation_005$, $errors_mat_qbadv3_randomisation_005$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_005$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-006
    ('mat-qbadv3-randomisation-006', $final_mat_qbadv3_randomisation_006$Generate allocation using a controlled random mechanism, store the seed/audit trail in restricted protocol files, and separate concealment from later reproducibility. Publicly exposing future allocations would compromise allocation concealment.$final_mat_qbadv3_randomisation_006$, $solution_mat_qbadv3_randomisation_006$Generate allocation using a controlled random mechanism, store the seed/audit trail in restricted protocol files, and separate concealment from later reproducibility. Publicly exposing future allocations would compromise allocation concealment.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_randomisation_006$, $marking_mat_qbadv3_randomisation_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_randomisation_006$, $errors_mat_qbadv3_randomisation_006$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_006$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-007
    ('mat-qbadv3-randomisation-007', $final_mat_qbadv3_randomisation_007$That creates a restricted randomisation mechanism different from simple randomisation. If such rerandomisation is planned, inference should respect the actual design; post hoc balance chasing can distort operating characteristics.$final_mat_qbadv3_randomisation_007$, $solution_mat_qbadv3_randomisation_007$That creates a restricted randomisation mechanism different from simple randomisation. If such rerandomisation is planned, inference should respect the actual design; post hoc balance chasing can distort operating characteristics.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_randomisation_007$, $marking_mat_qbadv3_randomisation_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_randomisation_007$, $errors_mat_qbadv3_randomisation_007$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_007$),
-- QBADV3_SOLUTION mat-qbadv3-randomisation-008
    ('mat-qbadv3-randomisation-008', $final_mat_qbadv3_randomisation_008$These designs use baseline information to improve balance or efficiency while retaining a stochastic assignment component. Their valid inference may need to respect strata/adaptive mechanism, especially in small samples.$final_mat_qbadv3_randomisation_008$, $solution_mat_qbadv3_randomisation_008$These designs use baseline information to improve balance or efficiency while retaining a stochastic assignment component. Their valid inference may need to respect strata/adaptive mechanism, especially in small samples.

### Statistical interpretation

Randomisation assigns interventions using a known chance mechanism, creating treatment groups comparable in expectation and enabling design-based causal inference and randomisation tests.

### Boundary of the conclusion

Randomisation does not guarantee perfect balance in one realised sample, nor does it fix attrition, nonadherence or measurement bias after assignment.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_randomisation_008$, $marking_mat_qbadv3_randomisation_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_randomisation_008$, $errors_mat_qbadv3_randomisation_008$Expecting exact balance; baseline significance testing as proof of failure; ignoring concealment; analysing a design different from the assignment mechanism. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_randomisation_008$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-001
    ('mat-qbadv3-blocking-001', $final_mat_qbadv3_blocking_001$B$final_mat_qbadv3_blocking_001$, $solution_mat_qbadv3_blocking_001$Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.$solution_mat_qbadv3_blocking_001$, $marking_mat_qbadv3_blocking_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_blocking_001$, $errors_mat_qbadv3_blocking_001$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_001$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-002
    ('mat-qbadv3-blocking-002', $final_mat_qbadv3_blocking_002$Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.$final_mat_qbadv3_blocking_002$, $solution_mat_qbadv3_blocking_002$Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.$solution_mat_qbadv3_blocking_002$, $marking_mat_qbadv3_blocking_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_blocking_002$, $errors_mat_qbadv3_blocking_002$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_002$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-003
    ('mat-qbadv3-blocking-003', $final_mat_qbadv3_blocking_003$The treatment contrast uses within-block differences, whose noise scale is 4 rather than 10. Smaller residual variance yields smaller SE and greater power for the same number of blocks.$final_mat_qbadv3_blocking_003$, $solution_mat_qbadv3_blocking_003$The treatment contrast uses within-block differences, whose noise scale is 4 rather than 10. Smaller residual variance yields smaller SE and greater power for the same number of blocks.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_blocking_003$, $marking_mat_qbadv3_blocking_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_blocking_003$, $errors_mat_qbadv3_blocking_003$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_003$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-004
    ('mat-qbadv3-blocking-004', $final_mat_qbadv3_blocking_004$Not necessarily under randomisation, but ignoring strongly prognostic blocking factors can lose precision and may misalign standard errors with the randomisation design. Small-sample/design-based recommendations often adjust for blocking factors.$final_mat_qbadv3_blocking_004$, $solution_mat_qbadv3_blocking_004$Not necessarily under randomisation, but ignoring strongly prognostic blocking factors can lose precision and may misalign standard errors with the randomisation design. Small-sample/design-based recommendations often adjust for blocking factors.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_blocking_004$, $marking_mat_qbadv3_blocking_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_blocking_004$, $errors_mat_qbadv3_blocking_004$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_004$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-005
    ('mat-qbadv3-blocking-005', $final_mat_qbadv3_blocking_005$In a balanced complete block, treatment and block columns are orthogonal after constraints/centering, so variation due to block means can be removed without confounding treatment contrasts. Residual variation is then within block after accounting for both.$final_mat_qbadv3_blocking_005$, $solution_mat_qbadv3_blocking_005$In a balanced complete block, treatment and block columns are orthogonal after constraints/centering, so variation due to block means can be removed without confounding treatment contrasts. Residual variation is then within block after accounting for both.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_blocking_005$, $marking_mat_qbadv3_blocking_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_blocking_005$, $errors_mat_qbadv3_blocking_005$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_005$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-006
    ('mat-qbadv3-blocking-006', $final_mat_qbadv3_blocking_006$Fit y ~ treatment + block in R or statsmodels categorical block indicators. For matched pairs, analyse pair differences or include pair/block effects as appropriate.$final_mat_qbadv3_blocking_006$, $solution_mat_qbadv3_blocking_006$Fit y ~ treatment + block in R or statsmodels categorical block indicators. For matched pairs, analyse pair differences or include pair/block effects as appropriate.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_blocking_006$, $marking_mat_qbadv3_blocking_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_blocking_006$, $errors_mat_qbadv3_blocking_006$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_006$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-007
    ('mat-qbadv3-blocking-007', $final_mat_qbadv3_blocking_007$Fine stratification can create sparse/incomplete blocks and operational complexity. Use a limited set of strong prognostic variables or methods such as minimisation/covariate adjustment.$final_mat_qbadv3_blocking_007$, $solution_mat_qbadv3_blocking_007$Fine stratification can create sparse/incomplete blocks and operational complexity. Use a limited set of strong prognostic variables or methods such as minimisation/covariate adjustment.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_blocking_007$, $marking_mat_qbadv3_blocking_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_blocking_007$, $errors_mat_qbadv3_blocking_007$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_007$),
-- QBADV3_SOLUTION mat-qbadv3-blocking-008
    ('mat-qbadv3-blocking-008', $final_mat_qbadv3_blocking_008$Experimental blocking controls nuisance heterogeneity in treatment allocation/analysis. Blocked CV keeps dependent/structured observations together to prevent leakage. Both respect structure, but their inferential roles differ.$final_mat_qbadv3_blocking_008$, $solution_mat_qbadv3_blocking_008$Experimental blocking controls nuisance heterogeneity in treatment allocation/analysis. Blocked CV keeps dependent/structured observations together to prevent leakage. Both respect structure, but their inferential roles differ.

### Statistical interpretation

Blocking groups experimental units by prognostic characteristics and randomises treatments within blocks, aiming to remove block-to-block variability from treatment comparisons.

### Boundary of the conclusion

Blocking improves precision when the blocking variable predicts outcome; poor or excessive blocking can complicate design and does not itself eliminate confounding in observational data.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_blocking_008$, $marking_mat_qbadv3_blocking_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_blocking_008$, $errors_mat_qbadv3_blocking_008$Confusing blocking with observational adjustment; too many sparse blocks; ignoring block in analysis; assuming blocking always helps. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_blocking_008$)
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
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    );
  select count(*) into v_concepts from public.academic_question_concepts aqc
  join public.academic_questions q on q.id=aqc.question_id
  join public.academic_concepts c on c.id=aqc.concept_id
  where aqc.is_primary and q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    );
  select count(*) into v_objectives from public.academic_question_objectives aqo
  join public.academic_questions q on q.id=aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    );
  select count(*) into v_options from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    );
  select count(*) into v_hints from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    );
  select count(*) into v_solutions from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    );
  select count(*) into v_bad_mcq from (
    select q.id from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
    join public.academic_concepts c on c.id=aqc.concept_id
    left join public.academic_question_options o on o.question_id=q.id
    where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    ) and q.question_type='multiple_choice'
    group by q.id having count(o.id)<>4 or count(o.id) filter (where o.is_correct)<>1
  ) bad;
  select count(*) into v_not_ready from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'anova-f-statistic' or c.name = 'ANOVA F-statistic')
      or (c.slug = 'randomisation' or c.name = 'Randomisation')
      or (c.slug = 'blocking' or c.name = 'Blocking')
    ) and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_questions <> 26 then raise exception 'MAT Advanced QB v3 ANOVA & Experimental Design: expected 26 questions, found %',v_questions; end if;
  if v_concepts <> 26 then raise exception 'MAT Advanced QB v3 ANOVA & Experimental Design: expected 26 concept mappings, found %',v_concepts; end if;
  if v_objectives <> 26 then raise exception 'MAT Advanced QB v3 ANOVA & Experimental Design: expected 26 objective mappings, found %',v_objectives; end if;
  if v_options <> 12 then raise exception 'MAT Advanced QB v3 ANOVA & Experimental Design: expected 12 options, found %',v_options; end if;
  if v_hints <> 52 then raise exception 'MAT Advanced QB v3 ANOVA & Experimental Design: expected 52 hints, found %',v_hints; end if;
  if v_solutions <> 26 then raise exception 'MAT Advanced QB v3 ANOVA & Experimental Design: expected 26 solutions, found %',v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT Advanced QB v3: % malformed MCQs',v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT Advanced QB v3: % questions fail existing quality gate',v_not_ready; end if;
end
$verify$;

commit;
