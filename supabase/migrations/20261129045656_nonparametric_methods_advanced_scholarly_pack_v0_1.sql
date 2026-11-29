-- ============================================================
-- MAT NONPARAMETRIC METHODS — ADVANCED SCHOLARLY PACK v0.1
-- Objectives: 22
-- Blocks: 36
-- All new blocks intentionally inserted as draft.
-- ============================================================

-- LEARNING OBJECTIVES

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the Mann–Whitney U statistic and its equivalence to the Wilcoxon rank-sum statistic.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute U manually from pooled ranks, including tie handling.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the null expectation and variance of U under exchangeability.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use exact and asymptotic null distributions appropriately.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret U through pairwise ordering probabilities and the probabilistic index.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish a general distributional-shift test from a pure median test.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Mann–Whitney U to the area under the ROC curve.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct effect estimates such as rank-biserial correlation and Hodges–Lehmann location shift under suitable assumptions.',
  'apply',
  80
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare Mann–Whitney with the two-sample t test under normal, heavy-tailed and unequal-shape distributions.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise effects of ties, unequal shapes, heteroskedasticity and discrete outcomes on interpretation.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect the test to permutation inference and asymptotic relative efficiency.',
  'analyse',
  110
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the Wilcoxon signed-rank statistic for paired differences.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute signed ranks after removing zero differences and handling ties.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State the symmetry and sign-exchangeability conditions behind the usual signed-rank null interpretation.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the null expectation and variance of the signed-rank statistic.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use exact and normal-approximation inference with continuity and tie corrections where appropriate.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish the signed-rank test from the sign test and paired t test.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret the procedure in terms of a pseudo-median or location shift under suitable assumptions.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct a Hodges–Lehmann paired shift estimate and confidence interval conceptually.',
  'apply',
  80
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise how skewness, ties and many zero differences affect validity and power.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect signed-rank testing to sign-flip permutation arguments.',
  'analyse',
  100
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare robustness and asymptotic efficiency with parametric paired inference.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- MANN-WHITNEY-U
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Mann–Whitney U and Wilcoxon rank-sum statistics
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Mann–Whitney U and Wilcoxon rank-sum statistics',
  $mat_mann_whitney_u_100$
Pool the independent samples, rank all observations, and let $R_1$ be the rank sum for group 1.

$$
U_1=R_1-\frac{n_1(n_1+1)}2.
$$

Also,

$$
U_1+U_2=n_1n_2.
$$

The Mann–Whitney and Wilcoxon rank-sum tests are equivalent formulations.
  $mat_mann_whitney_u_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mann–Whitney U and Wilcoxon rank-sum statistics'
  );

-- ------------------------------------------------------------
-- 110 · Pairwise-ordering interpretation of U
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Pairwise-ordering interpretation of U',
  $mat_mann_whitney_u_110$
Ignoring ties, $U$ counts cross-group pairs ordered in one direction.

Scaled by $n_1n_2$, it estimates a superiority probability such as

$$
P(X>Y).
$$

With ties, half-weighting equal pairs gives a common probabilistic-index interpretation.
  $mat_mann_whitney_u_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop the substantive meaning of the estimand or statistic.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pairwise-ordering interpretation of U'
  );

-- ------------------------------------------------------------
-- 120 · Null expectation and variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Null expectation and variance',
  $mat_mann_whitney_u_120$
Under exchangeability and no ties,

$$
E(U)=\frac{n_1n_2}{2}
$$

and

$$
\operatorname{Var}(U)
=
\frac{n_1n_2(n_1+n_2+1)}{12}.
$$
  $mat_mann_whitney_u_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from probability, sums of squares or rank theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Null expectation and variance'
  );

-- ------------------------------------------------------------
-- 130 · Manual calculation from pooled ranks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Manual calculation from pooled ranks',
  $mat_mann_whitney_u_130$
If group A has ranks

$$
1,3,5
$$

then $R_A=9$ and

$$
U_A=9-\frac{3(4)}2=3.
$$

The complementary statistic is

$$
U_B=9-3=6.
$$
  $mat_mann_whitney_u_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Manual calculation from pooled ranks'
  );

-- ------------------------------------------------------------
-- 140 · Exact permutation distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Exact permutation distribution',
  $mat_mann_whitney_u_140$
Under exchangeable group labels, every allocation of pooled ranks to fixed group sizes is equally likely.

Exact inference enumerates this finite assignment space and avoids asymptotic approximation.
  $mat_mann_whitney_u_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact permutation distribution'
  );

-- ------------------------------------------------------------
-- 150 · Normal approximation and tie correction
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Normal approximation and tie correction',
  $mat_mann_whitney_u_150$
For larger samples,

$$
Z=\frac{U-E(U)}{\sqrt{\operatorname{Var}(U)}}
$$

is approximately standard normal.

Tie corrections reduce the variance appropriately, and continuity corrections may be used because $U$ is discrete.
  $mat_mann_whitney_u_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal approximation and tie correction'
  );

-- ------------------------------------------------------------
-- 160 · Why Mann–Whitney is not automatically a median test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why Mann–Whitney is not automatically a median test',
  $mat_mann_whitney_u_160$
Groups can have equal medians but different spreads or shapes.

Mann–Whitney can detect those differences because it is based on relative ordering, not medians alone.

A pure location-shift interpretation requires stronger assumptions.
  $mat_mann_whitney_u_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Show why a common shortcut or interpretation can fail.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why Mann–Whitney is not automatically a median test'
  );

-- ------------------------------------------------------------
-- 170 · Connection to ROC AUC
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Connection to ROC AUC',
  $mat_mann_whitney_u_170$
The area under an ROC curve can be written as the probability that a randomly chosen case has a larger score than a randomly chosen control, with ties handled appropriately.

This is the same pairwise-ordering structure underlying normalized $U$.
  $mat_mann_whitney_u_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Connection to ROC AUC'
  );

-- ------------------------------------------------------------
-- 180 · Rank-biserial and probabilistic effect sizes
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Rank-biserial and probabilistic effect sizes',
  $mat_mann_whitney_u_180$
Rank-based effect sizes can be expressed through the superiority probability and rescaled to ranges such as $[-1,1]$.

Effect magnitude should accompany the p-value whenever interpretation matters.
  $mat_mann_whitney_u_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Rank-biserial and probabilistic effect sizes'
  );

-- ------------------------------------------------------------
-- 190 · Hodges–Lehmann location shift
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Hodges–Lehmann location shift',
  $mat_mann_whitney_u_190$
Under a location-shift model, pairwise differences

$$
X_i-Y_j
$$

can be used to estimate the shift through a Hodges–Lehmann estimator.
  $mat_mann_whitney_u_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Hodges–Lehmann location shift'
  );

-- ------------------------------------------------------------
-- 200 · Asymptotic efficiency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Asymptotic efficiency',
  $mat_mann_whitney_u_200$
Under normal distributions, Mann–Whitney retains high asymptotic efficiency relative to the two-sample t test.

Under some heavy-tailed distributions, ranks can yield greater efficiency because extreme magnitudes have limited influence.
  $mat_mann_whitney_u_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Asymptotic efficiency'
  );

-- ------------------------------------------------------------
-- 210 · Unequal shapes and heteroskedasticity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Unequal shapes and heteroskedasticity',
  $mat_mann_whitney_u_210$
When groups differ strongly in spread, skewness or discreteness, a significant U test can reflect more than a location shift.

Interpretation should focus on stochastic ordering or general distributional difference.
  $mat_mann_whitney_u_210$,
  210,
  'draft',
  'research',
  5,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Unequal shapes and heteroskedasticity'
  );

-- ------------------------------------------------------------
-- 220 · Permutation test versus rank test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Permutation test versus rank test',
  $mat_mann_whitney_u_220$
A permutation test is a general reference-distribution strategy and can use means, ranks or other statistics.

Mann–Whitney is specifically rank-based.

Its exactness and its robustness come from different ingredients.
  $mat_mann_whitney_u_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Permutation test versus rank test'
  );

-- ------------------------------------------------------------
-- 230 · Mann–Whitney U in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Mann–Whitney U in R and Python',
  $mat_mann_whitney_u_230$
## R

```r
wilcox.test(
  x, y,
  paired=FALSE,
  exact=NULL,
  conf.int=TRUE
)
```

## Python

```python
from scipy.stats import mannwhitneyu

mannwhitneyu(
    x, y,
    alternative="two-sided",
    method="auto"
)
```
  $mat_mann_whitney_u_230$,
  230,
  'draft',
  'masters',
  4,
  10,
  'Connect the method to reproducible R and Python workflows.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mann–Whitney U in R and Python'
  );

-- ------------------------------------------------------------
-- 240 · Interpretation beyond the p-value
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Interpretation beyond the p-value',
  $mat_mann_whitney_u_240$
If the estimated superiority probability is

$$
0.68,
$$

a useful interpretation is that a randomly selected observation from group A exceeds one from group B about 68% of the time, under the chosen orientation and tie convention.
  $mat_mann_whitney_u_240$,
  240,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Work through a concrete calculation or interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interpretation beyond the p-value'
  );

-- ------------------------------------------------------------
-- 250 · Graphical intuition: rank methods compare relative ordering
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: rank methods compare relative ordering',
  $mat_mann_whitney_u_250$
![Mann–Whitney distributions](/academic/nonparametric-methods/mann-whitney-u.svg)

The procedure is driven by pooled ordering rather than raw Euclidean distance between measurements.
  $mat_mann_whitney_u_250$,
  250,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact statistical meaning.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: rank methods compare relative ordering'
  );

-- ------------------------------------------------------------
-- 260 · Common errors and mastery checks: Mann–Whitney U
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Mann–Whitney U',
  $mat_mann_whitney_u_260$
Common errors include calling the procedure a universal median test, ignoring ties, using it mechanically whenever normality is questioned and reporting significance without a rank-based effect estimate.

### Mastery check

Mann–Whitney is fundamentally a cross-group ordering test under exchangeability.
  $mat_mann_whitney_u_260$,
  260,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Mann–Whitney U'
  );

-- ------------------------------------------------------------
-- 270 · Mann–Whitney decision framework
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Mann–Whitney decision framework',
  $mat_mann_whitney_u_270$
Use the method when groups are independent, ranking is meaningful and a rank-based distributional comparison matches the scientific question.

If a location-shift interpretation is desired, inspect whether group shapes are sufficiently comparable.
  $mat_mann_whitney_u_270$,
  270,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate method selection and design principles.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'mann-whitney-u'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mann–Whitney decision framework'
  );


-- ============================================================
-- WILCOXON-SIGNED-RANK
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Wilcoxon signed-rank test for paired differences
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Wilcoxon signed-rank test for paired differences',
  $mat_wilcoxon_signed_rank_100$
For paired observations define

$$
D_i=Y_{i2}-Y_{i1}.
$$

Remove zero differences, rank the absolute values $|D_i|$ and restore their signs.

The signed-rank statistic sums the ranks attached to positive or negative differences.
  $mat_wilcoxon_signed_rank_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Wilcoxon signed-rank test for paired differences'
  );

-- ------------------------------------------------------------
-- 110 · Manual signed-rank calculation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Manual signed-rank calculation',
  $mat_wilcoxon_signed_rank_110$
For nonzero differences

$$
-1,\quad2,\quad4,
$$

the absolute ranks are

$$
1,\quad2,\quad3.
$$

Thus

$$
W_+=5,
\qquad
W_-=1.
$$
  $mat_wilcoxon_signed_rank_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Manual signed-rank calculation'
  );

-- ------------------------------------------------------------
-- 120 · Symmetry behind the usual location interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'assumption',
  'Symmetry behind the usual location interpretation',
  $mat_wilcoxon_signed_rank_120$
The standard location interpretation assumes paired differences are symmetrically distributed around a central value.

Under the null, sign-flip symmetry then supports the signed-rank reference distribution.
  $mat_wilcoxon_signed_rank_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'State precisely the assumptions required for a particular inferential claim.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Symmetry behind the usual location interpretation'
  );

-- ------------------------------------------------------------
-- 130 · Null expectation and variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Null expectation and variance',
  $mat_wilcoxon_signed_rank_130$
With $m$ nonzero untied differences,

$$
E(W_+)=\frac{m(m+1)}4
$$

and

$$
\operatorname{Var}(W_+)
=
\frac{m(m+1)(2m+1)}{24}.
$$
  $mat_wilcoxon_signed_rank_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from probability, sums of squares or rank theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Null expectation and variance'
  );

-- ------------------------------------------------------------
-- 140 · Exact signed-rank distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Exact signed-rank distribution',
  $mat_wilcoxon_signed_rank_140$
Under the null sign-flip structure, all sign configurations of ranked absolute differences are equally likely.

Exact inference enumerates the corresponding signed-rank sums.
  $mat_wilcoxon_signed_rank_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact signed-rank distribution'
  );

-- ------------------------------------------------------------
-- 150 · Normal approximation and tie corrections
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Normal approximation and tie corrections',
  $mat_wilcoxon_signed_rank_150$
For large $m$, the centered and scaled signed-rank statistic is approximately normal.

Ties in absolute differences require variance correction, and zeros reduce the effective signed-rank sample.
  $mat_wilcoxon_signed_rank_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal approximation and tie corrections'
  );

-- ------------------------------------------------------------
-- 160 · Signed-rank versus sign test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Signed-rank versus sign test',
  $mat_wilcoxon_signed_rank_160$
The sign test uses only the direction of each paired difference.

Signed-rank additionally uses the ordering of absolute magnitudes.

This can improve power when the symmetry structure is appropriate.
  $mat_wilcoxon_signed_rank_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Signed-rank versus sign test'
  );

-- ------------------------------------------------------------
-- 170 · Signed-rank versus paired t test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Signed-rank versus paired t test',
  $mat_wilcoxon_signed_rank_170$
The paired t test uses raw difference magnitudes and targets the mean difference.

Signed-rank uses ranks and is less sensitive to extreme magnitudes.

The methods target different structures and neither dominates universally.
  $mat_wilcoxon_signed_rank_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Signed-rank versus paired t test'
  );

-- ------------------------------------------------------------
-- 180 · Hodges–Lehmann estimator for paired shifts
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Hodges–Lehmann estimator for paired shifts',
  $mat_wilcoxon_signed_rank_180$
Walsh averages of paired differences can be used to form a Hodges–Lehmann shift estimate associated with signed-rank inference.

This provides an effect estimate rather than only a test decision.
  $mat_wilcoxon_signed_rank_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Hodges–Lehmann estimator for paired shifts'
  );

-- ------------------------------------------------------------
-- 190 · Pseudo-median and location-shift interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Pseudo-median and location-shift interpretation',
  $mat_wilcoxon_signed_rank_190$
Under suitable symmetry and shift assumptions, signed-rank inference can be framed in terms of a central location or pseudo-median of the difference distribution.

Without those assumptions, interpretation should be more cautious.
  $mat_wilcoxon_signed_rank_190$,
  190,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop the substantive meaning of the estimand or statistic.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pseudo-median and location-shift interpretation'
  );

-- ------------------------------------------------------------
-- 200 · Skewed paired differences
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Skewed paired differences',
  $mat_wilcoxon_signed_rank_200$
Strong skewness can undermine the simple symmetric-location interpretation.

The sign test, direct interval estimation or a model reflecting the actual difference distribution may then better match the scientific target.
  $mat_wilcoxon_signed_rank_200$,
  200,
  'draft',
  'research',
  5,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Skewed paired differences'
  );

-- ------------------------------------------------------------
-- 210 · Many zeros and tied differences
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Many zeros and tied differences',
  $mat_wilcoxon_signed_rank_210$
Discrete outcomes can generate many zero or tied absolute differences.

Effective sample size shrinks and exact or tie-corrected distributions become important.
  $mat_wilcoxon_signed_rank_210$,
  210,
  'draft',
  'research',
  5,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Many zeros and tied differences'
  );

-- ------------------------------------------------------------
-- 220 · Sign-flip permutation reasoning
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Sign-flip permutation reasoning',
  $mat_wilcoxon_signed_rank_220$
Under symmetry around zero, changing the signs of observed absolute differences generates a null reference distribution.

The signed-rank statistic uses this sign-flip structure together with rank magnitudes.
  $mat_wilcoxon_signed_rank_220$,
  220,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sign-flip permutation reasoning'
  );

-- ------------------------------------------------------------
-- 230 · Asymptotic relative efficiency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Asymptotic relative efficiency',
  $mat_wilcoxon_signed_rank_230$
Under normal paired differences, signed-rank inference retains high asymptotic efficiency relative to the paired t test.

Under heavy tails it can outperform the t test because ranks limit the effect of extremes.
  $mat_wilcoxon_signed_rank_230$,
  230,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Asymptotic relative efficiency'
  );

-- ------------------------------------------------------------
-- 240 · Wilcoxon signed-rank in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Wilcoxon signed-rank in R and Python',
  $mat_wilcoxon_signed_rank_240$
## R

```r
wilcox.test(
  before, after,
  paired=TRUE,
  exact=NULL,
  conf.int=TRUE
)
```

## Python

```python
from scipy.stats import wilcoxon

wilcoxon(
    after, before,
    alternative="two-sided",
    zero_method="wilcox"
)
```
  $mat_wilcoxon_signed_rank_240$,
  240,
  'draft',
  'masters',
  4,
  10,
  'Connect the method to reproducible R and Python workflows.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Wilcoxon signed-rank in R and Python'
  );

-- ------------------------------------------------------------
-- 250 · Paired interpretation with an effect estimate
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Paired interpretation with an effect estimate',
  $mat_wilcoxon_signed_rank_250$
If most differences are positive and the Hodges–Lehmann shift estimate is

$$
2.4
$$

units, report both the rank-based evidence and the estimated shift rather than only the p-value.
  $mat_wilcoxon_signed_rank_250$,
  250,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Work through a concrete calculation or interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Paired interpretation with an effect estimate'
  );

-- ------------------------------------------------------------
-- 260 · Graphical intuition: signed ranks combine direction and ordered magnitude
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: signed ranks combine direction and ordered magnitude',
  $mat_wilcoxon_signed_rank_260$
![Signed ranks](/academic/nonparametric-methods/wilcoxon-signed-rank.svg)

Large positive differences contribute large positive ranks; large negative differences contribute large negative ranks.
  $mat_wilcoxon_signed_rank_260$,
  260,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact statistical meaning.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: signed ranks combine direction and ordered magnitude'
  );

-- ------------------------------------------------------------
-- 270 · Common errors and mastery checks: Wilcoxon signed-rank
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Wilcoxon signed-rank',
  $mat_wilcoxon_signed_rank_270$
Common errors include using the method for independent groups, calling it a completely assumption-free median test, ignoring zero/tied differences and assuming it is always preferable to the paired t test.

### Mastery check

Signed-rank is a paired rank procedure whose standard location interpretation relies on symmetry of the paired-difference distribution.
  $mat_wilcoxon_signed_rank_270$,
  270,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced Nonparametric Methods Standard v0.1. Canonical synthesis spanning BSc rank-based inference, MSc exact/asymptotic distribution theory and research-level effect interpretation, permutation reasoning and robust efficiency; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'wilcoxon-signed-rank'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Wilcoxon signed-rank'
  );
