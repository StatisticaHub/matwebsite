begin;

-- MAT ADVANCED QUESTION BANK V3 — NONPARAMETRIC METHODS
-- Adds new draft questions only. Existing questions, objectives and earlier QB v3 rows are preserved.

do $preflight$
declare
  v_count integer;
begin
  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Mann–Whitney U (mann-whitney-u) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Mann–Whitney U (mann-whitney-u)'; end if;

  select count(distinct id) into v_count
  from public.academic_concepts c
  where c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank';
  if v_count <> 1 then raise exception 'MAT Advanced QB v3 preflight: Wilcoxon Signed-Rank (wilcoxon-signed-rank) resolves to % concepts, expected 1', v_count; end if;

  select count(*) into v_count
  from public.academic_learning_objectives alo
  join public.academic_concepts c on c.id = alo.concept_id
  where c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank';
  if v_count < 1 then raise exception 'MAT Advanced QB v3 preflight: no learning objective exists for Wilcoxon Signed-Rank (wilcoxon-signed-rank)'; end if;

end
$preflight$;

-- QUESTIONS
insert into public.academic_questions (
  slug, title, prompt, question_type, difficulty, cognitive_level,
  estimated_minutes, marks, lifecycle_status, source_note
)
values
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-001
  ('mat-qbadv3-mann-whitney-u-001', $title_mat_qbadv3_mann_whitney_u_001$Mann–Whitney U · Misconception check$title_mat_qbadv3_mann_whitney_u_001$, $prompt_mat_qbadv3_mann_whitney_u_001$**Mann–Whitney U** — Which statement is correct?$prompt_mat_qbadv3_mann_whitney_u_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_mann_whitney_u_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_001$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-002
  ('mat-qbadv3-mann-whitney-u-002', $title_mat_qbadv3_mann_whitney_u_002$Mann–Whitney U · Conceptual distinction$title_mat_qbadv3_mann_whitney_u_002$, $prompt_mat_qbadv3_mann_whitney_u_002$**Mann–Whitney U** — Explain the central meaning of **Mann–Whitney U** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_mann_whitney_u_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_mann_whitney_u_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_002$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-003
  ('mat-qbadv3-mann-whitney-u-003', $title_mat_qbadv3_mann_whitney_u_003$Mann–Whitney U · Applied problem$title_mat_qbadv3_mann_whitney_u_003$, $prompt_mat_qbadv3_mann_whitney_u_003$**Mann–Whitney U** — Group A values 1,3; Group B values 2,4. Compute U for A by counting A-B wins plus half ties.$prompt_mat_qbadv3_mann_whitney_u_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_mann_whitney_u_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_003$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-004
  ('mat-qbadv3-mann-whitney-u-004', $title_mat_qbadv3_mann_whitney_u_004$Mann–Whitney U · Diagnose the analysis$title_mat_qbadv3_mann_whitney_u_004$, $prompt_mat_qbadv3_mann_whitney_u_004$**Mann–Whitney U** — Two groups have equal medians but very different spreads; Mann–Whitney is significant. Explain why this is not contradictory.$prompt_mat_qbadv3_mann_whitney_u_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_mann_whitney_u_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_004$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-005
  ('mat-qbadv3-mann-whitney-u-005', $title_mat_qbadv3_mann_whitney_u_005$Mann–Whitney U · Derivation and justification$title_mat_qbadv3_mann_whitney_u_005$, $prompt_mat_qbadv3_mann_whitney_u_005$**Mann–Whitney U** — Derive the equivalence between U and rank-sum W up to a constant.$prompt_mat_qbadv3_mann_whitney_u_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_mann_whitney_u_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_005$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-006
  ('mat-qbadv3-mann-whitney-u-006', $title_mat_qbadv3_mann_whitney_u_006$Mann–Whitney U · Code and computation$title_mat_qbadv3_mann_whitney_u_006$, $prompt_mat_qbadv3_mann_whitney_u_006$**Mann–Whitney U** — Give R/Python code for the test and explain exact versus asymptotic/tie handling.$prompt_mat_qbadv3_mann_whitney_u_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_mann_whitney_u_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_006$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-007
  ('mat-qbadv3-mann-whitney-u-007', $title_mat_qbadv3_mann_whitney_u_007$Mann–Whitney U · Critical evaluation$title_mat_qbadv3_mann_whitney_u_007$, $prompt_mat_qbadv3_mann_whitney_u_007$**Mann–Whitney U** — Evaluate choosing Mann–Whitney solely because a Shapiro–Wilk normality test is significant.$prompt_mat_qbadv3_mann_whitney_u_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_mann_whitney_u_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_007$),
-- QBADV3_QUESTION mat-qbadv3-mann-whitney-u-008
  ('mat-qbadv3-mann-whitney-u-008', $title_mat_qbadv3_mann_whitney_u_008$Mann–Whitney U · MSc/research extension$title_mat_qbadv3_mann_whitney_u_008$, $prompt_mat_qbadv3_mann_whitney_u_008$**Mann–Whitney U** — Explain the connection among U/(n1 n2), probability of superiority, AUC and rank-biserial effect measures.$prompt_mat_qbadv3_mann_whitney_u_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_mann_whitney_u_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_mann_whitney_u_008$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-001
  ('mat-qbadv3-wilcoxon-signed-rank-001', $title_mat_qbadv3_wilcoxon_signed_rank_001$Wilcoxon Signed-Rank · Misconception check$title_mat_qbadv3_wilcoxon_signed_rank_001$, $prompt_mat_qbadv3_wilcoxon_signed_rank_001$**Wilcoxon Signed-Rank** — Which statement is correct?$prompt_mat_qbadv3_wilcoxon_signed_rank_001$, 'multiple_choice', 1, 'understand', 4, 2, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_001$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_001$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-002
  ('mat-qbadv3-wilcoxon-signed-rank-002', $title_mat_qbadv3_wilcoxon_signed_rank_002$Wilcoxon Signed-Rank · Conceptual distinction$title_mat_qbadv3_wilcoxon_signed_rank_002$, $prompt_mat_qbadv3_wilcoxon_signed_rank_002$**Wilcoxon Signed-Rank** — Explain the central meaning of **Wilcoxon Signed-Rank** and distinguish it from the nearest tempting misconception or competing concept.$prompt_mat_qbadv3_wilcoxon_signed_rank_002$, 'short_answer', 2, 'understand', 7, 4, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_002$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_002$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-003
  ('mat-qbadv3-wilcoxon-signed-rank-003', $title_mat_qbadv3_wilcoxon_signed_rank_003$Wilcoxon Signed-Rank · Applied problem$title_mat_qbadv3_wilcoxon_signed_rank_003$, $prompt_mat_qbadv3_wilcoxon_signed_rank_003$**Wilcoxon Signed-Rank** — Paired differences are -2, 0, 1, 3. Compute signed-rank positive and negative sums ignoring zero.$prompt_mat_qbadv3_wilcoxon_signed_rank_003$, 'calculation', 3, 'apply', 10, 6, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_003$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_003$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-004
  ('mat-qbadv3-wilcoxon-signed-rank-004', $title_mat_qbadv3_wilcoxon_signed_rank_004$Wilcoxon Signed-Rank · Diagnose the analysis$title_mat_qbadv3_wilcoxon_signed_rank_004$, $prompt_mat_qbadv3_wilcoxon_signed_rank_004$**Wilcoxon Signed-Rank** — Difference distribution is strongly right-skewed with several huge positive differences. Evaluate the usual signed-rank location interpretation.$prompt_mat_qbadv3_wilcoxon_signed_rank_004$, 'interpretation', 3, 'analyse', 12, 7, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_004$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_004$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-005
  ('mat-qbadv3-wilcoxon-signed-rank-005', $title_mat_qbadv3_wilcoxon_signed_rank_005$Wilcoxon Signed-Rank · Derivation and justification$title_mat_qbadv3_wilcoxon_signed_rank_005$, $prompt_mat_qbadv3_wilcoxon_signed_rank_005$**Wilcoxon Signed-Rank** — Explain why ranking |D_i| and attaching sign produces a test sensitive to symmetric location shifts.$prompt_mat_qbadv3_wilcoxon_signed_rank_005$, 'proof', 4, 'analyse', 15, 9, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_005$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_005$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-006
  ('mat-qbadv3-wilcoxon-signed-rank-006', $title_mat_qbadv3_wilcoxon_signed_rank_006$Wilcoxon Signed-Rank · Code and computation$title_mat_qbadv3_wilcoxon_signed_rank_006$, $prompt_mat_qbadv3_wilcoxon_signed_rank_006$**Wilcoxon Signed-Rank** — Give code for paired t, signed-rank and sign-test style analyses and explain what each targets.$prompt_mat_qbadv3_wilcoxon_signed_rank_006$, 'code', 4, 'apply', 15, 9, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_006$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_006$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-007
  ('mat-qbadv3-wilcoxon-signed-rank-007', $title_mat_qbadv3_wilcoxon_signed_rank_007$Wilcoxon Signed-Rank · Critical evaluation$title_mat_qbadv3_wilcoxon_signed_rank_007$, $prompt_mat_qbadv3_wilcoxon_signed_rank_007$**Wilcoxon Signed-Rank** — Evaluate deleting zero differences before reporting sample size without explanation.$prompt_mat_qbadv3_wilcoxon_signed_rank_007$, 'extended_response', 4, 'evaluate', 18, 11, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_007$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_007$),
-- QBADV3_QUESTION mat-qbadv3-wilcoxon-signed-rank-008
  ('mat-qbadv3-wilcoxon-signed-rank-008', $title_mat_qbadv3_wilcoxon_signed_rank_008$Wilcoxon Signed-Rank · MSc/research extension$title_mat_qbadv3_wilcoxon_signed_rank_008$, $prompt_mat_qbadv3_wilcoxon_signed_rank_008$**Wilcoxon Signed-Rank** — Compare asymptotic relative efficiency of signed-rank and paired t under normal and heavy-tailed distributions.$prompt_mat_qbadv3_wilcoxon_signed_rank_008$, 'extended_response', 5, 'create', 22, 13, 'draft', $source_mat_qbadv3_wilcoxon_signed_rank_008$MAT Advanced Question Bank v3 — independently authored assessment aligned to MAT Deep Statistical Learning v2/v3; draft pending academic review.$source_mat_qbadv3_wilcoxon_signed_rank_008$)
on conflict (slug) do nothing;

-- PRIMARY CONCEPT MAPPINGS
with mappings(question_slug, concept_slug, concept_name) as (
  values
    ('mat-qbadv3-mann-whitney-u-001', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-002', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-003', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-004', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-005', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-006', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-007', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-mann-whitney-u-008', 'mann-whitney-u', 'Mann–Whitney U'),
    ('mat-qbadv3-wilcoxon-signed-rank-001', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-002', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-003', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-004', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-005', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-006', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-007', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank'),
    ('mat-qbadv3-wilcoxon-signed-rank-008', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank')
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
    ('mat-qbadv3-mann-whitney-u-001', 'mann-whitney-u', 'Mann–Whitney U', 'understand'),
    ('mat-qbadv3-mann-whitney-u-002', 'mann-whitney-u', 'Mann–Whitney U', 'understand'),
    ('mat-qbadv3-mann-whitney-u-003', 'mann-whitney-u', 'Mann–Whitney U', 'apply'),
    ('mat-qbadv3-mann-whitney-u-004', 'mann-whitney-u', 'Mann–Whitney U', 'analyse'),
    ('mat-qbadv3-mann-whitney-u-005', 'mann-whitney-u', 'Mann–Whitney U', 'analyse'),
    ('mat-qbadv3-mann-whitney-u-006', 'mann-whitney-u', 'Mann–Whitney U', 'apply'),
    ('mat-qbadv3-mann-whitney-u-007', 'mann-whitney-u', 'Mann–Whitney U', 'evaluate'),
    ('mat-qbadv3-mann-whitney-u-008', 'mann-whitney-u', 'Mann–Whitney U', 'evaluate'),
    ('mat-qbadv3-wilcoxon-signed-rank-001', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'understand'),
    ('mat-qbadv3-wilcoxon-signed-rank-002', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'understand'),
    ('mat-qbadv3-wilcoxon-signed-rank-003', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'apply'),
    ('mat-qbadv3-wilcoxon-signed-rank-004', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'analyse'),
    ('mat-qbadv3-wilcoxon-signed-rank-005', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'analyse'),
    ('mat-qbadv3-wilcoxon-signed-rank-006', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'apply'),
    ('mat-qbadv3-wilcoxon-signed-rank-007', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'evaluate'),
    ('mat-qbadv3-wilcoxon-signed-rank-008', 'wilcoxon-signed-rank', 'Wilcoxon Signed-Rank', 'evaluate')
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
-- QBADV3_OPTION mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', 'A', $opt_mat_qbadv3_mann_whitney_u_001_A$Mann–Whitney always tests equality of medians only.$opt_mat_qbadv3_mann_whitney_u_001_A$, false, $opexp_mat_qbadv3_mann_whitney_u_001_A$Incorrect. With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.$opexp_mat_qbadv3_mann_whitney_u_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', 'B', $opt_mat_qbadv3_mann_whitney_u_001_B$It requires paired data.$opt_mat_qbadv3_mann_whitney_u_001_B$, false, $opexp_mat_qbadv3_mann_whitney_u_001_B$Incorrect. With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.$opexp_mat_qbadv3_mann_whitney_u_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', 'C', $opt_mat_qbadv3_mann_whitney_u_001_C$It is based on relative ranks of two independent samples.$opt_mat_qbadv3_mann_whitney_u_001_C$, true, $opexp_mat_qbadv3_mann_whitney_u_001_C$Correct. Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$opexp_mat_qbadv3_mann_whitney_u_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', 'D', $opt_mat_qbadv3_mann_whitney_u_001_D$It is unaffected by ties without adjustment.$opt_mat_qbadv3_mann_whitney_u_001_D$, false, $opexp_mat_qbadv3_mann_whitney_u_001_D$Incorrect. With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.$opexp_mat_qbadv3_mann_whitney_u_001_D$, 40),
-- QBADV3_OPTION mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', 'A', $opt_mat_qbadv3_wilcoxon_signed_rank_001_A$It is for two independent groups.$opt_mat_qbadv3_wilcoxon_signed_rank_001_A$, false, $opexp_mat_qbadv3_wilcoxon_signed_rank_001_A$Incorrect. It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.$opexp_mat_qbadv3_wilcoxon_signed_rank_001_A$, 10),
-- QBADV3_OPTION mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', 'B', $opt_mat_qbadv3_wilcoxon_signed_rank_001_B$It uses only signs and discards magnitudes/ranks.$opt_mat_qbadv3_wilcoxon_signed_rank_001_B$, false, $opexp_mat_qbadv3_wilcoxon_signed_rank_001_B$Incorrect. It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.$opexp_mat_qbadv3_wilcoxon_signed_rank_001_B$, 20),
-- QBADV3_OPTION mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', 'C', $opt_mat_qbadv3_wilcoxon_signed_rank_001_C$It ranks absolute nonzero paired differences and attaches their signs.$opt_mat_qbadv3_wilcoxon_signed_rank_001_C$, true, $opexp_mat_qbadv3_wilcoxon_signed_rank_001_C$Correct. Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$opexp_mat_qbadv3_wilcoxon_signed_rank_001_C$, 30),
-- QBADV3_OPTION mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', 'D', $opt_mat_qbadv3_wilcoxon_signed_rank_001_D$It always tests equality of arithmetic means.$opt_mat_qbadv3_wilcoxon_signed_rank_001_D$, false, $opexp_mat_qbadv3_wilcoxon_signed_rank_001_D$Incorrect. It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.$opexp_mat_qbadv3_wilcoxon_signed_rank_001_D$, 40)
)
insert into public.academic_question_options (question_id, option_key, option_text, is_correct, explanation, sort_order)
select q.id,o.option_key,o.option_text,o.is_correct,o.explanation,o.sort_order from options o
join public.academic_questions q on q.slug=o.question_slug
on conflict (question_id, option_key) do nothing;

-- PROGRESSIVE HINTS
with hints(question_slug, hint_text, hint_level, sort_order) as (
  values
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', $hint_mat_qbadv3_mann_whitney_u_001_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', $hint_mat_qbadv3_mann_whitney_u_001_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-002
    ('mat-qbadv3-mann-whitney-u-002', $hint_mat_qbadv3_mann_whitney_u_002_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-002
    ('mat-qbadv3-mann-whitney-u-002', $hint_mat_qbadv3_mann_whitney_u_002_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-003
    ('mat-qbadv3-mann-whitney-u-003', $hint_mat_qbadv3_mann_whitney_u_003_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-003
    ('mat-qbadv3-mann-whitney-u-003', $hint_mat_qbadv3_mann_whitney_u_003_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-004
    ('mat-qbadv3-mann-whitney-u-004', $hint_mat_qbadv3_mann_whitney_u_004_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-004
    ('mat-qbadv3-mann-whitney-u-004', $hint_mat_qbadv3_mann_whitney_u_004_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-005
    ('mat-qbadv3-mann-whitney-u-005', $hint_mat_qbadv3_mann_whitney_u_005_1$Start from the defining equation/model for **Mann–Whitney U** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_mann_whitney_u_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-005
    ('mat-qbadv3-mann-whitney-u-005', $hint_mat_qbadv3_mann_whitney_u_005_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-006
    ('mat-qbadv3-mann-whitney-u-006', $hint_mat_qbadv3_mann_whitney_u_006_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-006
    ('mat-qbadv3-mann-whitney-u-006', $hint_mat_qbadv3_mann_whitney_u_006_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-007
    ('mat-qbadv3-mann-whitney-u-007', $hint_mat_qbadv3_mann_whitney_u_007_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-007
    ('mat-qbadv3-mann-whitney-u-007', $hint_mat_qbadv3_mann_whitney_u_007_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-008
    ('mat-qbadv3-mann-whitney-u-008', $hint_mat_qbadv3_mann_whitney_u_008_1$Identify the exact statistical object or assumption in **Mann–Whitney U** before calculating or interpreting anything.$hint_mat_qbadv3_mann_whitney_u_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-mann-whitney-u-008
    ('mat-qbadv3-mann-whitney-u-008', $hint_mat_qbadv3_mann_whitney_u_008_2$Use this governing principle: Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.$hint_mat_qbadv3_mann_whitney_u_008_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', $hint_mat_qbadv3_wilcoxon_signed_rank_001_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_001_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', $hint_mat_qbadv3_wilcoxon_signed_rank_001_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_001_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-002
    ('mat-qbadv3-wilcoxon-signed-rank-002', $hint_mat_qbadv3_wilcoxon_signed_rank_002_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_002_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-002
    ('mat-qbadv3-wilcoxon-signed-rank-002', $hint_mat_qbadv3_wilcoxon_signed_rank_002_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_002_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-003
    ('mat-qbadv3-wilcoxon-signed-rank-003', $hint_mat_qbadv3_wilcoxon_signed_rank_003_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_003_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-003
    ('mat-qbadv3-wilcoxon-signed-rank-003', $hint_mat_qbadv3_wilcoxon_signed_rank_003_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_003_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-004
    ('mat-qbadv3-wilcoxon-signed-rank-004', $hint_mat_qbadv3_wilcoxon_signed_rank_004_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_004_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-004
    ('mat-qbadv3-wilcoxon-signed-rank-004', $hint_mat_qbadv3_wilcoxon_signed_rank_004_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_004_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-005
    ('mat-qbadv3-wilcoxon-signed-rank-005', $hint_mat_qbadv3_wilcoxon_signed_rank_005_1$Start from the defining equation/model for **Wilcoxon Signed-Rank** and make every conditioning or regularity assumption explicit.$hint_mat_qbadv3_wilcoxon_signed_rank_005_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-005
    ('mat-qbadv3-wilcoxon-signed-rank-005', $hint_mat_qbadv3_wilcoxon_signed_rank_005_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_005_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-006
    ('mat-qbadv3-wilcoxon-signed-rank-006', $hint_mat_qbadv3_wilcoxon_signed_rank_006_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_006_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-006
    ('mat-qbadv3-wilcoxon-signed-rank-006', $hint_mat_qbadv3_wilcoxon_signed_rank_006_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_006_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-007
    ('mat-qbadv3-wilcoxon-signed-rank-007', $hint_mat_qbadv3_wilcoxon_signed_rank_007_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_007_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-007
    ('mat-qbadv3-wilcoxon-signed-rank-007', $hint_mat_qbadv3_wilcoxon_signed_rank_007_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_007_2$, 2, 20),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-008
    ('mat-qbadv3-wilcoxon-signed-rank-008', $hint_mat_qbadv3_wilcoxon_signed_rank_008_1$Identify the exact statistical object or assumption in **Wilcoxon Signed-Rank** before calculating or interpreting anything.$hint_mat_qbadv3_wilcoxon_signed_rank_008_1$, 1, 10),
-- QBADV3_HINT mat-qbadv3-wilcoxon-signed-rank-008
    ('mat-qbadv3-wilcoxon-signed-rank-008', $hint_mat_qbadv3_wilcoxon_signed_rank_008_2$Use this governing principle: Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.$hint_mat_qbadv3_wilcoxon_signed_rank_008_2$, 2, 20)
)
insert into public.academic_question_hints (question_id, hint_text, hint_level, sort_order)
select q.id,h.hint_text,h.hint_level,h.sort_order from hints h
join public.academic_questions q on q.slug=h.question_slug
on conflict (question_id, sort_order) do nothing;

-- CANONICAL SOLUTIONS / RUBRICS / COMMON ERRORS
with solutions(question_slug, final_answer, solution_text, marking_guidance, common_errors) as (
  values
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-001
    ('mat-qbadv3-mann-whitney-u-001', $final_mat_qbadv3_mann_whitney_u_001$C$final_mat_qbadv3_mann_whitney_u_001$, $solution_mat_qbadv3_mann_whitney_u_001$Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.$solution_mat_qbadv3_mann_whitney_u_001$, $marking_mat_qbadv3_mann_whitney_u_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_mann_whitney_u_001$, $errors_mat_qbadv3_mann_whitney_u_001$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_001$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-002
    ('mat-qbadv3-mann-whitney-u-002', $final_mat_qbadv3_mann_whitney_u_002$Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.$final_mat_qbadv3_mann_whitney_u_002$, $solution_mat_qbadv3_mann_whitney_u_002$Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.$solution_mat_qbadv3_mann_whitney_u_002$, $marking_mat_qbadv3_mann_whitney_u_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_mann_whitney_u_002$, $errors_mat_qbadv3_mann_whitney_u_002$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_002$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-003
    ('mat-qbadv3-mann-whitney-u-003', $final_mat_qbadv3_mann_whitney_u_003$A=1 beats none; A=3 beats B=2 only, so U_A=1. There are n_A n_B=4 pair comparisons and U_B=3.$final_mat_qbadv3_mann_whitney_u_003$, $solution_mat_qbadv3_mann_whitney_u_003$A=1 beats none; A=3 beats B=2 only, so U_A=1. There are n_A n_B=4 pair comparisons and U_B=3.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_mann_whitney_u_003$, $marking_mat_qbadv3_mann_whitney_u_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_mann_whitney_u_003$, $errors_mat_qbadv3_mann_whitney_u_003$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_003$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-004
    ('mat-qbadv3-mann-whitney-u-004', $final_mat_qbadv3_mann_whitney_u_004$The statistic responds to the probability that a random observation from one group exceeds one from the other. Shape/spread differences can alter pairwise ordering even when medians coincide.$final_mat_qbadv3_mann_whitney_u_004$, $solution_mat_qbadv3_mann_whitney_u_004$The statistic responds to the probability that a random observation from one group exceeds one from the other. Shape/spread differences can alter pairwise ordering even when medians coincide.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_mann_whitney_u_004$, $marking_mat_qbadv3_mann_whitney_u_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_mann_whitney_u_004$, $errors_mat_qbadv3_mann_whitney_u_004$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_004$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-005
    ('mat-qbadv3-mann-whitney-u-005', $final_mat_qbadv3_mann_whitney_u_005$If R_A is the sum of pooled ranks for group A of size n_A, then U_A=R_A-n_A(n_A+1)/2. The subtracted term is the minimum rank sum 1+...+n_A, converting rank locations into cross-group wins.$final_mat_qbadv3_mann_whitney_u_005$, $solution_mat_qbadv3_mann_whitney_u_005$If R_A is the sum of pooled ranks for group A of size n_A, then U_A=R_A-n_A(n_A+1)/2. The subtracted term is the minimum rank sum 1+...+n_A, converting rank locations into cross-group wins.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_mann_whitney_u_005$, $marking_mat_qbadv3_mann_whitney_u_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_mann_whitney_u_005$, $errors_mat_qbadv3_mann_whitney_u_005$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_005$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-006
    ('mat-qbadv3-mann-whitney-u-006', $final_mat_qbadv3_mann_whitney_u_006$R wilcox.test(x,y,exact=...) and Python scipy.stats.mannwhitneyu. Exact calculation is most straightforward without ties/small samples; asymptotic methods use variance corrections for ties.$final_mat_qbadv3_mann_whitney_u_006$, $solution_mat_qbadv3_mann_whitney_u_006$R wilcox.test(x,y,exact=...) and Python scipy.stats.mannwhitneyu. Exact calculation is most straightforward without ties/small samples; asymptotic methods use variance corrections for ties.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_mann_whitney_u_006$, $marking_mat_qbadv3_mann_whitney_u_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_mann_whitney_u_006$, $errors_mat_qbadv3_mann_whitney_u_006$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_006$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-007
    ('mat-qbadv3-mann-whitney-u-007', $final_mat_qbadv3_mann_whitney_u_007$Method choice should depend on estimand and design. t/Welch inference for means can be robust and may remain scientifically appropriate despite nonnormality; Mann–Whitney answers a rank/distributional question.$final_mat_qbadv3_mann_whitney_u_007$, $solution_mat_qbadv3_mann_whitney_u_007$Method choice should depend on estimand and design. t/Welch inference for means can be robust and may remain scientifically appropriate despite nonnormality; Mann–Whitney answers a rank/distributional question.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_mann_whitney_u_007$, $marking_mat_qbadv3_mann_whitney_u_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_mann_whitney_u_007$, $errors_mat_qbadv3_mann_whitney_u_007$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_007$),
-- QBADV3_SOLUTION mat-qbadv3-mann-whitney-u-008
    ('mat-qbadv3-mann-whitney-u-008', $final_mat_qbadv3_mann_whitney_u_008$U/(n1n2) estimates P(X_A>X_B)+0.5P(tie) under independent sampling. This is closely connected to ROC AUC and can be transformed to rank-biserial-type association measures.$final_mat_qbadv3_mann_whitney_u_008$, $solution_mat_qbadv3_mann_whitney_u_008$U/(n1n2) estimates P(X_A>X_B)+0.5P(tie) under independent sampling. This is closely connected to ROC AUC and can be transformed to rank-biserial-type association measures.

### Statistical interpretation

Mann–Whitney U compares two independent groups through ranks and can be interpreted as a probability-of-superiority parameter under general conditions; it is not universally a test of medians.

### Boundary of the conclusion

With unequal distribution shapes/spreads, rejection can reflect broader distributional differences rather than a pure location shift.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_mann_whitney_u_008$, $marking_mat_qbadv3_mann_whitney_u_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_mann_whitney_u_008$, $errors_mat_qbadv3_mann_whitney_u_008$Calling it a median test; using paired data; ignoring ties; switching tests based only on normality tests; reporting p-value without effect interpretation. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_mann_whitney_u_008$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-001
    ('mat-qbadv3-wilcoxon-signed-rank-001', $final_mat_qbadv3_wilcoxon_signed_rank_001$C$final_mat_qbadv3_wilcoxon_signed_rank_001$, $solution_mat_qbadv3_wilcoxon_signed_rank_001$Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_001$, $marking_mat_qbadv3_wilcoxon_signed_rank_001$2 marks: full credit for the uniquely defensible option; during tutoring require a verbal justification and rejection of at least one distractor.$marking_mat_qbadv3_wilcoxon_signed_rank_001$, $errors_mat_qbadv3_wilcoxon_signed_rank_001$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_001$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-002
    ('mat-qbadv3-wilcoxon-signed-rank-002', $final_mat_qbadv3_wilcoxon_signed_rank_002$Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.$final_mat_qbadv3_wilcoxon_signed_rank_002$, $solution_mat_qbadv3_wilcoxon_signed_rank_002$Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_002$, $marking_mat_qbadv3_wilcoxon_signed_rank_002$4 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_wilcoxon_signed_rank_002$, $errors_mat_qbadv3_wilcoxon_signed_rank_002$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_002$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-003
    ('mat-qbadv3-wilcoxon-signed-rank-003', $final_mat_qbadv3_wilcoxon_signed_rank_003$Absolute nonzero differences are 2,1,3 with ranks 2,1,3. Positive differences 1 and 3 contribute 1+3=4; negative -2 contributes 2. The statistic convention depends on software (often smaller sum or W+).$final_mat_qbadv3_wilcoxon_signed_rank_003$, $solution_mat_qbadv3_wilcoxon_signed_rank_003$Absolute nonzero differences are 2,1,3 with ranks 2,1,3. Positive differences 1 and 3 contribute 1+3=4; negative -2 contributes 2. The statistic convention depends on software (often smaller sum or W+).

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_003$, $marking_mat_qbadv3_wilcoxon_signed_rank_003$6 marks: allocate credit to setup/formula, correct substitution/computation, and final interpretation on the correct statistical scale. Method marks remain available for minor arithmetic slips.$marking_mat_qbadv3_wilcoxon_signed_rank_003$, $errors_mat_qbadv3_wilcoxon_signed_rank_003$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_003$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-004
    ('mat-qbadv3-wilcoxon-signed-rank-004', $final_mat_qbadv3_wilcoxon_signed_rank_004$Symmetry is doubtful, so the test should not be described simply as a median-difference test. Consider a sign test for median of differences, permutation methods when justified, robust estimands or modelling the paired outcome directly.$final_mat_qbadv3_wilcoxon_signed_rank_004$, $solution_mat_qbadv3_wilcoxon_signed_rank_004$Symmetry is doubtful, so the test should not be described simply as a median-difference test. Consider a sign test for median of differences, permutation methods when justified, robust estimands or modelling the paired outcome directly.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_004$, $marking_mat_qbadv3_wilcoxon_signed_rank_004$7 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_wilcoxon_signed_rank_004$, $errors_mat_qbadv3_wilcoxon_signed_rank_004$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_004$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-005
    ('mat-qbadv3-wilcoxon-signed-rank-005', $final_mat_qbadv3_wilcoxon_signed_rank_005$Under a null of symmetry around zero, positive and negative signs are exchangeable conditional on absolute magnitudes. The signed rank accumulates both direction and magnitude order, gaining efficiency over the sign test under smooth symmetric distributions.$final_mat_qbadv3_wilcoxon_signed_rank_005$, $solution_mat_qbadv3_wilcoxon_signed_rank_005$Under a null of symmetry around zero, positive and negative signs are exchangeable conditional on absolute magnitudes. The signed rank accumulates both direction and magnitude order, gaining efficiency over the sign test under smooth symmetric distributions.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_005$, $marking_mat_qbadv3_wilcoxon_signed_rank_005$9 marks: credit the stated assumptions, valid algebra/derivation, the key intermediate identity, and the conclusion. A memorised final formula without justification earns limited credit.$marking_mat_qbadv3_wilcoxon_signed_rank_005$, $errors_mat_qbadv3_wilcoxon_signed_rank_005$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_005$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-006
    ('mat-qbadv3-wilcoxon-signed-rank-006', $final_mat_qbadv3_wilcoxon_signed_rank_006$R t.test(x,y,paired=TRUE), wilcox.test(x,y,paired=TRUE); a binomial test can analyse signs. Python scipy equivalents. Paired t targets mean difference; sign test targets median/sign probability with fewer assumptions; signed-rank uses ranks under symmetry.$final_mat_qbadv3_wilcoxon_signed_rank_006$, $solution_mat_qbadv3_wilcoxon_signed_rank_006$R t.test(x,y,paired=TRUE), wilcox.test(x,y,paired=TRUE); a binomial test can analyse signs. Python scipy equivalents. Paired t targets mean difference; sign test targets median/sign probability with fewer assumptions; signed-rank uses ranks under symmetry.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_006$, $marking_mat_qbadv3_wilcoxon_signed_rank_006$9 marks: credit executable/credible code structure, correct statistical object, diagnostic or verification step, and interpretation. Syntax-only answers without reasoning are incomplete.$marking_mat_qbadv3_wilcoxon_signed_rank_006$, $errors_mat_qbadv3_wilcoxon_signed_rank_006$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_006$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-007
    ('mat-qbadv3-wilcoxon-signed-rank-007', $final_mat_qbadv3_wilcoxon_signed_rank_007$Zero handling is part of the procedure and affects effective sample size/distribution. Report total pairs, zero differences and the convention used; different software may use different zero methods.$final_mat_qbadv3_wilcoxon_signed_rank_007$, $solution_mat_qbadv3_wilcoxon_signed_rank_007$Zero handling is part of the procedure and affects effective sample size/distribution. Report total pairs, zero differences and the convention used; different software may use different zero methods.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_007$, $marking_mat_qbadv3_wilcoxon_signed_rank_007$11 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_wilcoxon_signed_rank_007$, $errors_mat_qbadv3_wilcoxon_signed_rank_007$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_007$),
-- QBADV3_SOLUTION mat-qbadv3-wilcoxon-signed-rank-008
    ('mat-qbadv3-wilcoxon-signed-rank-008', $final_mat_qbadv3_wilcoxon_signed_rank_008$Wilcoxon signed-rank has high efficiency under normality (about 0.955 asymptotically relative to t) and can outperform t under heavier tails, while assumptions/estimands differ. Efficiency alone should not dictate method.$final_mat_qbadv3_wilcoxon_signed_rank_008$, $solution_mat_qbadv3_wilcoxon_signed_rank_008$Wilcoxon signed-rank has high efficiency under normality (about 0.955 asymptotically relative to t) and can outperform t under heavier tails, while assumptions/estimands differ. Efficiency alone should not dictate method.

### Statistical interpretation

Wilcoxon signed-rank uses ranks of absolute paired differences with their signs; it tests a symmetric location-shift-type null and is distinct from the sign test.

### Boundary of the conclusion

It requires paired/matched differences and stronger symmetry assumptions for location interpretation than the sign test.

### Reporting discipline

A complete statistical answer should identify the estimand, state the assumptions used for calculation or interpretation, distinguish association from causation where relevant, and report uncertainty or diagnostics rather than relying on a single numerical output.$solution_mat_qbadv3_wilcoxon_signed_rank_008$, $marking_mat_qbadv3_wilcoxon_signed_rank_008$13 marks: credit precise definition/estimand, correct reasoning, assumptions, interpretation, and a defensible limitation or alternative where relevant.$marking_mat_qbadv3_wilcoxon_signed_rank_008$, $errors_mat_qbadv3_wilcoxon_signed_rank_008$Using independent samples; calling it a mean test; ignoring symmetry/zeros/ties; interpreting as median test without conditions. Always distinguish the estimand, sampling/design assumptions, and scale of interpretation.$errors_mat_qbadv3_wilcoxon_signed_rank_008$)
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
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    );
  select count(*) into v_concepts from public.academic_question_concepts aqc
  join public.academic_questions q on q.id=aqc.question_id
  join public.academic_concepts c on c.id=aqc.concept_id
  where aqc.is_primary and q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    );
  select count(*) into v_objectives from public.academic_question_objectives aqo
  join public.academic_questions q on q.id=aqo.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    );
  select count(*) into v_options from public.academic_question_options o
  join public.academic_questions q on q.id=o.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    );
  select count(*) into v_hints from public.academic_question_hints h
  join public.academic_questions q on q.id=h.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    );
  select count(*) into v_solutions from public.academic_question_solutions s
  join public.academic_questions q on q.id=s.question_id
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    );
  select count(*) into v_bad_mcq from (
    select q.id from public.academic_questions q
    join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
    join public.academic_concepts c on c.id=aqc.concept_id
    left join public.academic_question_options o on o.question_id=q.id
    where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    ) and q.question_type='multiple_choice'
    group by q.id having count(o.id)<>4 or count(o.id) filter (where o.is_correct)<>1
  ) bad;
  select count(*) into v_not_ready from public.academic_questions q
  join public.academic_question_concepts aqc on aqc.question_id=q.id and aqc.is_primary
  join public.academic_concepts c on c.id=aqc.concept_id
  where q.slug like 'mat-qbadv3-%' and (
      (c.slug = 'mann-whitney-u' or c.name = 'Mann–Whitney U')
      or (c.slug = 'wilcoxon-signed-rank' or c.name = 'Wilcoxon Signed-Rank')
    ) and coalesce((public.mat_academic_question_quality_report(q.id)->>'ready')::boolean,false)=false;
  if v_questions <> 16 then raise exception 'MAT Advanced QB v3 Nonparametric Methods: expected 16 questions, found %',v_questions; end if;
  if v_concepts <> 16 then raise exception 'MAT Advanced QB v3 Nonparametric Methods: expected 16 concept mappings, found %',v_concepts; end if;
  if v_objectives <> 16 then raise exception 'MAT Advanced QB v3 Nonparametric Methods: expected 16 objective mappings, found %',v_objectives; end if;
  if v_options <> 8 then raise exception 'MAT Advanced QB v3 Nonparametric Methods: expected 8 options, found %',v_options; end if;
  if v_hints <> 32 then raise exception 'MAT Advanced QB v3 Nonparametric Methods: expected 32 hints, found %',v_hints; end if;
  if v_solutions <> 16 then raise exception 'MAT Advanced QB v3 Nonparametric Methods: expected 16 solutions, found %',v_solutions; end if;
  if v_bad_mcq <> 0 then raise exception 'MAT Advanced QB v3: % malformed MCQs',v_bad_mcq; end if;
  if v_not_ready <> 0 then raise exception 'MAT Advanced QB v3: % questions fail existing quality gate',v_not_ready; end if;
end
$verify$;

commit;
