begin;

-- MAT ADVANCED QUESTION BANK V3 — STATISTICAL PRACTICE & REPRODUCIBILITY
-- Adds new draft questions only. Existing questions, objectives and earlier QB v3 rows are preserved.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Statistical vs Practical Significance (statistical-vs-practical-significance) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Statistical vs Practical Significance (statistical-vs-practical-significance)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Reproducible Analysis Workflow (reproducible-analysis-workflow) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Reproducible Analysis Workflow (reproducible-analysis-workflow)'; end if;

end
$preflight$;

-- QUESTIONS
insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-001
  ('mat-qbadv3-statistical-vs-practical-significance-001', $title_mat_qbadv3_statistical_vs_practical_significance_001$Statistical vs Practical Significance · Misconception check$title_mat_qbadv3_statistical_vs_practical_significance_001$, $prompt_mat_qbadv3_statistical_vs_practical_significance_001$**Statistical vs Practical Significance** — Which conclusion is defensible when estimate=1.8, 95% CI [1.1,2.5], p<.001 and the pre-specified minimum important effect is 5?$prompt_mat_qbadv3_statistical_vs_practical_significance_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_001$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-002
  ('mat-qbadv3-statistical-vs-practical-significance-002', $title_mat_qbadv3_statistical_vs_practical_significance_002$Statistical vs Practical Significance · Conceptual distinction$title_mat_qbadv3_statistical_vs_practical_significance_002$, $prompt_mat_qbadv3_statistical_vs_practical_significance_002$**Statistical vs Practical Significance** — Explain the central meaning of **Statistical vs Practical Significance** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_statistical_vs_practical_significance_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_002$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-003
  ('mat-qbadv3-statistical-vs-practical-significance-003', $title_mat_qbadv3_statistical_vs_practical_significance_003$Statistical vs Practical Significance · Applied problem$title_mat_qbadv3_statistical_vs_practical_significance_003$, $prompt_mat_qbadv3_statistical_vs_practical_significance_003$**Statistical vs Practical Significance** — Estimate=6 with 95% CI [-1,13], importance threshold 5. Interpret.$prompt_mat_qbadv3_statistical_vs_practical_significance_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_003$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-004
  ('mat-qbadv3-statistical-vs-practical-significance-004', $title_mat_qbadv3_statistical_vs_practical_significance_004$Statistical vs Practical Significance · Diagnose the analysis$title_mat_qbadv3_statistical_vs_practical_significance_004$, $prompt_mat_qbadv3_statistical_vs_practical_significance_004$**Statistical vs Practical Significance** — A dataset of 10 million users gives p<10^-12 for a mean difference of 0.02 points on a 100-point scale. Evaluate.$prompt_mat_qbadv3_statistical_vs_practical_significance_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_004$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-005
  ('mat-qbadv3-statistical-vs-practical-significance-005', $title_mat_qbadv3_statistical_vs_practical_significance_005$Statistical vs Practical Significance · Derivation and justification$title_mat_qbadv3_statistical_vs_practical_significance_005$, $prompt_mat_qbadv3_statistical_vs_practical_significance_005$**Statistical vs Practical Significance** — Explain confidence-interval classification relative to both zero and a minimum important difference Δ.$prompt_mat_qbadv3_statistical_vs_practical_significance_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_005$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-006
  ('mat-qbadv3-statistical-vs-practical-significance-006', $title_mat_qbadv3_statistical_vs_practical_significance_006$Statistical vs Practical Significance · Code and computation$title_mat_qbadv3_statistical_vs_practical_significance_006$, $prompt_mat_qbadv3_statistical_vs_practical_significance_006$**Statistical vs Practical Significance** — Give code/pseudocode to add a minimum-important-effect reference band to a coefficient/forest plot.$prompt_mat_qbadv3_statistical_vs_practical_significance_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_006$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-007
  ('mat-qbadv3-statistical-vs-practical-significance-007', $title_mat_qbadv3_statistical_vs_practical_significance_007$Statistical vs Practical Significance · Critical evaluation$title_mat_qbadv3_statistical_vs_practical_significance_007$, $prompt_mat_qbadv3_statistical_vs_practical_significance_007$**Statistical vs Practical Significance** — Compare superiority, equivalence and non-inferiority questions.$prompt_mat_qbadv3_statistical_vs_practical_significance_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_007$),
-- QBADV3_QUESTION mat-qbadv3-statistical-vs-practical-significance-008
  ('mat-qbadv3-statistical-vs-practical-significance-008', $title_mat_qbadv3_statistical_vs_practical_significance_008$Statistical vs Practical Significance · MSc/research extension$title_mat_qbadv3_statistical_vs_practical_significance_008$, $prompt_mat_qbadv3_statistical_vs_practical_significance_008$**Statistical vs Practical Significance** — Explain expected utility/value-of-information as formal frameworks for practical significance.$prompt_mat_qbadv3_statistical_vs_practical_significance_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_statistical_vs_practical_significance_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_statistical_vs_practical_significance_008$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-001
  ('mat-qbadv3-reproducible-analysis-workflow-001', $title_mat_qbadv3_reproducible_analysis_workflow_001$Reproducible Analysis Workflow · Misconception check$title_mat_qbadv3_reproducible_analysis_workflow_001$, $prompt_mat_qbadv3_reproducible_analysis_workflow_001$**Reproducible Analysis Workflow** — Which practice best supports reproducibility?$prompt_mat_qbadv3_reproducible_analysis_workflow_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_001$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-002
  ('mat-qbadv3-reproducible-analysis-workflow-002', $title_mat_qbadv3_reproducible_analysis_workflow_002$Reproducible Analysis Workflow · Conceptual distinction$title_mat_qbadv3_reproducible_analysis_workflow_002$, $prompt_mat_qbadv3_reproducible_analysis_workflow_002$**Reproducible Analysis Workflow** — Explain the central meaning of **Reproducible Analysis Workflow** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_reproducible_analysis_workflow_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_002$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-003
  ('mat-qbadv3-reproducible-analysis-workflow-003', $title_mat_qbadv3_reproducible_analysis_workflow_003$Reproducible Analysis Workflow · Applied problem$title_mat_qbadv3_reproducible_analysis_workflow_003$, $prompt_mat_qbadv3_reproducible_analysis_workflow_003$**Reproducible Analysis Workflow** — A report table differs from the current model object because it was pasted manually two weeks ago. Identify the failure and remedy.$prompt_mat_qbadv3_reproducible_analysis_workflow_003$, 'interpretation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_003$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-004
  ('mat-qbadv3-reproducible-analysis-workflow-004', $title_mat_qbadv3_reproducible_analysis_workflow_004$Reproducible Analysis Workflow · Diagnose the analysis$title_mat_qbadv3_reproducible_analysis_workflow_004$, $prompt_mat_qbadv3_reproducible_analysis_workflow_004$**Reproducible Analysis Workflow** — An analysis downloads “latest” API data every run with no snapshot or extraction date. Diagnose.$prompt_mat_qbadv3_reproducible_analysis_workflow_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_004$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-005
  ('mat-qbadv3-reproducible-analysis-workflow-005', $title_mat_qbadv3_reproducible_analysis_workflow_005$Reproducible Analysis Workflow · Derivation and justification$title_mat_qbadv3_reproducible_analysis_workflow_005$, $prompt_mat_qbadv3_reproducible_analysis_workflow_005$**Reproducible Analysis Workflow** — Formalise a simple DAG D0→D1→M→R and explain why changing D0 must invalidate all downstream nodes.$prompt_mat_qbadv3_reproducible_analysis_workflow_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_005$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-006
  ('mat-qbadv3-reproducible-analysis-workflow-006', $title_mat_qbadv3_reproducible_analysis_workflow_006$Reproducible Analysis Workflow · Code and computation$title_mat_qbadv3_reproducible_analysis_workflow_006$, $prompt_mat_qbadv3_reproducible_analysis_workflow_006$**Reproducible Analysis Workflow** — Give a concrete R or Python project structure using dependency/environment locking and automated tests.$prompt_mat_qbadv3_reproducible_analysis_workflow_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_006$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-007
  ('mat-qbadv3-reproducible-analysis-workflow-007', $title_mat_qbadv3_reproducible_analysis_workflow_007$Reproducible Analysis Workflow · Critical evaluation$title_mat_qbadv3_reproducible_analysis_workflow_007$, $prompt_mat_qbadv3_reproducible_analysis_workflow_007$**Reproducible Analysis Workflow** — Evaluate “Docker makes an analysis reproducible, so documentation and tests are optional.”$prompt_mat_qbadv3_reproducible_analysis_workflow_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_007$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-008
  ('mat-qbadv3-reproducible-analysis-workflow-008', $title_mat_qbadv3_reproducible_analysis_workflow_008$Reproducible Analysis Workflow · MSc/research extension$title_mat_qbadv3_reproducible_analysis_workflow_008$, $prompt_mat_qbadv3_reproducible_analysis_workflow_008$**Reproducible Analysis Workflow** — Explain cryptographic checksums, provenance graphs and continuous integration in long-lived statistical projects.$prompt_mat_qbadv3_reproducible_analysis_workflow_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_008$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-009
  ('mat-qbadv3-reproducible-analysis-workflow-009', $title_mat_qbadv3_reproducible_analysis_workflow_009$Reproducible Analysis Workflow · Advanced topic · sensitive data$title_mat_qbadv3_reproducible_analysis_workflow_009$, $prompt_mat_qbadv3_reproducible_analysis_workflow_009$**Reproducible Analysis Workflow** — Advanced integration: explain **sensitive data** in the context of **Reproducible Analysis Workflow**. Give the governing mathematical/statistical idea, state the assumptions, and explain one failure mode.$prompt_mat_qbadv3_reproducible_analysis_workflow_009$, 'extended_response', 4, 'analyse', 16, 10, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_009$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_009$),
-- QBADV3_QUESTION mat-qbadv3-reproducible-analysis-workflow-010
  ('mat-qbadv3-reproducible-analysis-workflow-010', $title_mat_qbadv3_reproducible_analysis_workflow_010$Reproducible Analysis Workflow · Advanced topic · notebook state$title_mat_qbadv3_reproducible_analysis_workflow_010$, $prompt_mat_qbadv3_reproducible_analysis_workflow_010$**Reproducible Analysis Workflow** — Methods decision: a researcher is using **Reproducible Analysis Workflow**. Explain how **notebook state** should change the analysis, interpretation or diagnostic workflow, and justify your recommendation.$prompt_mat_qbadv3_reproducible_analysis_workflow_010$, 'extended_response', 5, 'evaluate', 20, 12, 'draft', $source_mat_qbadv3_reproducible_analysis_workflow_010$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_reproducible_analysis_workflow_010$)
on conflict (slug) do nothing;

-- PRIMARY CONCEPT MAPPINGS
with mappings(question_slug, concept_slug, concept_name) as (
  values
    ('mat-qbadv3-statistical-vs-practical-significance-001', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-002', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-003', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-004', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-005', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-006', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-007', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-statistical-vs-practical-significance-008', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance'),
    ('mat-qbadv3-reproducible-analysis-workflow-001', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-002', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-003', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-004', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-005', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-006', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-007', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-008', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-009', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow'),
    ('mat-qbadv3-reproducible-analysis-workflow-010', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow')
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
    ('mat-qbadv3-statistical-vs-practical-significance-001', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'understand'),
    ('mat-qbadv3-statistical-vs-practical-significance-002', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'understand'),
    ('mat-qbadv3-statistical-vs-practical-significance-003', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'apply'),
    ('mat-qbadv3-statistical-vs-practical-significance-004', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'analyse'),
    ('mat-qbadv3-statistical-vs-practical-significance-005', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'analyse'),
    ('mat-qbadv3-statistical-vs-practical-significance-006', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'apply'),
    ('mat-qbadv3-statistical-vs-practical-significance-007', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'evaluate'),
    ('mat-qbadv3-statistical-vs-practical-significance-008', 'statistical-vs-practical-significance', 'Statistical vs Practical Significance', 'evaluate'),
    ('mat-qbadv3-reproducible-analysis-workflow-001', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'understand'),
    ('mat-qbadv3-reproducible-analysis-workflow-002', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'understand'),
    ('mat-qbadv3-reproducible-analysis-workflow-003', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'apply'),
    ('mat-qbadv3-reproducible-analysis-workflow-004', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'analyse'),
    ('mat-qbadv3-reproducible-analysis-workflow-005', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'analyse'),
    ('mat-qbadv3-reproducible-analysis-workflow-006', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'apply'),
    ('mat-qbadv3-reproducible-analysis-workflow-007', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'evaluate'),
    ('mat-qbadv3-reproducible-analysis-workflow-008', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'evaluate'),
    ('mat-qbadv3-reproducible-analysis-workflow-009', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'analyse'),
    ('mat-qbadv3-reproducible-analysis-workflow-010', 'reproducible-analysis-workflow', 'Reproducible Analysis Workflow', 'evaluate')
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
-- QBADV3_OPTION mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', 'A', $opt_mat_qbadv3_statistical_vs_practical_significance_001_A$The intervention is practically important because p<.001.$opt_mat_qbadv3_statistical_vs_practical_significance_001_A$, false, $opexp_mat_qbadv3_statistical_vs_practical_significance_001_A$Incorrect. A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$opexp_mat_qbadv3_statistical_vs_practical_significance_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', 'B', $opt_mat_qbadv3_statistical_vs_practical_significance_001_B$The effect is statistically detectable but the whole CI is below the importance threshold.$opt_mat_qbadv3_statistical_vs_practical_significance_001_B$, true, $opexp_mat_qbadv3_statistical_vs_practical_significance_001_B$Correct. Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$opexp_mat_qbadv3_statistical_vs_practical_significance_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', 'C', $opt_mat_qbadv3_statistical_vs_practical_significance_001_C$The null has probability <.001.$opt_mat_qbadv3_statistical_vs_practical_significance_001_C$, false, $opexp_mat_qbadv3_statistical_vs_practical_significance_001_C$Incorrect. A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$opexp_mat_qbadv3_statistical_vs_practical_significance_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', 'D', $opt_mat_qbadv3_statistical_vs_practical_significance_001_D$The effect is equivalent to 5.$opt_mat_qbadv3_statistical_vs_practical_significance_001_D$, false, $opexp_mat_qbadv3_statistical_vs_practical_significance_001_D$Incorrect. A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$opexp_mat_qbadv3_statistical_vs_practical_significance_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', 'A', $opt_mat_qbadv3_reproducible_analysis_workflow_001_A$Manually editing the final CSV and documenting it from memory.$opt_mat_qbadv3_reproducible_analysis_workflow_001_A$, false, $opexp_mat_qbadv3_reproducible_analysis_workflow_001_A$Incorrect. Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$opexp_mat_qbadv3_reproducible_analysis_workflow_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', 'B', $opt_mat_qbadv3_reproducible_analysis_workflow_001_B$Keeping immutable raw data and generating derived data by version-controlled code.$opt_mat_qbadv3_reproducible_analysis_workflow_001_B$, true, $opexp_mat_qbadv3_reproducible_analysis_workflow_001_B$Correct. A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$opexp_mat_qbadv3_reproducible_analysis_workflow_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', 'C', $opt_mat_qbadv3_reproducible_analysis_workflow_001_C$Copy-pasting model coefficients into a report.$opt_mat_qbadv3_reproducible_analysis_workflow_001_C$, false, $opexp_mat_qbadv3_reproducible_analysis_workflow_001_C$Incorrect. Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$opexp_mat_qbadv3_reproducible_analysis_workflow_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', 'D', $opt_mat_qbadv3_reproducible_analysis_workflow_001_D$Relying on latest package versions every run.$opt_mat_qbadv3_reproducible_analysis_workflow_001_D$, false, $opexp_mat_qbadv3_reproducible_analysis_workflow_001_D$Incorrect. Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$opexp_mat_qbadv3_reproducible_analysis_workflow_001_D$, 40)
)
insert into public.academic_question_options (question_id, option_key, option_text, is_correct, explanation, sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order from options o
join public.academic_questions q on q.slug=o.question_slug
on conflict (question_id, option_key) do nothing;

-- PROGRESSIVE HINTS
with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', $hint_mat_qbadv3_statistical_vs_practical_significance_001_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', $hint_mat_qbadv3_statistical_vs_practical_significance_001_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-002
    ('mat-qbadv3-statistical-vs-practical-significance-002', $hint_mat_qbadv3_statistical_vs_practical_significance_002_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-002
    ('mat-qbadv3-statistical-vs-practical-significance-002', $hint_mat_qbadv3_statistical_vs_practical_significance_002_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-003
    ('mat-qbadv3-statistical-vs-practical-significance-003', $hint_mat_qbadv3_statistical_vs_practical_significance_003_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-003
    ('mat-qbadv3-statistical-vs-practical-significance-003', $hint_mat_qbadv3_statistical_vs_practical_significance_003_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-004
    ('mat-qbadv3-statistical-vs-practical-significance-004', $hint_mat_qbadv3_statistical_vs_practical_significance_004_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-004
    ('mat-qbadv3-statistical-vs-practical-significance-004', $hint_mat_qbadv3_statistical_vs_practical_significance_004_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-005
    ('mat-qbadv3-statistical-vs-practical-significance-005', $hint_mat_qbadv3_statistical_vs_practical_significance_005_1$Start from the defining equation/model for **Statistical vs Practical Significance** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_statistical_vs_practical_significance_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-005
    ('mat-qbadv3-statistical-vs-practical-significance-005', $hint_mat_qbadv3_statistical_vs_practical_significance_005_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-006
    ('mat-qbadv3-statistical-vs-practical-significance-006', $hint_mat_qbadv3_statistical_vs_practical_significance_006_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-006
    ('mat-qbadv3-statistical-vs-practical-significance-006', $hint_mat_qbadv3_statistical_vs_practical_significance_006_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-007
    ('mat-qbadv3-statistical-vs-practical-significance-007', $hint_mat_qbadv3_statistical_vs_practical_significance_007_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-007
    ('mat-qbadv3-statistical-vs-practical-significance-007', $hint_mat_qbadv3_statistical_vs_practical_significance_007_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-008
    ('mat-qbadv3-statistical-vs-practical-significance-008', $hint_mat_qbadv3_statistical_vs_practical_significance_008_1$Identify the exact statistical object or assumption in **Statistical vs Practical Significance** before calculating or interpreting anything.$hint_mat_qbadv3_statistical_vs_practical_significance_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-statistical-vs-practical-significance-008
    ('mat-qbadv3-statistical-vs-practical-significance-008', $hint_mat_qbadv3_statistical_vs_practical_significance_008_2$Use this governing principle: Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.$hint_mat_qbadv3_statistical_vs_practical_significance_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', $hint_mat_qbadv3_reproducible_analysis_workflow_001_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', $hint_mat_qbadv3_reproducible_analysis_workflow_001_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-002
    ('mat-qbadv3-reproducible-analysis-workflow-002', $hint_mat_qbadv3_reproducible_analysis_workflow_002_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-002
    ('mat-qbadv3-reproducible-analysis-workflow-002', $hint_mat_qbadv3_reproducible_analysis_workflow_002_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-003
    ('mat-qbadv3-reproducible-analysis-workflow-003', $hint_mat_qbadv3_reproducible_analysis_workflow_003_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-003
    ('mat-qbadv3-reproducible-analysis-workflow-003', $hint_mat_qbadv3_reproducible_analysis_workflow_003_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-004
    ('mat-qbadv3-reproducible-analysis-workflow-004', $hint_mat_qbadv3_reproducible_analysis_workflow_004_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-004
    ('mat-qbadv3-reproducible-analysis-workflow-004', $hint_mat_qbadv3_reproducible_analysis_workflow_004_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-005
    ('mat-qbadv3-reproducible-analysis-workflow-005', $hint_mat_qbadv3_reproducible_analysis_workflow_005_1$Start from the defining equation/model for **Reproducible Analysis Workflow** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_reproducible_analysis_workflow_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-005
    ('mat-qbadv3-reproducible-analysis-workflow-005', $hint_mat_qbadv3_reproducible_analysis_workflow_005_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-006
    ('mat-qbadv3-reproducible-analysis-workflow-006', $hint_mat_qbadv3_reproducible_analysis_workflow_006_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-006
    ('mat-qbadv3-reproducible-analysis-workflow-006', $hint_mat_qbadv3_reproducible_analysis_workflow_006_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-007
    ('mat-qbadv3-reproducible-analysis-workflow-007', $hint_mat_qbadv3_reproducible_analysis_workflow_007_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-007
    ('mat-qbadv3-reproducible-analysis-workflow-007', $hint_mat_qbadv3_reproducible_analysis_workflow_007_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-008
    ('mat-qbadv3-reproducible-analysis-workflow-008', $hint_mat_qbadv3_reproducible_analysis_workflow_008_1$Identify the exact statistical object or assumption in **Reproducible Analysis Workflow** before calculating or interpreting anything.$hint_mat_qbadv3_reproducible_analysis_workflow_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-008
    ('mat-qbadv3-reproducible-analysis-workflow-008', $hint_mat_qbadv3_reproducible_analysis_workflow_008_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-009
    ('mat-qbadv3-reproducible-analysis-workflow-009', $hint_mat_qbadv3_reproducible_analysis_workflow_009_1$Start from the defining equation/model for **Reproducible Analysis Workflow** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_reproducible_analysis_workflow_009_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-009
    ('mat-qbadv3-reproducible-analysis-workflow-009', $hint_mat_qbadv3_reproducible_analysis_workflow_009_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_009_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-010
    ('mat-qbadv3-reproducible-analysis-workflow-010', $hint_mat_qbadv3_reproducible_analysis_workflow_010_1$Start from the defining equation/model for **Reproducible Analysis Workflow** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_reproducible_analysis_workflow_010_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-reproducible-analysis-workflow-010
    ('mat-qbadv3-reproducible-analysis-workflow-010', $hint_mat_qbadv3_reproducible_analysis_workflow_010_2$Use this governing principle: A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.$hint_mat_qbadv3_reproducible_analysis_workflow_010_2$, 2, 20)
)
insert into public.academic_question_hints (question_id, hint_text, hint_level, sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order from hints h
join public.academic_questions q on q.slug=h.question_slug
on conflict (question_id, sort_order) do nothing;

-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-001
    ('mat-qbadv3-statistical-vs-practical-significance-001', $final_mat_qbadv3_statistical_vs_practical_significance_001$B$final_mat_qbadv3_statistical_vs_practical_significance_001$, $solution_mat_qbadv3_statistical_vs_practical_significance_001$Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$solution_mat_qbadv3_statistical_vs_practical_significance_001$, $marking_mat_qbadv3_statistical_vs_practical_significance_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_statistical_vs_practical_significance_001$, $errors_mat_qbadv3_statistical_vs_practical_significance_001$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_001$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-002
    ('mat-qbadv3-statistical-vs-practical-significance-002', $final_mat_qbadv3_statistical_vs_practical_significance_002$Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$final_mat_qbadv3_statistical_vs_practical_significance_002$, $solution_mat_qbadv3_statistical_vs_practical_significance_002$Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$solution_mat_qbadv3_statistical_vs_practical_significance_002$, $marking_mat_qbadv3_statistical_vs_practical_significance_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_statistical_vs_practical_significance_002$, $errors_mat_qbadv3_statistical_vs_practical_significance_002$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_002$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-003
    ('mat-qbadv3-statistical-vs-practical-significance-003', $final_mat_qbadv3_statistical_vs_practical_significance_003$The study is statistically inconclusive about zero and also cannot rule out a practically important benefit. It should not be described as evidence of no meaningful effect; uncertainty spans harm/no effect and important benefit.$final_mat_qbadv3_statistical_vs_practical_significance_003$, $solution_mat_qbadv3_statistical_vs_practical_significance_003$The study is statistically inconclusive about zero and also cannot rule out a practically important benefit. It should not be described as evidence of no meaningful effect; uncertainty spans harm/no effect and important benefit.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_statistical_vs_practical_significance_003$, $marking_mat_qbadv3_statistical_vs_practical_significance_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_statistical_vs_practical_significance_003$, $errors_mat_qbadv3_statistical_vs_practical_significance_003$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_003$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-004
    ('mat-qbadv3-statistical-vs-practical-significance-004', $final_mat_qbadv3_statistical_vs_practical_significance_004$The statistical evidence against exact zero is strong, but magnitude may be negligible. Report effect size, CI, user-level/population consequences, cost and the decision threshold; avoid “highly significant therefore important.”$final_mat_qbadv3_statistical_vs_practical_significance_004$, $solution_mat_qbadv3_statistical_vs_practical_significance_004$The statistical evidence against exact zero is strong, but magnitude may be negligible. Report effect size, CI, user-level/population consequences, cost and the decision threshold; avoid “highly significant therefore important.”

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_statistical_vs_practical_significance_004$, $marking_mat_qbadv3_statistical_vs_practical_significance_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_statistical_vs_practical_significance_004$, $errors_mat_qbadv3_statistical_vs_practical_significance_004$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_004$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-005
    ('mat-qbadv3-statistical-vs-practical-significance-005', $final_mat_qbadv3_statistical_vs_practical_significance_005$An interval can exclude zero but lie inside a trivial-effect region, exclude both zero and Δ in the meaningful direction, lie entirely inside equivalence bounds, or span trivial and meaningful values. This richer classification separates evidence, precision and practical importance.$final_mat_qbadv3_statistical_vs_practical_significance_005$, $solution_mat_qbadv3_statistical_vs_practical_significance_005$An interval can exclude zero but lie inside a trivial-effect region, exclude both zero and Δ in the meaningful direction, lie entirely inside equivalence bounds, or span trivial and meaningful values. This richer classification separates evidence, precision and practical importance.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.$solution_mat_qbadv3_statistical_vs_practical_significance_005$, $marking_mat_qbadv3_statistical_vs_practical_significance_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_statistical_vs_practical_significance_005$, $errors_mat_qbadv3_statistical_vs_practical_significance_005$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_005$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-006
    ('mat-qbadv3-statistical-vs-practical-significance-006', $final_mat_qbadv3_statistical_vs_practical_significance_006$Plot estimates with CIs, a vertical zero line and shaded or vertical lines at ±Δ. This makes statistical and practical regions visible together. Code can use ggplot2 or matplotlib.$final_mat_qbadv3_statistical_vs_practical_significance_006$, $solution_mat_qbadv3_statistical_vs_practical_significance_006$Plot estimates with CIs, a vertical zero line and shaded or vertical lines at ±Δ. This makes statistical and practical regions visible together. Code can use ggplot2 or matplotlib.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_statistical_vs_practical_significance_006$, $marking_mat_qbadv3_statistical_vs_practical_significance_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_statistical_vs_practical_significance_006$, $errors_mat_qbadv3_statistical_vs_practical_significance_006$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_006$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-007
    ('mat-qbadv3-statistical-vs-practical-significance-007', $final_mat_qbadv3_statistical_vs_practical_significance_007$Superiority asks whether effect differs/exceeds null; equivalence tests whether effect lies wholly within ±Δ; non-inferiority rules out loss worse than -Δ. Failing to reject superiority is not equivalence.$final_mat_qbadv3_statistical_vs_practical_significance_007$, $solution_mat_qbadv3_statistical_vs_practical_significance_007$Superiority asks whether effect differs/exceeds null; equivalence tests whether effect lies wholly within ±Δ; non-inferiority rules out loss worse than -Δ. Failing to reject superiority is not equivalence.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_statistical_vs_practical_significance_007$, $marking_mat_qbadv3_statistical_vs_practical_significance_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_statistical_vs_practical_significance_007$, $errors_mat_qbadv3_statistical_vs_practical_significance_007$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_007$),
-- QBADV3_SOLUTION mat-qbadv3-statistical-vs-practical-significance-008
    ('mat-qbadv3-statistical-vs-practical-significance-008', $final_mat_qbadv3_statistical_vs_practical_significance_008$Choose actions to maximise E[U(a,θ)|data], incorporating benefits, harms and costs. Value of information quantifies expected benefit of reducing uncertainty before deciding, so practical relevance becomes an explicit decision problem rather than a label.$final_mat_qbadv3_statistical_vs_practical_significance_008$, $solution_mat_qbadv3_statistical_vs_practical_significance_008$Choose actions to maximise E[U(a,θ)|data], incorporating benefits, harms and costs. Value of information quantifies expected benefit of reducing uncertainty before deciding, so practical relevance becomes an explicit decision problem rather than a label.

### Statistical interpretation

Statistical significance measures compatibility with a null-testing procedure; practical significance concerns magnitude, uncertainty, harms, costs and decision thresholds. They are distinct dimensions.

### Boundary of the conclusion

A tiny effect can be highly significant in a huge sample, while a clinically important effect can be non-significant in an imprecise small study.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_statistical_vs_practical_significance_008$, $marking_mat_qbadv3_statistical_vs_practical_significance_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_statistical_vs_practical_significance_008$, $errors_mat_qbadv3_statistical_vs_practical_significance_008$Equating p with importance; interpreting non-significance as no effect; choosing thresholds post hoc; ignoring absolute scale and harms/costs. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_statistical_vs_practical_significance_008$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-001
    ('mat-qbadv3-reproducible-analysis-workflow-001', $final_mat_qbadv3_reproducible_analysis_workflow_001$B$final_mat_qbadv3_reproducible_analysis_workflow_001$, $solution_mat_qbadv3_reproducible_analysis_workflow_001$A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_001$, $marking_mat_qbadv3_reproducible_analysis_workflow_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_reproducible_analysis_workflow_001$, $errors_mat_qbadv3_reproducible_analysis_workflow_001$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_001$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-002
    ('mat-qbadv3-reproducible-analysis-workflow-002', $final_mat_qbadv3_reproducible_analysis_workflow_002$A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$final_mat_qbadv3_reproducible_analysis_workflow_002$, $solution_mat_qbadv3_reproducible_analysis_workflow_002$A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_002$, $marking_mat_qbadv3_reproducible_analysis_workflow_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_002$, $errors_mat_qbadv3_reproducible_analysis_workflow_002$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_002$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-003
    ('mat-qbadv3-reproducible-analysis-workflow-003', $final_mat_qbadv3_reproducible_analysis_workflow_003$This is stale/manual output outside the dependency graph. Generate tables directly from model objects in the reporting pipeline and rebuild from source so changes invalidate downstream targets automatically.$final_mat_qbadv3_reproducible_analysis_workflow_003$, $solution_mat_qbadv3_reproducible_analysis_workflow_003$This is stale/manual output outside the dependency graph. Generate tables directly from model objects in the reporting pipeline and rebuild from source so changes invalidate downstream targets automatically.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_003$, $marking_mat_qbadv3_reproducible_analysis_workflow_003$6 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_003$, $errors_mat_qbadv3_reproducible_analysis_workflow_003$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_003$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-004
    ('mat-qbadv3-reproducible-analysis-workflow-004', $final_mat_qbadv3_reproducible_analysis_workflow_004$Results are not reproducible because the input is mutable. Save a permitted raw snapshot/cache, query/API version, extraction timestamp and checksums; otherwise the same code can produce different results later.$final_mat_qbadv3_reproducible_analysis_workflow_004$, $solution_mat_qbadv3_reproducible_analysis_workflow_004$Results are not reproducible because the input is mutable. Save a permitted raw snapshot/cache, query/API version, extraction timestamp and checksums; otherwise the same code can produce different results later.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_004$, $marking_mat_qbadv3_reproducible_analysis_workflow_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_004$, $errors_mat_qbadv3_reproducible_analysis_workflow_004$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_004$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-005
    ('mat-qbadv3-reproducible-analysis-workflow-005', $final_mat_qbadv3_reproducible_analysis_workflow_005$D1=g(D0), M=f(D1), R=r(M,D1), so R is a composite function of D0. If D0 changes while cached D1/M/R remain marked current, the graph no longer represents the true dependency state. Hash/dependency tracking should trigger rebuilds.$final_mat_qbadv3_reproducible_analysis_workflow_005$, $solution_mat_qbadv3_reproducible_analysis_workflow_005$D1=g(D0), M=f(D1), R=r(M,D1), so R is a composite function of D0. If D0 changes while cached D1/M/R remain marked current, the graph no longer represents the true dependency state. Hash/dependency tracking should trigger rebuilds.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_005$, $marking_mat_qbadv3_reproducible_analysis_workflow_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_reproducible_analysis_workflow_005$, $errors_mat_qbadv3_reproducible_analysis_workflow_005$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_005$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-006
    ('mat-qbadv3-reproducible-analysis-workflow-006', $final_mat_qbadv3_reproducible_analysis_workflow_006$R: renv + targets + Quarto with R/ scripts, data/raw immutable, data/derived generated, tests/testthat. Python: uv/poetry lock, src package, pytest, pipeline tool/Make/DVC as appropriate, Quarto/Jupyter for reports. CI runs tests/builds.$final_mat_qbadv3_reproducible_analysis_workflow_006$, $solution_mat_qbadv3_reproducible_analysis_workflow_006$R: renv + targets + Quarto with R/ scripts, data/raw immutable, data/derived generated, tests/testthat. Python: uv/poetry lock, src package, pytest, pipeline tool/Make/DVC as appropriate, Quarto/Jupyter for reports. CI runs tests/builds.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_006$, $marking_mat_qbadv3_reproducible_analysis_workflow_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_reproducible_analysis_workflow_006$, $errors_mat_qbadv3_reproducible_analysis_workflow_006$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_006$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-007
    ('mat-qbadv3-reproducible-analysis-workflow-007', $final_mat_qbadv3_reproducible_analysis_workflow_007$Containers preserve a deeper execution environment but can still contain opaque code, mutable external inputs, undocumented parameters and logical bugs. Reproducibility requires provenance, tests, data contracts and explanations in addition to an environment image.$final_mat_qbadv3_reproducible_analysis_workflow_007$, $solution_mat_qbadv3_reproducible_analysis_workflow_007$Containers preserve a deeper execution environment but can still contain opaque code, mutable external inputs, undocumented parameters and logical bugs. Reproducibility requires provenance, tests, data contracts and explanations in addition to an environment image.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_007$, $marking_mat_qbadv3_reproducible_analysis_workflow_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_007$, $errors_mat_qbadv3_reproducible_analysis_workflow_007$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_007$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-008
    ('mat-qbadv3-reproducible-analysis-workflow-008', $final_mat_qbadv3_reproducible_analysis_workflow_008$Checksums identify exact file bytes; provenance graphs link outputs to inputs/code/parameters; CI reruns tests/builds on changes. Together they detect input drift, stale outputs and code regressions, improving auditability over time.$final_mat_qbadv3_reproducible_analysis_workflow_008$, $solution_mat_qbadv3_reproducible_analysis_workflow_008$Checksums identify exact file bytes; provenance graphs link outputs to inputs/code/parameters; CI reruns tests/builds on changes. Together they detect input drift, stale outputs and code regressions, improving auditability over time.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_008$, $marking_mat_qbadv3_reproducible_analysis_workflow_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_008$, $errors_mat_qbadv3_reproducible_analysis_workflow_008$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_008$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-009
    ('mat-qbadv3-reproducible-analysis-workflow-009', $final_mat_qbadv3_reproducible_analysis_workflow_009$### Topic

Reproducibility can share code, schemas, synthetic fixtures and controlled-access instructions without publishing protected health records.

### Connection to Reproducible Analysis Workflow

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Interpretation boundary

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$final_mat_qbadv3_reproducible_analysis_workflow_009$, $solution_mat_qbadv3_reproducible_analysis_workflow_009$### Topic

Reproducibility can share code, schemas, synthetic fixtures and controlled-access instructions without publishing protected health records.

### Connection to Reproducible Analysis Workflow

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Interpretation boundary

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.

### Statistical interpretation

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_009$, $marking_mat_qbadv3_reproducible_analysis_workflow_009$10 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_009$, $errors_mat_qbadv3_reproducible_analysis_workflow_009$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_009$),
-- QBADV3_SOLUTION mat-qbadv3-reproducible-analysis-workflow-010
    ('mat-qbadv3-reproducible-analysis-workflow-010', $final_mat_qbadv3_reproducible_analysis_workflow_010$### Topic

A notebook that only works after out-of-order execution contains hidden state; clean restart-and-run-all tests are essential, with reusable logic moved to modules/functions.

### Connection to Reproducible Analysis Workflow

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Interpretation boundary

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$final_mat_qbadv3_reproducible_analysis_workflow_010$, $solution_mat_qbadv3_reproducible_analysis_workflow_010$### Topic

A notebook that only works after out-of-order execution contains hidden state; clean restart-and-run-all tests are essential, with reusable logic moved to modules/functions.

### Connection to Reproducible Analysis Workflow

A reproducible analysis is a deterministic, auditable chain from immutable source data through validated transformations, models and generated outputs, with environment/version/provenance information sufficient to reconstruct results.

### Interpretation boundary

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.

### Boundary of the conclusion

Reproducibility is not merely “the script runs on my laptop”; hidden manual edits, stale outputs, mutable APIs and undocumented environments can break provenance even when code exists.$solution_mat_qbadv3_reproducible_analysis_workflow_010$, $marking_mat_qbadv3_reproducible_analysis_workflow_010$12 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_reproducible_analysis_workflow_010$, $errors_mat_qbadv3_reproducible_analysis_workflow_010$Manual edits; mutable raw data; unpinned environments; hidden notebook state; absolute local paths; unrecorded seeds/API versions; exposing confidential data unnecessarily. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_reproducible_analysis_workflow_010$)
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
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    );
  select count(*) into v_concepts from public.academic_question_concepts aqc
  join public.academic_questions q on q.id=aqc.question_id
  join public.academic_concepts c on c.id=aqc.concept_id
  where aqc.is_primary and q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    );
  select count(*) into v_objectives from public.academic_question_objectives aqo
  join public.academic_questions q on q.id=aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    );
  select count(*) into v_options from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    );
  select count(*) into v_hints from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    );
  select count(*) into v_solutions from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    );
  select count(*) into v_bad_mcq from (
    select q.id from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
    join public.academic_concepts c on c.id=aqc.concept_id
    left join public.academic_question_options o on o.question_id=q.id
    where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    ) and q.question_type='multiple_choice'
    group by q.id having count(o.id)<>4 or count(o.id) filter (where o.is_correct)<>1
  ) bad;
  select count(*) into v_not_ready from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'statistical-vs-practical-significance' or c.name = 'Statistical vs Practical Significance')
      or (c.slug = 'reproducible-analysis-workflow' or c.name = 'Reproducible Analysis Workflow')
    ) and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_questions <> 18 then raise exception 'MAT Advanced QB v3 Statistical Practice & Reproducibility: expected 18 questions, found %',v_questions; end if;
  if v_concepts <> 18 then raise exception 'MAT Advanced QB v3 Statistical Practice & Reproducibility: expected 18 concept mappings, found %',v_concepts; end if;
  if v_objectives <> 18 then raise exception 'MAT Advanced QB v3 Statistical Practice & Reproducibility: expected 18 objective mappings, found %',v_objectives; end if;
  if v_options <> 8 then raise exception 'MAT Advanced QB v3 Statistical Practice & Reproducibility: expected 8 options, found %',v_options; end if;
  if v_hints <> 36 then raise exception 'MAT Advanced QB v3 Statistical Practice & Reproducibility: expected 36 hints, found %',v_hints; end if;
  if v_solutions <> 18 then raise exception 'MAT Advanced QB v3 Statistical Practice & Reproducibility: expected 18 solutions, found %',v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT Advanced QB v3: % malformed MCQs',v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT Advanced QB v3: % questions fail existing quality gate',v_not_ready; end if;
end
$verify$;

commit;
