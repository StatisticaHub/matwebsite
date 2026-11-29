begin;

-- MAT FOUNDATIONAL CORE V3 — SAMPLING & ESTIMATION
-- Safe policy: preserve every existing learning-objective row/ID.
-- Replace only lifecycle_status='draft' academic content for this domain.

do $preflight$
declare
  match_count integer;
begin
  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'sampling-distribution' or name = 'Sampling Distribution';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Sampling Distribution (sampling-distribution) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'central-limit-theorem' or name = 'Central Limit Theorem';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Central Limit Theorem (central-limit-theorem) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'standard-error' or name = 'Standard Error';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Standard Error (standard-error) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'estimator-bias' or name = 'Bias of an Estimator';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Bias of an Estimator (estimator-bias) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'estimator-consistency' or name = 'Consistency';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Consistency (estimator-consistency) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'confidence-interval-mean' or name = 'Confidence Interval for a Mean';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Confidence Interval for a Mean (confidence-interval-mean) resolved to % rows, expected exactly 1', match_count;
  end if;

  select count(distinct id) into match_count
  from public.academic_concepts
  where slug = 'confidence-interval-proportion' or name = 'Confidence Interval for a Proportion';

  if match_count <> 1 then
    raise exception 'MAT v3 preflight: concept Confidence Interval for a Proportion (confidence-interval-proportion) resolved to % rows, expected exactly 1', match_count;
  end if;

end
$preflight$;

-- Delete only existing draft teaching blocks.
delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    select id
    from public.academic_concepts
    where
      (slug = 'sampling-distribution' or name = 'Sampling Distribution')
      or       (slug = 'central-limit-theorem' or name = 'Central Limit Theorem')
      or       (slug = 'standard-error' or name = 'Standard Error')
      or       (slug = 'estimator-bias' or name = 'Bias of an Estimator')
      or       (slug = 'estimator-consistency' or name = 'Consistency')
      or       (slug = 'confidence-interval-mean' or name = 'Confidence Interval for a Mean')
      or       (slug = 'confidence-interval-proportion' or name = 'Confidence Interval for a Proportion')
  );

-- Existing learning objectives are intentionally preserved.
-- Only selected early concepts receive additional v3 objectives.


-- ------------------------------------------------------------
-- Sampling Distribution · sampling-distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'definition',
  'Sampling distributions: distributions of statistics across repeated samples',
  $mat_v3_sampling_distribution_100$
A statistic is a function of data, such as

$$
\bar X,\quad S^2,\quad \hat p,\quad \hat\beta.
$$

Before data are observed, a statistic is a random variable. Its probability law under repeated sampling is the **sampling distribution**.

This is distinct from:

- the population distribution of individual observations;
- the empirical distribution in one realized sample;
- the distribution of a fitted model's residuals.

Inference works by linking the observed statistic to its sampling distribution under assumptions about the data-generating process.

## Visual intuition

![Sampling Distribution](/academic/sampling-estimation/sampling-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_sampling_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'derivation',
  'Sampling distribution of the sample mean',
  $mat_v3_sampling_distribution_200$
Let $X_1,\ldots,X_n$ be iid with mean $\mu$ and variance $\sigma^2$.

Then

$$
\bar X=\frac1n\sum_iX_i.
$$

Linearity gives

$$
E(\bar X)=\mu.
$$

Independence gives

$$
\operatorname{Var}(\bar X)
=
\frac1{n^2}\sum_i\sigma^2
=
\frac{\sigma^2}{n}.
$$

Therefore the standard deviation of the sampling distribution is

$$
\frac{\sigma}{\sqrt n}.
$$

If the observations are normal,

$$
X_i\sim N(\mu,\sigma^2),
$$

then exactly

$$
\bar X\sim N\left(\mu,\frac{\sigma^2}{n}\right).
$$

Without normality, the central limit theorem often provides an asymptotic approximation.
  $mat_v3_sampling_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'research_connection',
  'Finite populations, dependence and design effects',
  $mat_v3_sampling_distribution_300$
The familiar $\sigma^2/n$ formula assumes independent sampling with replacement or from a conceptual infinite population.

For simple random sampling without replacement from a finite population of size $N$,

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n}
\frac{N-n}{N-1},
$$

up to the chosen finite-population variance convention.

The factor

$$
\frac{N-n}{N-1}
$$

is a finite-population correction.

Clustered observations often increase variance because within-cluster responses are positively correlated. Survey sampling therefore uses design-based variance estimators and design effects rather than naive iid formulas.
  $mat_v3_sampling_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'research_connection',
  'Bootstrap approximation to a sampling distribution',
  $mat_v3_sampling_distribution_400$
When an analytic sampling distribution is difficult, the nonparametric bootstrap resamples observations with replacement from the empirical distribution.

For each bootstrap sample, compute the statistic:

$$
T^{*(b)}=T(X_1^{*(b)},\ldots,X_n^{*(b)}).
$$

The empirical distribution of $T^*$ approximates the sampling distribution of $T$ under conditions.

Bootstrap validity is not automatic. It can fail for non-smooth statistics, extreme-value parameters, boundary problems, very small samples or dependent data when the resampling scheme ignores dependence.
  $mat_v3_sampling_distribution_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'worked_example',
  'Sampling distribution of a mean and proportion',
  $mat_v3_sampling_distribution_500$
If a population has mean 100 and SD 15, for iid samples of size 25,

$$
E(\bar X)=100
$$

and

$$
SE(\bar X)=15/\sqrt{25}=3.
$$

If the population is normal, the distribution is exactly normal.

For a Bernoulli population with $p=0.4$ and $n=100$,

$$
\hat p=\bar X,
$$

so

$$
E(\hat p)=0.4
$$

and

$$
SE(\hat p)=\sqrt{\frac{0.4(0.6)}{100}}\approx0.049.
$$
  $mat_v3_sampling_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python lab: visualize a sampling distribution',
  $mat_v3_sampling_distribution_600$
## R

```r
set.seed(20)
B <- 50000
n <- 25

means <- replicate(
  B,
  mean(rexp(n, rate=1))
)

mean(means)
sd(means)
hist(means, breaks=50)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(20)

B=50000
n=25

samples=rng.exponential(
    scale=1,
    size=(B,n)
)

means=samples.mean(axis=1)

means.mean()
means.std(ddof=1)
```

The population is strongly skewed, but the mean's sampling distribution is much more regular.
  $mat_v3_sampling_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'exam_strategy',
  'Sampling-distribution mastery',
  $mat_v3_sampling_distribution_700$
### 1. What is random: parameter or statistic?

Under frequentist sampling, the parameter is fixed and the statistic is random before sampling.

### 2. What is the SE of $\bar X$ under iid sampling?

$$
\sigma/\sqrt n.
$$

### 3. When is $\bar X$ exactly normal?

When observations are jointly normal in the classical iid setting.

### 4. Can bootstrap rows be resampled naively under clustering?

Usually not; the resampling unit must respect dependence.
  $mat_v3_sampling_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'counterexample',
  'A large row count does not guarantee a narrow sampling distribution',
  $mat_v3_sampling_distribution_800$
Suppose 10,000 measurements come from only 20 schools and pupils within a school are strongly correlated.

Treating all 10,000 rows as iid can produce an extremely small naive standard error.

But if the treatment/exposure varies mainly between schools, the effective independent information is much closer to the number of schools than the number of pupils.

The sampling distribution is determined by the **sampling/design mechanism**, not row count alone.

Similarly, convenience samples can have tiny standard errors around a systematically biased estimand. Precision does not imply representativeness.

This is why survey, clustered, longitudinal and randomized-design analyses define the independent sampling unit explicitly.
  $mat_v3_sampling_distribution_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_sampling_distribution_900$
## Sampling distributions are the bridge from data to uncertainty

A statistic calculated once is a number. A statistic imagined across repeated samples has a distribution.

This repeated-sampling distribution is the basis of frequentist standard errors, confidence intervals, p-values and power.

### Randomness comes from the design

To define a sampling distribution we must specify what could have varied:

- which individuals were sampled;
- which treatments were assigned;
- which measurement errors occurred;
- which clusters were selected;
- which time series path was realized.

Different designs can produce different sampling distributions for the same algebraic statistic.

### Exact versus approximate distributions

Some sampling distributions are exact.

Under normal iid sampling, the sample mean is normal and the Student t pivot is exactly t-distributed.

Others are asymptotic. The CLT gives approximate normality for many estimators after scaling.

Simulation and bootstrap methods approximate distributions computationally.

### Standard error

The standard deviation of a sampling distribution is the standard error.

A statistic with a narrow sampling distribution is precise; a wide distribution is uncertain.

Precision says nothing by itself about bias.

### Sampling from finite populations

When a substantial fraction of a finite population is sampled without replacement, observations are negatively dependent and uncertainty is reduced by a finite-population correction.

### Complex designs

Stratification can improve precision.

Clustering usually reduces effective information.

Unequal sampling probabilities require weights.

Randomized experiments derive uncertainty from treatment assignment.

Thus “iid sample” is one design among many, not the definition of statistical inference.

### Why simulation matters

Sampling distributions are conceptually difficult because we observe only one real dataset.

Simulation makes the counterfactual repetitions visible and allows theoretical formulas to be checked empirically.
  $mat_v3_sampling_distribution_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_sampling_distribution_1000$
For **sampling distribution**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_sampling_distribution_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_sampling_distribution_1100$
## Exact pivots, asymptotic linearity and resampling

Sampling distributions can be studied through three broad strategies.

### Exact finite-sample distribution theory

If a statistic is a known transformation of variables with tractable joint law, its exact distribution can sometimes be derived.

Normal sampling gives exact normal, chi-square, t and F results.

Order statistics from uniform samples yield beta distributions.

Exact theory is powerful but model-specific.

### Asymptotic linear representation

Many estimators satisfy

$$
\hat\theta-\theta
=
\frac1n\sum_{i=1}^n\psi(X_i)
+
o_p(n^{-1/2}),
$$

where $\psi$ is an influence function with mean zero.

Then a CLT applied to the leading average gives

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(0,\operatorname{Var}[\psi(X)]).
$$

This framework unifies sample means, M-estimators, regression coefficients and semiparametric estimators.

### Parametric bootstrap

Fit a model with parameter $\hat\theta$, simulate new samples from the fitted model, refit the statistic, and use the resulting empirical distribution.

This reflects model assumptions strongly.

### Nonparametric bootstrap

Resample empirical observations. Under regularity, the empirical distribution approximates the unknown population sufficiently well to mimic the estimator's sampling distribution.

### Bootstrap failures

The ordinary bootstrap can fail for:

- sample maximum/minimum;
- estimators on boundaries;
- cube-root-rate estimators;
- very heavy tails;
- dependent observations under naive row resampling.

Block, cluster, wild, parametric or m-out-of-n bootstrap methods address different structures.

The key lesson is that a sampling distribution is generated by a **full repetition scheme**. Every analytic or resampling method must approximate that same scheme.
  $mat_v3_sampling_distribution_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'research_connection',
  'Sampling distributions through exact theory, asymptotic linearity and resampling',
  $mat_v3_sampling_distribution_1200$
A sampling distribution is the probability law of a statistic under a specified repetition scheme.

That repetition scheme can arise from:

- repeated random sampling from a population;
- repeated treatment randomisation;
- repeated measurement error;
- repeated cluster or survey sampling;
- repeated model-generated datasets.

The same algebraic statistic can therefore have different sampling distributions under different designs.

### Exact finite-sample theory

Under normal iid sampling,

$$
\bar X
\sim
N\left(
\mu,\frac{\sigma^2}{n}
\right)
$$

exactly.

Likewise,

$$
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim
\chi^2_{n-1}.
$$

These exact results are special.

### Asymptotic linearity

Many estimators satisfy

$$
\hat\theta-\theta
=
\frac1n
\sum_{i=1}^n
\psi(X_i)
+
o_p(n^{-1/2}),
$$

where $\psi$ is an influence function with mean zero.

Then

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(
0,\operatorname{Var}[\psi(X)]
)
$$

by a CLT.

This representation unifies means, regression coefficients, M-estimators and semiparametric estimators.

### Bootstrap

The nonparametric bootstrap replaces the unknown population by the empirical distribution and repeatedly resamples observations.

It works well for many smooth regular estimators but can fail for:

- sample extremes;
- boundary parameters;
- heavy-tailed laws;
- non-smooth estimators;
- dependent data when rows are resampled naively.

Cluster, block, wild and parametric bootstraps are designed for different repetition structures.

### Design lesson

The phrase “sampling distribution” is incomplete unless one also specifies:

> What exactly is being repeated?

That question determines the correct uncertainty calculation.
  $mat_v3_sampling_distribution_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: sampling distributions',
  $mat_v3_sampling_distribution_1300$
### Problem 1

Population mean 50, SD 12, iid sample size 36. Find mean and SD of $\bar X$.

**Solution:**

$$
E(\bar X)=50,
$$

$$
SD(\bar X)=12/6=2.
$$

### Problem 2

If the population is normal, what is the exact shape?

**Solution:** Normal.

### Problem 3

If population is skewed but finite variance, what theorem may justify approximate normality?

**Solution:** Central limit theorem as $n$ becomes sufficiently large.

### Problem 4

Why is the sampling distribution not the same as the histogram of observed data?

**Solution:** One describes repeated values of a statistic across hypothetical samples; the other describes individual observations in one sample.

### Problem 5

Why might naive row bootstrap fail for clustered data?

**Solution:** It destroys within-cluster dependence and uses the wrong resampling unit.

### Problem 6

What is the role of an influence function in sampling theory?

**Solution:** It gives a first-order linear representation that often determines asymptotic variance.
  $mat_v3_sampling_distribution_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'sampling-distribution' or c2.name = 'Sampling Distribution' order by case when c2.slug = 'sampling-distribution' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_sampling_distribution_1400$
A sampling distribution is the distribution of a statistic across hypothetical repetitions of the data-generating or sampling process.

It is the conceptual bridge between observed data and inferential uncertainty.

## 1. Statistic as a random variable

Before data are observed,

$$
T=T(X_1,\ldots,X_n)
$$

is random.

After observation, it becomes one realised number.

The sampling distribution describes the hypothetical values $T$ could have taken.

## 2. Example: sample mean

For iid data with mean $\mu$ and variance $\sigma^2$,

$$
E(\bar X)=\mu,
$$

$$
Var(\bar X)=\sigma^2/n.
$$

If the population is normal, this sampling distribution is exactly normal.

Otherwise the CLT may give an approximation.

## 3. Sampling distribution versus population distribution

The population distribution describes individual observations.

The sampling distribution describes a statistic.

A strongly skewed population can produce an approximately symmetric sampling distribution for the mean.

Confusing the two is one of the most common introductory errors.

## 4. Repetition scheme

“Repeated sample” is not always iid sampling.

It can mean repeated:

- simple random samples;
- cluster samples;
- treatment assignments;
- time-series paths;
- measurement-error realisations.

The design determines the sampling distribution.

## 5. Finite populations

Under simple random sampling without replacement,

$$
Var(\bar X)
=
\frac{\sigma^2}{n}
\frac{N-n}{N-1}
$$

under one common finite-population convention.

The finite-population correction reflects reduced uncertainty when a large population fraction is observed.

## 6. Exact theory

Normal models generate exact t, chi-square and F distributions for particular statistics.

Exact theory is powerful but strongly tied to model assumptions.

## 7. Asymptotic theory

Many statistics become approximately normal after scaling.

A common form is

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(0,V).
$$

This supports approximate standard errors and confidence intervals.

## 8. Influence-function representation

Many regular estimators satisfy

$$
\hat\theta-\theta
=
\frac1n
\sum_i
\psi(X_i)
+
o_p(n^{-1/2}).
$$

The first term behaves like a sample mean.

This is why the CLT reappears across modern estimators.

## 9. Bootstrap

The bootstrap approximates a sampling distribution computationally by resampling.

Nonparametric bootstrap treats the empirical distribution as a stand-in for the population.

Parametric bootstrap simulates from a fitted model.

## 10. Bootstrap limitations

Naive bootstrap can fail for:

- extremes;
- boundaries;
- dependence;
- nonregular estimators;
- heavy tails.

Resampling must match the repetition scheme.

## 11. Simulation studies

Even when a theoretical sampling distribution is known, simulation is a powerful verification tool.

It can check:

- bias;
- empirical SE;
- coverage;
- Type I error;
- power.

## 12. Final principle

Inference is never based only on the statistic observed.

It is based on where that statistic sits within the distribution it would have under hypothetical repetitions of the study.
  $mat_v3_sampling_distribution_1400$,
  1400,
  'draft',
  'masters',
  5,
  3,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Central Limit Theorem · central-limit-theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'theorem',
  'Classical iid central limit theorem',
  $mat_v3_central_limit_theorem_100$
Let $X_1,X_2,\ldots$ be iid with

$$
E(X_i)=\mu
$$

and

$$
0<\operatorname{Var}(X_i)=\sigma^2<\infty.
$$

Then

$$
\frac{
\sqrt n(\bar X-\mu)
}{
\sigma
}
\Rightarrow
N(0,1).
$$

Equivalently,

$$
\frac{
\sum_iX_i-n\mu
}{
\sigma\sqrt n
}
\Rightarrow
N(0,1).
$$

The theorem concerns a standardized **sampling distribution**, not the distribution of individual observations becoming normal.

## Visual intuition

![Central Limit Theorem](/academic/sampling-estimation/central-limit-theorem.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_central_limit_theorem_100$,
  100,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'explanation',
  'CLT versus law of large numbers',
  $mat_v3_central_limit_theorem_200$
The law of large numbers says

$$
\bar X\xrightarrow{p}\mu.
$$

It is a convergence-to-a-constant statement.

The CLT says that deviations around $\mu$, magnified by $\sqrt n$, approach a nondegenerate normal distribution:

$$
\sqrt n(\bar X-\mu)
\Rightarrow
N(0,\sigma^2).
$$

LLN explains consistency; CLT explains the scale and shape of sampling fluctuations used for inference.

Neither theorem says finite samples are exactly normal.
  $mat_v3_central_limit_theorem_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'research_connection',
  'Berry–Esseen and how fast normal approximation can converge',
  $mat_v3_central_limit_theorem_300$
If the third absolute moment is finite, a Berry–Esseen bound has the form

$$
\sup_x
\left|
P\left(
\frac{\sqrt n(\bar X-\mu)}{\sigma}
\le x
\right)
-\Phi(x)
\right|
\le
C\frac{E|X-\mu|^3}{\sigma^3\sqrt n}.
$$

The standardized third absolute moment measures tail/skew severity.

This explains why the same $n$ can yield excellent approximation for one distribution and poor approximation for another.

There is no universal rule that $n=30$ makes everything normal.
  $mat_v3_central_limit_theorem_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'edge_case',
  'When the classical CLT can fail or mislead',
  $mat_v3_central_limit_theorem_400$
The classical theorem requires finite variance.

For sufficiently heavy-tailed distributions, normalized sums can converge to stable non-normal laws or fail to have the usual $\sqrt n$ scaling.

Dependence can also change the variance or limit law.

Even when the CLT holds, tail probabilities can converge slowly. Extreme quantiles relevant to rare-event decisions may be poorly approximated long after the center looks normal.

The theorem should therefore be applied to the statistic and probability region actually needed.
  $mat_v3_central_limit_theorem_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'worked_example',
  'CLT approximation to a binomial tail',
  $mat_v3_central_limit_theorem_500$
Let

$$
X\sim Binomial(200,0.4).
$$

Mean:

$$
80.
$$

Variance:

$$
48,
$$

so SD is

$$
\sqrt{48}\approx6.928.
$$

To approximate

$$
P(X\le70),
$$

use continuity correction:

$$
P(X\le70)
\approx
P\left(
Z\le
\frac{70.5-80}{6.928}
\right).
$$

The corrected boundary better approximates the discrete cumulative probability.
  $mat_v3_central_limit_theorem_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python CLT simulation across distributions',
  $mat_v3_central_limit_theorem_600$
## R

```r
set.seed(21)

sim <- function(n,B=30000) {
  replicate(
    B,
    mean(rexp(n,1))
  )
}

par(mfrow=c(1,3))
hist(sim(2),50)
hist(sim(10),50)
hist(sim(50),50)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(21)

for n in [2,10,50]:
    means=rng.exponential(
        1,
        size=(30000,n)
    ).mean(axis=1)
    print(n,means.mean(),means.std())
```

Observe both contraction of spread and increasing normality of the standardized mean.
  $mat_v3_central_limit_theorem_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'exam_strategy',
  'CLT mastery',
  $mat_v3_central_limit_theorem_700$
### 1. Does the raw population become normal as $n$ grows?

No.

### 2. What scales the mean's error?

$\sqrt n$.

### 3. Is $n=30$ a theorem?

No.

### 4. Why does heavy skew slow convergence?

Large standardized third moments increase finite-sample approximation error.

### 5. What is continuity correction for?

Approximating a discrete distribution with a continuous one.
  $mat_v3_central_limit_theorem_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_central_limit_theorem_800$
## The CLT explains why Gaussian inference appears far beyond Gaussian data

The classical central limit theorem is a statement about normalized sums.

It does not say all data are normal, and it does not guarantee perfect approximation at a fixed sample size.

### The scaling is essential

The raw sum grows like $n\mu$.

Its random fluctuation grows like $\sqrt n\sigma$.

Subtracting the mean growth and dividing by the fluctuation scale produces a stable limit:

$$
\frac{\sum X_i-n\mu}{\sigma\sqrt n}.
$$

Without this centering/scaling, there is no nondegenerate normal limit.

### Why averaging becomes precise

For the mean,

$$
\operatorname{Var}(\bar X)=\sigma^2/n.
$$

So the unscaled distribution collapses toward $\mu$ even while the standardized error approaches a fixed normal law.

LLN and CLT are therefore complementary views of the same averaging process.

### Beyond iid

Lindeberg-Feller and Lyapunov theorems permit non-identically distributed independent contributions under conditions preventing one term from dominating.

Dependent-data CLTs exist for mixing sequences, martingales and clusters, with modified long-run variances.

### Failure modes

Infinite variance can destroy the classical $\sqrt n$ normal limit.

Strong dependence can also change scaling.

Rare-event tail probabilities may be badly approximated even when central histograms look normal.

### Statistical role

The CLT justifies asymptotic normality of means, regression coefficients, MLEs and estimating-equation estimators after additional linearization arguments.

It is one of the main reasons standard errors and Wald-type intervals are so widespread.
  $mat_v3_central_limit_theorem_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_central_limit_theorem_900$
For **central limit theorem**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_central_limit_theorem_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_central_limit_theorem_1000$
## Lindeberg-Feller generalization and the no-dominant-term principle

The iid CLT is only one version.

Consider independent triangular arrays $X_{n1},\ldots,X_{nk_n}$ with centered terms and total variance

$$
s_n^2
=
\sum_j\operatorname{Var}(X_{nj}).
$$

A Lindeberg condition requires that for every $\varepsilon>0$,

$$
\frac1{s_n^2}
\sum_j
E[
X_{nj}^2
I(|X_{nj}|>\varepsilon s_n)
]
\to0.
$$

Intuitively, no small subset of terms may contribute a non-negligible share of total variance through extreme values.

Under suitable conditions,

$$
\frac{\sum_jX_{nj}}{s_n}
\Rightarrow N(0,1).
$$

### Lyapunov condition

A stronger but easier sufficient condition requires for some $\delta>0$

$$
\frac{
\sum_jE|X_{nj}|^{2+\delta}
}{
s_n^{2+\delta}
}
\to0.
$$

### Stable-law alternative

If variance is infinite and tails behave like power laws with index $\alpha<2$, sums can converge after $n^{1/\alpha}$ scaling to an $\alpha$-stable law rather than Gaussian.

Thus the Gaussian limit is not universal; finite second-moment/no-dominance conditions are central.

### Delta method after CLT

If

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow N(0,V)
$$

and $g$ is differentiable,

$$
\sqrt n[g(\hat\theta)-g(\theta)]
\Rightarrow
N(0,
g'(\theta)^2V).
$$

This turns one CLT into sampling distributions for odds ratios, log rates, standard deviations and many transformed estimators.
  $mat_v3_central_limit_theorem_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'research_connection',
  'CLT generalisations, rates, local approximation error and stable-law failures',
  $mat_v3_central_limit_theorem_1100$
The classical iid CLT states that if

$$
E(X)=\mu,
\qquad
0<\operatorname{Var}(X)=\sigma^2<\infty,
$$

then

$$
\frac{
\sum_{i=1}^nX_i-n\mu
}{
\sigma\sqrt n
}
\Rightarrow
N(0,1).
$$

The finite-variance condition is central.

### Lindeberg-Feller principle

For independent but non-identically distributed triangular arrays, one can still obtain a Gaussian limit if no individual term dominates total variance.

A Lindeberg condition requires that extreme contributions become negligible relative to the total variance scale.

This is a mathematical form of the “many small contributions” intuition.

### Berry–Esseen

With finite third absolute moment, approximation error satisfies a bound of order

$$
\frac{
E|X-\mu|^3
}{
\sigma^3\sqrt n
}.
$$

Thus convergence speed depends on distribution shape, not sample size alone.

This is why “$n\ge30$” is not a theorem.

### Edgeworth expansions

Skewness enters the first correction to a Gaussian approximation, improving understanding of finite-sample tail error.

### Infinite variance

Heavy-tailed variables with tail index below 2 can violate the classical CLT.

Sums may converge after different scaling to stable non-normal laws.

### Dependence

Time-series and clustered-data CLTs replace independent variance with long-run or cluster-level variance.

The limiting shape can still be normal, but the standard-error formula changes.

### Statistical role

Asymptotic normality of MLEs, regression coefficients and estimating-equation estimators often comes from a CLT applied after linearisation.

The CLT is therefore a component of larger asymptotic proofs, not a universal permission slip for normal methods.
  $mat_v3_central_limit_theorem_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: CLT',
  $mat_v3_central_limit_theorem_1200$
### Problem 1

State the iid CLT precisely.

**Solution:** After centring by $n\mu$ and scaling by $\sigma\sqrt n$, the sum converges in distribution to standard normal under iid finite-variance assumptions.

### Problem 2

Does CLT say $\bar X$ becomes exactly normal?

**Solution:** No. It is an asymptotic distributional statement.

### Problem 3

Does CLT say the original population becomes normal?

**Solution:** No.

### Problem 4

Why can a very skewed population need large $n$?

**Solution:** Higher moments/tail behaviour affect convergence rate.

### Problem 5

What can happen if variance is infinite?

**Solution:** Classical $\sqrt n$ Gaussian convergence can fail; stable-law limits may arise.

### Problem 6

Why do cluster-correlated observations require a different CLT variance?

**Solution:** Covariances within clusters contribute to the sum's variance; independent observation-level scaling is wrong.
  $mat_v3_central_limit_theorem_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'central-limit-theorem' or c2.name = 'Central Limit Theorem' order by case when c2.slug = 'central-limit-theorem' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_central_limit_theorem_1300$
The central limit theorem explains why normal approximations appear throughout statistics.

It is a theorem about standardised sums, not a claim that all data become normal.

## 1. Classical iid statement

If $X_i$ are iid with

$$
E(X_i)=\mu
$$

and

$$
0<Var(X_i)=\sigma^2<\infty,
$$

then

$$
\frac{
\sum_iX_i-n\mu
}{
\sigma\sqrt n
}
\Rightarrow N(0,1).
$$

Equivalently,

$$
\frac{
\sqrt n(\bar X-\mu)
}{
\sigma
}
\Rightarrow N(0,1).
$$

## 2. Why centring is needed

The sum grows like

$$
n\mu.
$$

Without subtracting this deterministic growth, there is no centred fluctuation to approximate.

## 3. Why square-root scaling appears

Variance of the sum is

$$
n\sigma^2.
$$

Its standard deviation is

$$
\sigma\sqrt n.
$$

This is the natural fluctuation scale.

## 4. LLN versus CLT

Law of large numbers:

$$
\bar X\to_p\mu.
$$

CLT:

$$
\sqrt n(\bar X-\mu)
$$

has an approximately stable Gaussian distribution.

LLN explains consistency.

CLT explains uncertainty scale and shape.

## 5. No universal $n=30$

Approximation quality depends on:

- skewness;
- tail thickness;
- discreteness;
- region of the distribution being approximated.

A sample size sufficient for central probabilities may be poor for rare tails.

## 6. Berry–Esseen

With finite third absolute moment, approximation error is bounded by a constant times

$$
\frac{
E|X-\mu|^3
}{
\sigma^3\sqrt n
}.
$$

This makes distribution shape part of convergence speed.

## 7. Lindeberg-Feller

Independent non-identical variables can satisfy a CLT if no individual term dominates total variance.

This formalises the “many small contributions” heuristic.

## 8. Dependence

CLTs exist for:

- mixing time series;
- martingales;
- independent clusters;
- spatial processes.

The limiting variance must reflect dependence.

## 9. Infinite variance

Power-law tails with infinite variance can lead to stable non-Gaussian limits under different scaling.

The normal limit is therefore not universal.

## 10. Delta method

If

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(0,V),
$$

then for differentiable $g$,

$$
\sqrt n(
g(\hat\theta)-g(\theta)
)
\Rightarrow
N(
0,
[g'(\theta)]^2V
).
$$

This converts one asymptotic normal result into many.

## 11. Statistical role

Asymptotic normality of MLEs, regression estimators and estimating equations often comes from a CLT after Taylor expansion or influence-function linearisation.

## 12. Final principle

The CLT is powerful because it describes the distribution of accumulated random error.

It should be invoked with its assumptions and approximation target made explicit.
  $mat_v3_central_limit_theorem_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Standard Error · standard-error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'definition',
  'Standard error quantifies estimator sampling uncertainty',
  $mat_v3_standard_error_100$
For estimator $\hat\theta$, its standard error is

$$
SE(\hat\theta)
=
\sqrt{
\operatorname{Var}(\hat\theta)
}.
$$

Usually the true variance contains unknown parameters, so software reports an **estimated standard error**.

For an iid sample mean,

$$
SE(\bar X)=\frac{\sigma}{\sqrt n},
$$

estimated by

$$
\frac{s}{\sqrt n}.
$$

Standard error is not the spread of individual observations. It is the spread of an estimator across repeated samples.

## Visual intuition

![Standard Error](/academic/sampling-estimation/standard-error.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_standard_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'derivation',
  'SEs for means, proportions and independent differences',
  $mat_v3_standard_error_200$
For independent samples,

$$
\operatorname{Var}(\bar X_1-\bar X_2)
=
\frac{\sigma_1^2}{n_1}
+
\frac{\sigma_2^2}{n_2}.
$$

Hence

$$
SE(\bar X_1-\bar X_2)
=
\sqrt{
\frac{\sigma_1^2}{n_1}
+
\frac{\sigma_2^2}{n_2}
}.
$$

For a proportion,

$$
\hat p=\frac1n\sum_iX_i
$$

with Bernoulli variance $p(1-p)$,

$$
SE(\hat p)
=
\sqrt{\frac{p(1-p)}{n}}.
$$

Plug-in estimation replaces unknown $p$ by $\hat p$ when appropriate.
  $mat_v3_standard_error_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'research_connection',
  'SE as inverse information and sandwich uncertainty',
  $mat_v3_standard_error_300$
For regular maximum-likelihood estimators,

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(0,I(\theta)^{-1})
$$

in the appropriate scaling, where $I(\theta)$ is Fisher information.

Thus standard errors arise from inverse likelihood curvature.

More generally, M-estimators often have sandwich covariance

$$
A^{-1}BA^{-1\top}.
$$

Classical, heteroskedasticity-robust, clustered and GEE standard errors are variations on how $A$ and $B$ are estimated.

The point estimate can remain unchanged while the SE changes because uncertainty assumptions change.
  $mat_v3_standard_error_300$,
  300,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'counterexample',
  'Why a small SD does not imply a small SE—and vice versa',
  $mat_v3_standard_error_400$
A population can have SD 100 but with

$$
n=10{,}000,
$$

the mean SE is

$$
100/\sqrt{10000}=1.
$$

Conversely, a population with SD 5 and sample size 4 has mean SE

$$
5/2=2.5.
$$

SD describes individual heterogeneity; SE also depends on sample size and design.

Cluster dependence can make a nominally huge sample have much less information than its row count suggests.
  $mat_v3_standard_error_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'worked_example',
  'Worked SE comparison under unequal sample sizes',
  $mat_v3_standard_error_500$
Sample 1:

$$
s_1=10,\quad n_1=100.
$$

Sample 2:

$$
s_2=12,\quad n_2=64.
$$

Estimated SE of the difference in independent means is

$$
\sqrt{
10^2/100+12^2/64
}
=
\sqrt{1+2.25}
=
1.803.
$$

This uncertainty calculation does not require equal variances if using the Welch framework.
  $mat_v3_standard_error_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulation: empirical SD of estimates equals SE',
  $mat_v3_standard_error_600$
## R

```r
set.seed(22)
B <- 50000
n <- 25

means <- replicate(
  B,
  mean(rnorm(n, sd=10))
)

sd(means)
10/sqrt(n)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(22)

B=50000
n=25

means=rng.normal(
    scale=10,
    size=(B,n)
).mean(axis=1)

means.std(ddof=1)
10/np.sqrt(n)
```
  $mat_v3_standard_error_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'Standard-error mastery',
  $mat_v3_standard_error_700$
### 1. What is an SE?

The SD of an estimator's sampling distribution.

### 2. How does mean SE scale with $n$?

As $1/\sqrt n$ under iid sampling.

### 3. Does doubling $n$ halve SE?

No; it multiplies SE by $1/\sqrt2$.

### 4. Why use cluster-robust SEs?

Because within-cluster dependence invalidates iid covariance formulas.
  $mat_v3_standard_error_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_standard_error_800$
## Standard error is model-based precision, not observed-data spread

A standard error summarizes how much an estimator would fluctuate under the assumed sampling process.

### Every SE belongs to an estimator

There is no generic “SE of the data.”

There is an SE of the mean, a coefficient, a risk difference, a median, a log odds ratio, and so on.

Different estimators have different sampling distributions.

### Plug-in uncertainty

Exact SE formulas often depend on unknown parameters.

Replacing them with consistent estimates gives estimated standard errors.

For the mean, $s/\sqrt n$ replaces $\sigma/\sqrt n$.

For maximum likelihood, inverse observed information estimates asymptotic covariance.

### Dependence changes SE

For correlated data,

$$
\operatorname{Var}\left(\sum X_i\right)
$$

contains covariance terms.

Ignoring them can make SEs much too small.

Cluster-robust, HAC, survey and mixed-model methods handle different dependence structures.

### Robust does not mean assumption-free

Heteroskedasticity-robust SEs still rely on independent sampling or another specified asymptotic unit.

Cluster-robust SEs require enough independent clusters.

Bootstrap SEs require a valid resampling scheme.

Every uncertainty estimator has assumptions.

### Precision versus importance

A tiny SE can make a trivial effect statistically distinguishable from zero.

A large SE can make a clinically important effect uncertain.

Report both estimate and uncertainty so magnitude and precision are visible together.
  $mat_v3_standard_error_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_standard_error_900$
For **standard error**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_standard_error_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_standard_error_1000$
## Influence functions and general sandwich standard errors

Suppose an estimator solves

$$
\frac1n\sum_i\psi(X_i,\hat\theta)=0.
$$

Linearizing around $\theta_0$ gives

$$
\sqrt n(\hat\theta-\theta_0)
\approx
-A^{-1}
\frac1{\sqrt n}
\sum_i\psi(X_i,\theta_0),
$$

where

$$
A
=
E\left[
\frac{\partial\psi}{\partial\theta^\top}
\right].
$$

If

$$
B
=
E[\psi\psi^\top],
$$

the asymptotic covariance is

$$
A^{-1}BA^{-T}.
$$

This is the sandwich formula.

### Model-based versus empirical covariance

Under a correctly specified likelihood model, an information identity can make $A$ and $B$ coincide, giving inverse Fisher information.

Under misspecified variance structure, empirical $B$ provides robustness while preserving the estimating equation.

### Clustered sandwich

For independent clusters $g$ with cluster score

$$
\Psi_g=\sum_{i\in g}\psi_i,
$$

replace individual score outer products with

$$
\sum_g\Psi_g\Psi_g^\top.
$$

The number of independent clusters drives asymptotics.

### Effective sample size

For equal cluster size $m$ and intraclass correlation $\rho$, a rough design effect is

$$
DE=1+(m-1)\rho.
$$

Effective sample size is roughly

$$
n_{\text{eff}}\approx n/DE.
$$

This demonstrates why a seemingly enormous clustered dataset can have modest inferential precision.

### SE versus posterior SD

In Bayesian analysis, posterior standard deviation measures posterior uncertainty conditional on the model/prior/data. It is not the same repeated-sampling object as a frequentist SE, although the two can become asymptotically similar under regular models.
  $mat_v3_standard_error_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'research_connection',
  'Standard errors from influence functions, information and sandwich covariance',
  $mat_v3_standard_error_1100$
A standard error is an estimated sampling standard deviation.

For an estimator with asymptotic linear expansion

$$
\sqrt n(\hat\theta-\theta)
\approx
\frac1{\sqrt n}
\sum_i\phi_i,
$$

asymptotic covariance is

$$
V
=
E(\phi_i\phi_i^\top).
$$

Estimated SEs come from estimating this variance.

### Maximum likelihood

For regular MLEs,

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(0,I(\theta)^{-1}),
$$

where Fisher information is

$$
I(\theta)
=
E[
-\partial^2\ell/\partial\theta\partial\theta^\top
].
$$

Likelihood curvature determines uncertainty.

### Sandwich covariance

For estimating equations

$$
\sum_i\psi_i(\theta)=0,
$$

the asymptotic covariance has sandwich form

$$
A^{-1}BA^{-T},
$$

where

$$
A
=
E[
-\partial\psi/\partial\theta^\top
],
$$

and

$$
B
=
E[\psi\psi^\top].
$$

Classical model-based SEs can simplify when $A=B$ under correct specification.

Robust SEs estimate $B$ empirically.

### Clustered data

For independent clusters, cluster-level score sums replace individual scores.

The number of independent clusters—not rows—drives asymptotics.

### Bootstrap SE

Bootstrap standard deviation

$$
\widehat{SE}_{boot}
=
sd(
\hat\theta^{*1},\ldots,\hat\theta^{*B}
)
$$

can approximate estimator uncertainty when the bootstrap scheme mimics the real sampling structure.

### Important limitation

Changing the SE does not change the point estimator.

A robust SE cannot repair confounding, selection bias or a wrong mean model.
  $mat_v3_standard_error_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: standard error',
  $mat_v3_standard_error_1200$
### Problem 1

Sample SD 15, $n=25$. SE of iid mean?

**Solution:**

$$
15/5=3.
$$

### Problem 2

How much must $n$ increase to halve SE?

**Solution:** Four-fold, because SE scales as $1/\sqrt n$.

### Problem 3

Why can 10,000 clustered observations have less information than 10,000 independent observations?

**Solution:** Positive within-cluster covariance reduces effective independent information.

### Problem 4

What does an inverse Fisher-information SE represent?

**Solution:** Local likelihood curvature translated into asymptotic estimator variance.

### Problem 5

Why is “robust SE” not “robust analysis” in general?

**Solution:** It may protect variance estimation against certain misspecifications while leaving biased point estimates or wrong causal targets untouched.

### Problem 6

When should bootstrap resampling occur at cluster level?

**Solution:** When clusters, rather than rows, are independent sampling units.
  $mat_v3_standard_error_1200$,
  1200,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'standard-error' or c2.name = 'Standard Error' order by case when c2.slug = 'standard-error' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_standard_error_1300$
Standard error is the standard deviation of an estimator's sampling distribution.

It quantifies precision, not individual variability.

## 1. Definition

For estimator $\hat\theta$,

$$
SE(\hat\theta)
=
\sqrt{
Var(\hat\theta)
}.
$$

Usually unknown parameters are replaced by estimates.

## 2. Mean example

Under iid sampling,

$$
SE(\bar X)
=
\sigma/\sqrt n.
$$

Estimated version:

$$
s/\sqrt n.
$$

This is why sample size reduces uncertainty only at square-root rate.

## 3. Difference of independent means

$$
SE^2(
\bar X_1-\bar X_2
)
=
\frac{\sigma_1^2}{n_1}
+
\frac{\sigma_2^2}{n_2}.
$$

Welch inference estimates these separately.

## 4. Proportion

For iid Bernoulli observations,

$$
SE(\hat p)
=
\sqrt{
p(1-p)/n
}.
$$

Plug-in Wald methods replace $p$ with $\hat p$, which can be poor near boundaries.

## 5. Correlation and dependence

For general average,

$$
Var(\bar X)
=
\frac1{n^2}
\sum_{i,j}
Cov(X_i,X_j).
$$

Ignoring covariance can severely understate SE.

## 6. Clustered data

Cluster-robust SEs aggregate score/residual contributions at the independent cluster level.

Many rows within a few clusters do not create many independent pieces of information.

## 7. Fisher information

For regular likelihood models,

$$
Var(\hat\theta)
\approx
I_n(\theta)^{-1}.
$$

More likelihood curvature means more information and smaller SE.

## 8. Sandwich covariance

For estimating equations,

$$
V
=
A^{-1}BA^{-T}.
$$

The “bread” $A$ describes sensitivity of estimating equations.

The “meat” $B$ describes variability of score contributions.

Robust covariance estimators use empirical versions.

## 9. Bootstrap SE

Repeated bootstrap estimates

$$
\hat\theta^{*b}
$$

produce empirical standard deviation.

This can estimate SE without an analytic formula when resampling is valid.

## 10. SE is not bias

An estimator can have tiny SE and large bias.

Precision does not imply validity.

## 11. SE is not prediction uncertainty

Prediction of a new individual includes residual outcome variability in addition to parameter-estimation uncertainty.

## 12. Final principle

Every SE should answer:

> Standard deviation of which estimator, under what sampling/design assumptions, with what independent unit?

Without those details, an SE is just a number.
  $mat_v3_standard_error_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Bias of an Estimator · estimator-bias
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'definition',
  'Bias is a repeated-sampling property of an estimator',
  $mat_v3_estimator_bias_100$
For estimator $\hat\theta$ of parameter $\theta$,

$$
\operatorname{Bias}(\hat\theta)
=
E(\hat\theta)-\theta.
$$

Unbiasedness means

$$
E(\hat\theta)=\theta
$$

for the specified model/sampling process.

An observed estimate cannot be called “biased” merely because it differs from the true parameter in one sample. Bias concerns the center of the sampling distribution across repetitions.

## Visual intuition

![Estimator Bias](/academic/sampling-estimation/estimator-bias.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_estimator_bias_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'derivation',
  'Bias of the normal variance MLE',
  $mat_v3_estimator_bias_200$
For iid observations with variance $\sigma^2$,

$$
\hat\sigma^2_{MLE}
=
\frac1n
\sum_i(X_i-\bar X)^2.
$$

We know

$$
E\left[
\sum_i(X_i-\bar X)^2
\right]
=
(n-1)\sigma^2.
$$

Therefore

$$
E(\hat\sigma^2_{MLE})
=
\frac{n-1}{n}\sigma^2.
$$

Bias is

$$
-\frac{\sigma^2}{n}.
$$

The MLE is biased downward in finite samples but consistent because the bias tends to zero.
  $mat_v3_estimator_bias_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'theorem',
  'MSE decomposition',
  $mat_v3_estimator_bias_300$
Mean squared error is

$$
MSE(\hat\theta)
=
E[(\hat\theta-\theta)^2].
$$

Write

$$
\hat\theta-\theta
=
(\hat\theta-E\hat\theta)
+
(E\hat\theta-\theta).
$$

Square and take expectation. The cross term vanishes, giving

$$
MSE(\hat\theta)
=
\operatorname{Var}(\hat\theta)
+
\operatorname{Bias}(\hat\theta)^2.
$$

Thus an unbiased estimator can have worse MSE than a slightly biased estimator with much smaller variance.
  $mat_v3_estimator_bias_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'research_connection',
  'Shrinkage and deliberate bias',
  $mat_v3_estimator_bias_400$
Ridge regression, James–Stein estimation and Bayesian posterior estimators deliberately introduce bias to reduce variance.

The classical James–Stein result shows that in dimension at least three, the usual vector of sample means can be dominated under total squared-error loss by a shrinkage estimator under suitable normal models.

This is a landmark demonstration that unbiasedness is not synonymous with optimality.

Estimator choice depends on loss, parameter space, robustness and inferential goals.
  $mat_v3_estimator_bias_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'worked_example',
  'Compare two estimators by MSE',
  $mat_v3_estimator_bias_500$
Estimator A is unbiased with variance 9.

Estimator B has bias 1 and variance 4.

Then

$$
MSE(A)=9.
$$

For B,

$$
MSE(B)=4+1^2=5.
$$

Under squared-error loss, B is preferable despite bias.

This does not mean bias is irrelevant; it means bias and variance must be evaluated jointly.
  $mat_v3_estimator_bias_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulation of bias and MSE',
  $mat_v3_estimator_bias_600$
## R

```r
set.seed(23)
B <- 50000
n <- 5
sigma <- 3

mle <- replicate(B, {
  x <- rnorm(n, sd=sigma)
  mean((x-mean(x))^2)
})

mean(mle)-sigma^2
mean((mle-sigma^2)^2)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(23)

B=50000
n=5
sigma=3

x=rng.normal(
    scale=sigma,
    size=(B,n)
)

mle=np.mean(
    (x-x.mean(axis=1,keepdims=True))**2,
    axis=1
)

mle.mean()-sigma**2
np.mean((mle-sigma**2)**2)
```
  $mat_v3_estimator_bias_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'exam_strategy',
  'Bias mastery',
  $mat_v3_estimator_bias_700$
### 1. Define bias.

$E(\hat\theta)-\theta$.

### 2. Can a biased estimator be consistent?

Yes, if bias and variance vanish appropriately.

### 3. State the MSE decomposition.

Variance plus squared bias.

### 4. Why might shrinkage help?

A modest bias can buy a large variance reduction.
  $mat_v3_estimator_bias_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'counterexample',
  'Unbiasedness can be a poor optimization criterion',
  $mat_v3_estimator_bias_800$
Suppose estimator A is unbiased but highly variable, while estimator B shrinks estimates toward a scientifically plausible center.

If

$$
MSE(B)<MSE(A),
$$

then B has better average squared-error performance despite bias.

A more extreme example is an estimator with infinite variance but zero bias. Calling it preferable merely because it is unbiased ignores instability.

Conversely, a tiny bias can be unacceptable in high-stakes calibration if it accumulates systematically across millions of decisions.

Bias therefore must be assessed relative to loss, sample size, robustness and the inferential target rather than treated as a binary virtue.
  $mat_v3_estimator_bias_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_estimator_bias_900$
## Bias asks where the estimator is centered across repetitions

Bias is not the same as error in one dataset.

An unbiased estimator can miss the truth badly in a particular sample; a biased estimator can happen to land exactly on it.

### Finite-sample versus asymptotic bias

An estimator may have bias of order $1/n$ that vanishes with sample size.

Maximum-likelihood estimators often have such small-sample bias while remaining consistent and asymptotically normal.

Bias correction can improve finite-sample behavior but may increase variance.

### Sources of bias beyond estimator algebra

Statistical estimator bias assumes the sampling model itself is correct.

Real studies can also suffer:

- selection bias;
- measurement bias;
- confounding;
- missing-data bias;
- model misspecification.

An algebraically unbiased estimator under an ideal model does not protect against these design problems.

### Bias-variance trade-off

Squared-error risk decomposes into variance plus squared bias.

Shrinkage, regularization and Bayesian estimation deliberately trade a little bias for stability.

### Transformations

Even if $\hat\theta$ is unbiased for $\theta$, a nonlinear transform $g(\hat\theta)$ is generally not unbiased for $g(\theta)$.

Jensen's inequality and delta-method expansions explain this.

### Reporting

Rather than praising an estimator merely for unbiasedness, evaluate:

- target estimand;
- bias order;
- variance;
- MSE/risk;
- robustness;
- computation;
- sensitivity to model violations.
  $mat_v3_estimator_bias_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_estimator_bias_1000$
For **estimator bias**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_estimator_bias_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_estimator_bias_1100$
## Higher-order bias, delta-method bias and bootstrap correction

Bias can often be expanded asymptotically:

$$
E(\hat\theta)-\theta
=
\frac{b_1(\theta)}{n}
+
\frac{b_2(\theta)}{n^2}
+\cdots.
$$

An estimator can therefore be biased in every finite sample but asymptotically unbiased.

### Nonlinear transformation bias

Suppose $\hat\theta$ is unbiased with small variance and we estimate $g(\theta)$ using $g(\hat\theta)$.

A second-order Taylor expansion gives

$$
E[g(\hat\theta)]
\approx
g(\theta)
+
\frac12g''(\theta)\operatorname{Var}(\hat\theta).
$$

Thus curvature creates transformation bias.

For $g(x)=e^x$, back-transforming a mean log outcome systematically differs from the mean on the original scale.

### Bootstrap bias estimate

If $\hat\theta^{*b}$ are bootstrap estimates,

$$
\widehat{Bias}_{boot}
=
\bar{\hat\theta}^*-\hat\theta.
$$

A simple corrected estimator is

$$
\hat\theta_{BC}
=
\hat\theta-\widehat{Bias}_{boot}.
$$

Bias correction is not guaranteed to improve MSE because estimating the correction adds variability.

### Regularization bias

Ridge, lasso and Bayesian shrinkage create structured bias.

The question becomes whether the reduction in prediction or estimation risk compensates for that bias under the chosen loss.

Modern statistics therefore treats bias as one component of estimator behavior, not an absolute defect.
  $mat_v3_estimator_bias_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'research_connection',
  'Higher-order bias, regularisation, transformation bias and bias correction',
  $mat_v3_estimator_bias_1200$
Estimator bias is

$$
Bias(\hat\theta)
=
E(\hat\theta)-\theta.
$$

But finite-sample statistical quality depends on more than whether this quantity is exactly zero.

### MSE

$$
MSE(\hat\theta)
=
\operatorname{Var}(\hat\theta)
+
Bias(\hat\theta)^2.
$$

A slightly biased estimator can dominate an unbiased one if its variance is much smaller.

### Higher-order bias

Many regular estimators satisfy

$$
E(\hat\theta)-\theta
=
\frac{b_1}{n}
+
O(n^{-2}).
$$

Thus they are biased in finite samples but asymptotically unbiased.

MLEs commonly have this structure.

### Transformation bias

Suppose $\hat\theta$ is unbiased and $g$ nonlinear.

A second-order Taylor expansion gives

$$
E[g(\hat\theta)]
\approx
g(\theta)
+
\frac12g''(\theta)
\operatorname{Var}(\hat\theta).
$$

Therefore back-transforming an estimate often introduces bias.

### Shrinkage

Ridge regression deliberately biases coefficients toward zero to reduce variance.

James–Stein estimation shows that in certain multivariate normal problems, the ordinary unbiased estimator can be dominated in total squared-error risk by shrinkage.

### Bootstrap bias correction

Estimate

$$
\widehat{Bias}
=
\bar{\hat\theta}^*-\hat\theta.
$$

Then corrected estimator can be

$$
2\hat\theta-\bar{\hat\theta}^*.
$$

But estimating the correction adds variability, so lower bias does not guarantee lower MSE.

### Design bias versus estimator bias

A mathematically unbiased estimator under an iid model can still be scientifically biased by nonrepresentative sampling, confounding or measurement error.

The term “bias” should always identify its level.
  $mat_v3_estimator_bias_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: estimator bias',
  $mat_v3_estimator_bias_1300$
### Problem 1

Estimator A: bias 0, variance 10.

Estimator B: bias 1, variance 4.

Which has lower MSE?

**Solution:**

A:

$$
10.
$$

B:

$$
4+1=5.
$$

B has lower MSE.

### Problem 2

Can a biased estimator be consistent?

**Solution:** Yes, if bias tends to zero and dispersion shrinks appropriately.

### Problem 3

Why is sample variance with denominator $n$ biased for $\sigma^2$ under iid sampling?

**Solution:** Estimating the mean uses one degree of freedom; expected centred sum of squares is $(n-1)\sigma^2$.

### Problem 4

Why can nonlinear back-transformation create bias?

**Solution:** $E[g(\hat\theta)]\ne g(E\hat\theta)$ generally; curvature matters.

### Problem 5

Does unbiasedness guarantee low risk?

**Solution:** No. Variance and the chosen loss function also matter.

### Problem 6

Can an estimator be unbiased under a statistical model but biased for the real scientific target?

**Solution:** Yes, if the model/sampling assumptions do not identify that scientific target.
  $mat_v3_estimator_bias_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-bias' or c2.name = 'Bias of an Estimator' order by case when c2.slug = 'estimator-bias' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_estimator_bias_1400$
Estimator bias measures systematic displacement of an estimator's sampling distribution from its target.

## 1. Definition

$$
Bias(\hat\theta)
=
E(\hat\theta)-\theta.
$$

Unbiasedness means the estimator is centred on the parameter across repetitions.

It does not mean every estimate is close to truth.

## 2. Sample mean

Under iid sampling with finite expectation,

$$
E(\bar X)=\mu.
$$

The sample mean is unbiased.

## 3. Sample variance MLE

Under normal sampling,

$$
\hat\sigma^2_{MLE}
=
\frac1n
\sum_i(X_i-\bar X)^2
$$

has expectation

$$
\frac{n-1}{n}\sigma^2.
$$

It is biased downward.

## 4. Bias correction

Using denominator $n-1$ removes this finite-sample bias.

But bias correction is not always optimal under other loss functions.

## 5. MSE

$$
MSE
=
Variance+Bias^2.
$$

A modestly biased estimator can have lower MSE if its variance is much smaller.

## 6. Shrinkage

Ridge regression and Bayesian hierarchical models deliberately shrink noisy estimates toward common values.

This introduces bias but can improve prediction and total risk.

## 7. James–Stein insight

In certain multivariate normal mean problems of dimension at least three, the usual unbiased estimator is dominated under total squared error by shrinkage.

This is a classic demonstration that unbiasedness is not equivalent to optimality.

## 8. Transformation bias

Even if

$$
E(\hat\theta)=\theta,
$$

generally

$$
E[g(\hat\theta)]
\ne
g(\theta).
$$

Nonlinear back-transformation creates bias.

A Taylor expansion quantifies the curvature effect.

## 9. Higher-order bias

Regular estimators often have

$$
Bias(\hat\theta)
=
O(1/n).
$$

Finite-sample bias can vanish asymptotically.

## 10. Bootstrap bias estimation

Bootstrap replicates can estimate

$$
\bar{\hat\theta}^*-\hat\theta.
$$

Correcting this bias can increase variance, so performance must be evaluated jointly.

## 11. Study bias versus estimator bias

An estimator can be mathematically unbiased under a model but scientifically biased due to:

- selection;
- confounding;
- measurement error.

The phrase “unbiased estimator” never proves the study is unbiased.

## 12. Final principle

Bias is one dimension of estimator quality.

Variance, robustness, consistency, loss function and scientific identification matter too.
  $mat_v3_estimator_bias_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Consistency · estimator-consistency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'definition',
  'Consistency: concentration around the true parameter as information grows',
  $mat_v3_estimator_consistency_100$
An estimator sequence $\hat\theta_n$ is weakly consistent for $\theta$ if

$$
\hat\theta_n\xrightarrow{p}\theta.
$$

That means for every $\varepsilon>0$,

$$
P(|\hat\theta_n-\theta|>\varepsilon)\to0.
$$

Strong consistency requires almost-sure convergence.

Consistency is asymptotic. It says nothing by itself about small-sample bias, uncertainty or convergence speed.

## Visual intuition

![Estimator Consistency](/academic/sampling-estimation/estimator-consistency.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_estimator_consistency_100$,
  100,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'proof',
  'Consistency of the sample mean by Chebyshev',
  $mat_v3_estimator_consistency_200$
For iid observations with finite mean $\mu$ and variance $\sigma^2$,

$$
E(\bar X)=\mu,
$$

$$
\operatorname{Var}(\bar X)=\sigma^2/n.
$$

Chebyshev gives

$$
P(|\bar X-\mu|\ge\varepsilon)
\le
\frac{\sigma^2}{n\varepsilon^2}.
$$

The right side tends to zero, hence

$$
\bar X\xrightarrow{p}\mu.
$$

This proof shows how shrinking variance can establish consistency.
  $mat_v3_estimator_consistency_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'theorem',
  'Mean-square consistency and Slutsky tools',
  $mat_v3_estimator_consistency_300$
If

$$
E[(\hat\theta_n-\theta)^2]\to0,
$$

then $\hat\theta_n$ is mean-square consistent and therefore consistent in probability.

Using the MSE decomposition, sufficient conditions are

$$
\operatorname{Bias}(\hat\theta_n)\to0
$$

and

$$
\operatorname{Var}(\hat\theta_n)\to0.
$$

Continuous mapping says if

$$
\hat\theta_n\to_p\theta,
$$

then for continuous $g$,

$$
g(\hat\theta_n)\to_pg(\theta).
$$

Slutsky's theorem allows consistent nuisance estimates to replace constants in asymptotic distributions.
  $mat_v3_estimator_consistency_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'counterexample',
  'Unbiased but inconsistent estimator',
  $mat_v3_estimator_consistency_400$
Suppose $X_1,\ldots,X_n$ are iid with mean $\mu$ and variance $\sigma^2$.

Define

$$
\hat\mu_n=X_1.
$$

For every $n$,

$$
E(\hat\mu_n)=\mu,
$$

so it is unbiased.

But its variance remains

$$
\sigma^2
$$

and does not shrink.

Thus

$$
\hat\mu_n
$$

does not concentrate around $\mu$ as $n$ grows. Unbiasedness does not imply consistency.
  $mat_v3_estimator_consistency_400$,
  400,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'research_connection',
  'Consistency, identification and misspecification',
  $mat_v3_estimator_consistency_500$
Consistency requires the data-generating process to identify the target.

If two parameter values produce the same observed-data distribution, no estimator can consistently distinguish them without additional information.

Under model misspecification, an estimator can be consistent for a **pseudo-true** parameter—the value minimizing Kullback–Leibler divergence or another population criterion—rather than the scientific parameter initially imagined.

Large samples therefore do not rescue a badly defined or unidentified target. They can estimate the wrong target very precisely.
  $mat_v3_estimator_consistency_500$,
  500,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python simulation of consistency',
  $mat_v3_estimator_consistency_600$
## R

```r
set.seed(24)

for (n in c(5,20,100,1000)) {
  means <- replicate(
    10000,
    mean(rnorm(n,mean=2,sd=3))
  )
  cat(n, sd(means), "\n")
}
```

## Python

```python
import numpy as np
rng=np.random.default_rng(24)

for n in [5,20,100,1000]:
    x=rng.normal(
        loc=2,
        scale=3,
        size=(10000,n)
    )
    means=x.mean(axis=1)
    print(n,means.std(ddof=1))
```

The sampling distribution contracts around 2 as $n$ grows.
  $mat_v3_estimator_consistency_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'exam_strategy',
  'Consistency mastery',
  $mat_v3_estimator_consistency_700$
### 1. Define weak consistency.

Convergence in probability to the target.

### 2. Does unbiasedness guarantee consistency?

No.

### 3. Give sufficient MSE conditions.

Bias tends to zero and variance tends to zero.

### 4. Can a misspecified estimator be consistent?

Yes, but potentially for a pseudo-true parameter rather than the intended target.
  $mat_v3_estimator_consistency_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'worked_example',
  'Worked consistency comparison between two mean estimators',
  $mat_v3_estimator_consistency_800$
Let $X_1,\ldots,X_n$ be iid with mean $\mu$ and variance $\sigma^2$.

Estimator A:

$$
\hat\mu_A=\bar X.
$$

Then

$$
E(\hat\mu_A)=\mu,
\qquad
\operatorname{Var}(\hat\mu_A)=\sigma^2/n\to0.
$$

So $\hat\mu_A$ is consistent.

Estimator B:

$$
\hat\mu_B=X_1.
$$

It is also unbiased:

$$
E(\hat\mu_B)=\mu.
$$

But

$$
\operatorname{Var}(\hat\mu_B)=\sigma^2
$$

for every $n$.

Its probability of being far from $\mu$ does not shrink with the nominal sample size because it discards all but one observation.

This directly separates unbiasedness from consistency.
  $mat_v3_estimator_consistency_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_estimator_consistency_900$
## Consistency is about learning the target with increasing information

A consistent estimator gets arbitrarily close to the target with probability tending to one.

This is weaker than exact correctness and stronger than mere unbiasedness.

### Why sample averages work

Repeated independent information makes random noise cancel.

Variance shrinks like $1/n$, and the mean converges to the population expectation.

### Rates matter

Consistency alone does not tell how quickly uncertainty shrinks.

Two estimators can both be consistent but have very different asymptotic variances or convergence rates.

Root-$n$ consistency,

$$
\sqrt n(\hat\theta-\theta)=O_p(1),
$$

is common in regular parametric problems but not universal.

### Identification comes first

If the observed-data distribution does not uniquely determine $\theta$, no estimator can consistently recover it.

Examples arise with missing data, latent variables, causal effects without exchangeability, and mixture models.

### Misspecification

An MLE under the wrong model often converges to the parameter minimizing expected negative log-likelihood rather than a true generative parameter.

Thus large sample size can make conclusions very precise around a wrong target.

### Transformations

Continuous mapping preserves consistency.

If $\hat\sigma^2\to_p\sigma^2$ and $\sigma^2>0$, then

$$
\sqrt{\hat\sigma^2}\to_p\sigma.
$$

Slutsky's theorem then supports replacing unknown nuisance quantities inside asymptotic pivots.

Consistency is therefore the algebraic glue behind feasible asymptotic inference.
  $mat_v3_estimator_consistency_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_estimator_consistency_1000$
For **estimator consistency**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_estimator_consistency_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_estimator_consistency_1100$
## M-estimation, uniform convergence and argmin consistency

Many estimators minimize an empirical criterion:

$$
\hat\theta_n
=
\arg\min_{\theta}
M_n(\theta).
$$

Examples include least squares, maximum likelihood through negative log-likelihood, quantile regression and robust losses.

A standard consistency strategy has two parts.

### Uniform convergence

Show

$$
\sup_{\theta\in\Theta}
|M_n(\theta)-M(\theta)|
\to_p0.
$$

Pointwise convergence alone can be insufficient because the minimizing parameter itself moves with the random criterion.

### Identification

Require the population criterion $M(\theta)$ to have a unique minimizer $\theta_0$.

Then an argmin theorem yields

$$
\hat\theta_n\to_p\theta_0.
$$

### Maximum likelihood

Under correct specification,

$$
M(\theta)
=
-E_{\theta_0}\log f_\theta(X)
$$

is minimized at the true parameter because Kullback-Leibler divergence is nonnegative.

Under misspecification, it is minimized at the KL projection/pseudo-true parameter.

### Consistency under nuisance estimation

Semiparametric estimators may depend on nuisance functions estimated by machine learning.

Modern cross-fitting and orthogonal estimating equations can preserve root-n consistency under weaker nuisance convergence rates.

This shows that consistency is not merely an introductory theorem about sample means; it is a central organizing principle of contemporary inference.
  $mat_v3_estimator_consistency_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'research_connection',
  'Consistency through laws of large numbers, M-estimation and identification',
  $mat_v3_estimator_consistency_1200$
Consistency means

$$
\hat\theta_n\to_p\theta_0.
$$

It is fundamentally a statement about increasing information.

### Sample mean

For iid finite-variance data,

$$
P(
|\bar X-\mu|\ge\varepsilon
)
\le
\frac{
\sigma^2
}{
n\varepsilon^2
}
\to0
$$

by Chebyshev.

This proves weak consistency.

### M-estimators

Many estimators minimise an empirical criterion:

$$
\hat\theta_n
=
\arg\min_\theta M_n(\theta).
$$

Consistency can follow if:

1. $M_n(\theta)$ converges uniformly to $M(\theta)$;
2. $M(\theta)$ has a unique minimiser $\theta_0$;
3. the parameter space and stochastic process satisfy suitable regularity.

This framework covers least squares, MLE, robust estimation and quantile regression.

### MLE and KL divergence

Under correct specification,

$$
E_{\theta_0}[
-\log f_\theta(X)
]
$$

is minimised at $\theta_0$ because Kullback–Leibler divergence is nonnegative.

Under misspecification, the MLE can still converge—but to a pseudo-true parameter minimising KL discrepancy.

### Identification

Consistency is impossible if the observed-data distribution does not uniquely determine the target.

No amount of sample size identifies a causal effect without sufficient assumptions, or a mixture component that is observationally indistinguishable.

### Rates

Two estimators can both be consistent but converge at different rates.

Regular parametric estimators often have root-$n$ rate:

$$
\sqrt n(\hat\theta-\theta)=O_p(1).
$$

Nonregular problems can have slower rates.

Consistency is therefore necessary but not sufficient for useful finite-sample inference.
  $mat_v3_estimator_consistency_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: consistency',
  $mat_v3_estimator_consistency_1300$
### Problem 1

Why is $\bar X$ consistent under iid finite variance?

**Solution:** Its variance shrinks as $\sigma^2/n$ and Chebyshev probability of a fixed deviation goes to zero.

### Problem 2

Estimator $\hat\mu=X_1$ is unbiased for $\mu$. Is it consistent?

**Solution:** No. Its variance remains $\sigma^2$ regardless of $n$.

### Problem 3

Can a consistent estimator be badly biased in small samples?

**Solution:** Yes. Consistency is asymptotic.

### Problem 4

What is identification?

**Solution:** The target parameter must be uniquely determined by the population/observed-data distribution under assumptions.

### Problem 5

What can an MLE converge to under model misspecification?

**Solution:** A pseudo-true/KL-projection parameter.

### Problem 6

Why is uniform convergence useful for argmin consistency?

**Solution:** Pointwise convergence may not control the random minimiser across the whole parameter space.
  $mat_v3_estimator_consistency_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'estimator-consistency' or c2.name = 'Consistency' order by case when c2.slug = 'estimator-consistency' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_estimator_consistency_1400$
Consistency means an estimator learns the target as information grows.

## 1. Weak consistency

$$
\hat\theta_n\to_p\theta.
$$

For every $\varepsilon>0$,

$$
P(
|\hat\theta_n-\theta|>\varepsilon
)
\to0.
$$

## 2. Strong consistency

Almost-sure consistency is stronger:

$$
\hat\theta_n\to\theta
\quad\text{almost surely}.
$$

## 3. Sample mean proof

Under iid finite variance,

$$
Var(\bar X)=\sigma^2/n.
$$

Chebyshev gives

$$
P(
|\bar X-\mu|>\varepsilon
)
\le
\frac{
\sigma^2
}{
n\varepsilon^2
}
\to0.
$$

## 4. Unbiasedness is different

Estimator

$$
\hat\mu_n=X_1
$$

is unbiased for all $n$ but not consistent because its variance never shrinks.

## 5. Mean-square consistency

If

$$
E[
(\hat\theta-\theta)^2
]
\to0,
$$

then convergence in probability follows.

A sufficient condition is bias $\to0$ and variance $\to0$.

## 6. Continuous mapping

If

$$
\hat\theta\to_p\theta,
$$

then for continuous $g$,

$$
g(\hat\theta)\to_pg(\theta).
$$

This makes transformations of consistent estimators consistent.

## 7. Slutsky

Consistent nuisance estimates can replace fixed unknown quantities in asymptotic distributions.

This is why estimated SEs can be used in asymptotic pivots.

## 8. M-estimation

Many estimators solve

$$
\hat\theta
=
\arg\min M_n(\theta).
$$

Consistency requires the empirical objective to converge sufficiently uniformly to a population objective whose minimiser is uniquely the target.

## 9. Identification

No estimator can consistently recover a parameter that is not identified from the observed-data distribution under assumptions.

This makes identification logically prior to consistency.

## 10. Misspecification

An MLE under a wrong model can converge consistently to a pseudo-true parameter that minimises KL divergence.

Large samples can therefore precisely estimate the wrong scientific quantity.

## 11. Rate of convergence

Consistency alone says nothing about speed.

Regular estimators often have root-$n$ rate, but nonregular problems can be slower.

## 12. Final principle

Consistency is a long-run learning property, not a guarantee of good small-sample behaviour or correct scientific targeting.
  $mat_v3_estimator_consistency_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Confidence Interval for a Mean · confidence-interval-mean
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'definition',
  'Confidence intervals are procedures with repeated-sampling coverage',
  $mat_v3_confidence_interval_mean_100$
A $100(1-\alpha)\%$ confidence procedure produces random interval

$$
[L(X),U(X)]
$$

such that

$$
P_\theta\{\theta\in[L,U]\}=1-\alpha
$$

under the model, exactly or approximately.

After data are observed, the frequentist parameter is fixed and the realized interval either contains it or does not.

The usual statement “there is a 95% probability the parameter lies in this interval” is Bayesian language unless a prior/posterior framework is specified.

## Visual intuition

![Confidence Interval Mean](/academic/sampling-estimation/confidence-interval-mean.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_confidence_interval_mean_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'derivation',
  'Known-variance z interval for a normal mean',
  $mat_v3_confidence_interval_mean_200$
If

$$
\bar X\sim N\left(\mu,\frac{\sigma^2}{n}\right),
$$

then

$$
Z=
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1).
$$

Thus

$$
P\left(
-z_{1-\alpha/2}
\le
\frac{\bar X-\mu}{\sigma/\sqrt n}
\le
z_{1-\alpha/2}
\right)
=
1-\alpha.
$$

Rearranging for $\mu$ yields

$$
\bar X
\pm
z_{1-\alpha/2}\frac{\sigma}{\sqrt n}.
$$
  $mat_v3_confidence_interval_mean_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'theorem',
  'Student t pivot for unknown normal variance',
  $mat_v3_confidence_interval_mean_300$
For iid normal observations,

$$
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1),
$$

and

$$
\frac{(n-1)S^2}{\sigma^2}
\sim\chi^2_{n-1}.
$$

Moreover, $\bar X$ and $S^2$ are independent.

Therefore

$$
T=
\frac{\bar X-\mu}{S/\sqrt n}
\sim t_{n-1}.
$$

The exact interval is

$$
\bar X
\pm
t_{n-1,1-\alpha/2}
\frac{S}{\sqrt n}.
$$

The t distribution's heavier tails reflect uncertainty from estimating $\sigma$.
  $mat_v3_confidence_interval_mean_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'research_connection',
  'Asymptotic, robust and bootstrap mean intervals',
  $mat_v3_confidence_interval_mean_400$
For non-normal iid data with finite variance, the CLT often justifies

$$
\bar X
\pm
z_{1-\alpha/2}\frac{S}{\sqrt n}
$$

asymptotically.

For clustered or heteroskedastic estimators, use a covariance estimator appropriate to the design.

Bootstrap percentile, basic and BCa intervals approximate coverage differently. Bootstrap methods are useful but not automatically superior; resampling must reflect dependence and the statistic's regularity.

For very heavy tails where the mean or variance is unstable, median/trimmed-mean inference may target a more meaningful parameter.
  $mat_v3_confidence_interval_mean_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'worked_example',
  'Worked one-sample t interval',
  $mat_v3_confidence_interval_mean_500$
Suppose

$$
n=25,\quad \bar x=72,\quad s=10.
$$

For 95% confidence,

$$
t_{24,.975}\approx2.064.
$$

SE:

$$
10/\sqrt{25}=2.
$$

Margin:

$$
2.064(2)=4.128.
$$

Interval:

$$
[67.872,\ 76.128].
$$

Interpret this as the output of a procedure with 95% coverage under the model assumptions, not as a posterior probability statement.
  $mat_v3_confidence_interval_mean_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python mean interval workflow',
  $mat_v3_confidence_interval_mean_600$
## R

```r
x <- c(...)
t.test(x, conf.level=.95)

# manual
n <- length(x)
m <- mean(x)
se <- sd(x)/sqrt(n)
crit <- qt(.975, df=n-1)
m + c(-1,1)*crit*se
```

## Python

```python
import numpy as np
from scipy.stats import t

x=np.array([...],dtype=float)

n=len(x)
m=x.mean()
se=x.std(ddof=1)/np.sqrt(n)
crit=t.ppf(.975,n-1)

m + np.array([-1,1])*crit*se
```
  $mat_v3_confidence_interval_mean_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'exam_strategy',
  'Mean-CI mastery',
  $mat_v3_confidence_interval_mean_700$
### 1. What is random before sampling?

The interval endpoints.

### 2. Why use t instead of z when normal variance is unknown?

Estimating variance introduces additional uncertainty with exact t calibration.

### 3. Does 95% confidence mean 95% posterior probability?

Not in the frequentist framework.

### 4. What determines interval width?

SE and critical value; thus variance, sample size, confidence level and design.
  $mat_v3_confidence_interval_mean_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'counterexample',
  'High nominal confidence does not protect against biased sampling or wrong dependence',
  $mat_v3_confidence_interval_mean_800$
A 95% confidence interval can have terrible real-world coverage if its sampling model is wrong.

Suppose an online poll contains 100,000 self-selected respondents. The naive mean SE may be tiny, producing a very narrow interval.

If the respondents systematically differ from the target population, the interval can miss the population mean by a large amount. Increasing the convenience-sample size only makes the wrong interval narrower.

Similarly, repeated measurements treated as independent can understate uncertainty because the effective sample size is overcounted.

Coverage is guaranteed only relative to the data-generating/design assumptions used to derive the interval.
  $mat_v3_confidence_interval_mean_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_confidence_interval_mean_900$
## A confidence interval combines an estimator, its uncertainty and a calibration theorem

The familiar form

$$
\text{estimate}\pm\text{critical value}\times SE
$$

is not a universal recipe; it is the result of a pivotal or asymptotic distribution.

### Exact normal-theory mean interval

Under normal sampling, Student's t statistic removes the unknown $\sigma$ while preserving an exact reference law.

The independence of sample mean and sample variance is a uniquely powerful normal-distribution property.

### Large-sample intervals

For non-normal data, the CLT often supports approximate mean intervals if variance exists and dependence is handled correctly.

Heavy skew and small samples can require caution.

### Welch two-sample interval

For independent groups with unequal variances, estimate

$$
\bar X_1-\bar X_2
$$

with SE

$$
\sqrt{s_1^2/n_1+s_2^2/n_2}
$$

and use Satterthwaite degrees of freedom.

There is usually little reason to force equal variances solely to use the pooled t formula.

### Coverage

A 95% confidence procedure is calibrated so 95% of repeated intervals contain the parameter under assumptions.

Coverage can fail from wrong sampling design, model misspecification, selection, optional stopping or poor asymptotics.

### Scientific interpretation

A useful interval communicates both effect magnitude and precision.

If the interval excludes zero but contains only scientifically trivial values, statistical significance may not matter.

If it includes important benefit and harm, the study may be inconclusive even if the point estimate looks promising.
  $mat_v3_confidence_interval_mean_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_confidence_interval_mean_1000$
For **confidence interval mean**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_confidence_interval_mean_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_confidence_interval_mean_1100$
## Welch intervals, paired intervals and robust alternatives

Mean confidence intervals depend on the comparison structure.

### Welch two-sample interval

For independent samples,

$$
\hat\Delta=\bar X_1-\bar X_2
$$

with

$$
SE^2
=
s_1^2/n_1+s_2^2/n_2.
$$

Satterthwaite degrees of freedom are

$$
\nu
=
\frac{
(s_1^2/n_1+s_2^2/n_2)^2
}{
(s_1^2/n_1)^2/(n_1-1)
+
(s_2^2/n_2)^2/(n_2-1)
}.
$$

This interval remains appropriate without equal population variances under normal sampling and is often preferred to the pooled-variance method.

### Paired data

For paired observations, reduce to differences

$$
D_i=Y_{i1}-Y_{i0}.
$$

The interval is built from $\bar D$ and $S_D/\sqrt n$.

Treating paired observations as independent throws away covariance and usually inflates uncertainty; ignoring pairing can also distort estimands.

### Robust mean inference

With independent heteroskedastic observations, sandwich SEs may give asymptotic intervals.

For heavy tails, trimmed means, M-estimators or bootstrap methods can be more stable.

### Studentization in bootstrap

Bootstrap-t intervals resample a studentized statistic

$$
\frac{\hat\theta^*-\hat\theta}{SE^*}
$$

rather than raw estimates.

Studentization can improve coverage by adapting to scale changes.

### Confidence sequences

For continuous monitoring, fixed-sample intervals are invalid after arbitrary optional stopping.

Confidence sequences provide intervals that cover simultaneously over time with a specified probability, supporting sequential experimentation.
  $mat_v3_confidence_interval_mean_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'research_connection',
  'Mean confidence intervals under unequal variance, clustering, heavy tails and sequential monitoring',
  $mat_v3_confidence_interval_mean_1200$
The familiar interval

$$
\bar x
\pm
t^*
\frac{s}{\sqrt n}
$$

is exact under iid normal sampling for one mean.

Real analyses require matching the interval to the design.

### Welch two-sample interval

For independent groups,

$$
\hat\Delta
=
\bar X_1-\bar X_2
$$

with estimated variance

$$
\frac{s_1^2}{n_1}
+
\frac{s_2^2}{n_2}.
$$

Satterthwaite degrees of freedom approximate the distribution without assuming equal variances.

This is usually preferable to automatically pooling variances.

### Paired means

For paired observations, analyse differences

$$
D_i=Y_{i1}-Y_{i0}.
$$

The SE depends on the variance of within-pair differences, which incorporates correlation.

Treating pairs as independent groups discards design information.

### Clustered means

If sampling units are clustered, a naive $s/\sqrt n$ interval can be too narrow.

Cluster-robust, survey or hierarchical methods should reflect independent sampling units.

### Heavy tails

Finite-variance CLT can justify large-sample mean intervals even when raw data are non-normal.

But convergence may be slow under heavy tails.

Trimmed means or robust location parameters may be more stable if the scientific target permits.

### Bootstrap intervals

Percentile, basic and bootstrap-t intervals have different coverage behaviour.

A bootstrap method is only as valid as its resampling scheme.

### Confidence sequences

Repeatedly checking fixed-sample 95% CIs and stopping when a desired result appears does not preserve fixed-time coverage.

Confidence sequences are constructed for simultaneous coverage over time:

$$
P(
\theta\in C_t
\text{ for all }t
)
\ge1-\alpha.
$$

This is the sequential analogue of confidence intervals.
  $mat_v3_confidence_interval_mean_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: CI for a mean',
  $mat_v3_confidence_interval_mean_1300$
### Problem 1

$n=25,\bar x=50,s=10$. Approximate 95% t interval with $t^*\approx2.064$.

**Solution:**

$$
SE=10/5=2,
$$

margin

$$
=4.128,
$$

interval

$$
[45.872,54.128].
$$

### Problem 2

Does this mean a 95% probability the fixed $\mu$ is inside?

**Solution:** Not in ordinary frequentist interpretation. The procedure has 95% repeated-sampling coverage under assumptions.

### Problem 3

Why use Welch for unequal variances?

**Solution:** It estimates each group's variance contribution separately and adjusts degrees of freedom.

### Problem 4

Why can paired design produce narrower CI?

**Solution:** Positive within-pair correlation reduces variance of differences.

### Problem 5

A 95% CI is extremely narrow but sample is a biased convenience sample. Is population coverage guaranteed?

**Solution:** No. Coverage is relative to the assumed sampling/design model, not protection against selection bias.

### Problem 6

Why is repeated optional stopping a problem?

**Solution:** Fixed-sample coverage/test calibration does not automatically hold uniformly over repeated looks.
  $mat_v3_confidence_interval_mean_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-mean' or c2.name = 'Confidence Interval for a Mean' order by case when c2.slug = 'confidence-interval-mean' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_confidence_interval_mean_1400$
A confidence interval for a mean is a procedure calibrated through a sampling distribution.

The familiar formula is only one special case.

## 1. Known variance normal interval

If

$$
\bar X
\sim
N(
\mu,\sigma^2/n
)
$$

with known $\sigma$,

$$
Z
=
\frac{
\bar X-\mu
}{
\sigma/\sqrt n
}
\sim N(0,1).
$$

Rearranging the central probability event yields

$$
\bar X
\pm
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$

## 2. Unknown variance

Under normal sampling,

$$
T
=
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\sim t_{n-1}.
$$

The t distribution is heavier-tailed because scale is estimated.

## 3. Frequentist coverage

A 95% procedure satisfies

$$
P_\mu(
\mu\in[L(X),U(X)]
)
=
0.95
$$

under assumptions.

After observing the interval, $\mu$ is fixed in the frequentist model.

## 4. Confidence versus probability

Saying “there is 95% probability $\mu$ lies in this realised interval” is not the ordinary frequentist statement.

Bayesian credible intervals support posterior-probability interpretation under prior/model assumptions.

## 5. Two independent means

Welch interval estimates

$$
\mu_1-\mu_2
$$

with SE

$$
\sqrt{
s_1^2/n_1+s_2^2/n_2
}.
$$

Satterthwaite degrees of freedom account for unequal variance uncertainty.

## 6. Paired means

For paired observations, form differences $D_i$ and analyse their mean.

Pairing can greatly improve precision when within-pair correlation is positive.

## 7. Large-sample nonnormal data

The CLT can justify approximate mean intervals under finite variance and suitable independence.

Raw-data normality is not required asymptotically.

## 8. Heavy tails

Slow CLT convergence or infinite variance can invalidate ordinary intervals.

Robust location targets may be more appropriate.

## 9. Clustered data

SE must reflect cluster dependence.

Using row-level iid formulas yields undercoverage.

## 10. Bootstrap intervals

Percentile, basic, BCa and bootstrap-t intervals use different transformations/calibrations.

None is automatically valid for every estimator.

## 11. Optional stopping

Fixed-sample confidence intervals do not necessarily preserve coverage if repeatedly inspected until a desired result appears.

Confidence sequences are designed for time-uniform coverage.

## 12. Practical interpretation

Intervals should be compared not only with zero but also with scientifically important effect thresholds.

## 13. Final principle

A confidence interval is only as valid as the estimator, sampling model, dependence assumptions and analysis procedure that generate its coverage.
  $mat_v3_confidence_interval_mean_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);


-- ------------------------------------------------------------
-- Confidence Interval for a Proportion · confidence-interval-proportion
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'definition',
  'Proportion intervals and the binomial sampling model',
  $mat_v3_confidence_interval_proportion_100$
For

$$
X\sim Binomial(n,p),
$$

the sample proportion is

$$
\hat p=X/n.
$$

Its mean and variance are

$$
E(\hat p)=p,
$$

$$
\operatorname{Var}(\hat p)=\frac{p(1-p)}n.
$$

A confidence interval seeks a set of plausible $p$ values with stated repeated-sampling coverage.

Because $p$ is bounded in $[0,1]$ and the binomial distribution is discrete, naive normal intervals can behave poorly near boundaries.

## Visual intuition

![Confidence Interval Proportion](/academic/sampling-estimation/confidence-interval-proportion.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_v3_confidence_interval_proportion_100$,
  100,
  'draft',
  'introductory_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'derivation',
  'Wald interval and why it can fail',
  $mat_v3_confidence_interval_proportion_200$
The CLT suggests

$$
\frac{\hat p-p}{\sqrt{p(1-p)/n}}
\approx N(0,1).
$$

The Wald interval replaces $p$ in the SE by $\hat p$:

$$
\hat p
\pm
z_{1-\alpha/2}
\sqrt{
\frac{\hat p(1-\hat p)}n
}.
$$

Problems include:

- endpoints below 0 or above 1;
- zero estimated SE when $\hat p=0$ or 1;
- poor coverage in small/moderate samples;
- especially bad behaviour for rare events.

It is easy to derive but often not the best default.
  $mat_v3_confidence_interval_proportion_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'derivation',
  'Wilson score interval from test inversion',
  $mat_v3_confidence_interval_proportion_300$
Instead of evaluating variance at $\hat p$, invert the score test for each candidate $p_0$:

$$
\frac{\hat p-p_0}
{\sqrt{p_0(1-p_0)/n}}
$$

must lie between $\pm z$.

Solving the resulting quadratic inequality in $p_0$ produces the Wilson interval.

Its center is shrunk toward $1/2$ and its effective denominator includes $z^2$.

Wilson intervals remain inside $[0,1]$ and usually have much better coverage than Wald intervals.
  $mat_v3_confidence_interval_proportion_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'research_connection',
  'Exact discreteness and interval-test duality',
  $mat_v3_confidence_interval_proportion_400$
Clopper–Pearson intervals invert exact binomial tail tests.

Because binomial data are discrete, exact coverage generally cannot equal exactly 95% for every $p$; Clopper–Pearson is conservative, often covering more than nominal.

Mid-p and likelihood-based intervals trade strict conservatism for shorter intervals.

The general principle is powerful: confidence sets can often be constructed by collecting parameter values not rejected by corresponding hypothesis tests.
  $mat_v3_confidence_interval_proportion_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'worked_example',
  'Compare Wald and Wilson at a rare event count',
  $mat_v3_confidence_interval_proportion_500$
Suppose

$$
x=1,\quad n=20,
$$

so

$$
\hat p=0.05.
$$

The Wald SE is

$$
\sqrt{0.05(0.95)/20}\approx0.0487.
$$

A 95% Wald interval is approximately

$$
0.05\pm1.96(0.0487)
=
[-0.045,\ 0.145],
$$

which contains an impossible negative probability.

Wilson avoids this pathology and yields a strictly admissible interval within $[0,1]$.
  $mat_v3_confidence_interval_proportion_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'computational_example',
  'R/Python proportion intervals',
  $mat_v3_confidence_interval_proportion_600$
## R

```r
x <- 1
n <- 20

prop.test(
  x,
  n,
  correct=FALSE
)

binom.test(x,n)
```

## Python

```python
from statsmodels.stats.proportion import proportion_confint

x=1
n=20

proportion_confint(
    x,n,
    alpha=.05,
    method="wilson"
)

proportion_confint(
    x,n,
    alpha=.05,
    method="beta"
)
```

Compare methods across $x=0,1,\ldots,n$.
  $mat_v3_confidence_interval_proportion_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'exam_strategy',
  'Proportion-CI mastery',
  $mat_v3_confidence_interval_proportion_700$
### 1. Why can Wald intervals be invalid?

They use a symmetric normal approximation on a bounded parameter scale.

### 2. What is Wilson based on?

Inversion of the score test.

### 3. Why are exact intervals conservative?

Discrete data prevent exact nominal coverage at every parameter value.

### 4. Which method is generally preferable to Wald for routine binomial proportions?

Wilson is often a strong default.
  $mat_v3_confidence_interval_proportion_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'counterexample',
  'Boundary data expose the weakness of the Wald proportion interval',
  $mat_v3_confidence_interval_proportion_800$
If

$$
x=0,\quad n=10,
$$

then

$$
\hat p=0.
$$

The Wald standard error

$$
\sqrt{\hat p(1-\hat p)/n}
$$

is zero, so the Wald interval collapses to

$$
[0,0].
$$

That would claim no uncertainty about an unknown population probability after only ten non-events.

This is obviously unreasonable.

Wilson or exact binomial intervals correctly remain non-degenerate because observing zero successes does not prove the population probability is exactly zero.

The example demonstrates why asymptotic plug-in formulas can fail dramatically at parameter boundaries.
  $mat_v3_confidence_interval_proportion_800$,
  800,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'summary',
  'Canonical chapter synthesis',
  $mat_v3_confidence_interval_proportion_900$
## Binomial confidence intervals expose the limits of naive normal approximations

Proportions live on a bounded scale and arise from discrete counts.

These two features make interval construction more subtle than the familiar Wald formula suggests.

### Wald interval problem

The plug-in SE uses $\hat p$ both as center and variance estimate.

Near zero or one, the estimated variance collapses, causing severe undercoverage and impossible endpoints.

### Score inversion

Wilson's interval asks which candidate null values $p_0$ would not be rejected by the score statistic.

This produces asymmetric intervals near boundaries and better finite-sample coverage.

### Exact intervals

Clopper–Pearson conditions on the exact binomial distribution and guarantees at least nominal coverage.

The cost is conservatism and wider intervals.

### Likelihood intervals

Likelihood-ratio intervals use the set of parameter values with sufficiently high likelihood relative to the MLE.

They often have appealing finite-sample properties and connect naturally to modern modelling.

### Rare outcomes

When event counts are tiny, asymptotic approximations should be treated cautiously.

Reporting raw counts alongside intervals is essential.

### Beyond simple binomial sampling

Clustered binary data, survey weights, repeated measures and adjusted risks require covariance methods beyond one-sample binomial intervals.

A proportion interval is only as valid as the sampling model defining its denominator and independence structure.
  $mat_v3_confidence_interval_proportion_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'exam_strategy',
  'Extended mastery and oral-exam prompts',
  $mat_v3_confidence_interval_proportion_1000$
For **confidence interval proportion**, a distinction-level answer should:

1. Define the estimand/statistic/error criterion precisely.
2. Derive the principal finite-sample or asymptotic formula from the sampling model.
3. State every assumption needed for exact validity and identify which conclusions survive when assumptions weaken.
4. Give one counterexample showing why a common shortcut fails.
5. Work one numerical example from raw inputs through interpretation.
6. Verify the theory by simulation or software and explain software defaults.
7. Connect the concept to confidence intervals, hypothesis tests, likelihood, regression or experimental design.
8. Distinguish precision, bias, evidence, error probability and scientific importance where relevant.
9. Explain how clustering, selection, multiplicity, optional stopping or heavy tails would alter the ordinary analysis.
10. Give a reporting statement that avoids the most common interpretation error.

The goal is to show both mathematical command and statistical judgment rather than formula recall.
  $mat_v3_confidence_interval_proportion_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'research_connection',
  'Deep theory and research extensions',
  $mat_v3_confidence_interval_proportion_1100$
## Likelihood geometry and interval construction for a binomial proportion

For $X=x$ successes in $n$ trials,

$$
\ell(p)
=
x\log p+(n-x)\log(1-p)+constant.
$$

The MLE is

$$
\hat p=x/n.
$$

### Likelihood-ratio interval

Candidate values $p_0$ can be retained when

$$
2[
\ell(\hat p)-\ell(p_0)
]
\le
\chi^2_{1,1-\alpha}.
$$

Unlike the Wald interval, the likelihood interval is naturally asymmetric near boundaries.

### Score/Wilson interval

The Wilson interval arises from the score statistic evaluated at each candidate $p_0$, not by plugging $\hat p$ into its own SE.

This distinction dramatically improves coverage.

### Bayesian beta interval

With Beta$(a,b)$ prior, the posterior is

$$
Beta(a+x,b+n-x).
$$

A posterior credible interval answers a different probability question from a frequentist confidence interval.

Jeffreys' Beta$(1/2,1/2)$ prior produces intervals with attractive frequentist properties in many settings.

### Difference and ratio of proportions

Two-sample risk difference, risk ratio and odds ratio require different interval methods.

Applying separate one-sample intervals and comparing overlap is not a valid test of the difference.

### Clustered proportions

If binary observations are correlated within clusters, binomial variance is too small. Beta-binomial, GEE, cluster-robust or survey methods may be needed.

Thus choosing an interval method requires both parameter-scale and design-scale reasoning.
  $mat_v3_confidence_interval_proportion_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'research_connection',
  'Binomial interval geometry: score, likelihood, exact and Bayesian alternatives',
  $mat_v3_confidence_interval_proportion_1200$
For

$$
X\sim Binomial(n,p),
$$

the Wald interval is

$$
\hat p
\pm
z^*
\sqrt{
\frac{
\hat p(1-\hat p)
}{
n
}
}.
$$

Its simplicity hides poor boundary behaviour.

### Wilson score interval

Test candidate value $p_0$ using score statistic

$$
\frac{
\hat p-p_0
}{
\sqrt{
p_0(1-p_0)/n
}
}.
$$

Collect values not rejected.

Solving the quadratic inequality gives Wilson's interval.

Unlike Wald, the variance is evaluated under the candidate parameter, not at the noisy boundary estimate.

### Likelihood-ratio interval

Retain $p_0$ satisfying

$$
2[
\ell(\hat p)-\ell(p_0)
]
\le
\chi^2_{1,1-\alpha}.
$$

This follows the actual binomial likelihood geometry and is naturally asymmetric.

### Clopper–Pearson

Exact binomial-tail inversion guarantees coverage at least nominal.

Because the data are discrete, exact equality to 95% coverage for every $p$ is impossible without randomisation.

The price is conservatism.

### Bayesian intervals

With beta prior,

$$
p\mid X=x
\sim
Beta(a+x,b+n-x).
$$

Posterior credible intervals answer a different probability question but can have attractive frequentist properties for some priors.

### Beyond simple iid binomial data

Survey weights, repeated binary outcomes and cluster randomisation invalidate the ordinary binomial variance.

The interval method must reflect the sampling unit and dependence structure.
  $mat_v3_confidence_interval_proportion_1200$,
  1200,
  'draft',
  'research',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'exam_strategy',
  'V3 casebook and solved mastery: CI for a proportion',
  $mat_v3_confidence_interval_proportion_1300$
### Problem 1

$x=0,n=10$. What does Wald interval do?

**Solution:** $\hat p=0$ gives estimated SE 0 and degenerate interval [0,0], which is clearly unreasonable.

### Problem 2

Why is Wilson better near boundaries?

**Solution:** It inverts a score test using candidate $p_0$ variance and respects bounded parameter geometry.

### Problem 3

Why is Clopper–Pearson conservative?

**Solution:** Binomial discreteness prevents exact nominal coverage for every $p$ with a nonrandomised interval.

### Problem 4

A proportion is 10/20. Is its precision the same as 500/1000?

**Solution:** No. Same point estimate, very different sample size/likelihood curvature.

### Problem 5

Can ordinary binomial interval be used for 1,000 observations from 10 clusters?

**Solution:** Not without accounting for within-cluster dependence.

### Problem 6

What is the relationship between a two-sided level-$\alpha$ test and a confidence interval?

**Solution:** Under test-interval duality, the interval is the set of parameter values not rejected by corresponding tests.
  $mat_v3_confidence_interval_proportion_1300$,
  1300,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
values (
  (select c2.id from public.academic_concepts c2 where c2.slug = 'confidence-interval-proportion' or c2.name = 'Confidence Interval for a Proportion' order by case when c2.slug = 'confidence-interval-proportion' then 0 else 1 end limit 1),
  'summary',
  'V3 canonical university chapter',
  $mat_v3_confidence_interval_proportion_1400$
Confidence intervals for proportions reveal why bounded discrete parameters need more care than a naive normal formula suggests.

## 1. Binomial model

If

$$
X\sim Binomial(n,p),
$$

then

$$
\hat p=X/n.
$$

Its variance is

$$
p(1-p)/n.
$$

## 2. Wald interval

The simplest interval is

$$
\hat p
\pm
z^*
\sqrt{
\hat p(1-\hat p)/n
}.
$$

It is often poor near 0 or 1 and in modest samples.

It can even leave $[0,1]$.

## 3. Boundary failure

If $x=0$,

$$
\hat p=0
$$

and Wald SE is zero.

The resulting interval $[0,0]$ falsely suggests certainty.

This is a clear demonstration of plug-in asymptotic failure.

## 4. Wilson score interval

Instead of evaluating variance at $\hat p$, test candidate $p_0$:

$$
\frac{
\hat p-p_0
}{
\sqrt{
p_0(1-p_0)/n
}
}.
$$

Invert the test.

The resulting Wilson interval has much better coverage and stays within the parameter scale.

## 5. Exact interval

Clopper–Pearson inverts exact binomial tail tests.

It guarantees at least nominal coverage but is conservative because the distribution is discrete.

## 6. Likelihood-ratio interval

Retain $p_0$ satisfying a likelihood-ratio criterion.

This follows the asymmetric binomial likelihood geometry.

## 7. Bayesian interval

A beta prior gives beta posterior.

Posterior credible intervals have direct posterior-probability interpretation but depend on the prior.

## 8. Rare events

With very few events, report raw numerator and denominator.

An asymptotic percentage alone can hide enormous uncertainty.

## 9. Two proportions

Risk difference, risk ratio and odds ratio require their own interval methods.

Comparing overlap of two separate one-sample CIs is not a valid substitute.

## 10. Clustered binary outcomes

If observations are correlated, binomial variance is wrong.

GEE, cluster-robust, mixed or survey methods may be required.

## 11. Effective denominator

A proportion without its denominator is incomplete information.

Precision depends on sample size and design.

## 12. Final principle

The best interval method respects both the parameter boundary and the data-generating design.

Wilson is often a strong general default for a simple binomial proportion.
  $mat_v3_confidence_interval_proportion_1400$,
  1400,
  'draft',
  'masters',
  5,
  2,
  'Build rigorous, connected mastery from definition through derivation, interpretation, computation, model criticism and advanced extension.',
  'Learners progressing from foundation/BSc through MSc and research-facing statistics.',
  'Earlier MAT concepts in the curriculum sequence plus algebra, probability and calculus as appropriate.',
  'MAT Foundational Core v3 — independent My Academic Tutor university-level material. Built to the MAT Deep Statistical Learning Standard with formal theory, derivation, worked examples, computation, failure modes, research bridges and solved mastery. Prepared for human academic review; no university affiliation implied.'
);

commit;
