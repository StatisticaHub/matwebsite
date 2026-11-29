begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — DESCRIPTIVE DISPERSION & SHAPE
-- Replace existing draft content/objectives for this domain.
-- Preserve review/approved/published content.
-- ================================================================

do $preflight$
begin
  if not exists (
    select 1
    from public.academic_concepts
    where slug in ('outliers','outlier-detection')
  ) then
    raise exception 'MAT v2 preflight: neither outliers nor outlier-detection concept exists';
  end if;
end
$preflight$;

delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    select id
    from public.academic_concepts
    where slug in ('variance', 'standard-deviation', 'interquartile-range', 'skewness', 'outliers', 'outlier-detection')
  );

-- Existing learning objectives are intentionally preserved.
-- academic_question_objectives references their stable IDs.
-- Deep-v2 objectives are added below using ON CONFLICT DO NOTHING.
-- Any legacy-objective cleanup must happen only after explicit question remapping.

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish population variance, random-variable variance and sample variance.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the computational identity Var(X)=E(X^2)-E(X)^2.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove non-negativity and characterize the zero-variance case.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive affine-transformation and linear-combination variance rules.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove unbiasedness of the conventional sample variance under iid sampling.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why n-1 appears and distinguish descriptive from inferential denominators.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect variance to Euclidean geometry, projection and sums of squares.',
  'analyse',
  70
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess sensitivity to outliers, heavy tails and finite-moment assumptions.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute and verify variance in R/Python with denominator and missing-data control.',
  'apply',
  90
from public.academic_concepts c
where c.slug = 'variance'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define population and sample standard deviation as square roots of variance.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain scale equivariance and preservation of original measurement units.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Standardize observations using z-scores and interpret standardized distances.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect standard deviation to RMS deviation and Gaussian probability geometry.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish SD from standard error and from robust spread measures.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess sensitivity to outliers and heavy-tailed distributions.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute, transform and simulate standard deviation in R/Python.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'standard-deviation'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define quartiles and IQR through quantiles of a distribution.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain quantile non-uniqueness in finite samples and software conventions.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute IQR and Tukey fences manually and computationally.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove affine equivariance of IQR under monotone linear rescaling.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare IQR with SD and MAD in robustness and efficiency.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect IQR to order statistics and asymptotic quantile theory.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Avoid treating Tukey-fence flags as automatic data errors.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'interquartile-range'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define distributional asymmetry and moment-based skewness.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'skewness'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive invariance/sign-change properties under affine transformations.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'skewness'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish tail direction from mean-median ordering heuristics.',
  'evaluate',
  30
from public.academic_concepts c
where c.slug = 'skewness'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare Pearson moment skewness with quantile-based robust measures.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'skewness'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess sampling instability of skewness under heavy tails and small samples.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'skewness'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute and visualize skewness in R/Python.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'skewness'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish statistical extremeness, data error, novelty and influential observations.',
  'understand',
  10
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use IQR fences, standardized scores and model-based residual diagnostics appropriately.',
  'apply',
  20
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise masking, swamping and failure of univariate rules in multivariate data.',
  'evaluate',
  30
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect outlier detection to robust statistics and influence functions.',
  'analyse',
  40
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Develop principled investigation, sensitivity and reporting workflows.',
  'evaluate',
  50
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
)
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Perform reproducible outlier diagnostics in R/Python without automatic deletion.',
  'apply',
  60
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
)
on conflict (concept_id, objective) do nothing;


-- ---------------------------------------------------------------
-- variance
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Variance from population dispersion to random-variable uncertainty',
  $mat_pre_v2_variance_100$
Variance measures squared dispersion around a mean. For a random variable $X$ with finite second moment,

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2],
\qquad
\mu=E(X).
$$

For a finite population $x_1,\ldots,x_N$,

$$
\sigma^2
=
\frac1N\sum_{i=1}^N(x_i-\mu)^2.
$$

For iid sample data $X_1,\ldots,X_n$, the conventional sample estimator is

$$
S^2
=
\frac{1}{n-1}
\sum_{i=1}^n(X_i-\bar X)^2.
$$

These formulas look similar but answer different questions. Population variance is a fixed descriptive feature of a finite population. $\operatorname{Var}(X)$ is a property of a probability law. $S^2$ is a random estimator whose value changes across samples.

The square has important consequences. It prevents positive and negative deviations from cancelling, emphasizes large departures, and produces algebra that interacts cleanly with inner products, orthogonal projections, covariance matrices, least squares and ANOVA.

![Variance intuition](/academic/descriptive-dispersion-shape/variance.svg)

Variance is measured in squared units. If $X$ is measured in cm, $\operatorname{Var}(X)$ is measured in cm$^2$. This is mathematically convenient but often less directly interpretable than standard deviation.
  $mat_pre_v2_variance_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Computational identity and affine transformation rules',
  $mat_pre_v2_variance_200$
Expand the defining square:

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2]
=
E(X^2-2\mu X+\mu^2).
$$

By linearity of expectation,

$$
\operatorname{Var}(X)
=
E(X^2)-2\mu E(X)+\mu^2
=
E(X^2)-\mu^2.
$$

Therefore

$$
\operatorname{Var}(X)
=
E(X^2)-[E(X)]^2.
$$

This identity is computationally useful but can be numerically unstable when $E(X^2)$ and $E(X)^2$ are both very large and close together.

For constants $a,b$,

$$
\operatorname{Var}(aX+b)
=
E[(aX+b-a\mu-b)^2]
=
a^2\operatorname{Var}(X).
$$

Thus shifts do not change variance and rescaling by $a$ multiplies variance by $a^2$.

For two variables,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

Independence implies zero covariance when second moments exist, so independent variances add. The converse is false: zero covariance does not generally imply independence.
  $mat_pre_v2_variance_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Why sample variance uses n-1: unbiasedness proof',
  $mat_pre_v2_variance_300$
Assume $X_1,\ldots,X_n$ are iid with mean $\mu$ and variance $\sigma^2$.

Use the identity

$$
\sum_{i=1}^n(X_i-\bar X)^2
=
\sum_{i=1}^n(X_i-\mu)^2
-
n(\bar X-\mu)^2.
$$

Take expectations. The first term has expectation

$$
n\sigma^2.
$$

Because

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n},
$$

the second term has expectation

$$
nE[(\bar X-\mu)^2]
=
n\frac{\sigma^2}{n}
=
\sigma^2.
$$

Hence

$$
E\left[
\sum_{i=1}^n(X_i-\bar X)^2
\right]
=
(n-1)\sigma^2.
$$

Therefore

$$
E(S^2)
=
E\left[
\frac{1}{n-1}
\sum_{i=1}^n(X_i-\bar X)^2
\right]
=
\sigma^2.
$$

The lost degree of freedom comes from estimating the unknown mean. Once deviations are centered around $\bar X$, they satisfy the linear constraint

$$
\sum_i(X_i-\bar X)=0,
$$

so only $n-1$ deviations are free.

Unbiasedness is not always the only criterion. Maximum-likelihood estimation of a normal variance uses denominator $n$, and biased shrinkage estimators can have lower mean squared error.
  $mat_pre_v2_variance_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Variance as geometry, quadratic form and covariance structure',
  $mat_pre_v2_variance_400$
For centered data vector

$$
d=(x_1-\bar x,\ldots,x_n-\bar x)^\top,
$$

the total sum of squares is

$$
d^\top d=\|d\|^2.
$$

This geometric object drives regression and ANOVA because orthogonal projections split squared length additively.

For random vector $X\in\mathbb R^p$, covariance matrix

$$
\Sigma
=
E[(X-\mu)(X-\mu)^\top]
$$

is positive semidefinite because for any vector $a$,

$$
a^\top\Sigma a
=
\operatorname{Var}(a^\top X)\ge0.
$$

Thus every variance of a linear combination is a quadratic form.

If second moments do not exist, classical variance is undefined. Heavy-tailed distributions such as the Cauchy distribution therefore require other measures of spread. Even when variance exists, its sample estimate can be unstable under contamination because squaring amplifies extreme observations.

Variance is consequently both foundational and model-dependent: it is ideal for quadratic-loss/Gaussian theory, but not a universally robust description of uncertainty.
  $mat_pre_v2_variance_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked variance analysis: descriptive, inferential and linear-combination views',
  $mat_pre_v2_variance_500$
Consider data

$$
4,\ 7,\ 7,\ 10,\ 12.
$$

The sample mean is

$$
\bar x=8.
$$

Squared deviations are

$$
16,\ 1,\ 1,\ 4,\ 16,
$$

so the sum of squares is 38.

The descriptive variance using denominator $n$ is

$$
38/5=7.6.
$$

The conventional unbiased sample variance is

$$
s^2=38/4=9.5.
$$

The sample standard deviation is

$$
s=\sqrt{9.5}\approx3.082.
$$

Now suppose an independent measurement error $E$ with variance $4$ is added to the true variable $X$ with variance $9.5$. Then

$$
\operatorname{Var}(X+E)=9.5+4=13.5
$$

when covariance is zero.

If instead the error is negatively correlated with the true value, the covariance term can reduce total variance. This is why variance addition is not simply a rule about sums; dependence structure matters.
  $mat_pre_v2_variance_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: variance definitions, numerical stability and simulation',
  $mat_pre_v2_variance_600$
## R

```r
x <- c(4,7,7,10,12)

mean((x-mean(x))^2)   # denominator n
var(x)                # denominator n-1
sd(x)

# verify unbiasedness by simulation
set.seed(1)
B <- 50000
n <- 8
s2 <- replicate(B, var(rnorm(n, sd=3)))
mean(s2)
```

The simulation mean should be close to $9$.

## Python

```python
import numpy as np

x=np.array([4,7,7,10,12],dtype=float)

np.var(x,ddof=0)
np.var(x,ddof=1)
np.std(x,ddof=1)

rng=np.random.default_rng(1)
B=50000
vals=[
    np.var(rng.normal(scale=3,size=8),ddof=1)
    for _ in range(B)
]
np.mean(vals)
```

For extremely large offsets, prefer stable library algorithms rather than calculating `mean(x**2)-mean(x)**2` directly, because catastrophic cancellation can produce large floating-point error.
  $mat_pre_v2_variance_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Variance mastery set with complete solutions',
  $mat_pre_v2_variance_700$
### 1. Prove $\operatorname{Var}(X)\ge0$.

The integrand $(X-\mu)^2$ is nonnegative almost surely, so its expectation is nonnegative.

### 2. When is variance exactly zero?

Only when $(X-\mu)^2=0$ almost surely, hence $X=\mu$ almost surely.

### 3. If $\operatorname{Var}(X)=5$, find $\operatorname{Var}(3X-7)$.

$$
9(5)=45.
$$

### 4. Why does independence imply variance addition?

Independence implies covariance zero, so the covariance term vanishes.

### 5. Why is $S^2$ random?

It is a function of random sample observations. Repeated samples produce different values.

### 6. Does a very large sample variance prove a data error?

No. It may reflect legitimate heavy tails, mixtures, true heterogeneity or errors. Investigation is required before deletion or correction.
  $mat_pre_v2_variance_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Variance can be finite, infinite, or scientifically misleading',
  $mat_pre_v2_variance_800$
Variance is not guaranteed to exist and, even when finite, need not be the most useful spread summary.

A standard Cauchy distribution has no finite second moment. The expression

$$
E[(X-\mu)^2]
$$

is not defined because even the mean is undefined. A finite sample still produces a numerical `var()` output, but that number does not converge to a finite population variance.

A second failure is contamination. Suppose 99 observations are near zero and one observation is 1000. The squared contribution of the extreme point dominates the sum of squares. This may be appropriate if quadratic loss is scientifically meaningful, but it can badly misrepresent "typical" spread.

A third failure is mixture structure. Two narrow clusters far apart can produce a large variance even though observations are tightly concentrated within each subgroup. The large variance is real, but its interpretation is between-group heterogeneity rather than diffuse individual noise.

Therefore variance should be reported with distributional context, not treated as a universal one-number description.
  $mat_pre_v2_variance_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_variance_900$
## Variance as a unifying object in statistics

Variance begins as a measure of dispersion but becomes much more than a descriptive statistic. It is simultaneously a second central moment, a quadratic loss, a geometric squared length, a component of covariance matrices, and the central uncertainty parameter in many sampling distributions.

### Descriptive versus inferential variance

For a finite dataset, one may simply want the average squared deviation from its own mean. Using denominator $n$ is a descriptive convention.

For an iid sample from a population with variance $\sigma^2$, the quantity with denominator $n-1$ is the classical unbiased estimator. The difference is not a matter of "right versus wrong"; it depends on the target.

Maximum likelihood under a normal model uses denominator $n$ because likelihood optimization and unbiasedness are different criteria. As $n$ grows, both versions are consistent under standard assumptions.

### The geometry behind sums of squares

Let $\mathbf x$ be the data vector and let $\mathbf 1\bar x$ be its projection onto the constant-vector subspace. The residual vector

$$
\mathbf x-\mathbf 1\bar x
$$

is orthogonal to the constant subspace. Its squared Euclidean norm is the total centered sum of squares.

This same projection geometry reappears in ordinary least squares, ANOVA, principal components and Gaussian likelihoods. Learning variance deeply therefore prepares the student for much of mathematical statistics.

### Variance and dependence

For a sum,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)+\operatorname{Var}(Y)+2\operatorname{Cov}(X,Y).
$$

The covariance term is the mathematical price of dependence. Positive covariance amplifies uncertainty of a sum; negative covariance can reduce it.

Portfolio diversification, repeated-measure averaging, measurement-error propagation and generalized least squares are all applications of this identity.

### Variance as information about a distribution

Variance alone never determines a distribution. A normal, a two-point distribution and a multimodal mixture can share the same mean and variance.

Nor does large variance necessarily mean "bad data." It may represent genuine heterogeneity. Conversely, small variance can coexist with systematic bias.

### Statistical decision perspective

Squared-error loss

$$
L(\theta,a)=(a-\theta)^2
$$

makes posterior means, conditional expectations and least-squares estimators natural. Variance is the expected squared error around a mean and therefore sits at the center of quadratic decision theory.

But if extreme errors should not receive quadratic weight, absolute-error or robust losses may be more appropriate.

### What a complete variance analysis should report

A serious analysis asks:

- What population or probability model defines the variance?
- Does the second moment exist?
- Is the observed spread homogeneous or a mixture of subgroups?
- Are extreme observations valid?
- Is the quadratic scale scientifically meaningful?
- Is the goal description, prediction, estimation or uncertainty propagation?

Variance becomes powerful when these questions are explicit.
  $mat_pre_v2_variance_900$,
  900,
  'draft',
  'masters',
  5,
  3,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_variance_1000$
Use this concept as an oral/written examination topic.

1. State the central definition for **variance** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_pre_v2_variance_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_variance_1100$
## Exact distribution of sample variance under normal sampling

If

$$
X_1,\ldots,X_n\overset{iid}{\sim}N(\mu,\sigma^2),
$$

then the sample mean and sample variance possess an exact orthogonal decomposition.

Cochran's theorem gives

$$
\frac{(n-1)S^2}{\sigma^2}
\sim
\chi^2_{n-1}.
$$

This result is stronger than unbiasedness. It provides the full finite-sample distribution of $S^2$ and therefore exact confidence intervals for $\sigma^2$:

$$
P\left(
\chi^2_{\alpha/2,n-1}
\le
\frac{(n-1)S^2}{\sigma^2}
\le
\chi^2_{1-\alpha/2,n-1}
\right)
=
1-\alpha.
$$

Solving for $\sigma^2$ yields

$$
\left[
\frac{(n-1)S^2}{\chi^2_{1-\alpha/2,n-1}},
\frac{(n-1)S^2}{\chi^2_{\alpha/2,n-1}}
\right].
$$

The interval is asymmetric because variance is nonnegative and the chi-square law is skewed.

### Sampling variance of $S^2$

Under normality,

$$
\operatorname{Var}(S^2)
=
\frac{2\sigma^4}{n-1}.
$$

Thus the relative uncertainty of variance estimation can be substantial in small samples.

### Beyond normality

For nonnormal iid data with finite fourth moment, the sampling variance of $S^2$ depends on kurtosis. Heavy tails make variance estimation much noisier than the Gaussian formula suggests.

This is a useful general lesson: estimating a second moment reliably often requires control of a fourth moment.

### Quadratic forms

The normal-theory result arises because centered residuals are an orthogonal Gaussian projection. Squared Euclidean length of a rank-$(n-1)$ standard-normal projection is chi-square with $n-1$ degrees of freedom.

This same quadratic-form theory powers exact regression and ANOVA distributions.
  $mat_pre_v2_variance_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance';


-- ---------------------------------------------------------------
-- standard-deviation
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Standard deviation as the natural scale of quadratic dispersion',
  $mat_pre_v2_standard_deviation_100$
Standard deviation is the positive square root of variance:

$$
\sigma=\sqrt{\operatorname{Var}(X)}.
$$

For sample data,

$$
s=\sqrt{
\frac{1}{n-1}\sum_i(x_i-\bar x)^2
}.
$$

Unlike variance, standard deviation is expressed in the same units as the variable. That makes it easier to connect dispersion to substantive magnitudes.

It is also a root-mean-square type quantity. Ignoring the degrees-of-freedom distinction, variance averages squared deviations and standard deviation takes their root. This is why a few very large deviations can influence it substantially.

![Standard deviation](/academic/descriptive-dispersion-shape/standard-deviation.svg)

Standard deviation does not by itself describe distribution shape. Two distributions can share the same mean and SD while having very different skewness, tail behaviour or multimodality.
  $mat_pre_v2_standard_deviation_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Scale equivariance, z-scores and dimensionless standardization',
  $mat_pre_v2_standard_deviation_200$
If

$$
Y=aX+b,
$$

then

$$
\operatorname{SD}(Y)=|a|\operatorname{SD}(X).
$$

This follows immediately from

$$
\operatorname{Var}(aX+b)=a^2\operatorname{Var}(X).
$$

A standardized variable is

$$
Z=\frac{X-\mu}{\sigma}.
$$

Then

$$
E(Z)=0
$$

and

$$
\operatorname{Var}(Z)=1.
$$

For sample data,

$$
z_i=\frac{x_i-\bar x}{s}
$$

measures distance from the sample mean in sample-SD units.

Standardization removes location and scale, enabling comparisons across variables with different units. It does not make a distribution normal and does not remove skewness or outliers.
  $mat_pre_v2_standard_deviation_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'SD in Gaussian models, Chebyshev bounds and robust alternatives',
  $mat_pre_v2_standard_deviation_300$
For a normal distribution,

$$
X\sim N(\mu,\sigma^2),
$$

the parameter $\sigma$ controls the entire horizontal scale. About 68%, 95% and 99.7% of probability lies within one, two and three SDs of the mean approximately.

These percentages are **not universal**.

Without normality, Chebyshev's inequality gives the weaker but distribution-free result

$$
P(|X-\mu|\ge k\sigma)\le\frac1{k^2}.
$$

Thus at least $1-1/k^2$ of probability lies within $k$ SDs whenever variance exists.

For heavy-tailed or contaminated data, robust alternatives include the interquartile range and median absolute deviation (MAD). Their resistance to extreme observations can be more appropriate when the scientific aim is typical spread rather than quadratic loss.
  $mat_pre_v2_standard_deviation_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why ''within two SDs'' is not a universal 95% rule',
  $mat_pre_v2_standard_deviation_400$
Consider a highly skewed or discrete distribution. There is no theorem stating that 95% of observations must fall within two standard deviations of the mean.

For a normal distribution the probability is approximately 95.45%.

For arbitrary distributions with finite variance, Chebyshev only guarantees at least

$$
1-\frac1{2^2}=0.75.
$$

Therefore using the empirical rule on non-normal data can seriously misstate tail probability.

A second mistake is to use SD for a Cauchy distribution. The Cauchy has no finite variance, so population SD is undefined even though any finite sample software will return a numerical sample SD.
  $mat_pre_v2_standard_deviation_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked standardization and scale-change example',
  $mat_pre_v2_standard_deviation_500$
Suppose exam marks have mean 60 and SD 8.

A score of 76 has

$$
z=\frac{76-60}{8}=2.
$$

It is two SDs above the mean.

Now convert marks by

$$
Y=5X+10.
$$

The new mean is

$$
5(60)+10=310,
$$

and new SD is

$$
5(8)=40.
$$

The transformed score is 390 and its z-score remains

$$
\frac{390-310}{40}=2.
$$

Affine transformations preserve standardized position up to sign when the scaling factor is positive.
  $mat_pre_v2_standard_deviation_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: SD, standardization and robust comparison',
  $mat_pre_v2_standard_deviation_600$
## R

```r
x <- c(2,3,4,5,6,30)

sd(x)
IQR(x)

z <- as.numeric(scale(x))
z

# robust MAD
mad(x)
```

## Python

```python
import numpy as np
from scipy.stats import median_abs_deviation

x=np.array([2,3,4,5,6,30],dtype=float)

np.std(x,ddof=1)
np.percentile(x,75)-np.percentile(x,25)

z=(x-x.mean())/x.std(ddof=1)
median_abs_deviation(x,scale="normal")
```

Compare the effect of removing the extreme value. SD changes much more than IQR/MAD, illustrating non-robustness.
  $mat_pre_v2_standard_deviation_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Standard deviation mastery set with solutions',
  $mat_pre_v2_standard_deviation_700$
### 1. If variance is 49, what is SD?

$$
7.
$$

### 2. If $Y=-3X+4$ and $\operatorname{SD}(X)=2$, find $\operatorname{SD}(Y)$.

$$
|-3|(2)=6.
$$

### 3. Does z-scoring make data normal?

No. It changes only location and scale.

### 4. Distinguish SD and SE.

SD describes dispersion of observations; SE describes sampling uncertainty of an estimator.

### 5. Why can SD be misleading for multimodal data?

A single quadratic spread number does not reveal multiple clusters or shape.
  $mat_pre_v2_standard_deviation_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_standard_deviation_800$
## Standard deviation is an interpretable scale parameter, not a probability rule

Standard deviation solves one of variance's communication problems: it returns squared dispersion to the original units. If blood pressure is measured in mmHg, its SD is in mmHg.

That convenience often causes overinterpretation.

### What one SD means

One SD is a unit of quadratic spread around the mean. It does not guarantee that a fixed percentage of observations lie within that distance.

For a normal distribution,

$$
P(|X-\mu|\le\sigma)\approx0.6827.
$$

For other distributions the percentage can be very different.

Chebyshev's inequality provides universal but weaker guarantees when variance exists.

### Standardization and comparability

The z-score

$$
Z=(X-\mu)/\sigma
$$

places values on a dimensionless scale with mean zero and variance one.

This allows comparisons across units and is fundamental in correlation, Gaussian tables, PCA and many machine-learning preprocessing pipelines.

But standardization leaves order, skewness and tail structure intact. A standardized exponential sample is still skewed.

### Population SD versus sample SD

Population SD is a parameter. Sample SD is a nonlinear estimator.

Unlike sample variance, sample SD is generally biased for $\sigma$ because

$$
E(\sqrt{S^2})\ne\sqrt{E(S^2)}
$$

by nonlinearity/Jensen effects.

Bias corrections exist under normal sampling, but routine reporting usually accepts the conventional sample SD for descriptive purposes.

### SD in measurement and reliability

Repeated measurements with SD $\sigma_m$ represent measurement noise only if repeated-measure assumptions justify that interpretation.

Observed variance often decomposes into biological, measurement, between-subject and within-subject components.

Thus an SD should always be attached to a clearly defined level of variation.

### Robustness

Because SD is inherited from squared deviations, it has unbounded sensitivity to extreme observations.

For skewed biomedical costs, income, reaction times or contaminated laboratory data, median and IQR/MAD may communicate typical variation more reliably.

The correct question is not "Should I always use SD or IQR?" It is "Which feature of variation is scientifically meaningful for this distribution and decision?"
  $mat_pre_v2_standard_deviation_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_standard_deviation_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **standard deviation** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_pre_v2_standard_deviation_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_standard_deviation_1000$
## Sampling theory of the sample standard deviation

Even when $S^2$ is unbiased for $\sigma^2$, the square root

$$
S=\sqrt{S^2}
$$

is not generally unbiased for $\sigma$.

Under normal sampling,

$$
E(S)
=
c_4(n)\sigma,
$$

where

$$
c_4(n)
=
\sqrt{\frac{2}{n-1}}
\frac{
\Gamma(n/2)
}{
\Gamma((n-1)/2)
}.
$$

Because $c_4(n)<1$ for finite $n$, the ordinary sample SD is slightly downward biased.

The correction

$$
S/c_4(n)
$$

is unbiased for $\sigma$ under the exact normal model.

### Delta-method uncertainty

If an estimator $\hat v$ is approximately normal around $v=\sigma^2$, then for

$$
g(v)=\sqrt v,
$$

$$
g'(v)=\frac1{2\sqrt v}=\frac1{2\sigma}.
$$

The delta method gives approximately

$$
\operatorname{Var}(S)
\approx
\frac{1}{4\sigma^2}
\operatorname{Var}(S^2).
$$

Under normality and large $n$,

$$
\operatorname{Var}(S)
\approx
\frac{\sigma^2}{2n}.
$$

### Coefficient of variation

For positive measurements, relative dispersion is sometimes summarized by

$$
CV=\frac{\sigma}{\mu}.
$$

CV is dimensionless but meaningful only when zero has a scientifically meaningful origin and the mean is not near zero.

### Measurement science

SD can represent repeatability, between-subject heterogeneity or process noise depending on design. Variance components should be separated before interpreting a single pooled SD.

A reported SD without specifying its level of variation can therefore be statistically correct but scientifically ambiguous.
  $mat_pre_v2_standard_deviation_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'standard-deviation';


-- ---------------------------------------------------------------
-- interquartile-range
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'IQR as a quantile-based measure of central spread',
  $mat_pre_v2_interquartile_range_100$
Let $Q_p$ denote the $p$-quantile. The interquartile range is

$$
IQR=Q_{0.75}-Q_{0.25}.
$$

It measures the width of the central 50% of the distribution.

Because it depends only on quartile positions, very extreme tail magnitudes have limited influence. This makes IQR substantially more robust than variance or SD.

![IQR](/academic/descriptive-dispersion-shape/interquartile-range.svg)

For finite samples, quartiles are not uniquely defined by one universal convention. Statistical packages interpolate between order statistics in different ways. Analysts should understand the convention used when exact numerical reproducibility matters.
  $mat_pre_v2_interquartile_range_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Affine transformation and Tukey-fence construction',
  $mat_pre_v2_interquartile_range_200$
For positive $a$ and constant $b$, quantiles satisfy

$$
Q_p(aX+b)=aQ_p(X)+b.
$$

Therefore

$$
IQR(aX+b)
=
aIQR(X).
$$

If $a<0$, lower and upper quantiles reverse, yielding

$$
IQR(aX+b)=|a|IQR(X).
$$

Tukey's conventional inner fences are

$$
Q_1-1.5IQR,
\qquad
Q_3+1.5IQR.
$$

Observations beyond them are often flagged in boxplots.

These are exploratory rules, not probability-law definitions of outliers. For a normal distribution, the fences are about 2.698 SDs from the mean, so even perfectly valid normal samples can contain flagged points.
  $mat_pre_v2_interquartile_range_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Order statistics, quantile asymptotics and robustness',
  $mat_pre_v2_interquartile_range_300$
For iid observations, sample quantiles are functions of order statistics.

Under regularity with density $f$ positive at population quantile $q_p$,

$$
\sqrt n(\hat q_p-q_p)
\Rightarrow
N\left(
0,
\frac{p(1-p)}{f(q_p)^2}
\right).
$$

This reveals a key principle: quantile precision depends on density near the target quantile.

The IQR inherits asymptotic uncertainty from the joint distribution of $\hat Q_{.25}$ and $\hat Q_{.75}$.

Robustness is strong because changing a small fraction of extreme observations cannot arbitrarily move both quartiles. This contrasts with the sample mean and variance, whose influence is unbounded.
  $mat_pre_v2_interquartile_range_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Tukey fences are not universal error detectors',
  $mat_pre_v2_interquartile_range_400$
In a strongly right-skewed but valid distribution, many legitimate observations can lie above

$$
Q_3+1.5IQR.
$$

Flagging them as “outliers” does not mean they are erroneous.

Conversely, a data-entry error may lie inside the fences if it is not extreme relative to a very dispersed sample.

Tukey fences are exploratory diagnostics. Decisions about exclusion require domain knowledge, provenance checks, sensitivity analyses and pre-specified rules where possible.
  $mat_pre_v2_interquartile_range_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked IQR and fence calculation',
  $mat_pre_v2_interquartile_range_500$
Data:

$$
2,\ 3,\ 4,\ 5,\ 6,\ 7,\ 8,\ 20.
$$

Using a simple median-of-halves convention,

$$
Q_1=\frac{3+4}{2}=3.5,
$$

$$
Q_3=\frac{7+8}{2}=7.5.
$$

Thus

$$
IQR=4.
$$

Fences are

$$
3.5-1.5(4)=-2.5
$$

and

$$
7.5+1.5(4)=13.5.
$$

The value 20 is flagged. This is a prompt to investigate; it is not proof that 20 should be deleted.
  $mat_pre_v2_interquartile_range_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: quartile conventions and boxplot flags',
  $mat_pre_v2_interquartile_range_600$
## R

```r
x <- c(2,3,4,5,6,7,8,20)

quantile(x, c(.25,.75))
IQR(x)
boxplot.stats(x)$out
```

## Python

```python
import numpy as np

x=np.array([2,3,4,5,6,7,8,20])

q1,q3=np.quantile(x,[.25,.75],method="linear")
iqr=q3-q1

lo=q1-1.5*iqr
hi=q3+1.5*iqr

x[(x<lo)|(x>hi)]
```

Compare alternative quantile methods in NumPy and note how small-sample quartiles can differ.
  $mat_pre_v2_interquartile_range_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'IQR mastery set with solutions',
  $mat_pre_v2_interquartile_range_700$
### 1. Why is IQR robust?

It depends on central order positions rather than squared magnitudes of extremes.

### 2. If all values are multiplied by 10, what happens to IQR?

It is multiplied by 10.

### 3. Is a boxplot outlier necessarily a data error?

No.

### 4. Why can two programs report slightly different IQRs?

They may use different finite-sample quantile interpolation conventions.

### 5. What distribution feature makes quantile estimates imprecise?

Low density near the target quantiles.
  $mat_pre_v2_interquartile_range_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_interquartile_range_800$
## IQR is a robust scale based on probability position

The interquartile range measures the distance between the 25th and 75th percentiles. It therefore ignores exact magnitudes outside the central half when defining its endpoints.

This property gives it strong resistance to tail contamination.

### Quantiles are inverse-distribution objects

For CDF $F$, a population quantile can be defined as

$$
Q(p)=\inf\{x:F(x)\ge p\}.
$$

This definition remains meaningful for discontinuous distributions, although quantiles may not be unique under alternative conventions.

In continuous strictly increasing distributions,

$$
F(Q(p))=p.
$$

The IQR is then

$$
Q(.75)-Q(.25).
$$

### Relationship to normal SD

For $Z\sim N(0,1)$,

$$
Q(.75)\approx0.67449,
$$

so

$$
IQR\approx1.34898.
$$

Hence a robust normal-scale estimator is

$$
\hat\sigma\approx IQR/1.349.
$$

This conversion is model-dependent. It should not be applied automatically to skewed distributions.

### Breakdown and resistance

An extreme observation can be moved arbitrarily far without materially changing the central quartiles unless contamination reaches the quartile positions. This is very different from the sample variance, where one observation can drive the estimate arbitrarily high.

### Boxplots

A boxplot summarizes median, quartiles and conventional fences. It is excellent for comparative exploratory analysis, but its visual compactness can conceal multimodality or sample-size differences.

A group with 10 observations and one with 10,000 can have visually similar boxes but very different inferential precision.

### Quantile uncertainty

Sample quantiles are estimators. Their uncertainty depends on sample size and on density near each quantile. Sparse density around $Q_1$ or $Q_3$ yields unstable quartile estimates.

Bootstrap or asymptotic quantile methods can quantify uncertainty when inferential claims about IQR are needed.
  $mat_pre_v2_interquartile_range_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_interquartile_range_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **interquartile range** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_pre_v2_interquartile_range_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_interquartile_range_1000$
## Quantile influence and asymptotic covariance

The $p$th quantile functional has influence function, under smooth positive density,

$$
IF(x;Q_p,F)
=
\frac{
p-I(x\le Q_p)
}{
f(Q_p)
}.
$$

Unlike the mean's influence function $x-\mu$, this is bounded in $x$. That boundedness explains the robustness of quantiles to arbitrarily extreme contamination.

For two quantiles $Q_p$ and $Q_q$ with $p<q$,

$$
\operatorname{Cov}(\hat Q_p,\hat Q_q)
\approx
\frac{
p(1-q)
}{
n f(Q_p)f(Q_q)
}.
$$

Therefore IQR uncertainty is not simply the sum of two independent quantile variances; their covariance matters.

### Breakdown perspective

The sample median has a 50% breakdown point. Quartiles have lower but still substantial resistance.

IQR itself remains stable under a meaningful fraction of tail contamination compared with SD, whose breakdown point is effectively zero: one observation can make it arbitrarily large.

### Efficiency trade-off

Under exact normal sampling, SD uses more metric information and is statistically efficient for Gaussian scale estimation.

IQR sacrifices some Gaussian-model efficiency for robustness.

This is a recurring statistical trade-off: robustness protects against model departures but can cost information under the ideal model.

### Quantile regression connection

Once quantiles are treated as population parameters rather than descriptive cut points, regression can model

$$
Q_Y(p\mid X)
$$

directly.

IQR can then become conditional:

$$
Q_Y(.75\mid X)-Q_Y(.25\mid X),
$$

allowing predictor-dependent robust spread modelling.
  $mat_pre_v2_interquartile_range_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'interquartile-range';


-- ---------------------------------------------------------------
-- skewness
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Skewness as standardized third central moment',
  $mat_pre_v2_skewness_100$
When the third central moment exists, population skewness is

$$
\gamma_1
=
\frac{E[(X-\mu)^3]}{\sigma^3}.
$$

The cube preserves sign: observations above the mean contribute positively and observations below contribute negatively.

Positive skewness often corresponds to a long right tail; negative skewness to a long left tail.

![Skewness](/academic/descriptive-dispersion-shape/skewness.svg)

Skewness is not simply “mean greater than median.” That ordering is a common heuristic for unimodal distributions, not a theorem valid for every distribution.
  $mat_pre_v2_skewness_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Transformation properties of moment skewness',
  $mat_pre_v2_skewness_200$
Let

$$
Y=aX+b.
$$

Then

$$
Y-EY=a(X-EX).
$$

The third central moment transforms as

$$
E[(Y-EY)^3]
=
a^3E[(X-EX)^3].
$$

The SD transforms as

$$
\sigma_Y=|a|\sigma_X.
$$

Therefore

$$
\gamma_1(Y)
=
\frac{a^3}{|a|^3}\gamma_1(X)
=
\operatorname{sign}(a)\gamma_1(X).
$$

Positive scaling and translation leave skewness unchanged. Reflecting the scale reverses its sign.
  $mat_pre_v2_skewness_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Sampling skewness, finite moments and robust alternatives',
  $mat_pre_v2_skewness_300$
Sample skewness estimators differ in finite-sample bias corrections.

Moment skewness can be unstable because it depends on cubed deviations. Heavy tails strongly amplify extreme observations.

If

$$
E|X|^3=\infty,
$$

population moment skewness is not well defined.

Quantile-based alternatives use quartiles, for example Bowley skewness:

$$
\frac{Q_3+Q_1-2Q_2}{Q_3-Q_1}.
$$

This is more robust but measures a different aspect of asymmetry.

Skewness should therefore be interpreted alongside plots, quantiles and substantive knowledge rather than treated as a complete distribution descriptor.
  $mat_pre_v2_skewness_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why mean-median ordering does not define skewness',
  $mat_pre_v2_skewness_400$
It is possible to construct distributions where mean exceeds median while moment skewness is negative, or where mean equals median despite asymmetric shape.

The mean and median summarize location; skewness concerns the shape and weighting of tails.

Mixtures are especially capable of violating simple heuristics.

Therefore statements such as

> mean > median, so the distribution is positively skewed

should be treated as suggestive visual shorthand, not a mathematical definition.
  $mat_pre_v2_skewness_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked moment-skewness interpretation',
  $mat_pre_v2_skewness_500$
Suppose centered observations are approximately

$$
-2,\ -1,\ 0,\ 1,\ 6.
$$

Cubed deviations are

$$
-8,\ -1,\ 0,\ 1,\ 216.
$$

The large positive tail dominates the third moment, producing positive skewness.

If the largest observation were reflected to $-6$, the sign would reverse.

This illustrates why third-moment skewness is highly sensitive to tail magnitude.
  $mat_pre_v2_skewness_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: moment and quantile skewness',
  $mat_pre_v2_skewness_600$
## R

```r
set.seed(2)
x <- rlnorm(1000,0,.7)

hist(x, breaks=40)

# package example
library(e1071)
skewness(x, type=2)

q <- quantile(x,c(.25,.5,.75))
(q[3]+q[1]-2*q[2])/(q[3]-q[1])
```

## Python

```python
import numpy as np
from scipy.stats import skew

rng=np.random.default_rng(2)
x=rng.lognormal(0,.7,1000)

skew(x,bias=False)

q1,med,q3=np.quantile(x,[.25,.5,.75])
bowley=(q3+q1-2*med)/(q3-q1)
```

Compare both measures after adding a single enormous value.
  $mat_pre_v2_skewness_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Skewness mastery with solutions',
  $mat_pre_v2_skewness_700$
### 1. What moment defines classical skewness?

The standardized third central moment.

### 2. What happens under $Y=-X$?

Skewness changes sign.

### 3. Why is skewness more sensitive to tails than variance?

It uses cubed rather than squared deviations.

### 4. Can skewness be undefined?

Yes, when required moments do not exist.

### 5. Why inspect a histogram as well?

One scalar cannot reveal multimodality, discrete structure or where asymmetry occurs.
  $mat_pre_v2_skewness_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_skewness_800$
## Skewness is about asymmetry, but there is no single universal asymmetry parameter

Classical moment skewness uses the standardized third central moment. Its cubic weighting gives tail direction a sign and gives large deviations enormous influence.

### Symmetry

If a distribution is symmetric about $\mu$ and the third moment exists, then

$$
E[(X-\mu)^3]=0.
$$

So symmetry implies zero moment skewness.

The converse is false: zero third central moment does not guarantee symmetry. Carefully constructed asymmetric distributions can have cancelling third moments.

### Multiple definitions

Moment skewness is only one option.

Pearson coefficients use relationships among mean, median and mode.

Bowley skewness uses quartiles.

Medcouple is a robust order-based measure.

These quantities answer different questions about asymmetry and need not agree.

### Transformation effects

A nonlinear monotone transformation can dramatically alter skewness.

Taking logarithms of a positive right-skewed variable often reduces asymmetry, but transformation changes interpretation and should be scientifically motivated.

### Sampling properties

Sample skewness is noisy in small samples. Because its numerator uses cubed deviations and its denominator depends on estimated variance, sampling distributions can be highly variable under heavy tails.

A reported value such as 0.8 should not be treated as a precise population property without uncertainty or adequate sample size.

### Why skewness matters

Skewness affects:

- mean versus median interpretation;
- tail probabilities;
- normal approximations;
- regression residual assumptions;
- choice of transformation;
- robustness of mean/SD summaries.

But it is not itself a diagnostic verdict. A skewed distribution may be exactly what the science predicts, such as waiting times, costs or concentrations.
  $mat_pre_v2_skewness_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_skewness_900$
Use this concept as an oral/written examination topic.

1. State the central definition for **skewness** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_pre_v2_skewness_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_skewness_1000$
## Skewness through cumulants and transformation asymptotics

If moments exist, the first three cumulants are

$$
\kappa_1=\mu,
\qquad
\kappa_2=\sigma^2,
\qquad
\kappa_3=E[(X-\mu)^3].
$$

Moment skewness is

$$
\gamma_1=\frac{\kappa_3}{\kappa_2^{3/2}}.
$$

Cumulants add for independent sums. Thus for iid variables,

$$
\kappa_3\left(\sum_{i=1}^nX_i\right)
=
n\kappa_3(X),
$$

while variance is $n\sigma^2$.

The standardized skewness of the sum is therefore

$$
\gamma_1\left(\sum X_i\right)
=
\frac{n\kappa_3}
{(n\sigma^2)^{3/2}}
=
\frac{\gamma_1(X)}{\sqrt n}.
$$

This gives a quantitative explanation for why normalized sums become increasingly symmetric under CLT conditions.

### Edgeworth expansion

The first correction to a normal approximation often contains skewness:

$$
P(Z_n\le z)
\approx
\Phi(z)
+
\frac{\gamma_1}{6\sqrt n}
(1-z^2)\phi(z)
+\cdots.
$$

Thus skewness affects the finite-sample error of Gaussian approximations.

### Transformation selection

A log transform can reduce right skew for multiplicative positive data, but the optimal transformation depends on mechanism.

Box-Cox transformations estimate a power parameter, while generalized linear models can model skewed outcomes without transforming them to approximate normality.

### Sample skewness tests

Formal tests of skewness or normality can become hypersensitive in large samples. Shape diagnostics should be judged by consequences for the target analysis rather than a universal significance threshold.
  $mat_pre_v2_skewness_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'skewness';


-- ---------------------------------------------------------------
-- outliers
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'What an outlier is—and what it is not',
  $mat_pre_v2_outliers_100$
An outlier is an observation unusually distant from the pattern expected under a chosen reference model or descriptive framework.

That definition is deliberately conditional. A point can be extreme under one model and ordinary under another.

An outlier is **not automatically**:

- a data-entry error;
- an observation that should be removed;
- influential in a fitted model;
- evidence of fraud;
- impossible under the population.

![Outlier investigation](/academic/descriptive-dispersion-shape/outliers.svg)

Useful distinctions include:

**data error** — value is wrong because of recording, coding or measurement failure;

**valid extreme** — unusual but genuine member of the target population;

**novelty** — belongs to a different or new population;

**influential point** — materially changes a fitted estimator/model;

**high leverage** — unusual predictor configuration in regression.

These concepts overlap but are not identical.
  $mat_pre_v2_outliers_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Univariate rules: z-scores, IQR fences and model assumptions',
  $mat_pre_v2_outliers_200$
A standardized score

$$
z_i=\frac{x_i-\bar x}{s}
$$

is often used to flag observations beyond a chosen threshold.

This can be misleading because $\bar x$ and $s$ are themselves sensitive to extremes.

Tukey fences

$$
Q_1-1.5IQR,\qquad Q_3+1.5IQR
$$

are more robust but remain exploratory.

Model-based diagnostics may be preferable when a distributional model is explicit. For normal data, tail probabilities can quantify extremeness, but repeated screening across many observations requires multiplicity awareness.

Thresholds should never substitute for checking data provenance and scientific plausibility.
  $mat_pre_v2_outliers_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Robust statistics, masking, swamping and multivariate outliers',
  $mat_pre_v2_outliers_300$
Classical estimators such as the mean and variance have unbounded influence under contamination.

Robust methods limit the effect of extreme observations through median/quantile methods, trimmed estimators, Huber losses or high-breakdown procedures.

**Masking** occurs when several outliers distort the center/spread enough that they no longer appear unusual.

**Swamping** occurs when valid observations are incorrectly flagged because outliers distort the reference fit.

In multivariate data, coordinate-wise screening can miss observations that are individually ordinary on every variable but unusual in combination. Mahalanobis distance uses covariance geometry:

$$
D^2=(x-\mu)^\top\Sigma^{-1}(x-\mu),
$$

but classical mean/covariance estimates can themselves be contaminated, motivating robust covariance methods.
  $mat_pre_v2_outliers_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mahalanobis distance and covariance-standardized extremeness',
  $mat_pre_v2_outliers_400$
For multivariate observation $x\in\mathbb R^p$ with center $\mu$ and positive-definite covariance $\Sigma$, define squared Mahalanobis distance

$$
D^2(x)
=
(x-\mu)^\top\Sigma^{-1}(x-\mu).
$$

Why this form? Let

$$
Z=\Sigma^{-1/2}(X-\mu).
$$

Then

$$
E(Z)=0
$$

and

$$
\operatorname{Cov}(Z)=I.
$$

Euclidean squared distance in whitened coordinates is

$$
\|Z\|^2
=
(X-\mu)^\top\Sigma^{-1}(X-\mu).
$$

Thus Mahalanobis distance measures extremeness after accounting for scale and correlation.

Under an exact multivariate normal model with known parameters,

$$
D^2\sim\chi^2_p.
$$

This gives a model-based reference distribution. With estimated center/covariance, finite-sample calibration changes. More importantly, classical estimates can be distorted by contamination, motivating robust covariance estimators.

The derivation shows why multivariate outlier detection cannot be reduced to checking each coordinate separately: an unusual *combination* of ordinary marginal values can have large covariance-standardized distance.
  $mat_pre_v2_outliers_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why automatic deletion can create bias',
  $mat_pre_v2_outliers_500$
Suppose very high blood pressures are valid measurements from patients at greatest clinical risk.

Deleting them because they lie beyond a boxplot fence changes the target population and can systematically underestimate both mean risk and the exposure-outcome relationship.

Similarly, removing large residuals after looking at an outcome can make standard errors and p-values anti-conservative because the analysis becomes data-dependent.

A principled workflow separates:

1. data-quality correction;
2. pre-specified exclusion criteria;
3. robust primary analysis where appropriate;
4. sensitivity analysis with and without contested observations;
5. transparent reporting.
  $mat_pre_v2_outliers_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Outlier triage case study',
  $mat_pre_v2_outliers_600$
A laboratory dataset contains a biomarker value of 950 when most values lie between 20 and 80.

Do not delete it immediately.

Check:

1. Was the unit recorded correctly?
2. Was a decimal point misplaced?
3. Does the instrument have an upper calibration range?
4. Is the sample ID correct?
5. Could the patient genuinely have an extreme disease state?
6. Is 950 duplicated in source records?
7. How do analyses change with robust methods or sensitivity exclusion?

If source verification shows the actual value was 95, correct it and document the audit trail.

If 950 is genuine, the analysis should usually retain it unless the scientific target excludes such patients.
  $mat_pre_v2_outliers_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: flag, inspect and sensitivity-analyse',
  $mat_pre_v2_outliers_700$
## R

```r
x <- c(rnorm(100), 8)

q <- quantile(x,c(.25,.75))
iqr <- diff(q)
flag_iqr <- x < q[1]-1.5*iqr | x > q[2]+1.5*iqr

which(flag_iqr)

# compare classical and robust summaries
c(mean=mean(x), median=median(x), sd=sd(x), IQR=IQR(x))
```

## Python

```python
import numpy as np

rng=np.random.default_rng(3)
x=np.r_[rng.normal(size=100),8]

q1,q3=np.quantile(x,[.25,.75])
iqr=q3-q1

flag=(x<q1-1.5*iqr)|(x>q3+1.5*iqr)

np.where(flag)[0]

print(x.mean(),np.median(x),x.std(ddof=1),iqr)
```

Then repeat the primary analysis with a robust estimator rather than simply dropping the flag.
  $mat_pre_v2_outliers_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Outlier mastery set with solutions',
  $mat_pre_v2_outliers_800$
### 1. Is every extreme value an error?

No.

### 2. What is masking?

Multiple outliers distort the reference fit so some extremes no longer appear unusual.

### 3. What is swamping?

Valid observations are incorrectly flagged as outliers.

### 4. Why can z-scores fail under contamination?

The mean and SD used in the z-score are themselves sensitive to extremes.

### 5. What is the preferred response to a plausible valid extreme?

Retain it, use suitable modelling/robustness methods, and perform sensitivity analysis rather than automatic deletion.
  $mat_pre_v2_outliers_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_outliers_900$
## Outlier analysis is a scientific investigation, not a deletion algorithm

The word "outlier" compresses several distinct phenomena into one label.

A value can be extreme because the subject is genuinely unusual, because the measurement failed, because the observation comes from another population, because the model is wrong, or because high-dimensional geometry makes an ordinary-looking coordinate combination unusual.

### Reference model dependence

A point cannot be called statistically extreme without a reference.

A value of 180 cm is ordinary for adult height but extreme for infant height. A large residual under a straight-line model may disappear after a scientifically justified nonlinear term is added.

Thus outlier detection is partly model criticism.

### Influence versus extremeness

In regression, a point can have a large residual but little leverage, or high leverage with a tiny residual.

Influence concerns change in the fitted target if the observation is perturbed or deleted.

This distinction is essential because deleting every large residual may have little effect while deleting one high-leverage point can radically change a slope.

### Robust inference

Robust procedures reduce reliance on a binary keep/delete decision.

Median, trimmed means, M-estimators, quantile regression and robust covariance estimators can preserve valid extreme observations while limiting their domination of an analysis.

### Data governance

For suspected errors, the correct action is to trace source data, units, coding, timestamps and instrument logs.

Corrections should be auditable.

If no error is established, silently changing or deleting the observation is scientifically inappropriate.

### Sensitivity analysis

A transparent analysis may report:

- primary analysis under pre-specified rules;
- robust alternative;
- influence diagnostics;
- analysis excluding a contested point;
- rationale for any correction or exclusion.

Agreement across analyses strengthens confidence; disagreement reveals dependence of conclusions on modelling choices.
  $mat_pre_v2_outliers_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_pre_v2_outliers_1000$
Use this concept as an oral/written examination topic.

1. State the central definition for **outliers** precisely, including all existence or denominator conditions.
2. Derive the principal identity from first principles rather than quoting it.
3. Give one example where the ordinary interpretation is correct and one counterexample where a common shortcut fails.
4. Explain which assumptions are mathematical necessities and which are conveniences for inference.
5. Reproduce one worked calculation by hand and verify it with R or Python.
6. Explain how this concept connects to at least two later topics in regression, ANOVA, generalized linear models, or causal inference.
7. State what changes under dependence, heavy tails, small samples, or model misspecification where relevant.
8. Give a scientifically defensible reporting sentence and identify one wording that would be misleading.

A complete answer should combine notation, derivation, interpretation, and modelling judgment rather than only a formula.
  $mat_pre_v2_outliers_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_outliers_1100$
## Influence functions and contamination neighborhoods

Robust statistics formalizes sensitivity using a contamination model

$$
F_\varepsilon
=
(1-\varepsilon)F+\varepsilon\Delta_x,
$$

where a small fraction $\varepsilon$ of the population is replaced by a point mass at $x$.

The influence function of estimator functional $T$ is

$$
IF(x;T,F)
=
\left.
\frac{\partial}{\partial\varepsilon}
T(F_\varepsilon)
\right|_{\varepsilon=0}.
$$

For the mean,

$$
IF(x;\mu,F)=x-\mu,
$$

which is unbounded.

For the median under smooth positive density at the median, the influence function is bounded.

This gives a rigorous reason the mean is highly sensitive to arbitrarily extreme contamination while the median is locally robust.

### Breakdown point

Influence examines infinitesimal contamination. Breakdown asks how much contamination can drive an estimator arbitrarily far.

The sample mean has breakdown approximately $1/n$.

The sample median approaches 50%.

### Robust regression

Least squares can be dominated by vertical outliers and high-leverage points.

Huber regression bounds residual influence but may still be vulnerable to leverage.

High-breakdown regression methods such as least trimmed squares address more severe contamination but trade efficiency and computational simplicity.

### Outlier probabilities in large datasets

Even under a perfect model, large datasets naturally contain extreme points.

For independent standard normal observations, the expected number beyond $|Z|>3$ is approximately

$$
0.0027n.
$$

At $n=100{,}000$, hundreds of three-SD observations are expected.

Thus "three SDs away" cannot be interpreted as proof of error without considering multiplicity and sample size.
  $mat_pre_v2_outliers_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Descriptive Dispersion & Shape. Independent MAT university-level material spanning descriptive statistics, robust statistics, sampling theory and multivariate extensions; prepared for human academic review.'
from public.academic_concepts c
where c.id = (
  select c2.id
  from public.academic_concepts c2
  where c2.slug in ('outliers','outlier-detection')
  order by case c2.slug when 'outliers' then 1 else 2 end
  limit 1
);

commit;
