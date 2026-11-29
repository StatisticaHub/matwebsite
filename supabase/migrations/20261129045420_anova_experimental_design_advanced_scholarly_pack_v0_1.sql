-- ============================================================
-- MAT ANOVA & EXPERIMENTAL DESIGN — ADVANCED SCHOLARLY PACK v0.1
-- Objectives: 35
-- Blocks: 54
-- All new blocks intentionally inserted as draft.
-- ============================================================

-- LEARNING OBJECTIVES

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Formulate one-way ANOVA as a comparison of group means within a common-error linear model.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute total, between-group and within-group sums of squares from raw data.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the decomposition SST = SSB + SSW.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive ANOVA degrees of freedom and mean squares.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct and interpret the ANOVA F statistic.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why the F statistic compares signal between groups with noise within groups.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect one-way ANOVA exactly to regression with treatment indicators.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State the assumptions supporting exact classical F inference and distinguish them from assumptions needed only for unbiased estimation.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use planned contrasts and post-hoc procedures while controlling multiplicity.',
  'apply',
  90
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare classical ANOVA with Welch ANOVA under unequal variances.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret eta-squared, omega-squared and related effect-size measures.',
  'analyse',
  110
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect ANOVA to randomization inference, permutation testing and general linear-model F tests.',
  'evaluate',
  120
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define randomisation as assignment by a known probability mechanism rather than merely haphazard allocation.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain how randomisation protects treatment comparisons from systematic baseline differences in expectation.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct simple, complete and stratified random allocation schemes.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect random assignment to exchangeability and design-based causal inference.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use the potential-outcomes framework to define treatment effects under random assignment.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct a randomisation test under a sharp null hypothesis.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish allocation concealment, blinding and random sequence generation.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess covariate balance without treating significance tests of baseline imbalance as required diagnostics.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain restricted, permuted-block and covariate-adaptive randomisation.',
  'analyse',
  90
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise consequences of cluster randomisation, noncompliance and interference.',
  'evaluate',
  100
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect randomisation to unbiased estimators and randomisation-based standard errors.',
  'analyse',
  110
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Balance ethical, logistical and inferential considerations in experimental allocation.',
  'evaluate',
  120
from public.academic_concepts c
where c.slug = 'randomisation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define blocking as grouping similar experimental units before treatment comparison.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct randomized complete block designs and identify block and treatment effects.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why blocking can reduce residual variance and increase precision.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the additive randomized-block model and variance decomposition.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish blocking from stratification, matching and clustering.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise treatment-by-block interaction and the limits of an additive block model.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use matched-pair designs as two-treatment special cases of blocking.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect blocking to regression adjustment and fixed-effects models.',
  'analyse',
  80
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand incomplete block designs and why balance matters.',
  'evaluate',
  90
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain Latin-square designs as control of two nuisance blocking factors.',
  'analyse',
  100
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess when blocking helps, when it wastes degrees of freedom and when poor block choice can harm precision.',
  'evaluate',
  110
from public.academic_concepts c
where c.slug = 'blocking'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- ANOVA-F-STATISTIC
-- ============================================================

-- ------------------------------------------------------------
-- 100 · One-way ANOVA model and hypotheses
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'One-way ANOVA model and hypotheses',
  $mat_anova_f_statistic_100$
For groups $j=1,\ldots,k$ and observations $i=1,\ldots,n_j$,

$$
Y_{ij}=\mu_j+\varepsilon_{ij}.
$$

The one-way ANOVA null is

$$
H_0:\mu_1=\cdots=\mu_k.
$$

The alternative is that at least one group mean differs. One-way ANOVA is equivalently a linear model with a categorical predictor.
  $mat_anova_f_statistic_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'One-way ANOVA model and hypotheses'
  );

-- ------------------------------------------------------------
-- 110 · Total, between-group and within-group variation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Total, between-group and within-group variation',
  $mat_anova_f_statistic_110$
Let $\bar Y$ be the grand mean and $\bar Y_j$ the group-$j$ mean.

$$
SST=\sum_j\sum_i(Y_{ij}-\bar Y)^2,
$$

$$
SSB=\sum_j n_j(\bar Y_j-\bar Y)^2,
$$

and

$$
SSW=\sum_j\sum_i(Y_{ij}-\bar Y_j)^2.
$$
  $mat_anova_f_statistic_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Total, between-group and within-group variation'
  );

-- ------------------------------------------------------------
-- 120 · Deriving SST = SSB + SSW
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving SST = SSB + SSW',
  $mat_anova_f_statistic_120$
Use

$$
Y_{ij}-\bar Y
=
(Y_{ij}-\bar Y_j)+(\bar Y_j-\bar Y).
$$

After squaring and summing, the cross-term is zero because deviations from each group mean sum to zero.

Hence

$$
SST=SSB+SSW.
$$
  $mat_anova_f_statistic_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from probability, sums of squares or rank theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving SST = SSB + SSW'
  );

-- ------------------------------------------------------------
-- 130 · Degrees of freedom and mean squares
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Degrees of freedom and mean squares',
  $mat_anova_f_statistic_130$
With total sample size $n$ and $k$ groups,

$$
df_T=n-1,\qquad df_B=k-1,\qquad df_W=n-k.
$$

Define

$$
MSB=\frac{SSB}{k-1},
\qquad
MSW=\frac{SSW}{n-k}.
$$
  $mat_anova_f_statistic_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from probability, sums of squares or rank theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Degrees of freedom and mean squares'
  );

-- ------------------------------------------------------------
-- 140 · The ANOVA F statistic
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'The ANOVA F statistic',
  $mat_anova_f_statistic_140$
The classical statistic is

$$
F=\frac{MSB}{MSW}.
$$

Under $H_0$ with independent Gaussian errors of common variance,

$$
F\sim F_{k-1,n-k}.
$$

Large values indicate between-group signal that is large relative to within-group noise.
  $mat_anova_f_statistic_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Derive a central formula from probability, sums of squares or rank theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The ANOVA F statistic'
  );

-- ------------------------------------------------------------
-- 150 · Expected mean squares under null and alternative
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Expected mean squares under null and alternative',
  $mat_anova_f_statistic_150$
Under $H_0$,

$$
E(MSB)=E(MSW)=\sigma^2.
$$

Under unequal means, the expected numerator contains an additional nonnegative term representing systematic between-group differences.

This is why the F ratio rises under alternatives.
  $mat_anova_f_statistic_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'State and explain a reusable theoretical result.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Expected mean squares under null and alternative'
  );

-- ------------------------------------------------------------
-- 160 · ANOVA as a regression model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'ANOVA as a regression model',
  $mat_anova_f_statistic_160$
With an intercept and $k-1$ treatment indicators, one-way ANOVA is ordinary least squares.

The equal-means null becomes a joint linear restriction on the treatment coefficients.

Thus the ANOVA F statistic is a special case of the general linear-model F test.
  $mat_anova_f_statistic_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'ANOVA as a regression model'
  );

-- ------------------------------------------------------------
-- 170 · Assumptions for exact classical F inference
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'assumption',
  'Assumptions for exact classical F inference',
  $mat_anova_f_statistic_170$
Exact classical F inference uses independent units, a correctly specified group mean structure, common group variance and Gaussian errors.

These assumptions support the exact reference distribution.

They should not be confused with assumptions required merely to define or estimate the group means.
  $mat_anova_f_statistic_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'State precisely the assumptions required for a particular inferential claim.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Assumptions for exact classical F inference'
  );

-- ------------------------------------------------------------
-- 180 · Welch ANOVA under unequal variances
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Welch ANOVA under unequal variances',
  $mat_anova_f_statistic_180$
Welch ANOVA modifies weighting and degrees of freedom when group variances differ.

It is often preferable to pooled-variance ANOVA under substantial heteroskedasticity, particularly with unequal group sizes.
  $mat_anova_f_statistic_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Welch ANOVA under unequal variances'
  );

-- ------------------------------------------------------------
-- 190 · Planned contrasts
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Planned contrasts',
  $mat_anova_f_statistic_190$
A contrast is

$$
L=\sum_j c_j\mu_j,
\qquad
\sum_j c_j=0.
$$

Planned contrasts target scientifically motivated comparisons directly and can be more informative than an omnibus test followed by all possible pairwise comparisons.
  $mat_anova_f_statistic_190$,
  190,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Planned contrasts'
  );

-- ------------------------------------------------------------
-- 200 · Post-hoc multiple comparisons
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Post-hoc multiple comparisons',
  $mat_anova_f_statistic_200$
Tukey procedures control familywise error for all pairwise mean comparisons.

Holm and Bonferroni approaches apply more generally.

The comparison family should be specified by the scientific claims rather than selected mechanically after significance.
  $mat_anova_f_statistic_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Post-hoc multiple comparisons'
  );

-- ------------------------------------------------------------
-- 210 · What a significant omnibus F test does and does not say
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'What a significant omnibus F test does and does not say',
  $mat_anova_f_statistic_210$
Rejecting the ANOVA null establishes evidence against equality of all group means.

It does not identify which groups differ, quantify the important contrasts or establish practical importance.

Follow-up estimation and multiplicity-aware comparisons are required.
  $mat_anova_f_statistic_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'What a significant omnibus F test does and does not say'
  );

-- ------------------------------------------------------------
-- 220 · Eta-squared and omega-squared effect sizes
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Eta-squared and omega-squared effect sizes',
  $mat_anova_f_statistic_220$
A common sample measure is

$$
\eta^2=\frac{SSB}{SST}.
$$

Omega-squared introduces a finite-sample correction and is often used as an estimator of population variance explained by group membership.

Effect sizes should be interpreted in substantive context.
  $mat_anova_f_statistic_220$,
  220,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Eta-squared and omega-squared effect sizes'
  );

-- ------------------------------------------------------------
-- 230 · ANOVA and randomization inference
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'ANOVA and randomization inference',
  $mat_anova_f_statistic_230$
In randomized experiments, treatment labels can be permuted according to the assignment mechanism.

A randomization distribution of an ANOVA-style statistic gives design-based inference under a sharp null without relying on Gaussian outcome errors.
  $mat_anova_f_statistic_230$,
  230,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'ANOVA and randomization inference'
  );

-- ------------------------------------------------------------
-- 240 · Unbalanced designs and unequal variances
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Unbalanced designs and unequal variances',
  $mat_anova_f_statistic_240$
Unequal group sizes can magnify the effect of heteroskedasticity on the classical F test.

Balanced designs are typically more robust because the pooled variance estimate is not dominated by a particular group-size/variance combination.
  $mat_anova_f_statistic_240$,
  240,
  'draft',
  'research',
  5,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Unbalanced designs and unequal variances'
  );

-- ------------------------------------------------------------
-- 250 · Worked one-way ANOVA structure
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked one-way ANOVA structure',
  $mat_anova_f_statistic_250$
Suppose three equal-sized groups have means

$$
10,\quad 12,\quad 16
$$

and $n_j=10$.

The grand mean is

$$
12.667.
$$

Then

$$
SSB
=
10[(10-12.667)^2+(12-12.667)^2+(16-12.667)^2].
$$

The F statistic compares the resulting between-group mean square with the within-group mean square.
  $mat_anova_f_statistic_250$,
  250,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Work through a concrete calculation or interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked one-way ANOVA structure'
  );

-- ------------------------------------------------------------
-- 260 · One-way ANOVA in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'One-way ANOVA in R and Python',
  $mat_anova_f_statistic_260$
## R

```r
fit <- aov(y ~ group, data = dat)
summary(fit)
TukeyHSD(fit)
```

## Python

```python
import statsmodels.api as sm
from statsmodels.formula.api import ols

fit = ols("y ~ C(group)", data=df).fit()
sm.stats.anova_lm(fit, typ=2)
```
  $mat_anova_f_statistic_260$,
  260,
  'draft',
  'masters',
  4,
  10,
  'Connect the method to reproducible R and Python workflows.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'One-way ANOVA in R and Python'
  );

-- ------------------------------------------------------------
-- 270 · Graphical intuition: ANOVA compares between- and within-group variability
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: ANOVA compares between- and within-group variability',
  $mat_anova_f_statistic_270$
![ANOVA groups](/academic/anova-experimental-design/anova-f-statistic.svg)

The F statistic grows when group means separate relative to the spread remaining inside groups.
  $mat_anova_f_statistic_270$,
  270,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact statistical meaning.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: ANOVA compares between- and within-group variability'
  );

-- ------------------------------------------------------------
-- 280 · Common errors and mastery checks: ANOVA
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: ANOVA',
  $mat_anova_f_statistic_280$
Common errors include describing ANOVA as a test of variances, claiming every pair differs after a significant F test, ignoring multiplicity, and treating raw-outcome normality as the only diagnostic question.

### Mastery check

The F ratio compares a between-group signal mean square with a within-group error mean square.
  $mat_anova_f_statistic_280$,
  280,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'anova-f-statistic'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: ANOVA'
  );


-- ============================================================
-- RANDOMISATION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Randomisation as a probability-based assignment mechanism
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Randomisation as a probability-based assignment mechanism',
  $mat_randomisation_100$
Randomisation assigns experimental units to treatments using a known probability rule.

It differs from alternation, convenience assignment or investigator discretion.

The known assignment mechanism is the foundation of design-based inference.
  $mat_randomisation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Randomisation as a probability-based assignment mechanism'
  );

-- ------------------------------------------------------------
-- 110 · Potential outcomes and causal effects
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Potential outcomes and causal effects',
  $mat_randomisation_110$
Let

$$
Y_i(1)
$$

and

$$
Y_i(0)
$$

denote potential outcomes.

The individual treatment effect is

$$
Y_i(1)-Y_i(0).
$$

Only one potential outcome is observed for each unit, and random assignment supports unbiased group comparisons.
  $mat_randomisation_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Potential outcomes and causal effects'
  );

-- ------------------------------------------------------------
-- 120 · Why randomisation protects against systematic confounding
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Why randomisation protects against systematic confounding',
  $mat_randomisation_120$
Under complete randomisation, assignment is statistically independent of pre-treatment potential outcomes and covariates by design.

Chance imbalances may occur, but they arise from a known probability mechanism rather than systematic treatment selection.
  $mat_randomisation_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'State and explain a reusable theoretical result.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why randomisation protects against systematic confounding'
  );

-- ------------------------------------------------------------
-- 130 · Complete randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Complete randomisation',
  $mat_randomisation_130$
With fixed treatment-arm sizes, sample treatment assignments uniformly from all allocations satisfying those sizes.

This yields known assignment probabilities for every allowed allocation.
  $mat_randomisation_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Complete randomisation'
  );

-- ------------------------------------------------------------
-- 140 · Stratified randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Stratified randomisation',
  $mat_randomisation_140$
Randomisation can occur within levels of an important baseline prognostic factor.

This can improve balance and precision while preserving random allocation inside each stratum.
  $mat_randomisation_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Stratified randomisation'
  );

-- ------------------------------------------------------------
-- 150 · Permuted-block randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Permuted-block randomisation',
  $mat_randomisation_150$
Permuted blocks maintain approximate balance during enrollment.

Assignments are randomly permuted within blocks.

Variable block sizes can reduce predictability when investigators might otherwise infer upcoming assignments.
  $mat_randomisation_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Permuted-block randomisation'
  );

-- ------------------------------------------------------------
-- 160 · Allocation concealment versus blinding
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Allocation concealment versus blinding',
  $mat_randomisation_160$
Allocation concealment prevents knowledge of the upcoming assignment before enrollment.

Blinding prevents knowledge of assigned treatment after allocation.

Sequence generation, concealment and blinding address distinct bias mechanisms.
  $mat_randomisation_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Allocation concealment versus blinding'
  );

-- ------------------------------------------------------------
-- 170 · Randomisation tests under a sharp null
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Randomisation tests under a sharp null',
  $mat_randomisation_170$
Under

$$
Y_i(1)=Y_i(0)
$$

for every unit, the unobserved potential outcomes are determined by the observed ones.

Enumerate or simulate assignments permitted by the design and recompute the statistic to obtain an exact randomization reference distribution.
  $mat_randomisation_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Randomisation tests under a sharp null'
  );

-- ------------------------------------------------------------
-- 180 · Randomisation-based variance and Neyman inference
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Randomisation-based variance and Neyman inference',
  $mat_randomisation_180$
For

$$
\hat\tau=\bar Y_T-\bar Y_C,
$$

randomisation theory gives design-based variance formulas.

Neyman's framework targets the average treatment effect without requiring a parametric outcome distribution.
  $mat_randomisation_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Randomisation-based variance and Neyman inference'
  );

-- ------------------------------------------------------------
-- 190 · Baseline balance and significance testing
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Baseline balance and significance testing',
  $mat_randomisation_190$
Random assignment does not guarantee identical baseline covariates in one realized experiment.

Formal p-values comparing baseline variables are often unnecessary because the randomisation mechanism is already known.

Substantive prognostic imbalance and pre-specified adjustment are more informative.
  $mat_randomisation_190$,
  190,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Baseline balance and significance testing'
  );

-- ------------------------------------------------------------
-- 200 · Covariate-adaptive randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Covariate-adaptive randomisation',
  $mat_randomisation_200$
Minimisation and biased-coin procedures use baseline covariates to improve ongoing arm balance.

When assignment probabilities depart materially from simple randomisation, inference should respect the actual design.
  $mat_randomisation_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Covariate-adaptive randomisation'
  );

-- ------------------------------------------------------------
-- 210 · Cluster randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Cluster randomisation',
  $mat_randomisation_210$
When clusters rather than individuals are randomized, observations inside clusters are correlated.

Precision depends strongly on the number of independent clusters and the intraclass correlation.
  $mat_randomisation_210$,
  210,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Cluster randomisation'
  );

-- ------------------------------------------------------------
-- 220 · Interference and treatment spillovers
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Interference and treatment spillovers',
  $mat_randomisation_220$
If one unit's treatment changes another unit's outcome, ordinary no-interference potential outcomes are insufficient.

Network, vaccination and educational experiments may require exposure mappings or cluster-level estimands.
  $mat_randomisation_220$,
  220,
  'draft',
  'research',
  5,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interference and treatment spillovers'
  );

-- ------------------------------------------------------------
-- 230 · Noncompliance after randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Noncompliance after randomisation',
  $mat_randomisation_230$
Random assignment and received treatment can differ.

Intention-to-treat analysis preserves the randomized comparison.

Instrumental-variable methods can use random assignment as an instrument under additional assumptions.
  $mat_randomisation_230$,
  230,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Noncompliance after randomisation'
  );

-- ------------------------------------------------------------
-- 240 · Ethical and logistical constraints on allocation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Ethical and logistical constraints on allocation',
  $mat_randomisation_240$
Randomisation must coexist with equipoise, consent, safety and logistics.

Unequal allocation can be justified by cost, recruitment or safety considerations, though it can reduce statistical efficiency for fixed total sample size.
  $mat_randomisation_240$,
  240,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Ethical and logistical constraints on allocation'
  );

-- ------------------------------------------------------------
-- 250 · Generate reproducible random assignments
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Generate reproducible random assignments',
  $mat_randomisation_250$
## R

```r
set.seed(2026)
assignment <- sample(
  rep(c("Control","Treatment"), each=50)
)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(2026)
assignment = np.array(["Control"]*50 + ["Treatment"]*50)
rng.shuffle(assignment)
```
  $mat_randomisation_250$,
  250,
  'draft',
  'masters',
  4,
  10,
  'Connect the method to reproducible R and Python workflows.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Generate reproducible random assignments'
  );

-- ------------------------------------------------------------
-- 260 · Graphical intuition: assignment is generated by chance, not outcome potential
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: assignment is generated by chance, not outcome potential',
  $mat_randomisation_260$
![Random allocation](/academic/anova-experimental-design/randomisation.svg)

Randomisation does not make groups identical; it makes differences arise from a known assignment process.
  $mat_randomisation_260$,
  260,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact statistical meaning.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: assignment is generated by chance, not outcome potential'
  );

-- ------------------------------------------------------------
-- 270 · Common errors and mastery checks: randomisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: randomisation',
  $mat_randomisation_270$
Common errors include using “random” to mean arbitrary, confusing concealment with blinding, expecting exact balance, and assuming randomisation automatically solves attrition or noncompliance.

### Mastery check

The inferential strength comes from the known assignment mechanism.
  $mat_randomisation_270$,
  270,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'randomisation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: randomisation'
  );


-- ============================================================
-- BLOCKING
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Blocking as design-stage control of nuisance variation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Blocking as design-stage control of nuisance variation',
  $mat_blocking_100$
Blocking groups experimental units that are similar on important pre-treatment characteristics.

Treatments are then compared within blocks to remove predictable nuisance variation from the residual error.
  $mat_blocking_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocking as design-stage control of nuisance variation'
  );

-- ------------------------------------------------------------
-- 110 · Randomized complete block design
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Randomized complete block design',
  $mat_blocking_110$
A common additive model is

$$
Y_{ij}=\mu+\tau_i+\beta_j+\varepsilon_{ij},
$$

where $\tau_i$ is a treatment effect and $\beta_j$ a block effect.

In a complete block design every block contains every treatment.
  $mat_blocking_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Establish the formal statistical object and its interpretation.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Randomized complete block design'
  );

-- ------------------------------------------------------------
-- 120 · Variance decomposition with block effects
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Variance decomposition with block effects',
  $mat_blocking_120$
Under an additive randomized-block model, total variation separates into treatment, block and residual components.

Blocking helps when block-to-block variation would otherwise inflate the residual sum of squares.
  $mat_blocking_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  13,
  'Derive a central formula from probability, sums of squares or rank theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance decomposition with block effects'
  );

-- ------------------------------------------------------------
-- 130 · Why blocking can improve precision
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Why blocking can improve precision',
  $mat_blocking_130$
If baseline severity strongly predicts outcome, comparing treatments within severity blocks removes much of the between-severity variation from the treatment-comparison noise.
  $mat_blocking_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why blocking can improve precision'
  );

-- ------------------------------------------------------------
-- 140 · Matched pairs as blocking
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Matched pairs as blocking',
  $mat_blocking_140$
With two treatments, matched pairs form blocks of size two.

One unit in each pair receives each treatment.

Analysis then focuses on within-pair differences.
  $mat_blocking_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Matched pairs as blocking'
  );

-- ------------------------------------------------------------
-- 150 · Blocking versus stratification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Blocking versus stratification',
  $mat_blocking_150$
Blocking and stratification both group similar units before comparison.

In trials, stratified randomisation is a common operational implementation of blocking on baseline covariates.
  $mat_blocking_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Clarify the structure, assumptions and interpretation of the method.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocking versus stratification'
  );

-- ------------------------------------------------------------
-- 160 · Blocking and regression adjustment
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Blocking and regression adjustment',
  $mat_blocking_160$
Including block indicators in a regression model reproduces fixed-block adjustment in classical blocked analysis.

Design-stage blocking and analysis-stage covariate adjustment are closely related but conceptually distinct.
  $mat_blocking_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocking and regression adjustment'
  );

-- ------------------------------------------------------------
-- 170 · Treatment-by-block interaction
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Treatment-by-block interaction',
  $mat_blocking_170$
The additive block model assumes treatment effects do not vary across blocks.

If treatment effects differ substantially by block, an interaction may be scientifically important and the simple additive model may be inadequate.
  $mat_blocking_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Treatment-by-block interaction'
  );

-- ------------------------------------------------------------
-- 180 · Incomplete block designs
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Incomplete block designs',
  $mat_blocking_180$
When every treatment cannot appear in every block, incomplete block designs are used.

Balanced incomplete block designs arrange treatment co-occurrence to preserve symmetric information for treatment contrasts.
  $mat_blocking_180$,
  180,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Incomplete block designs'
  );

-- ------------------------------------------------------------
-- 190 · Latin-square designs
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Latin-square designs',
  $mat_blocking_190$
A Latin square controls two nuisance blocking dimensions.

Each treatment appears once in every row and once in every column under an additive model.
  $mat_blocking_190$,
  190,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Latin-square designs'
  );

-- ------------------------------------------------------------
-- 200 · Blocking and random effects
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Blocking and random effects',
  $mat_blocking_200$
Blocks can be treated as fixed nuisance effects or as sampled levels from a wider population.

Mixed models represent random block effects when variance components or generalisation beyond observed blocks matter.
  $mat_blocking_200$,
  200,
  'draft',
  'research',
  5,
  13,
  'Bridge the method to advanced design, randomization, regression or asymptotic theory.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocking and random effects'
  );

-- ------------------------------------------------------------
-- 210 · When blocking can hurt
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'When blocking can hurt',
  $mat_blocking_210$
Blocking on variables unrelated to outcome can consume degrees of freedom without reducing residual noise.

Over-fragmented blocks can also complicate implementation or create sparse treatment comparisons.
  $mat_blocking_210$,
  210,
  'draft',
  'research',
  5,
  10,
  'Explain a setting where the ordinary interpretation or approximation needs care.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'When blocking can hurt'
  );

-- ------------------------------------------------------------
-- 220 · Blocking in multicentre experiments
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Blocking in multicentre experiments',
  $mat_blocking_220$
Centre is often a useful block because baseline outcome levels and recruitment patterns differ by site.

Randomisation within centre can protect local balance while preserving global treatment comparison.
  $mat_blocking_220$,
  220,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Connect theory to experimental or analytical practice.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocking in multicentre experiments'
  );

-- ------------------------------------------------------------
-- 230 · Blocked analysis in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Blocked analysis in R and Python',
  $mat_blocking_230$
## R

```r
fit <- lm(y ~ treatment + block, data=dat)
anova(fit)
```

## Python

```python
fit = sm.OLS.from_formula(
    "y ~ C(treatment) + C(block)",
    data=df
).fit()
```
  $mat_blocking_230$,
  230,
  'draft',
  'masters',
  4,
  10,
  'Connect the method to reproducible R and Python workflows.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocked analysis in R and Python'
  );

-- ------------------------------------------------------------
-- 240 · Graphical intuition: treatment contrasts are made within blocks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: treatment contrasts are made within blocks',
  $mat_blocking_240$
![Blocking](/academic/anova-experimental-design/blocking.svg)

Blocks can differ greatly in baseline outcome while treatment contrasts remain focused within comparable sets.
  $mat_blocking_240$,
  240,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Build graphical intuition while preserving the exact statistical meaning.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: treatment contrasts are made within blocks'
  );

-- ------------------------------------------------------------
-- 250 · Common errors and mastery checks: blocking
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: blocking',
  $mat_blocking_250$
Common errors include blocking after seeing outcomes, using many weak block variables, confusing blocking with cluster sampling and assuming treatment-by-block interaction cannot exist.

### Mastery check

Blocking is useful when it removes predictable pre-treatment nuisance variation.
  $mat_blocking_250$,
  250,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Correct common errors and consolidate mastery.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: blocking'
  );

-- ------------------------------------------------------------
-- 260 · Blocking design checklist
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Blocking design checklist',
  $mat_blocking_260$
A defensible blocking plan asks:

- Is the blocking variable known before treatment?
- Is it prognostic?
- Can treatments still be randomized within blocks?
- Are blocks large enough for the allocation structure?
- Does the analysis reflect the blocked design?
  $mat_blocking_260$,
  260,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate method selection and design principles.',
  'BSc foundations through MSc and research-level treatment.',
  'Probability, estimation, hypothesis testing and linear-model concepts as appropriate.',
  'MAT Advanced ANOVA & Experimental Design Standard v0.1. Canonical synthesis spanning BSc ANOVA and randomized experiments, MSc linear-model and design theory, and research-level randomization inference, blocking and robust alternatives; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'blocking'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Blocking design checklist'
  );
