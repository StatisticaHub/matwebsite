-- ============================================================
-- MAT QUESTION BANK v4
-- Correlation & Regression · Spearman Correlation
-- 16 independently authored draft parent questions.
-- Existing v3 questions are preserved.
-- ============================================================

begin;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-001',
  'Spearman correlation: what it measures',
  $prompt_1$Which statement about Spearman's rank correlation is correct?

A. It measures only linear association on the original measurement scale.

B. It is the Pearson correlation computed on the ranks of the observations.

C. It is unchanged by every possible transformation of the data.

D. A value near one proves that increasing one variable causes the other to increase.$prompt_1$,
  'multiple_choice',
  1,
  'understand',
  5,
  3,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'single_item',
  'single_select',
  1,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-001'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='understand' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-002',
  'Compute Spearman correlation without ties',
  $prompt_2$For five paired observations, the ranks of $X$ are

$$
(1,2,3,4,5)
$$

and the ranks of $Y$ are

$$
(1,3,2,5,4).
$$

There are no ties.

Calculate Spearman's rank correlation using

$$
r_s
=
1-\frac{6\sum_{i=1}^n d_i^2}{n(n^2-1)},
$$

where $d_i$ is the difference between the two ranks for observation $i$.$prompt_2$,
  'calculation',
  2,
  'apply',
  10,
  6,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'calculation',
  'structured_working',
  2,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-002'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-002'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-003',
  'Tied ranks and midranks',
  $prompt_3$A variable has observed values

$$
(4,\;7,\;7,\;10).
$$

Assign the conventional midranks. Explain why tied observations receive the same average rank and why the simple no-ties formula based only on $\sum d_i^2$ should not be used mechanically when ties are present.$prompt_3$,
  'calculation',
  3,
  'apply',
  14,
  8,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'calculation',
  'structured_working',
  3,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-003'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-003'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-004',
  'Monotone transformations preserve Spearman correlation',
  $prompt_4$Suppose $g$ and $h$ are strictly increasing functions. Show that the sample Spearman correlation between $X$ and $Y$ is unchanged if the variables are replaced by

$$
g(X)
\qquad\text{and}\qquad
h(Y).
$$

State what changes if exactly one of the transformations is strictly decreasing.$prompt_4$,
  'proof',
  3,
  'analyse',
  14,
  8,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'introductory_undergraduate',
  'proof',
  'structured_working',
  3,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-004'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-004'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-005',
  'Derive the no-ties shortcut formula',
  $prompt_5$Assume there are no ties. Let $R_i$ and $S_i$ be the two rank variables for $n$ observations and define

$$
d_i=R_i-S_i.
$$

Starting from the Pearson correlation of the ranks, derive

$$
r_s
=
1-\frac{6\sum_{i=1}^n d_i^2}{n(n^2-1)}.
$$$prompt_5$,
  'proof',
  4,
  'analyse',
  22,
  12,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'derivation',
  'structured_working',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-005'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-005'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-006',
  'Perfect monotone but nonlinear association',
  $prompt_6$Let

$$
Y=\exp(X)
$$

for a sample in which all observed $X$ values are distinct.

Explain why the sample Spearman correlation is exactly $1$, even though a straight-line regression of $Y$ on $X$ may fit poorly.$prompt_6$,
  'interpretation',
  3,
  'analyse',
  12,
  8,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'interpretation',
  'extended_written',
  3,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-006'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-006'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-007',
  'Zero Spearman correlation does not imply independence',
  $prompt_7$Let $X$ have a continuous distribution symmetric about zero and let

$$
Y=X^2.
$$

Give a rigorous argument for why the population Spearman correlation can be zero even though $Y$ is completely determined by $X$.$prompt_7$,
  'proof',
  4,
  'analyse',
  18,
  10,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'intermediate_undergraduate',
  'proof',
  'structured_working',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-007'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-007'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-008',
  'Permutation inference for Spearman correlation',
  $prompt_8$A study has $n=12$ independent paired observations and no ties. The observed Spearman correlation is $r_s=0.64$.

Explain how to construct an exact two-sided permutation test for the null hypothesis of independence. State what is permuted, what test statistic is recomputed, and why the procedure is exact under exchangeability.$prompt_8$,
  'extended_response',
  4,
  'evaluate',
  20,
  12,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'method_selection',
  'extended_written',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-008'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-008'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-009',
  'Ordinal scales and what Spearman correlation can justify',
  $prompt_9$Two clinical variables are each recorded on a 5-level ordered scale. A researcher computes Spearman correlation and reports that a one-category increase in the first score produces an average increase of $0.61$ categories in the second score.

Critique the report and give a more defensible interpretation.$prompt_9$,
  'extended_response',
  4,
  'evaluate',
  18,
  12,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'model_critique',
  'extended_written',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-009'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-009'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-010',
  'Pearson versus Spearman for a monotone nonlinear relationship',
  $prompt_10$A scatterplot shows a strong increasing but clearly curved relationship, approximately

$$
Y=\log(1+X)+\varepsilon,
$$

with no obvious outliers.

Compare what Pearson and Spearman correlation are measuring here. Explain why reporting both may be informative rather than redundant.$prompt_10$,
  'extended_response',
  4,
  'evaluate',
  20,
  12,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_undergraduate',
  'method_selection',
  'extended_written',
  4,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-010'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-010'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-011',
  'Influence, contamination and rank robustness',
  $prompt_11$A collaborator says:

> “Spearman correlation is robust, so outliers cannot affect it.”

Evaluate this claim. Distinguish insensitivity to numerical magnitude from insensitivity to rank position, and explain why high-leverage contamination can still matter.$prompt_11$,
  'extended_response',
  5,
  'evaluate',
  24,
  14,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'masters',
  'model_critique',
  'extended_written',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-011'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-011'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-012',
  'Missing data and complete-case Spearman correlation',
  $prompt_12$In a cohort study, Spearman correlation is calculated only among participants with both variables observed. Missingness in $Y$ is more common among participants with low baseline values of $X$.

Explain why complete-case Spearman correlation need not estimate the source-population rank association. Discuss what additional assumptions or methods would be needed for a population-level interpretation.$prompt_12$,
  'extended_response',
  5,
  'evaluate',
  22,
  14,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'masters',
  'model_critique',
  'extended_written',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-012'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-012'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-013',
  'Spearman, Kendall and the choice of rank estimand',
  $prompt_13$A methods team must choose between Spearman's $\rho_S$ and Kendall's $\tau$ as the primary rank association measure for a study with many ties and a scientific interest in pairwise ordering.

Compare the two estimands conceptually and explain why “both are nonparametric” is not a sufficient basis for choosing between them.$prompt_13$,
  'extended_response',
  5,
  'evaluate',
  25,
  14,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'masters',
  'method_selection',
  'extended_written',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-013'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-013'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-014',
  'Ties, exact inference and a clinical ordinal dataset',
  $prompt_14$A clinical study records two ordered symptom scores. Both scales have many ties because each takes values from 0 to 4.

The analyst reports a Spearman correlation and a p-value obtained from a no-ties textbook table.$prompt_14$,
  'extended_response',
  5,
  'evaluate',
  45,
  28,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_masters',
  'multi_part_exam',
  'structured_working',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-014'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-014'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-015',
  'Population Spearman rho as a copula functional',
  $prompt_15$Assume $(X,Y)$ has continuous marginal distribution functions $F_X$ and $F_Y$. Define

$$
U=F_X(X),
\qquad
V=F_Y(Y).
$$

By the probability integral transform, $U$ and $V$ are marginally Uniform$(0,1)$.$prompt_15$,
  'proof',
  5,
  'analyse',
  50,
  30,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'advanced_masters',
  'multi_part_exam',
  'structured_working',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-015'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-015'
on conflict do nothing;


insert into public.academic_questions (
  slug,title,prompt,question_type,difficulty,cognitive_level,
  estimated_minutes,marks,lifecycle_status,source_note,
  academic_level,assessment_mode,response_mode,rigor_level,
  authoring_standard
)
values (
  'mat-qbv4-spearman-correlation-016',
  'Research project: stress-testing rank association under ties, contamination and nonlinearity',
  $prompt_16$Design a reproducible simulation study comparing Pearson correlation, Spearman correlation and Kendall's tau when the data may contain:

- linear Gaussian dependence;
- monotone nonlinear dependence;
- U-shaped non-monotone dependence;
- heavy tails;
- 1–5% contamination;
- ordinal coarsening that creates ties.

Your study must define the population target of each estimator before comparing performance.$prompt_16$,
  'extended_response',
  5,
  'create',
  100,
  40,
  'draft',
  'MAT Spearman Correlation Question Bank v4 · independently authored for human academic review before approval/publication.',
  'research',
  'extended_project',
  'file_or_notebook',
  5,
  'MAT Question Bank v4 — University Assessment Standard'
)
on conflict (slug) do nothing;


insert into public.academic_question_concepts (
  question_id,concept_id,is_primary,sort_order
)
select qnew.id,m.concept_id,true,0
from public.academic_questions qnew
join public.academic_questions qold
  on qold.slug='mat-qbadv3-spearman-correlation-001'
join public.academic_question_concepts m
  on m.question_id=qold.id and m.is_primary=true
where qnew.slug='mat-qbv4-spearman-correlation-016'
on conflict do nothing;


insert into public.academic_question_objectives (
  question_id,learning_objective_id
)
select q.id,o.id
from public.academic_questions q
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-016'
on conflict do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_1$**B**.$final_1$,
       $solution_1$For observations without missing values, Spearman's sample rank correlation is the ordinary Pearson correlation computed after replacing each variable by its ranks.

Thus, if $R_i$ and $S_i$ are the ranks of $X_i$ and $Y_i$,

$$
r_s=\operatorname{Corr}(R,S).
$$

It therefore measures the strength of a monotone association rather than only raw-scale linear association.

Option C is too broad. Spearman correlation is invariant to strictly monotone transformations because such transformations preserve ranks, but arbitrary non-monotone transformations can change the ordering.

Option D is a causal claim and is not justified by a rank correlation.$solution_1$,
       $rubric_1$Full credit (3 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_1$,
       $errors_1$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_1$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_1_1$Ask what data are actually fed into the Pearson correlation formula when Spearman correlation is computed.$hint_1_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_1_2$The defining operation is ranking first, then correlating the ranks.$hint_1_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'A',$opt_1_A$It measures only linear association on the original measurement scale.$opt_1_A$,
       false,
       $optexpl_1_A$Incorrect: it is based on ranks and targets monotone association.$optexpl_1_A$,
       10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'B',$opt_1_B$It is the Pearson correlation computed on the ranks of the observations.$opt_1_B$,
       true,
       $optexpl_1_B$Correct.$optexpl_1_B$,
       20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'C',$opt_1_C$It is unchanged by every possible transformation of the data.$opt_1_C$,
       false,
       $optexpl_1_C$Only transformations that preserve the ordering have this invariance.$optexpl_1_C$,
       30
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_options (
  question_id,option_key,option_text,is_correct,explanation,sort_order
)
select q.id,'D',$opt_1_D$A value near one proves that increasing one variable causes the other to increase.$opt_1_D$,
       false,
       $optexpl_1_D$Association does not by itself establish causation.$optexpl_1_D$,
       40
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-001'
on conflict (question_id,option_key) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_2$The rank differences are $(0,-1,1,-1,1)$, so

$$
\sum d_i^2=4
$$

and

$$
r_s
=
1-\frac{6(4)}{5(25-1)}
=
0.8.
$$$final_2$,
       $solution_2$The rank differences are

$$
d=(0,-1,1,-1,1).
$$

Therefore

$$
\sum_{i=1}^5 d_i^2
=
0^2+(-1)^2+1^2+(-1)^2+1^2
=
4.
$$

Substitute into the no-ties formula:

$$
\begin{aligned}
r_s
&=
1-\frac{6(4)}{5(5^2-1)}\\
&=
1-\frac{24}{5(24)}\\
&=
1-\frac{24}{120}\\
&=
0.8.
\end{aligned}
$$

The coefficient indicates a strong positive monotone association in this sample. It is not a regression slope and does not carry the units of either variable.$solution_2$,
       $rubric_2$Full credit (6 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_2$,
       $errors_2$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_2$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-002'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_2_1$Compute the five rank differences first and square them.$hint_2_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-002'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_2_2$For $n=5$, the denominator is $5(25-1)=120$.$hint_2_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-002'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_3$The ranks are

$$
(1,\;2.5,\;2.5,\;4).
$$$final_3$,
       $solution_3$If the two observations equal to $7$ were distinct, they would occupy positions 2 and 3 in the ordered sample. Under the midrank convention, each receives the average

$$
\frac{2+3}{2}=2.5.
$$

Hence the rank vector is

$$
(1,\;2.5,\;2.5,\;4).
$$

Midranks preserve the idea that tied observations are indistinguishable with respect to order while keeping the sum of assigned ranks equal to the usual total rank sum.

With ties, Spearman correlation should be computed as the Pearson correlation of the resulting rank variables:

$$
r_s=\operatorname{Corr}(R,S).
$$

The familiar shortcut

$$
1-\frac{6\sum d_i^2}{n(n^2-1)}
$$

is derived for the no-ties case. Using it mechanically with ties can produce an incorrect value because the rank variances no longer equal the no-ties expression used in that derivation.$solution_3$,
       $rubric_3$Full credit (8 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_3$,
       $errors_3$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_3$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-003'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_3_1$The tied values occupy rank positions 2 and 3, so average those two positions.$hint_3_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-003'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_3_2$The safest definition with ties is Pearson correlation of the rank variables.$hint_3_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-003'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_4$Strictly increasing transformations preserve the ranks exactly, so $r_s$ is unchanged. A strictly decreasing transformation reverses the corresponding ranking and therefore reverses the sign.$final_4$,
       $solution_4$A strictly increasing transformation preserves all pairwise orderings:

$$
X_i<X_j
\iff
g(X_i)<g(X_j).
$$

Therefore the rank assigned to each observation is unchanged:

$$
R\{g(X_i)\}=R(X_i).
$$

The same argument holds for $h(Y)$, so the two rank vectors are identical before and after transformation. Since Spearman correlation is Pearson correlation of those ranks,

$$
r_s\{g(X),h(Y)\}=r_s(X,Y).
$$

If exactly one transformation is strictly decreasing, its rank order is reversed. In the no-ties case, reversing ranks replaces $R_i$ by $n+1-R_i$, an affine transformation with negative slope. Pearson correlation of the rank vectors therefore changes sign but not magnitude.$solution_4$,
       $rubric_4$Full credit (8 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_4$,
       $errors_4$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_4$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-004'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_4_1$Focus on whether the transformation changes the ordering of observations.$hint_4_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-004'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_4_2$A decreasing transformation reverses ranks; a correlation changes sign under a negative affine rescaling of exactly one variable.$hint_4_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-004'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_5$Using equal rank sums of squares and

$$
\sum d_i^2
=
\sum(R_i-S_i)^2,
$$

one obtains

$$
r_s
=
1-\frac{6\sum d_i^2}{n(n^2-1)}.
$$$final_5$,
       $solution_5$Without ties, both rank vectors are permutations of $1,\ldots,n$, so

$$
\bar R=\bar S=\frac{n+1}{2}.
$$

Their centred sums of squares are equal:

$$
\sum_{i=1}^n(R_i-\bar R)^2
=
\sum_{i=1}^n(S_i-\bar S)^2
=
\frac{n(n^2-1)}{12}.
$$

Define

$$
A=\frac{n(n^2-1)}{12}.
$$

Now expand

$$
\sum d_i^2
=
\sum(R_i-S_i)^2.
$$

Because subtracting the common mean cancels,

$$
R_i-S_i
=
(R_i-\bar R)-(S_i-\bar S),
$$

so

$$
\sum d_i^2
=
A+A
-
2\sum(R_i-\bar R)(S_i-\bar S).
$$

Hence

$$
\sum(R_i-\bar R)(S_i-\bar S)
=
A-\frac12\sum d_i^2.
$$

The Pearson correlation of the ranks is therefore

$$
\begin{aligned}
r_s
&=
\frac{
A-\frac12\sum d_i^2
}{
A
}\\
&=
1-\frac{\sum d_i^2}{2A}\\
&=
1-\frac{6\sum d_i^2}{n(n^2-1)}.
\end{aligned}
$$

The derivation also explains why the shortcut depends on the no-ties rank variance formula.$solution_5$,
       $rubric_5$Full credit (12 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_5$,
       $errors_5$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_5$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-005'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_5_1$Use the fact that both rank vectors are permutations of $1,\ldots,n$.$hint_5_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-005'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_5_2$Expand $\sum(R_i-S_i)^2$ and solve for the cross-product term in the Pearson correlation numerator.$hint_5_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-005'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_6$Because $\exp(x)$ is strictly increasing, the rank order of $Y$ is exactly the rank order of $X$, so the two rank vectors are identical and $r_s=1$.$final_6$,
       $solution_6$The exponential function is strictly increasing:

$$
x_i<x_j
\iff
\exp(x_i)<\exp(x_j).
$$

Therefore the rank assigned to every $Y_i$ equals the rank assigned to the corresponding $X_i$. The two rank vectors are identical.

The Pearson correlation of a non-constant variable with itself is one, so

$$
r_s=1.
$$

This does not imply that the relationship is linear on the original measurement scale. Spearman correlation captures perfect monotone ordering, whereas ordinary least-squares linear regression assesses a specific linear mean structure. A strongly curved monotone relationship can therefore have $r_s=1$ but poor raw-scale linear fit.$solution_6$,
       $rubric_6$Full credit (8 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_6$,
       $errors_6$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_6$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-006'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_6_1$Ask whether $\exp(x)$ ever changes the ordering of two distinct $x$ values.$hint_6_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-006'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_6_2$Identical rank vectors have Pearson correlation one.$hint_6_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-006'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_7$For a continuous symmetric $X$, the transformed rank score $F_X(X)-1/2$ is an odd function of $X$, while the rank score of $X^2$ is an even function of $X$. Their covariance is therefore zero by symmetry, despite deterministic dependence.$final_7$,
       $solution_7$For continuous margins, population Spearman correlation can be written as the Pearson correlation of the probability-integral-transform rank variables

$$
U=F_X(X),
\qquad
V=F_Y(Y).
$$

Because $X$ is symmetric about zero,

$$
F_X(-x)=1-F_X(x),
$$

so

$$
F_X(-x)-\frac12
=
-\left\{F_X(x)-\frac12\right\}.
$$

Thus $U-1/2$ is an odd function of $X$.

By contrast,

$$
Y=X^2
$$

is unchanged when $X$ is replaced by $-X$, so $V-1/2$ is an even function of $X$.

The product of an odd function and an even function is odd. Under a distribution symmetric about zero, the expectation of that product is zero. Therefore

$$
\operatorname{Cov}(U,V)=0,
$$

and hence the population Spearman correlation is zero.

Yet $Y$ is a deterministic function of $X$. Spearman correlation is therefore not a universal measure of all forms of dependence; it targets monotone dependence.$solution_7$,
       $rubric_7$Full credit (10 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_7$,
       $errors_7$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_7$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-007'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_7_1$For continuous variables, think of population ranks as $F_X(X)$ and $F_Y(Y)$.$hint_7_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-007'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_7_2$Under symmetry, one centred rank score is odd in $X$ while the other is even.$hint_7_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-007'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_8$Hold one rank vector fixed, permute the pairing of the other across all $12!$ permutations (or sample uniformly when enumeration is impractical), recompute $r_s$ each time, and compare $|r_s^\pi|$ with $|0.64|$.$final_8$,
       $solution_8$Under the null hypothesis that the two variables are independent, the observed pairing between the $X$ values and $Y$ values carries no information. Conditional on the two marginal samples, every pairing is equally plausible.

A permutation test therefore:

1. holds the $X$ observations or ranks fixed;
2. randomly permutes the $Y$ observations or ranks;
3. recomputes

$$
r_s^\pi
=
\operatorname{Corr}(R_X,R_Y^\pi);
$$

4. compares the observed absolute statistic with the permutation distribution.

For an exact two-sided test,

$$
p
=
\frac{
\#\{\pi:|r_s^\pi|\ge |r_s^{obs}|\}
}{
12!
}
$$

when all permutations are enumerated.

The exactness follows from exchangeability of the pairings under independence. This is not merely a large-sample approximation.

If ties are present, permutation can still be used, but the realised rank structure and the chosen handling of ties must be respected; textbook no-ties null tables are no longer directly applicable.$solution_8$,
       $rubric_8$Full credit (12 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_8$,
       $errors_8$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_8$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-008'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_8_1$Under independence, which component of each observed pair could be reassigned without changing the null distribution?$hint_8_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-008'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_8_2$For a two-sided test, compare absolute Spearman correlations in the permutation distribution.$hint_8_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-008'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_9$A Spearman coefficient is a unit-free rank association measure; it is not a slope in “categories per category.” A defensible interpretation is that higher values of one ordered score tend to be associated with higher values of the other, subject to ties and the limits of rank information.$final_9$,
       $solution_9$Spearman correlation is not a regression coefficient. It is computed from ranks and is therefore unit-free.

A value such as

$$
r_s=0.61
$$

does not mean that increasing one score by one category causes or predicts a $0.61$-category increase in the other score.

With 5-level ordinal variables, many observations will also be tied. The analysis therefore contains substantially less order information than a continuous no-ties setting.

A defensible statement is:

> Participants with higher values on one ordered scale tend also to have higher values on the other scale, with a moderately strong positive rank association.

If the scientific goal concerns an ordinal regression effect, latent-variable association, agreement, or transition probabilities between categories, a model targeted to that estimand may be more appropriate than a single Spearman coefficient.$solution_9$,
       $rubric_9$Full credit (12 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_9$,
       $errors_9$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_9$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-009'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_9_1$Compare the units of a regression slope with the unit-free nature of a correlation coefficient.$hint_9_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-009'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_9_2$Many ties on a 5-level scale affect how much ranking information is actually present.$hint_9_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-009'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_10$Pearson measures raw-scale linear covariance, while Spearman measures monotone rank association. Curvature can reduce Pearson correlation without destroying rank ordering, so the two coefficients can describe different aspects of the same relationship.$final_10$,
       $solution_10$Pearson correlation is

$$
\rho_P
=
\frac{\operatorname{Cov}(X,Y)}
{\sigma_X\sigma_Y},
$$

so it measures linear association on the observed scale.

Spearman correlation measures association between the rank variables. For continuous margins, it can be written as

$$
\rho_S
=
\operatorname{Corr}\{F_X(X),F_Y(Y)\}.
$$

A smooth monotone transformation can preserve ordering while changing raw-scale linearity. Therefore a strongly curved but increasing relationship can have a very high Spearman correlation and a noticeably smaller Pearson correlation.

Reporting both can be useful if the scientific question genuinely includes both raw-scale linear association and monotone ordering. Their difference can reveal curvature or scale sensitivity.

However, reporting two coefficients without defining the intended estimand is not automatically better. The primary measure should be chosen according to the scientific target.$solution_10$,
       $rubric_10$Full credit (12 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_10$,
       $errors_10$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_10$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-010'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_10_1$Ask which coefficient depends on raw numerical spacing and which depends only on order.$hint_10_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-010'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_10_2$A monotone curve can preserve ranks almost perfectly while departing strongly from a straight line.$hint_10_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-010'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_11$Spearman correlation limits the effect of extreme numerical magnitude because it uses ranks, but an observation can still occupy an extreme rank and alter the relative ordering of many observations. It is more rank-robust than Pearson in some contamination settings, not immune to influence.$final_11$,
       $solution_11$Replacing raw measurements by ranks removes sensitivity to the *magnitude* of an extreme value once its rank position is fixed. Changing a value from $10^6$ to $10^{12}$ may leave its rank unchanged and therefore leave Spearman correlation unchanged.

That does not make the estimator immune to contamination.

A contaminated observation can:

- move from the centre to an extreme rank;
- alter the rank positions of many other observations;
- create or destroy concordant ordering;
- interact with ties;
- represent a different subpopulation rather than random contamination.

Thus the relevant influence mechanism is rank displacement rather than raw numerical distance.

A sound sensitivity analysis should distinguish data errors, valid extreme cases, and contamination models, then compare Pearson, Spearman, Kendall or a robust association functional relative to a declared population target. “Robust” is not equivalent to “unaffected.”$solution_11$,
       $rubric_11$Full credit (14 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_11$,
       $errors_11$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_11$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-011'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_11_1$Once ranks are formed, numerical distance disappears—but rank position does not.$hint_11_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-011'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_11_2$Think about what happens to all other ranks when one observation moves from the middle to the top.$hint_11_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-011'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_12$The complete-case coefficient targets the rank association in the selected complete-case distribution unless missingness is ignorable for the target. Selection related to $X$ can change ranks and the joint distribution.$final_12$,
       $solution_12$Spearman correlation is a functional of the joint distribution. Restricting analysis to complete cases changes that distribution whenever the probability of being observed depends on variables related to the outcome or exposure.

If $R$ indicates that $Y$ is observed, the complete-case analysis targets approximately

$$
\rho_S(X,Y\mid R=1),
$$

not automatically the full-population

$$
\rho_S(X,Y).
$$

Because ranks themselves depend on the analysed distribution, selection can alter both marginal ranks and their joint dependence.

A population interpretation requires assumptions about the missingness mechanism. Under a suitable MAR structure conditional on observed covariates, methods such as multiple imputation or inverse-probability weighting may be considered, but they require correctly specified models, positivity and compatibility with the target estimand.

A simple complete-case rank correlation is therefore not automatically protected from selection bias merely because it is nonparametric or rank-based.$solution_12$,
       $rubric_12$Full credit (14 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_12$,
       $errors_12$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_12$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-012'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_12_1$Write the estimand conditionally on being a complete case.$hint_12_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-012'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_12_2$Rank methods avoid some distributional assumptions, but they do not make missing-data selection disappear.$hint_12_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-012'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_solutions (
  question_id,final_answer,solution_text,marking_guidance,common_errors
)
select q.id,
       $final_13$Spearman is a correlation of rank scores, whereas Kendall's tau is based on probabilities of concordant versus discordant pairs. Pairwise-order interpretation may therefore favour Kendall, while tie structure and inferential methods must be handled explicitly.$final_13$,
       $solution_13$Spearman's population coefficient can be viewed, for continuous margins, as

$$
\rho_S
=
\operatorname{Corr}\{F_X(X),F_Y(Y)\}.
$$

It therefore measures linear association between transformed marginal rank scores.

Kendall's coefficient is based on concordance:

$$
\tau
=
P\{(X_1-X_2)(Y_1-Y_2)>0\}
-
P\{(X_1-X_2)(Y_1-Y_2)<0\},
$$

with tie-adjusted variants when needed.

The two measures are related but not identical. They have different numerical scales, sampling properties and interpretations.

If the scientific question is explicitly about the probability that two randomly selected subjects are ordered consistently on both variables, Kendall's framework can be more directly aligned with the estimand.

With many ties, the exact form of the coefficient and its tie correction matter. Calling both procedures “nonparametric” says little about which population quantity is scientifically relevant.$solution_13$,
       $rubric_13$Full credit (14 marks) requires a correct conclusion, question-specific reasoning, explicit assumptions where relevant, and interpretation on the rank-association scale. Method credit should be retained for valid intermediate reasoning.$rubric_13$,
       $errors_13$Common errors to diagnose include confusing Spearman correlation with a regression slope; using the no-ties shortcut when ties are present; treating monotone association as general dependence; making causal claims; or using an inferential reference distribution without stating its null and assumptions.$errors_13$
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-013'
on conflict (question_id) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_13_1$Write each population quantity in words before comparing their formulas.$hint_13_1$,1,10
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-013'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_hints (
  question_id,hint_text,hint_level,sort_order
)
select q.id,$hint_13_2$Kendall's tau is naturally tied to concordant and discordant pairs; Spearman is naturally tied to rank scores.$hint_13_2$,2,20
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-013'
on conflict (question_id,sort_order) do nothing;


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'a','Construct tied ranks',
       $part_14_a$For the observed values

$$
X=(0,1,1,2,4),
$$

construct the midranks for $X$ and explain the principle used.$part_14_a$,
       'calculation','advanced_undergraduate',3,'apply',
       'structured_working',6,10,10,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='apply' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_a_1$Identify the rank positions occupied by the tied value 1.$phint_14_a_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_a_2$Average the tied positions; do not arbitrarily break the tie.$phint_14_a_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'a1',
       'Worked solution · Construct tied ranks',
       $step_14_a$The ordered positions are $1,2,3,4,5$. The two observations equal to $1$ occupy positions 2 and 3, so each receives

$$
\frac{2+3}{2}=2.5.
$$

Thus the rank vector is

$$
(1,\;2.5,\;2.5,\;4,\;5).
$$

Midranks assign tied observations the average of the rank positions they jointly occupy.$step_14_a$,
       6,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='a1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a1','method',
       $crit_14_a_1$Assigns conventional midranks correctly.$crit_14_a_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a2','reasoning',
       $crit_14_a_2$Explains why tied observations share the mean of their occupied rank positions.$crit_14_a_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a3','answer',
       $crit_14_a_3$States the final rank vector correctly.$crit_14_a_3$,
       1,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'b','Why the no-ties shortcut and table are problematic',
       $part_14_b$Explain why the no-ties shortcut formula and no-ties null table should not be used mechanically in this setting.$part_14_b$,
       'extended_response','advanced_masters',5,'analyse',
       'extended_written',8,14,20,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_b_1$The shortcut was derived assuming each rank 1 through $n$ appears exactly once.$phint_14_b_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_b_2$Ask whether the null distribution with many repeated ranks can be the same as the no-ties null distribution.$phint_14_b_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'b1',
       'Worked solution · Why the no-ties shortcut and table are problematic',
       $step_14_b$The no-ties shortcut

$$
1-\frac{6\sum d_i^2}{n(n^2-1)}
$$

uses the variance of the rank sequence $1,\ldots,n$ in its derivation. Ties replace distinct ranks by midranks and change the variance structure.

Likewise, a no-ties null table assumes a rank configuration that is not the one observed here. Heavy ties reduce the number of distinct permutations and change the null distribution.

The safe sample definition is the Pearson correlation of the two midrank variables. Inference should then use a procedure that respects the observed tie structure or an asymptotic method whose tie handling is explicitly justified.$step_14_b$,
       8,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='b1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b1','derivation',
       $crit_14_b_1$Connects failure of the shortcut to the rank-variance derivation.$crit_14_b_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b2','assumption',
       $crit_14_b_2$Identifies the no-ties assumption behind the reference table.$crit_14_b_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b3','method',
       $crit_14_b_3$Recommends Pearson correlation of midranks and tie-aware inference.$crit_14_b_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'c','Permutation strategy with ties',
       $part_14_c$Describe a permutation test for independence that respects the tied scores. State what is kept fixed and what is permuted.$part_14_c$,
       'extended_response','advanced_masters',5,'evaluate',
       'extended_written',8,14,30,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_c_1$Do not invent new score values; permute the observed $Y$ scores or their participant labels.$phint_14_c_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_c_2$The tied score multiset stays the same across permutations.$phint_14_c_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'c1',
       'Worked solution · Permutation strategy with ties',
       $step_14_c$Compute the observed statistic from the midrank vectors.

Under the null of independence, keep the observed $X$ values (or their midranks) fixed and permute the observed $Y$ values across participants. For every permutation, recompute the midranks if needed and then recompute

$$
r_s^\pi.
$$

The permutation distribution automatically reflects the repeated values present in the observed sample because the same tied score multiset is being reassigned.

A two-sided p-value compares

$$
|r_s^{obs}|
$$

with the distribution of

$$
|r_s^\pi|.
$$

The inferential claim should be framed as a test of independence/exchangeability, not merely as a generic test that every form of rank association parameter equals zero under arbitrary dependence.$step_14_c$,
       8,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='c1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c1','method',
       $crit_14_c_1$Specifies a valid permutation scheme under independence.$crit_14_c_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c2','assumption',
       $crit_14_c_2$States the exchangeability/independence logic.$crit_14_c_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c3','interpretation',
       $crit_14_c_3$Frames the null appropriately.$crit_14_c_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'d','Scientific interpretation',
       $part_14_d$Suppose the resulting coefficient is $r_s=0.68$. Give a defensible interpretation and state one important limitation arising from the coarse 0–4 scales.$part_14_d$,
       'interpretation','advanced_masters',4,'evaluate',
       'extended_written',6,10,40,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-014'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_d_1$Interpret ordering, not change in units.$phint_14_d_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_14_d_2$With only five categories, much of the latent ordering information is coarsened into ties.$phint_14_d_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'d1',
       'Worked solution · Scientific interpretation',
       $step_14_d$A defensible interpretation is that participants with higher values on one symptom score tend also to have higher values on the other, with a moderately strong to strong positive rank association in the analysed sample.

The coefficient is not a slope, does not quantify category changes, and does not imply causation.

Because each scale has only five categories, there are many ties and limited ordering resolution. Different latent continuous configurations can collapse to the same observed ordinal ranks, so the coefficient should be interpreted as association in the observed ordinal measurements rather than precise recovery of an underlying continuous relationship.$step_14_d$,
       6,40
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='d1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'d1','interpretation',
       $crit_14_d_1$Interprets the sign and strength as rank association.$crit_14_d_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='d1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'d2','assumption',
       $crit_14_d_2$Notes the information loss created by coarse tied scales.$crit_14_d_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='d2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'d3','communication',
       $crit_14_d_3$Avoids causal or slope language.$crit_14_d_3$,
       1,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-014'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='d3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'a','Derive the rank-score representation',
       $part_15_a$Show that population Spearman correlation can be written as

$$
\rho_S
=
12E(UV)-3.
$$$part_15_a$,
       'proof','advanced_masters',5,'analyse',
       'structured_working',8,14,10,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-015'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_15_a_1$Use the mean and variance of a Uniform$(0,1)$ variable.$phint_15_a_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_15_a_2$Spearman rho is ordinary correlation after the probability-integral-transform rank mapping.$phint_15_a_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'a1',
       'Worked solution · Derive the rank-score representation',
       $step_15_a$Since $U$ and $V$ are Uniform$(0,1)$,

$$
E(U)=E(V)=\frac12
$$

and

$$
\operatorname{Var}(U)
=
\operatorname{Var}(V)
=
\frac1{12}.
$$

Therefore

$$
\begin{aligned}
\rho_S
&=
\operatorname{Corr}(U,V)\\
&=
\frac{E(UV)-1/4}{1/12}\\
&=
12E(UV)-3.
\end{aligned}
$$$step_15_a$,
       8,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='a1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a1','derivation',
       $crit_15_a_1$Uses $E(U)=1/2$ and $\operatorname{Var}(U)=1/12$ correctly.$crit_15_a_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a2','derivation',
       $crit_15_a_2$Derives $\rho_S=12E(UV)-3$.$crit_15_a_2$,
       4,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a3','reasoning',
       $crit_15_a_3$Connects the result to correlation of population rank scores.$crit_15_a_3$,
       1,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'b','Copula integral representation',
       $part_15_b$Let

$$
C(u,v)=P(U\le u,V\le v)
$$

be the copula of $(X,Y)$.

Using the identity

$$
E(UV)
=
\int_0^1\int_0^1
P(U>u,V>v)\,du\,dv,
$$

derive

$$
\rho_S
=
12\int_0^1\int_0^1
\{C(u,v)-uv\}\,du\,dv.
$$$part_15_b$,
       'proof','advanced_masters',5,'analyse',
       'structured_working',10,18,20,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-015'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='analyse' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_15_b_1$Expand $P(U>u,V>v)$ by inclusion-exclusion.$phint_15_b_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_15_b_2$The independence copula is $uv$; the final expression measures average departure from it over the unit square.$phint_15_b_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'b1',
       'Worked solution · Copula integral representation',
       $step_15_b$For $U,V\in[0,1]$,

$$
E(UV)
=
\int_0^1\int_0^1
P(U>u,V>v)\,du\,dv.
$$

Now

$$
\begin{aligned}
P(U>u,V>v)
&=
1-P(U\le u)-P(V\le v)+P(U\le u,V\le v)\\
&=
1-u-v+C(u,v).
\end{aligned}
$$

Hence

$$
E(UV)
=
\int_0^1\int_0^1
\{1-u-v+C(u,v)\}\,du\,dv.
$$

The integral of $1-u-v$ over the unit square is zero:

$$
1-\frac12-\frac12=0.
$$

Therefore

$$
E(UV)
=
\int_0^1\int_0^1 C(u,v)\,du\,dv.
$$

Since

$$
\int_0^1\int_0^1 uv\,du\,dv
=
\frac14,
$$

we obtain

$$
\begin{aligned}
\rho_S
&=
12E(UV)-3\\
&=
12\int_0^1\int_0^1
\left\{C(u,v)-uv\right\}\,du\,dv.
\end{aligned}
$$$step_15_b$,
       10,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='b1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b1','derivation',
       $crit_15_b_1$Uses the tail-integral identity correctly.$crit_15_b_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b2','derivation',
       $crit_15_b_2$Rewrites the joint survival probability using the copula.$crit_15_b_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b3','derivation',
       $crit_15_b_3$Obtains the final double-integral representation.$crit_15_b_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b3'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b4','interpretation',
       $crit_15_b_4$Recognises $uv$ as the independence copula.$crit_15_b_4$,
       1,true,40
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b4'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'c','Monotone invariance through the copula',
       $part_15_c$Explain why this representation shows that Spearman rho is invariant to strictly increasing transformations of the margins.$part_15_c$,
       'extended_response','advanced_masters',5,'evaluate',
       'extended_written',6,12,30,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-015'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_15_c_1$Ask what part of a joint distribution remains unchanged under strictly increasing marginal transformations.$phint_15_c_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_15_c_2$The probability-integral-transform rank scores are unchanged by strictly increasing re-expression of a margin.$phint_15_c_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'c1',
       'Worked solution · Monotone invariance through the copula',
       $step_15_c$Strictly increasing marginal transformations change the numerical marginal scales but preserve the copula.

If

$$
X^\star=g(X),
\qquad
Y^\star=h(Y)
$$

with $g$ and $h$ strictly increasing, then the transformed probability-integral scores satisfy

$$
F_{X^\star}(X^\star)=F_X(X),
\qquad
F_{Y^\star}(Y^\star)=F_Y(Y).
$$

Therefore the copula $C$ is unchanged, and so is

$$
12\int_0^1\int_0^1\{C(u,v)-uv\}\,du\,dv.
$$

Thus Spearman rho depends on the dependence structure represented by the copula rather than on the particular continuous marginal measurement scales.$step_15_c$,
       6,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='c1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c1','reasoning',
       $crit_15_c_1$Explains copula invariance under increasing marginal transformations.$crit_15_c_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c2','derivation',
       $crit_15_c_2$Connects transformed PIT scores to the original PIT scores.$crit_15_c_2$,
       2,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c3','interpretation',
       $crit_15_c_3$Explains why Spearman rho is a dependence-structure functional.$crit_15_c_3$,
       1,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-015'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'a','Define estimands and data-generating mechanisms',
       $part_16_a$Define the population association target for Pearson, Spearman and Kendall. Specify data-generating mechanisms that separately vary linearity, monotonicity, heavy tails, contamination and ordinal coarsening.$part_16_a$,
       'extended_response','research',5,'create',
       'extended_written',10,22,10,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-016'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_a_1$Do not compare estimators against one common 'true correlation' unless they actually share an estimand in that scenario.$phint_16_a_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_a_2$Generate clean latent data first, then apply contamination or ordinal coarsening as separate mechanisms when possible.$phint_16_a_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'a1',
       'Worked solution · Define estimands and data-generating mechanisms',
       $step_16_a$A defensible study begins with distinct estimands.

Pearson correlation targets

$$
\rho_P
=
\frac{\operatorname{Cov}(X,Y)}
{\sigma_X\sigma_Y}.
$$

For continuous margins, Spearman targets

$$
\rho_S
=
\operatorname{Corr}\{F_X(X),F_Y(Y)\}.
$$

Kendall targets concordance minus discordance probability.

The DGM should include, at minimum:

1. bivariate Gaussian dependence with several $\rho_P$ values;
2. monotone nonlinear structures such as $Y=\exp(X)+\varepsilon$;
3. non-monotone structures such as $Y=X^2+\varepsilon$;
4. heavy-tailed elliptical distributions;
5. mixture contamination at prespecified fractions;
6. discretisation into ordered categories to induce controlled tie rates.

Each scenario should record the true population value of every estimand, ideally using analytic values when available or a very large Monte Carlo reference sample otherwise.$step_16_a$,
       10,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='a1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a1','research_judgement',
       $crit_16_a_1$Defines distinct Pearson, Spearman and Kendall population targets.$crit_16_a_1$,
       4,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a2','method',
       $crit_16_a_2$Separates the major DGM mechanisms cleanly.$crit_16_a_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'a3','assumption',
       $crit_16_a_3$Explains how true scenario-specific estimands will be established.$crit_16_a_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='a'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='a3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'b','Performance and inferential metrics',
       $part_16_b$Define performance measures for point estimation and interval/test calibration. Include a way to quantify sensitivity to ties and contamination.$part_16_b$,
       'extended_response','research',5,'evaluate',
       'extended_written',9,20,20,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-016'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_b_1$Separate point-estimation performance from interval/test calibration.$phint_16_b_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_b_2$Treat tie severity and contamination fraction as design axes, not binary labels.$phint_16_b_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'b1',
       'Worked solution · Performance and inferential metrics',
       $step_16_b$For each estimator $\hat\theta$, report bias and RMSE relative to its own target:

$$
\operatorname{Bias}(\hat\theta)=E(\hat\theta)-\theta,
$$

$$
\operatorname{RMSE}(\hat\theta)
=
\sqrt{E\{(\hat\theta-\theta)^2\}}.
$$

Also report Monte Carlo standard errors, empirical confidence-interval coverage, interval width, test type-I error and power where applicable.

Sensitivity to contamination can be summarised by performance curves over contamination fraction $\epsilon$.

Sensitivity to ties can be summarised over increasing coarsening levels or observed tie proportions, recording both estimator bias and inferential calibration.

A method should not be ranked by RMSE alone when inferential coverage or scientific interpretability is central.$step_16_b$,
       9,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='b1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b1','method',
       $crit_16_b_1$Defines bias/RMSE relative to estimator-specific targets.$crit_16_b_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b2','method',
       $crit_16_b_2$Includes inferential calibration metrics.$crit_16_b_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'b3','research_judgement',
       $crit_16_b_3$Defines sensitivity curves for ties/contamination.$crit_16_b_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='b'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='b3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'c','Reproducible computational implementation',
       $part_16_c$Specify a reproducible implementation plan in R or Python, including random-number control, scenario metadata, validation checks and output provenance.$part_16_c$,
       'code','research',5,'create',
       'file_or_notebook',9,22,30,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-016'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_c_1$Use scenario IDs to derive seeds so individual cells can be rerun exactly.$phint_16_c_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_c_2$Include known mathematical special cases as automated tests before trusting a large simulation grid.$phint_16_c_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'c1',
       'Worked solution · Reproducible computational implementation',
       $step_16_c$A reproducible implementation should use a machine-readable scenario table and a deterministic seed strategy derived from scenario identifiers.

Each simulation result should store:

- scenario ID;
- estimator;
- target value;
- replicate count;
- bias/RMSE;
- coverage/type-I error/power where relevant;
- tie proportion;
- contamination fraction;
- software/package versions.

Validation tests should include special cases:

- perfectly increasing data gives $r_s=1$;
- perfectly decreasing data gives $r_s=-1$;
- independent continuous data has population rank association zero;
- ordinal coarsening creates the intended tie frequency;
- contamination is injected at the requested fraction.

All figures and tables should be generated from saved simulation summaries rather than manually copied numbers.$step_16_c$,
       9,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='c1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c1','code',
       $crit_16_c_1$Specifies deterministic random-number and scenario management.$crit_16_c_1$,
       3,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c2','diagnostic',
       $crit_16_c_2$Includes mathematical validation checks.$crit_16_c_2$,
       3,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'c3','communication',
       $crit_16_c_3$Requires traceable output provenance and environment metadata.$crit_16_c_3$,
       3,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='c'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='c3'
  );


insert into public.academic_question_parts (
  question_id,part_key,title,prompt,question_type,academic_level,
  difficulty,cognitive_level,response_mode,marks,estimated_minutes,
  sort_order,source_note
)
select q.id,'d','Decision framework',
       $part_16_d$Explain how the results should be converted into recommendations about primary and sensitivity association measures for a real applied study.$part_16_d$,
       'extended_response','research',5,'evaluate',
       'extended_written',12,24,40,
       'MAT Spearman Correlation v4 multipart item'
from public.academic_questions q
where q.slug='mat-qbv4-spearman-correlation-016'
on conflict (question_id,part_key) do nothing;


insert into public.academic_question_part_objectives (
  part_id,learning_objective_id,is_primary,evidence_weight
)
select p.id,o.id,true,1
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
join public.academic_question_concepts m
  on m.question_id=q.id and m.is_primary=true
join lateral (
  select ao.id
  from public.academic_learning_objectives ao
  where ao.concept_id=m.concept_id
  order by
    case when ao.objective_type='evaluate' then 0 else 1 end,
    ao.sort_order,
    ao.id
  limit 1
) o on true
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
on conflict do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_d_1$Map each estimator back to the scientific quantity it measures.$phint_16_d_1$,1,10
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_part_hints (
  part_id,hint_text,hint_level,sort_order
)
select p.id,$phint_16_d_2$A scenario where all three coefficients are near zero can still contain strong non-monotone dependence.$phint_16_d_2$,2,20
from public.academic_question_parts p
join public.academic_questions q on q.id=p.question_id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
on conflict (part_id,sort_order) do nothing;


insert into public.academic_question_solution_steps (
  question_id,part_id,step_key,title,body,marks_supported,sort_order
)
select q.id,p.id,'d1',
       'Worked solution · Decision framework',
       $step_16_d$Recommendations must be tied to the scientific estimand and plausible data-generating conditions.

Pearson may be primary when raw-scale linear covariance is the target and contamination/heavy-tail sensitivity is acceptable.

Spearman may be primary when monotone ordering is the target or when strictly monotone re-expression of the margins should not change the estimand.

Kendall may be attractive when pairwise concordance has the clearest scientific interpretation.

Under severe non-monotone dependence, none of these one-number monotone/linear summaries may adequately describe the relationship; graphical or more general dependence analysis should then be primary.

The simulation should therefore support a decision table rather than declare a universally best coefficient. Sensitivity estimators should be reported because they answer complementary questions, not merely because they produce more favourable results.$step_16_d$,
       12,40
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_solution_steps s
    where s.question_id=q.id
      and s.part_id=p.id
      and s.step_key='d1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'d1','research_judgement',
       $crit_16_d_1$Links estimator choice to scientific estimand and plausible DGM.$crit_16_d_1$,
       4,true,10
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='d1'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'d2','interpretation',
       $crit_16_d_2$Recognises scenarios where no single coefficient is adequate.$crit_16_d_2$,
       4,true,20
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='d2'
  );


insert into public.academic_question_rubric_criteria (
  question_id,part_id,criterion_key,criterion_type,
  criterion,marks,required,sort_order
)
select q.id,p.id,'d3','communication',
       $crit_16_d_3$Defines a transparent primary/sensitivity reporting strategy.$crit_16_d_3$,
       4,true,30
from public.academic_questions q
join public.academic_question_parts p on p.question_id=q.id
where q.slug='mat-qbv4-spearman-correlation-016'
  and p.part_key='d'
  and not exists (
    select 1
    from public.academic_question_rubric_criteria r
    where r.question_id=q.id
      and r.part_id=p.id
      and r.criterion_key='d3'
  );


commit;
