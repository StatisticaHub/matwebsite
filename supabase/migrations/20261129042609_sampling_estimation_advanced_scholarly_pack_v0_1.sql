-- ============================================================
-- MAT SAMPLING & ESTIMATION — ADVANCED SCHOLARLY PACK v0.1
-- 7 concepts · 56 learning objectives · 84 scholarly blocks
-- BSc mathematical statistics -> MSc inference -> research asymptotics
-- 7 visual-intuition blocks reference bespoke SVG figures
-- ============================================================

-- Visual assets:
-- public/academic/sampling-estimation/

-- Every content block is intentionally inserted as draft for human review.

-- ============================================================
-- LEARNING OBJECTIVES
-- ============================================================

-- sampling-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a sampling distribution as the probability distribution induced by a statistic under repeated sampling from a specified population model.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive sampling distributions for simple statistics including sample means, proportions and variances under standard models.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish the population distribution, empirical sample distribution and sampling distribution of a statistic.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use expectation, variance, MGFs and transformation methods to characterise statistics as random variables.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive exact normal-theory sampling results for the sample mean and sample variance.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain the role of sufficient statistics, pivots and ancillary quantities in exact sampling theory.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use simulation and bootstrap reasoning to approximate sampling distributions when exact laws are unavailable.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect sampling distributions to estimators, standard errors, confidence intervals, hypothesis tests and asymptotic inference.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'sampling-distribution'
on conflict (concept_id, objective) do nothing;

-- central-limit-theorem

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'State the classical IID central limit theorem and distinguish it from the law of large numbers.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Standardise sums and sample means and use the CLT to approximate finite-sample probabilities.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain why centring by the mean and scaling by the square root of sample size are essential.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare the Lindeberg-Levy, Lyapunov and Lindeberg-Feller forms of the CLT.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use the Berry-Esseen theorem to reason about approximation error and convergence speed.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise cases where ordinary Gaussian CLT reasoning fails, including infinite-variance and strong-dependence settings.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Slutsky''s theorem and the delta method to derive asymptotic distributions of transformed estimators.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect CLT arguments to asymptotic confidence intervals, regression estimators, likelihood theory and modern statistical inference.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
on conflict (concept_id, objective) do nothing;

-- standard-error

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define standard error as the standard deviation of an estimator''s sampling distribution.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive standard errors for sample means, proportions, differences and linear combinations.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish standard deviation, standard error, estimated standard error and sampling variance.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use plug-in estimation, the delta method and information-based formulas to estimate standard errors.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain finite-population corrections, design effects and the consequences of dependence.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare model-based, heteroskedasticity-robust, cluster-robust and sandwich standard errors.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use bootstrap and jackknife approaches to estimate standard errors when analytic formulas are difficult.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret standard errors as precision measures while separating precision from bias, validity and model adequacy.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'standard-error'
on conflict (concept_id, objective) do nothing;

-- estimator-bias

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define finite-sample bias of an estimator and distinguish bias from random sampling error.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Calculate bias for common estimators and derive the MSE decomposition into variance plus squared bias.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish unbiasedness, asymptotic unbiasedness and consistency.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare estimators using bias, variance and mean squared error rather than unbiasedness alone.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive finite-sample bias of the normal variance MLE and contrast it with the unbiased sample variance.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain bias introduced by nonlinear transformations, regularisation, selection and nuisance-parameter estimation.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use jackknife or analytic bias correction and understand its limitations.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect estimator bias to semiparametric influence functions, regularisation and modern predictive/statistical trade-offs.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'estimator-bias'
on conflict (concept_id, objective) do nothing;

-- estimator-consistency

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define weak and strong consistency and interpret convergence of estimators toward a target parameter.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove consistency of simple estimators using the law of large numbers and variance bounds.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use continuous mapping and Slutsky''s theorem to establish consistency of transformed estimators.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish consistency from unbiasedness, efficiency and asymptotic normality.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain the role of identifiability, correct specification and uniform convergence in consistency arguments.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Establish consistency of method-of-moments and maximum-likelihood estimators under standard regularity conditions.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise inconsistent estimators and models where estimators converge to pseudo-true rather than scientifically correct parameters.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect consistency to M-estimation, empirical process reasoning and large-sample statistical theory.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'estimator-consistency'
on conflict (concept_id, objective) do nothing;

-- confidence-interval-mean

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a frequentist confidence interval through repeated-sampling coverage rather than posterior probability.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct z-based confidence intervals for a mean with known variance and t-based intervals with unknown variance under normal sampling.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive mean intervals from pivotal quantities and exact sampling distributions.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Explain the effect of sample size, variability, confidence level and dependence on interval width.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct approximate mean intervals using the CLT and robust standard errors in non-normal settings.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish exact, asymptotic, bootstrap and Bayesian interval interpretations.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Handle paired data, clustered observations, finite-population sampling and heteroskedastic regression contexts appropriately.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess confidence interval validity using assumptions, coverage, robustness and scientific relevance rather than width alone.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
on conflict (concept_id, objective) do nothing;

-- confidence-interval-proportion

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define confidence intervals for a binomial proportion and explain the repeated-sampling coverage objective.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct and interpret Wald, Wilson score, Agresti-Coull and exact Clopper-Pearson intervals.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the Wald interval from asymptotic normality and diagnose its boundary and small-sample failures.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the Wilson score interval by inverting the score test.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compare exact coverage, conservatism, expected length and boundary behaviour of competing proportion intervals.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use continuity corrections, logit transforms and Bayesian Beta intervals where appropriate.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Extend proportion uncertainty to clustered, weighted or survey designs using appropriate effective standard errors.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Select and report intervals for rare events and extreme proportions using principled coverage and scientific criteria.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- SAMPLING-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Sampling distributions: statistics as random variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Sampling distributions: statistics as random variables',
  $mat_sampling_sampling_distribution_100$
A **statistic** is a measurable function of observed data that contains no unknown parameter in its definition.

If

$$
X_1,\ldots,X_n\sim F_\theta
$$

are random observations and

$$
T_n=T(X_1,\ldots,X_n)
$$

is a statistic, then before data are observed, $T_n$ is itself a random variable.

Its probability distribution under the sampling model is called its **sampling distribution**.

Formally, if

$$
P_\theta
$$

denotes the joint probability law of the sample, the distribution of $T_n$ is the pushforward measure

$$
P_\theta\circ T_n^{-1}.
$$

This language makes clear that a sampling distribution depends on:

- the population model;
- the sample size;
- the statistic;
- and any design assumptions such as independence.

After a particular sample is observed, the statistic takes one numerical value. Before sampling, however, the statistic varies across hypothetical repeated samples.

That repeated-sampling variability is the mathematical basis of standard errors, confidence intervals and frequentist tests.
  $mat_sampling_sampling_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish a precise inferential definition and the mathematical object being studied.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sampling distributions: statistics as random variables'
  );

-- ------------------------------------------------------------
-- 110 · Population distribution, sample distribution and sampling distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Population distribution, sample distribution and sampling distribution',
  $mat_sampling_sampling_distribution_110$
Three distributions must be kept conceptually separate.

### Population distribution

The population model describes an individual observation:

$$
X_i\sim F.
$$

### Empirical sample distribution

After observing

$$
x_1,\ldots,x_n,
$$

the empirical distribution places mass $1/n$ at each observed value.

Its empirical CDF is

$$
F_n(x)
=
\frac1n
\sum_{i=1}^{n}
I(X_i\le x).
$$

### Sampling distribution

A statistic such as

$$
\bar X
=
\frac1n\sum_iX_i
$$

changes from sample to sample.

The distribution of all possible values of $\bar X$ under repeated sampling is its sampling distribution.

Confusing these levels leads to major inferential errors. The shape of the raw data distribution need not equal the shape of the sampling distribution of the mean, and the empirical histogram from one dataset is not itself the repeated-sampling law of an estimator.
  $mat_sampling_sampling_distribution_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Build conceptual precision and separate closely related inferential ideas.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Population distribution, sample distribution and sampling distribution'
  );

-- ------------------------------------------------------------
-- 120 · Sampling distribution of the sample mean: exact moments
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Sampling distribution of the sample mean: exact moments',
  $mat_sampling_sampling_distribution_120$
Suppose

$$
X_1,\ldots,X_n
$$

are IID with

$$
E(X_i)=\mu,
\qquad
\operatorname{Var}(X_i)=\sigma^2<\infty.
$$

For

$$
\bar X_n
=
\frac1n\sum_{i=1}^{n}X_i,
$$

linearity of expectation gives

$$
E(\bar X_n)
=
\frac1n
\sum_iE(X_i)
=
\mu.
$$

Thus the sample mean is unbiased for $\mu$.

Using independence,

$$
\operatorname{Var}(\bar X_n)
=
\frac1{n^2}
\sum_i\operatorname{Var}(X_i)
=
\frac{\sigma^2}{n}.
$$

Therefore the standard deviation of the sampling distribution is

$$
\operatorname{SE}(\bar X_n)
=
\frac{\sigma}{\sqrt n}.
$$

These results hold without assuming normality, provided the first two moments exist and the observations are independent with common variance.
  $mat_sampling_sampling_distribution_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sampling distribution of the sample mean: exact moments'
  );

-- ------------------------------------------------------------
-- 130 · Exact normal-theory sampling distribution of the mean
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Exact normal-theory sampling distribution of the mean',
  $mat_sampling_sampling_distribution_130$
If

$$
X_1,\ldots,X_n
\overset{\text{iid}}{\sim}
N(\mu,\sigma^2),
$$

then any linear combination of the observations is normal.

Hence

$$
\bar X
\sim
N\left(
\mu,\frac{\sigma^2}{n}
\right).
$$

Equivalently,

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

This is an **exact finite-sample** statement.

It is not a consequence of the central limit theorem.

The CLT becomes necessary when the underlying population is non-normal and one seeks an approximate large-sample Gaussian law.

This exact/approximate distinction is one of the most important conceptual boundaries in mathematical statistics.
  $mat_sampling_sampling_distribution_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact normal-theory sampling distribution of the mean'
  );

-- ------------------------------------------------------------
-- 140 · Exact sampling distribution of the sample variance under normality
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Exact sampling distribution of the sample variance under normality',
  $mat_sampling_sampling_distribution_140$
For a normal random sample define

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^{n}(X_i-\bar X)^2.
$$

Then

$$
\frac{(n-1)S^2}{\sigma^2}
\sim
\chi^2_{n-1}.
$$

Moreover,

$$
\bar X
$$

and

$$
S^2
$$

are independent.

These results are exact consequences of Gaussian geometry and orthogonal decomposition of sums of squares.

They imply

$$
E(S^2)=\sigma^2
$$

and provide exact confidence intervals and tests for a normal-population variance.

The independence of $\bar X$ and $S^2$ is also what allows the Student $t$ pivot to have an exact $t_{n-1}$ distribution.
  $mat_sampling_sampling_distribution_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact sampling distribution of the sample variance under normality'
  );

-- ------------------------------------------------------------
-- 150 · Sufficient statistics, pivots and ancillary quantities
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Sufficient statistics, pivots and ancillary quantities',
  $mat_sampling_sampling_distribution_150$
Sampling distributions become especially powerful when statistics have special inferential roles.

A statistic $T(X)$ is **sufficient** for $\theta$ if it captures all sample information about $\theta$ in the factorisation-theorem sense.

A **pivot** is a statistic involving the data and parameter whose distribution does not depend on unknown parameters.

For example, under normal sampling with known $\sigma$,

$$
\frac{\bar X-\mu}{\sigma/\sqrt n}
$$

is a pivot.

An **ancillary statistic** has a distribution that does not depend on the parameter of interest.

These distinctions organise exact inference.

In exponential-family models, low-dimensional sufficient statistics often drive likelihood calculations, while pivotal quantities generate exact confidence sets. Advanced conditional inference frequently exploits ancillary information to sharpen repeated-sampling reasoning.
  $mat_sampling_sampling_distribution_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sufficient statistics, pivots and ancillary quantities'
  );

-- ------------------------------------------------------------
-- 160 · Order statistics and non-Gaussian sampling laws
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Order statistics and non-Gaussian sampling laws',
  $mat_sampling_sampling_distribution_160$
Sampling distributions are not limited to means and variances.

If

$$
X_{(1)}\le\cdots\le X_{(n)}
$$

are the order statistics from a continuous distribution with CDF $F$ and density $f$, then the density of the $k$th order statistic is

$$
f_{X_{(k)}}(x)
=
\frac{n!}{(k-1)!(n-k)!}
[F(x)]^{k-1}
[1-F(x)]^{n-k}
f(x).
$$

Thus sample minima, maxima, medians and quantiles have their own sampling distributions.

For a transformed variable

$$
U_i=F(X_i),
$$

the order statistic

$$
U_{(k)}
$$

has a Beta distribution.

This Beta-order-statistic connection is fundamental in nonparametric confidence intervals, quantile estimation and distribution-free methods.
  $mat_sampling_sampling_distribution_160$,
  160,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Order statistics and non-Gaussian sampling laws'
  );

-- ------------------------------------------------------------
-- 170 · Worked exact sampling example for a normal mean and variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked exact sampling example for a normal mean and variance',
  $mat_sampling_sampling_distribution_170$
Suppose

$$
X_1,\ldots,X_{16}
\overset{\text{iid}}{\sim}
N(50,9).
$$

Then

$$
\bar X
\sim
N\left(
50,\frac9{16}
\right),
$$

so

$$
\operatorname{SD}(\bar X)=\frac34.
$$

Therefore,

$$
P(\bar X>51.5)
=
P\left(
Z>
\frac{51.5-50}{0.75}
\right)
=
P(Z>2).
$$

For the sample variance,

$$
\frac{15S^2}{9}
\sim
\chi^2_{15}.
$$

The same random sample therefore induces different sampling laws for different statistics.

Inference must always identify the statistic whose repeated-sampling behaviour is being studied.
  $mat_sampling_sampling_distribution_170$,
  170,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Develop exact mathematical reasoning through a complete worked calculation.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked exact sampling example for a normal mean and variance'
  );

-- ------------------------------------------------------------
-- 180 · Bootstrap approximation to a sampling distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bootstrap approximation to a sampling distribution',
  $mat_sampling_sampling_distribution_180$
When an exact sampling distribution is unavailable, the **bootstrap** approximates it empirically.

From observed data

$$
x_1,\ldots,x_n,
$$

draw bootstrap samples of size $n$ with replacement from the empirical distribution.

For each bootstrap sample compute

$$
T_n^*.
$$

The conditional distribution of

$$
T_n^*
$$

given the observed data approximates the sampling distribution of

$$
T_n.
$$

Often one studies

$$
T_n^*-T_n
$$

as an approximation to

$$
T_n-\theta.
$$

Bootstrap validity is not automatic. It depends on the statistic, smoothness, dependence structure and sampling scheme.

Naive IID bootstrap methods can fail for extreme statistics, highly irregular estimators, time series or cluster samples unless the resampling design is adapted.
  $mat_sampling_sampling_distribution_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bootstrap approximation to a sampling distribution'
  );

-- ------------------------------------------------------------
-- 190 · Repeated-sampling simulation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Repeated-sampling simulation in R and Python',
  $mat_sampling_sampling_distribution_190$
Simulation makes the abstract sampling distribution directly visible.

## R

```r
set.seed(101)

B <- 50000
n <- 20

means <- replicate(
  B,
  mean(rexp(n, rate = 1))
)

mean(means)
sd(means)
```

The theoretical mean is

$$
1
$$

and the theoretical standard error is

$$
\frac1{\sqrt{20}}.
$$

## Python

```python
import numpy as np

rng = np.random.default_rng(101)

B = 50_000
n = 20

samples = rng.exponential(
    scale=1,
    size=(B, n)
)

means = samples.mean(axis=1)

means.mean()
means.std(ddof=1)
```

The histogram of `means` estimates the sampling density of $\bar X$.
  $mat_sampling_sampling_distribution_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Repeated-sampling simulation in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: repeated samples create a new distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: repeated samples create a new distribution',
  $mat_sampling_sampling_distribution_200$
![Sampling distributions of the sample mean for different sample sizes](/academic/sampling-estimation/sampling-distribution.svg)

The curves represent the distribution of **sample means**, not the distribution of individual observations.

Both are centred near the population mean.

The larger sample size produces a narrower sampling distribution because

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n}.
$$

The graph visually separates raw-population variability from estimator variability.
  $mat_sampling_sampling_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: repeated samples create a new distribution'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: sampling distributions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: sampling distributions',
  $mat_sampling_sampling_distribution_210$
Common errors include:

1. calling the histogram of one observed sample the sampling distribution;
2. treating an observed estimate as fixed in repeated-sampling calculations before the sample is drawn;
3. assuming normality of every statistic;
4. confusing exact normal-theory results with CLT approximations;
5. forgetting that sampling distributions depend on sample size;
6. using IID formulas when observations are clustered, serially dependent or weighted.

### Mastery check

If

$$
X_i
$$

have mean $\mu$ and variance $\sigma^2$, then

$$
\bar X
$$

has mean $\mu$ and variance $\sigma^2/n$ under IID sampling.

That result alone does not imply that $\bar X$ is exactly normal.
  $mat_sampling_sampling_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'BSc mathematical statistics through exact and resampling-based research inference.',
  'Random variables, expectation, variance, IID sampling and basic transformations.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'sampling-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: sampling distributions'
  );


-- ============================================================
-- CENTRAL-LIMIT-THEOREM
-- ============================================================

-- ------------------------------------------------------------
-- 100 · The classical IID central limit theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'The classical IID central limit theorem',
  $mat_sampling_central_limit_theorem_100$
Let

$$
X_1,X_2,\ldots
$$

be IID random variables with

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
\sum_{i=1}^{n}X_i-n\mu
}{
\sigma\sqrt n
}
\Rightarrow
N(0,1),
$$

where

$$
\Rightarrow
$$

denotes convergence in distribution.

Equivalently,

$$
\frac{
\sqrt n(\bar X_n-\mu)
}{
\sigma
}
\Rightarrow
N(0,1).
$$

The theorem concerns the asymptotic distribution of a **standardised sum or mean**.

It does not state that the original data become normally distributed.
  $mat_sampling_central_limit_theorem_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The classical IID central limit theorem'
  );

-- ------------------------------------------------------------
-- 110 · CLT versus law of large numbers
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'CLT versus law of large numbers',
  $mat_sampling_central_limit_theorem_110$
The law of large numbers and the central limit theorem answer different questions.

The law of large numbers states, under appropriate conditions,

$$
\bar X_n
\to
\mu.
$$

It is a statement about **concentration or consistency**.

The central limit theorem studies the fluctuations around that limit:

$$
\sqrt n(\bar X_n-\mu).
$$

The LLN says the error vanishes.

The CLT says the error usually vanishes at order

$$
n^{-1/2}
$$

and, after rescaling by $\sqrt n$, has an asymptotic Gaussian shape.

This distinction is foundational for asymptotic statistics.
  $mat_sampling_central_limit_theorem_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Build conceptual precision and separate closely related inferential ideas.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'CLT versus law of large numbers'
  );

-- ------------------------------------------------------------
-- 120 · Why the square-root-n scaling appears
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Why the square-root-n scaling appears',
  $mat_sampling_central_limit_theorem_120$
Under IID sampling,

$$
\operatorname{Var}(\bar X_n)
=
\frac{\sigma^2}{n}.
$$

Therefore,

$$
\operatorname{SD}(\bar X_n-\mu)
=
\frac{\sigma}{\sqrt n}.
$$

Multiplying by $\sqrt n$ produces a quantity with non-degenerate variance:

$$
\operatorname{Var}\left[
\sqrt n(\bar X_n-\mu)
\right]
=
\sigma^2.
$$

Without this scaling,

$$
\bar X_n-\mu
\to0
$$

and the limiting distribution collapses to a point mass.

With faster scaling the variance would explode.

Thus $\sqrt n$ is not arbitrary: it is the natural rate implied by variance accumulation for independent finite-variance averages.
  $mat_sampling_central_limit_theorem_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why the square-root-n scaling appears'
  );

-- ------------------------------------------------------------
-- 130 · MGF sketch of the Lindeberg-Levy CLT
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'MGF sketch of the Lindeberg-Levy CLT',
  $mat_sampling_central_limit_theorem_130$
For a centred, variance-one variable $Y$ with MGF finite near zero,

$$
M_Y(t)
=
1+\frac{t^2}{2}+o(t^2).
$$

For

$$
S_n
=
\frac1{\sqrt n}\sum_{i=1}^{n}Y_i,
$$

independence gives

$$
M_{S_n}(t)
=
\left[
M_Y\left(\frac t{\sqrt n}\right)
\right]^n.
$$

Using the local expansion,

$$
M_Y\left(\frac t{\sqrt n}\right)
=
1+\frac{t^2}{2n}+o(n^{-1}).
$$

Hence

$$
M_{S_n}(t)
\to
e^{t^2/2},
$$

the MGF of $N(0,1)$.

A fully general proof does not require existence of an MGF and is more naturally given using characteristic functions.
  $mat_sampling_central_limit_theorem_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Provide a rigorous proof or proof sketch illuminating the mechanism behind the result.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'MGF sketch of the Lindeberg-Levy CLT'
  );

-- ------------------------------------------------------------
-- 140 · Lyapunov and Lindeberg-Feller central limit theorems
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Lyapunov and Lindeberg-Feller central limit theorems',
  $mat_sampling_central_limit_theorem_140$
The IID CLT is only one member of a broader family.

For independent but non-identically distributed variables, define

$$
s_n^2
=
\sum_{i=1}^{n}\sigma_i^2.
$$

A Lyapunov condition of order $2+\delta$ is

$$
\frac1{s_n^{2+\delta}}
\sum_{i=1}^{n}
E\left[
|X_i-\mu_i|^{2+\delta}
\right]
\to0.
$$

Under this condition,

$$
\frac{
\sum_i(X_i-\mu_i)
}{
s_n
}
\Rightarrow
N(0,1).
$$

The more general Lindeberg condition controls whether any small collection of unusually large terms dominates the total variance.

These triangular-array versions are essential in modern asymptotic statistics, where contributions may differ across observations.
  $mat_sampling_central_limit_theorem_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Lyapunov and Lindeberg-Feller central limit theorems'
  );

-- ------------------------------------------------------------
-- 150 · Berry-Esseen theorem and convergence error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Berry-Esseen theorem and convergence error',
  $mat_sampling_central_limit_theorem_150$
The CLT gives a limiting distribution but does not by itself quantify finite-sample approximation error.

If IID variables have finite third absolute central moment

$$
\rho
=
E|X-\mu|^3,
$$

then the Berry-Esseen theorem gives a bound of the form

$$
\sup_x
\left|
P\left(
\frac{\sqrt n(\bar X-\mu)}{\sigma}
\le x
\right)
-
\Phi(x)
\right|
\le
\frac{C\rho}{\sigma^3\sqrt n},
$$

for a universal constant $C$.

Thus the approximation error is bounded at order

$$
n^{-1/2}.
$$

The bound also shows why strong skewness or heavy tails can slow practical convergence even when the CLT eventually holds.
  $mat_sampling_central_limit_theorem_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Berry-Esseen theorem and convergence error'
  );

-- ------------------------------------------------------------
-- 160 · When ordinary CLT reasoning fails
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'When ordinary CLT reasoning fails',
  $mat_sampling_central_limit_theorem_160$
Finite variance is not cosmetic.

If the population has sufficiently heavy tails so that

$$
\operatorname{Var}(X)=\infty,
$$

the classical Gaussian CLT need not apply.

For stable heavy-tailed laws, sums may converge after different scaling to non-Gaussian stable distributions.

Dependence can also invalidate IID reasoning. Time series, clustered data and spatial processes require additional conditions controlling dependence.

Even with finite variance, small-sample Gaussian approximations can be poor for extremely skewed or rare-event distributions.

The correct question is not simply “is $n$ greater than 30?” but whether the mathematical conditions and finite-sample behaviour justify the approximation for the statistic at hand.
  $mat_sampling_central_limit_theorem_160$,
  160,
  'draft',
  'research',
  5,
  12,
  'Clarify failure modes and the conditions under which standard asymptotic reasoning breaks down.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'When ordinary CLT reasoning fails'
  );

-- ------------------------------------------------------------
-- 170 · Slutsky's theorem and replacing unknown scale parameters
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Slutsky''s theorem and replacing unknown scale parameters',
  $mat_sampling_central_limit_theorem_170$
Suppose

$$
Z_n\Rightarrow Z
$$

and

$$
Y_n\xrightarrow{p}c.
$$

Slutsky's theorem implies

$$
Z_n+Y_n
\Rightarrow
Z+c,
$$

$$
Z_nY_n
\Rightarrow
cZ,
$$

and, if $c\ne0$,

$$
\frac{Z_n}{Y_n}
\Rightarrow
\frac{Z}{c}.
$$

For the sample mean, if

$$
S_n\xrightarrow{p}\sigma,
$$

then

$$
\frac{
\sqrt n(\bar X-\mu)
}{
S_n
}
\Rightarrow
N(0,1).
$$

This justifies replacing an unknown population standard deviation by a consistent estimator in large-sample inference.
  $mat_sampling_central_limit_theorem_170$,
  170,
  'draft',
  'advanced_masters',
  5,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Slutsky''s theorem and replacing unknown scale parameters'
  );

-- ------------------------------------------------------------
-- 180 · Delta method for transformed estimators
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Delta method for transformed estimators',
  $mat_sampling_central_limit_theorem_180$
Suppose

$$
\sqrt n(\hat\theta_n-\theta)
\Rightarrow
N(0,V)
$$

and $g$ is differentiable at $\theta$.

A first-order Taylor expansion gives

$$
g(\hat\theta_n)
\approx
g(\theta)
+
g'(\theta)(\hat\theta_n-\theta).
$$

Therefore,

$$
\sqrt n[
g(\hat\theta_n)-g(\theta)
]
\Rightarrow
N\left(
0,
[g'(\theta)]^2V
\right).
$$

In vector form,

$$
\sqrt n[
g(\hat\theta)-g(\theta)
]
\Rightarrow
N(
0,
\nabla g(\theta)^\top
V
\nabla g(\theta)
).
$$

The delta method generates standard errors for odds ratios, risk ratios, transformed regression coefficients and nonlinear scientific estimands.
  $mat_sampling_central_limit_theorem_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Delta method for transformed estimators'
  );

-- ------------------------------------------------------------
-- 190 · CLT simulation from a highly skewed population
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'CLT simulation from a highly skewed population',
  $mat_sampling_central_limit_theorem_190$
## R

```r
set.seed(102)

B <- 40000

sim_means <- function(n) {
  replicate(
    B,
    mean(rexp(n, rate = 1))
  )
}

m1  <- sim_means(1)
m5  <- sim_means(5)
m30 <- sim_means(30)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(102)

def sim_means(n, B=40_000):
    x = rng.exponential(
        scale=1,
        size=(B, n)
    )
    return x.mean(axis=1)

m1 = sim_means(1)
m5 = sim_means(5)
m30 = sim_means(30)
```

The population is strongly right-skewed, yet the centred and scaled sample mean becomes progressively closer to Gaussian as $n$ increases.
  $mat_sampling_central_limit_theorem_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'CLT simulation from a highly skewed population'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: convergence toward a Gaussian sampling shape
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: convergence toward a Gaussian sampling shape',
  $mat_sampling_central_limit_theorem_200$
![Sampling distributions of means from an exponential population as sample size grows](/academic/sampling-estimation/central-limit-theorem.svg)

For $n=1$, the distribution retains the strong skewness of the underlying exponential variable.

At $n=5$, the sampling distribution is already less skewed.

At $n=30$, it is much closer to a bell-shaped Gaussian form.

The graph shows convergence of the **sampling distribution**, not transformation of the original population.
  $mat_sampling_central_limit_theorem_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: convergence toward a Gaussian sampling shape'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: central limit theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: central limit theorem',
  $mat_sampling_central_limit_theorem_210$
Common errors include:

1. stating that the data become normal as sample size grows;
2. treating $n=30$ as a universal theorem;
3. ignoring infinite variance or strong dependence;
4. confusing CLT convergence with exact normality;
5. forgetting centring and scaling;
6. applying a CLT to a nonlinear estimator without using the delta method or another asymptotic argument.

### Mastery check

The CLT implies

$$
\bar X_n
\approx
N\left(
\mu,\frac{\sigma^2}{n}
\right)
$$

for sufficiently large $n$ under suitable conditions.

The approximation concerns the distribution of $\bar X_n$, not necessarily the distribution of $X_i$.
  $mat_sampling_central_limit_theorem_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'Upper-BSc probability through MSc asymptotics and research-level limit theory.',
  'Sampling distributions, expectation, variance, convergence concepts and calculus.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'central-limit-theorem'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: central limit theorem'
  );


-- ============================================================
-- STANDARD-ERROR
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Standard error as sampling-distribution scale
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Standard error as sampling-distribution scale',
  $mat_sampling_standard_error_100$
For an estimator

$$
\hat\theta,
$$

the **standard error** is

$$
\operatorname{SE}(\hat\theta)
=
\sqrt{
\operatorname{Var}(\hat\theta)
}.
$$

It is therefore the standard deviation of the estimator's sampling distribution.

A standard error is not the standard deviation of the raw observations.

For the IID sample mean,

$$
\operatorname{SE}(\bar X)
=
\frac{\sigma}{\sqrt n}.
$$

If $\sigma$ is unknown, the estimated standard error is

$$
\widehat{\operatorname{SE}}(\bar X)
=
\frac{S}{\sqrt n}.
$$

The distinction between the theoretical SE and its sample estimate matters in exact and asymptotic inference.
  $mat_sampling_standard_error_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish a precise inferential definition and the mathematical object being studied.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Standard error as sampling-distribution scale'
  );

-- ------------------------------------------------------------
-- 110 · Deriving the standard error of a mean and proportion
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving the standard error of a mean and proportion',
  $mat_sampling_standard_error_110$
For IID observations with variance $\sigma^2$,

$$
\bar X
=
\frac1n\sum_iX_i.
$$

Hence

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n},
$$

so

$$
\operatorname{SE}(\bar X)
=
\frac{\sigma}{\sqrt n}.
$$

For a sample proportion,

$$
\hat p
=
\frac1n\sum_iX_i,
$$

where

$$
X_i\sim\operatorname{Bernoulli}(p),
$$

we have

$$
\operatorname{Var}(\hat p)
=
\frac{p(1-p)}{n}.
$$

Thus

$$
\operatorname{SE}(\hat p)
=
\sqrt{
\frac{p(1-p)}{n}
}.
$$

A common plug-in estimate replaces $p$ by $\hat p$.
  $mat_sampling_standard_error_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving the standard error of a mean and proportion'
  );

-- ------------------------------------------------------------
-- 120 · Standard deviation, standard error and sampling variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Standard deviation, standard error and sampling variance',
  $mat_sampling_standard_error_120$
These quantities answer different questions.

The population standard deviation

$$
\sigma
$$

describes variability among individual observations.

The standard error

$$
\operatorname{SE}(\hat\theta)
$$

describes variability of an estimator across repeated samples.

The sampling variance is simply

$$
\operatorname{SE}(\hat\theta)^2.
$$

For the sample mean,

$$
\sigma
$$

does not shrink as $n$ grows, because the population itself has not changed.

But

$$
\frac{\sigma}{\sqrt n}
$$

shrinks because averages from larger samples fluctuate less from sample to sample.

Confusing these two scales is one of the most common errors in statistical reporting.
  $mat_sampling_standard_error_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Build conceptual precision and separate closely related inferential ideas.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Standard deviation, standard error and sampling variance'
  );

-- ------------------------------------------------------------
-- 130 · Delta-method standard errors for nonlinear transformations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Delta-method standard errors for nonlinear transformations',
  $mat_sampling_standard_error_130$
If

$$
\sqrt n(\hat\theta-\theta)
\Rightarrow
N(0,V),
$$

then for differentiable $g$,

$$
\operatorname{Var}[g(\hat\theta)]
\approx
[g'(\theta)]^2
\operatorname{Var}(\hat\theta).
$$

Therefore an approximate standard error is

$$
\widehat{\operatorname{SE}}[
g(\hat\theta)
]
=
|g'(\hat\theta)|
\widehat{\operatorname{SE}}(\hat\theta).
$$

For example, if

$$
g(\beta)=e^\beta,
$$

then

$$
g'(\beta)=e^\beta,
$$

so an odds ratio estimator has approximate SE

$$
e^{\hat\beta}
\widehat{\operatorname{SE}}(\hat\beta)
$$

on the raw odds-ratio scale.

Often inference is more stable on the original linear predictor scale.
  $mat_sampling_standard_error_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Delta-method standard errors for nonlinear transformations'
  );

-- ------------------------------------------------------------
-- 140 · Observed and expected Fisher information
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Observed and expected Fisher information',
  $mat_sampling_standard_error_140$
In regular parametric likelihood theory, maximum-likelihood estimators satisfy approximately

$$
\hat\theta
\sim
N\left(
\theta,
I_n(\theta)^{-1}
\right),
$$

where

$$
I_n(\theta)
$$

is the Fisher information.

Hence

$$
\operatorname{SE}(\hat\theta)
\approx
\sqrt{
I_n(\theta)^{-1}
}.
$$

In practice one may use:

- expected Fisher information;
- observed information;
- or the Hessian of the log-likelihood evaluated at the MLE.

For vector parameters, the covariance estimator is based on the inverse information matrix.

This is the standard asymptotic machinery behind many model-output standard errors.
  $mat_sampling_standard_error_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Observed and expected Fisher information'
  );

-- ------------------------------------------------------------
-- 150 · Finite-population correction and design-based standard errors
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Finite-population correction and design-based standard errors',
  $mat_sampling_standard_error_150$
Under simple random sampling without replacement from a finite population of size $N$, sampling observations are dependent.

For a sample mean based on sample size $n$, the finite-population correction is

$$
\sqrt{
\frac{N-n}{N-1}
}.
$$

Thus

$$
\operatorname{SE}(\bar X)
=
\frac{\sigma}{\sqrt n}
\sqrt{
\frac{N-n}{N-1}
}.
$$

When the sampling fraction

$$
n/N
$$

is negligible, the correction is close to one.

In survey sampling, more complex designs require weights, stratification and cluster structure to be incorporated into variance estimation.

The SE must match the actual sampling design.
  $mat_sampling_standard_error_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Finite-population correction and design-based standard errors'
  );

-- ------------------------------------------------------------
-- 160 · Sandwich and heteroskedasticity-robust standard errors
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Sandwich and heteroskedasticity-robust standard errors',
  $mat_sampling_standard_error_160$
For an estimator solving estimating equations, asymptotic covariance often has **sandwich form**

$$
A^{-1}BA^{-1\top}.
$$

In linear regression with heteroskedastic errors, the conventional covariance estimator based on

$$
\sigma^2(X^\top X)^{-1}
$$

can be inconsistent.

A heteroskedasticity-robust estimator replaces the middle component with an empirical estimate of the variance of score-like contributions.

The result is often written schematically as

$$
(X^\top X)^{-1}
X^\top\widehat\Omega X
(X^\top X)^{-1}.
$$

Different HC corrections modify small-sample leverage adjustments.

Robust SEs change uncertainty estimates, not the fitted coefficient itself.
  $mat_sampling_standard_error_160$,
  160,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Sandwich and heteroskedasticity-robust standard errors'
  );

-- ------------------------------------------------------------
-- 170 · Cluster-robust standard errors and dependence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Cluster-robust standard errors and dependence',
  $mat_sampling_standard_error_170$
When observations are independent across clusters but dependent within clusters, treating every row as independent usually understates uncertainty.

Cluster-robust variance estimators aggregate score or residual contributions at the cluster level.

The effective number of independent information units is closer to the number of clusters than to the number of individual rows.

Small numbers of clusters require caution because asymptotic approximations can be poor.

Cluster-robust SEs are common in panel data, multi-centre studies, school-based designs and repeated observations within subjects.

Again, the key principle is that the variance estimator must reflect the stochastic dependence structure generating the data.
  $mat_sampling_standard_error_170$,
  170,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Cluster-robust standard errors and dependence'
  );

-- ------------------------------------------------------------
-- 180 · Bootstrap and jackknife standard errors
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bootstrap and jackknife standard errors',
  $mat_sampling_standard_error_180$
The bootstrap estimates sampling variability by recomputing the estimator across resampled datasets.

If

$$
\hat\theta_1^*,\ldots,\hat\theta_B^*
$$

are bootstrap estimates, then

$$
\widehat{\operatorname{SE}}_{\text{boot}}
=
\sqrt{
\frac1{B-1}
\sum_{b=1}^{B}
(
\hat\theta_b^*-\bar{\hat\theta}^*
)^2
}.
$$

The jackknife deletes one observation at a time and measures variability among leave-one-out estimates.

Both methods can be useful when analytic derivatives are cumbersome.

However, the resampling scheme must respect clustering, stratification or time dependence when such structures exist.
  $mat_sampling_standard_error_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bootstrap and jackknife standard errors'
  );

-- ------------------------------------------------------------
-- 190 · Standard-error comparison in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Standard-error comparison in R and Python',
  $mat_sampling_standard_error_190$
For an IID sample mean, the theoretical and estimated SEs can be compared directly.

## R

```r
set.seed(103)

x <- rnorm(
  100,
  mean = 5,
  sd = 2
)

sd(x) / sqrt(length(x))
```

## Python

```python
import numpy as np

rng = np.random.default_rng(103)

x = rng.normal(
    loc=5,
    scale=2,
    size=100
)

x.std(ddof=1) / np.sqrt(len(x))
```

If the true population standard deviation is $2$, the theoretical SE is

$$
\frac2{\sqrt{100}}=0.2.
$$

The sample-based SE fluctuates around this value.
  $mat_sampling_standard_error_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Standard-error comparison in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: the square-root law of precision
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: the square-root law of precision',
  $mat_sampling_standard_error_200$
![Standard error decreases as the inverse square root of sample size](/academic/sampling-estimation/standard-error.svg)

For an IID mean,

$$
\operatorname{SE}(\bar X)
=
\frac{\sigma}{\sqrt n}.
$$

The graph shows diminishing returns.

To reduce the SE by half, sample size must be multiplied by four.

To reduce it by a factor of three, sample size must be multiplied by nine.

This square-root law is central to sample-size planning.
  $mat_sampling_standard_error_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: the square-root law of precision'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: standard error
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: standard error',
  $mat_sampling_standard_error_210$
Common errors include:

1. reporting a standard deviation when an SE is intended;
2. treating a small SE as evidence that an estimator is unbiased;
3. applying IID formulas to clustered observations;
4. forgetting that plug-in SEs are themselves estimated;
5. assuming robust SEs fix model misspecification in the mean structure;
6. interpreting a narrow SE as evidence of scientific importance.

### Mastery check

If the sample size increases from $n$ to $4n$ while $\sigma$ is unchanged, then

$$
\operatorname{SE}(\bar X)
$$

is divided by two.
  $mat_sampling_standard_error_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'BSc inference through robust, clustered and likelihood-based MSc/research applications.',
  'Sampling distributions, variance, estimators and elementary matrix/statistical notation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-error'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: standard error'
  );


-- ============================================================
-- ESTIMATOR-BIAS
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Finite-sample bias of an estimator
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Finite-sample bias of an estimator',
  $mat_sampling_estimator_bias_100$
Let

$$
\hat\theta
$$

estimate a parameter $\theta$.

Its bias is

$$
\operatorname{Bias}_\theta(\hat\theta)
=
E_\theta(\hat\theta)-\theta.
$$

The estimator is unbiased if

$$
E_\theta(\hat\theta)=\theta
$$

for every parameter value in the model.

Bias is a property of the estimator's repeated-sampling distribution, not a statement about whether one observed estimate happens to be above or below the truth.

An individual estimate may be inaccurate even when the estimator is unbiased.

Conversely, a biased estimator can produce an estimate close to the truth in a particular sample.
  $mat_sampling_estimator_bias_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish a precise inferential definition and the mathematical object being studied.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Finite-sample bias of an estimator'
  );

-- ------------------------------------------------------------
-- 110 · Mean squared error and the bias-variance decomposition
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mean squared error and the bias-variance decomposition',
  $mat_sampling_estimator_bias_110$
The mean squared error is

$$
\operatorname{MSE}(\hat\theta)
=
E[
(\hat\theta-\theta)^2
].
$$

Add and subtract

$$
E(\hat\theta):
$$

$$
\hat\theta-\theta
=
[
\hat\theta-E(\hat\theta)
]
+
[
E(\hat\theta)-\theta
].
$$

Squaring and taking expectation gives

$$
\operatorname{MSE}(\hat\theta)
=
\operatorname{Var}(\hat\theta)
+
\operatorname{Bias}(\hat\theta)^2.
$$

The cross term vanishes because

$$
E[
\hat\theta-E(\hat\theta)
]
=0.
$$

MSE therefore formalises the bias-variance trade-off.
  $mat_sampling_estimator_bias_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean squared error and the bias-variance decomposition'
  );

-- ------------------------------------------------------------
-- 120 · Bias of the normal variance MLE
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Bias of the normal variance MLE',
  $mat_sampling_estimator_bias_120$
For a normal sample, the maximum-likelihood estimator of variance is

$$
\hat\sigma^2_{\text{MLE}}
=
\frac1n
\sum_{i=1}^{n}(X_i-\bar X)^2.
$$

The unbiased sample variance is

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^{n}(X_i-\bar X)^2.
$$

Because

$$
E(S^2)=\sigma^2,
$$

we have

$$
E(
\hat\sigma^2_{\text{MLE}}
)
=
\frac{n-1}{n}\sigma^2.
$$

Therefore,

$$
\operatorname{Bias}(
\hat\sigma^2_{\text{MLE}}
)
=
-\frac{\sigma^2}{n}.
$$

The MLE is biased downward in finite samples but the bias tends to zero as $n\to\infty$.
  $mat_sampling_estimator_bias_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Develop exact mathematical reasoning through a complete worked calculation.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bias of the normal variance MLE'
  );

-- ------------------------------------------------------------
-- 130 · Unbiasedness, asymptotic unbiasedness and consistency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Unbiasedness, asymptotic unbiasedness and consistency',
  $mat_sampling_estimator_bias_130$
These properties are distinct.

### Unbiasedness

$$
E(\hat\theta_n)=\theta
$$

for each finite $n$.

### Asymptotic unbiasedness

$$
E(\hat\theta_n)\to\theta.
$$

### Consistency

$$
\hat\theta_n\xrightarrow{p}\theta.
$$

An estimator can be unbiased but inconsistent if its variance fails to vanish.

An estimator can be biased but consistent if its bias and variance both disappear appropriately.

Therefore unbiasedness alone is not a sufficient criterion for estimator quality.
  $mat_sampling_estimator_bias_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Build conceptual precision and separate closely related inferential ideas.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Unbiasedness, asymptotic unbiasedness and consistency'
  );

-- ------------------------------------------------------------
-- 140 · An unbiased estimator can be worse under MSE
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'An unbiased estimator can be worse under MSE',
  $mat_sampling_estimator_bias_140$
Suppose estimator $A$ is unbiased with variance

$$
4.
$$

Then

$$
\operatorname{MSE}(A)=4.
$$

Suppose estimator $B$ has bias

$$
0.5
$$

but variance

$$
1.
$$

Then

$$
\operatorname{MSE}(B)
=
1+0.5^2
=
1.25.
$$

Estimator $B$ is biased but has substantially lower MSE.

This simple example explains why shrinkage and regularisation can outperform unbiased procedures.

Unbiasedness is mathematically elegant, but decision-theoretic optimality depends on the loss function.
  $mat_sampling_estimator_bias_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Expose the limits of a tempting but false inferential rule through a concrete counterexample.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'An unbiased estimator can be worse under MSE'
  );

-- ------------------------------------------------------------
-- 150 · Nonlinear transformations generate bias
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Nonlinear transformations generate bias',
  $mat_sampling_estimator_bias_150$
Even if

$$
E(\hat\theta)=\theta,
$$

a nonlinear transformation generally satisfies

$$
E[g(\hat\theta)]
\ne
g(\theta).
$$

Jensen's inequality gives the direction for convex or concave $g$.

A second-order Taylor approximation gives

$$
E[g(\hat\theta)]
\approx
g(\theta)
+
\frac12
g''(\theta)
\operatorname{Var}(\hat\theta),
$$

when $\hat\theta$ is unbiased and concentrated near $\theta$.

Thus nonlinear scientific estimands can acquire transformation bias even when the underlying parameter estimator is unbiased.
  $mat_sampling_estimator_bias_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Nonlinear transformations generate bias'
  );

-- ------------------------------------------------------------
-- 160 · Regularisation bias in ridge and shrinkage methods
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Regularisation bias in ridge and shrinkage methods',
  $mat_sampling_estimator_bias_160$
Ridge regression estimates

$$
\hat\beta_\lambda
=
(X^\top X+\lambda I)^{-1}X^\top y.
$$

For $\lambda>0$, the estimator is generally biased.

The penalty shrinks coefficients toward zero, reducing variance.

Under squared-error loss, this reduction can lower prediction or parameter MSE.

The James-Stein phenomenon provides a deeper multivariate example: in dimension at least three, shrinkage can dominate the usual unbiased estimator of a multivariate normal mean under total squared-error risk.

Modern statistics therefore often uses controlled bias deliberately.
  $mat_sampling_estimator_bias_160$,
  160,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Regularisation bias in ridge and shrinkage methods'
  );

-- ------------------------------------------------------------
-- 170 · Jackknife and analytic bias correction
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Jackknife and analytic bias correction',
  $mat_sampling_estimator_bias_170$
Suppose

$$
\hat\theta
$$

has bias approximately of order $1/n$.

The jackknife constructs leave-one-out estimates

$$
\hat\theta_{(-i)}.
$$

Let

$$
\bar\theta_{(-)}
=
\frac1n\sum_i\hat\theta_{(-i)}.
$$

A first-order jackknife bias estimate is

$$
(n-1)
(
\bar\theta_{(-)}-\hat\theta
).
$$

A bias-corrected estimate is then

$$
\hat\theta_{\text{jack}}
=
n\hat\theta
-
(n-1)\bar\theta_{(-)}.
$$

Bias correction can reduce leading-order bias, but it may increase variance and can fail for irregular or non-smooth estimators.
  $mat_sampling_estimator_bias_170$,
  170,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Jackknife and analytic bias correction'
  );

-- ------------------------------------------------------------
-- 180 · Bias in semiparametric and causal estimation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bias in semiparametric and causal estimation',
  $mat_sampling_estimator_bias_180$
In modern inference, bias often arises from nuisance-function estimation.

For example, causal effect estimators may depend on regression models, propensity scores or censoring models.

Orthogonal estimating equations are designed so that small nuisance-estimation errors have reduced first-order impact on the target estimator.

Influence-function-based estimators and doubly robust procedures exploit this principle.

Cross-fitting further reduces overfitting bias when flexible machine-learning nuisance models are used.

Thus research-level bias analysis extends far beyond elementary expectation calculations.
  $mat_sampling_estimator_bias_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bias in semiparametric and causal estimation'
  );

-- ------------------------------------------------------------
-- 190 · Simulation study of bias and MSE
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Simulation study of bias and MSE',
  $mat_sampling_estimator_bias_190$
## R

```r
set.seed(104)

B <- 30000
n <- 8
sigma <- 2

mle_var <- replicate(B, {
  x <- rnorm(n, sd = sigma)
  mean((x - mean(x))^2)
})

mean(mle_var) - sigma^2
mean((mle_var - sigma^2)^2)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(104)

B = 30_000
n = 8
sigma = 2

x = rng.normal(
    scale=sigma,
    size=(B, n)
)

mle_var = ((x - x.mean(1, keepdims=True))**2).mean(1)

bias = mle_var.mean() - sigma**2
mse = np.mean((mle_var - sigma**2)**2)
```
  $mat_sampling_estimator_bias_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simulation study of bias and MSE'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: bias shifts the centre of a sampling distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: bias shifts the centre of a sampling distribution',
  $mat_sampling_estimator_bias_200$
![Unbiased and biased estimator sampling distributions relative to the true parameter](/academic/sampling-estimation/estimator-bias.svg)

The true parameter is represented by the vertical reference line.

The unbiased estimator is centred on the target.

The biased estimator is displaced.

The graph also reminds us that bias concerns the centre of a repeated-sampling distribution, while variance concerns its spread.
  $mat_sampling_estimator_bias_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: bias shifts the centre of a sampling distribution'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: estimator bias
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: estimator bias',
  $mat_sampling_estimator_bias_210$
Common errors include:

1. judging bias from one observed estimate;
2. assuming unbiasedness implies consistency;
3. assuming biased estimators are automatically inferior;
4. ignoring variance when comparing procedures;
5. overlooking nonlinear transformation bias;
6. calling confounding bias or measurement bias “estimator bias” without distinguishing the statistical mechanism.

### Mastery check

If

$$
E(\hat\theta)=\theta+\frac2n,
$$

then the finite-sample bias is

$$
\frac2n,
$$

which vanishes asymptotically.
  $mat_sampling_estimator_bias_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'BSc estimator theory through shrinkage, bias correction and research-level semiparametric ideas.',
  'Expectation, variance, estimators and mean squared error.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-bias'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: estimator bias'
  );


-- ============================================================
-- ESTIMATOR-CONSISTENCY
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Weak and strong consistency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Weak and strong consistency',
  $mat_sampling_estimator_consistency_100$
A sequence of estimators

$$
\hat\theta_n
$$

is **weakly consistent** for $\theta$ if

$$
\hat\theta_n
\xrightarrow{p}
\theta.
$$

Equivalently, for every $\varepsilon>0$,

$$
P(
|\hat\theta_n-\theta|>\varepsilon
)
\to0.
$$

It is **strongly consistent** if

$$
\hat\theta_n
\to\theta
$$

almost surely.

Strong consistency implies weak consistency.

Consistency is an asymptotic property: it describes what happens to the estimator as information increases without bound.
  $mat_sampling_estimator_consistency_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish a precise inferential definition and the mathematical object being studied.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Weak and strong consistency'
  );

-- ------------------------------------------------------------
-- 110 · Consistency of the sample mean via Chebyshev's inequality
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Consistency of the sample mean via Chebyshev''s inequality',
  $mat_sampling_estimator_consistency_110$
Suppose IID observations satisfy

$$
E(X_i)=\mu
$$

and

$$
\operatorname{Var}(X_i)=\sigma^2<\infty.
$$

Then

$$
E(\bar X_n)=\mu
$$

and

$$
\operatorname{Var}(\bar X_n)
=
\frac{\sigma^2}{n}.
$$

By Chebyshev's inequality,

$$
P(
|\bar X_n-\mu|\ge\varepsilon
)
\le
\frac{
\sigma^2
}{
n\varepsilon^2
}.
$$

The right-hand side tends to zero.

Therefore,

$$
\bar X_n\xrightarrow{p}\mu.
$$

This gives a direct proof of weak consistency.
  $mat_sampling_estimator_consistency_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Provide a rigorous proof or proof sketch illuminating the mechanism behind the result.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Consistency of the sample mean via Chebyshev''s inequality'
  );

-- ------------------------------------------------------------
-- 120 · Consistency from the law of large numbers
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Consistency from the law of large numbers',
  $mat_sampling_estimator_consistency_120$
The weak law of large numbers states, under suitable conditions,

$$
\bar X_n\xrightarrow{p}E(X).
$$

Therefore sample moments are natural consistent estimators of population moments.

For example,

$$
\frac1n\sum_iX_i^k
\xrightarrow{p}
E(X^k)
$$

whenever the required moment exists.

Method-of-moments estimation uses this convergence by equating empirical moments to theoretical moments.

Consistency then follows from invertibility and continuity of the mapping from model parameters to moments.
  $mat_sampling_estimator_consistency_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Consistency from the law of large numbers'
  );

-- ------------------------------------------------------------
-- 130 · Continuous mapping theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Continuous mapping theorem',
  $mat_sampling_estimator_consistency_130$
If

$$
X_n\xrightarrow{p}X
$$

and $g$ is continuous at $X$ with probability one, then

$$
g(X_n)
\xrightarrow{p}
g(X).
$$

Thus if

$$
\hat\theta_n\xrightarrow{p}\theta,
$$

then

$$
g(\hat\theta_n)
\xrightarrow{p}
g(\theta).
$$

For example, if

$$
S_n^2\xrightarrow{p}\sigma^2
$$

and $\sigma^2>0$, then

$$
S_n
=
\sqrt{S_n^2}
\xrightarrow{p}
\sigma.
$$

This theorem allows consistency results to propagate through continuous transformations.
  $mat_sampling_estimator_consistency_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Continuous mapping theorem'
  );

-- ------------------------------------------------------------
-- 140 · Slutsky's theorem for ratios and composite estimators
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Slutsky''s theorem for ratios and composite estimators',
  $mat_sampling_estimator_consistency_140$
Suppose

$$
X_n\xrightarrow{p}a
$$

and

$$
Y_n\xrightarrow{p}b.
$$

Then

$$
X_n+Y_n\xrightarrow{p}a+b,
$$

$$
X_nY_n\xrightarrow{p}ab,
$$

and, if $b\ne0$,

$$
\frac{X_n}{Y_n}
\xrightarrow{p}
\frac ab.
$$

These rules allow consistency of complex estimators to be built from consistency of simpler components.

For example, sample correlation is a ratio involving sample covariance and sample standard deviations.

Consistency follows by combining moment convergence with continuous mapping and Slutsky-type arguments.
  $mat_sampling_estimator_consistency_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'State and interpret a reusable theorem with assumptions and consequences.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Slutsky''s theorem for ratios and composite estimators'
  );

-- ------------------------------------------------------------
-- 150 · Unbiasedness does not imply consistency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Unbiasedness does not imply consistency',
  $mat_sampling_estimator_consistency_150$
Let

$$
X_1,X_2,\ldots
$$

be IID with mean $\mu$ and positive finite variance.

Consider the estimator

$$
\hat\mu_n=X_1.
$$

For every $n$,

$$
E(\hat\mu_n)=\mu,
$$

so the estimator is unbiased.

But its variance is

$$
\operatorname{Var}(\hat\mu_n)
=
\sigma^2,
$$

which does not shrink.

Therefore

$$
\hat\mu_n
$$

does not concentrate around $\mu$ as $n$ increases.

It is unbiased but inconsistent.

This counterexample separates finite-sample centring from asymptotic concentration.
  $mat_sampling_estimator_consistency_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Expose the limits of a tempting but false inferential rule through a concrete counterexample.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Unbiasedness does not imply consistency'
  );

-- ------------------------------------------------------------
-- 160 · Consistency of maximum-likelihood estimators
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Consistency of maximum-likelihood estimators',
  $mat_sampling_estimator_consistency_160$
Under standard regularity conditions, maximum-likelihood estimators are consistent.

The intuition is based on normalised log-likelihood:

$$
\frac1n\ell_n(\theta)
=
\frac1n
\sum_i
\log f_\theta(X_i).
$$

By a law of large numbers,

$$
\frac1n\ell_n(\theta)
$$

approaches its population expectation.

Under correct specification, that expectation is maximised at the true parameter because of Kullback-Leibler divergence.

A rigorous proof requires conditions ensuring identifiability and sufficiently uniform convergence over the parameter space.

Pointwise convergence alone is generally not enough to exchange limits and maximisation.
  $mat_sampling_estimator_consistency_160$,
  160,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Consistency of maximum-likelihood estimators'
  );

-- ------------------------------------------------------------
-- 170 · M-estimation and uniform convergence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'M-estimation and uniform convergence',
  $mat_sampling_estimator_consistency_170$
Many estimators can be written as

$$
\hat\theta_n
=
\arg\min_{\theta}
M_n(\theta)
$$

or

$$
\arg\max_{\theta}
M_n(\theta).
$$

For consistency, a common strategy is to show:

1. the population criterion
   $$
   M(\theta)
   $$
   has a unique optimum at $\theta_0$;
2. the sample criterion converges uniformly:
   $$
   \sup_\theta
   |
   M_n(\theta)-M(\theta)
   |
   \xrightarrow{p}0.
   $$

Then the argmin or argmax of the sample criterion approaches the population optimum.

This framework covers MLEs, least squares, robust estimators and many machine-learning estimators.
  $mat_sampling_estimator_consistency_170$,
  170,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'M-estimation and uniform convergence'
  );

-- ------------------------------------------------------------
-- 180 · Pseudo-true limits under model misspecification
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Pseudo-true limits under model misspecification',
  $mat_sampling_estimator_consistency_180$
Consistency must always specify the target.

If a parametric model is misspecified, the estimator may still converge, but not to a scientifically “true” parameter within the false model.

For maximum likelihood under misspecification, the estimator often converges to the parameter value minimising Kullback-Leibler divergence between the true data-generating distribution and the working model.

This limit is sometimes called a **pseudo-true parameter**.

The estimator can therefore be statistically consistent for a mathematical target while the model remains scientifically inadequate.

Consistency is not a substitute for model validity.
  $mat_sampling_estimator_consistency_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Clarify failure modes and the conditions under which standard asymptotic reasoning breaks down.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Pseudo-true limits under model misspecification'
  );

-- ------------------------------------------------------------
-- 190 · Simulation of concentration with increasing sample size
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Simulation of concentration with increasing sample size',
  $mat_sampling_estimator_consistency_190$
## R

```r
set.seed(105)

B <- 20000

draw_means <- function(n) {
  replicate(
    B,
    mean(rexp(n, rate = 1))
  )
}

sd(draw_means(10))
sd(draw_means(50))
sd(draw_means(200))
```

## Python

```python
import numpy as np

rng = np.random.default_rng(105)

def draw_means(n, B=20_000):
    return rng.exponential(
        size=(B, n)
    ).mean(axis=1)

draw_means(10).std()
draw_means(50).std()
draw_means(200).std()
```

The distributions concentrate around the true mean as $n$ increases.
  $mat_sampling_estimator_consistency_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simulation of concentration with increasing sample size'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: consistency as increasing concentration
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: consistency as increasing concentration',
  $mat_sampling_estimator_consistency_200$
![Sampling distributions narrowing around the true parameter as sample size grows](/academic/sampling-estimation/estimator-consistency.svg)

The centre remains at the target parameter while spread shrinks with increasing sample size.

For a consistent estimator,

$$
P(
|\hat\theta_n-\theta|>\varepsilon
)
$$

must eventually become arbitrarily small for every fixed $\varepsilon>0$.

The graphic is a geometric picture of that probability statement.
  $mat_sampling_estimator_consistency_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: consistency as increasing concentration'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: consistency
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: consistency',
  $mat_sampling_estimator_consistency_210$
Common errors include:

1. equating consistency with unbiasedness;
2. assuming consistency guarantees good small-sample performance;
3. ignoring identifiability;
4. proving only pointwise criterion convergence where uniform convergence is needed;
5. forgetting that consistency has a target parameter;
6. assuming misspecified models converge to scientifically meaningful truths.

### Mastery check

If

$$
E(\hat\theta_n)=\theta+\frac1n
$$

and

$$
\operatorname{Var}(\hat\theta_n)=\frac4n,
$$

then the bias tends to zero and the variance tends to zero.

Under mild conditions this strongly suggests consistency.
  $mat_sampling_estimator_consistency_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'Upper-BSc estimator theory through MSc asymptotics and M-estimation.',
  'Probability convergence, LLN, estimators and basic optimisation.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'estimator-consistency'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: consistency'
  );


-- ============================================================
-- CONFIDENCE-INTERVAL-MEAN
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Frequentist confidence intervals and repeated-sampling coverage
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Frequentist confidence intervals and repeated-sampling coverage',
  $mat_sampling_confidence_interval_mean_100$
A two-sided

$$
100(1-\alpha)\%
$$

confidence interval is a random interval

$$
[L(X),U(X)]
$$

constructed so that

$$
P_\theta(
L(X)\le\theta\le U(X)
)
=
1-\alpha
$$

or approximately so, depending on the method.

The probability statement concerns the **procedure before sampling**.

After the data are observed, the interval endpoints are fixed.

Under the strict frequentist interpretation, one does not say that the fixed unknown parameter has probability $0.95$ of lying in the already-computed 95% interval.

Instead, the construction has 95% long-run coverage under repeated sampling.
  $mat_sampling_confidence_interval_mean_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish a precise inferential definition and the mathematical object being studied.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Frequentist confidence intervals and repeated-sampling coverage'
  );

-- ------------------------------------------------------------
-- 110 · Exact z interval for a normal mean with known variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Exact z interval for a normal mean with known variance',
  $mat_sampling_confidence_interval_mean_110$
If

$$
X_1,\ldots,X_n
\overset{\text{iid}}{\sim}
N(\mu,\sigma^2)
$$

and $\sigma$ is known, then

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

Therefore,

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

Rearranging yields

$$
\bar X
\pm
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$

Because the pivot has an exact known distribution, this interval has exact coverage under the stated normal model.
  $mat_sampling_confidence_interval_mean_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact z interval for a normal mean with known variance'
  );

-- ------------------------------------------------------------
-- 120 · Exact Student t interval with unknown variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Exact Student t interval with unknown variance',
  $mat_sampling_confidence_interval_mean_120$
For normal IID sampling,

$$
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\sim
t_{n-1}.
$$

The result follows because:

$$
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1),
$$

$$
\frac{(n-1)S^2}{\sigma^2}
\sim\chi^2_{n-1},
$$

and these two quantities are independent.

Therefore the exact

$$
100(1-\alpha)\%
$$

confidence interval is

$$
\bar X
\pm
t_{n-1,1-\alpha/2}
\frac{S}{\sqrt n}.
$$

The $t$ critical value is wider than the corresponding normal critical value because uncertainty in $\sigma$ must be accounted for.
  $mat_sampling_confidence_interval_mean_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exact Student t interval with unknown variance'
  );

-- ------------------------------------------------------------
-- 130 · Margin of error and interval width
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Margin of error and interval width',
  $mat_sampling_confidence_interval_mean_130$
For a symmetric mean interval,

$$
\text{margin of error}
=
\text{critical value}
\times
\text{standard error}.
$$

For the known-variance normal case,

$$
\text{half-width}
=
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$

Therefore intervals become:

- narrower as $n$ increases;
- wider as outcome variability increases;
- wider when a higher confidence level is demanded.

To halve the half-width while holding other quantities fixed, sample size must increase by a factor of four.

Precision is therefore governed by both variability and information size.
  $mat_sampling_confidence_interval_mean_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Build conceptual precision and separate closely related inferential ideas.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Margin of error and interval width'
  );

-- ------------------------------------------------------------
-- 140 · Asymptotic mean intervals beyond normal data
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Asymptotic mean intervals beyond normal data',
  $mat_sampling_confidence_interval_mean_140$
If observations are IID with finite variance, the CLT gives

$$
\frac{
\sqrt n(\bar X-\mu)
}{
\sigma
}
\Rightarrow
N(0,1).
$$

If

$$
S\xrightarrow{p}\sigma,
$$

then Slutsky's theorem gives

$$
\frac{
\sqrt n(\bar X-\mu)
}{
S
}
\Rightarrow
N(0,1).
$$

Hence an asymptotic interval is

$$
\bar X
\pm
z_{1-\alpha/2}
\frac{S}{\sqrt n}.
$$

This is not an exact small-sample result for arbitrary populations.

Heavy tails, strong skewness or dependence can make finite-sample coverage poor.
  $mat_sampling_confidence_interval_mean_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Asymptotic mean intervals beyond normal data'
  );

-- ------------------------------------------------------------
-- 150 · Robust and cluster-aware confidence intervals for means
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Robust and cluster-aware confidence intervals for means',
  $mat_sampling_confidence_interval_mean_150$
For independent observations with unequal variances or weighted estimating procedures, uncertainty should reflect the actual estimator.

For clustered data, a cluster-robust covariance estimator may replace the IID variance formula.

A generic large-sample interval becomes

$$
\hat\theta
\pm
c_\alpha
\widehat{\operatorname{SE}}_{\text{robust}}.
$$

The critical value may be normal or based on a small-cluster $t$ approximation.

Changing the SE changes the confidence interval while leaving the point estimate unchanged.

The inferential target and dependence structure must therefore be specified before choosing an interval formula.
  $mat_sampling_confidence_interval_mean_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Robust and cluster-aware confidence intervals for means'
  );

-- ------------------------------------------------------------
-- 160 · Paired means and difference scores
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Paired means and difference scores',
  $mat_sampling_confidence_interval_mean_160$
For paired observations

$$
(X_i,Y_i),
$$

define within-pair differences

$$
D_i=X_i-Y_i.
$$

The parameter of interest is often

$$
\mu_D=E(D_i).
$$

Inference should then be based on the sample of differences:

$$
\bar D
\pm
t_{n-1,1-\alpha/2}
\frac{S_D}{\sqrt n}.
$$

Treating paired observations as two independent samples discards the covariance structure and usually produces the wrong SE.

Paired designs are therefore a useful example of how design determines the sampling distribution.
  $mat_sampling_confidence_interval_mean_160$,
  160,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Connect formal inference to a realistic design or analytical setting.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Paired means and difference scores'
  );

-- ------------------------------------------------------------
-- 170 · Bootstrap confidence intervals
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bootstrap confidence intervals',
  $mat_sampling_confidence_interval_mean_170$
Bootstrap methods construct intervals from an empirical approximation to the estimator's sampling distribution.

Common forms include:

- percentile intervals;
- basic bootstrap intervals;
- studentised bootstrap intervals;
- bias-corrected and accelerated BCa intervals.

The percentile method uses empirical quantiles of bootstrap estimates directly.

The BCa method adjusts for median bias and skewness through bias-correction and acceleration terms.

Bootstrap intervals can outperform simple normal approximations for some nonlinear statistics, but they are not universally valid.

The resampling scheme must reproduce the original sampling structure.
  $mat_sampling_confidence_interval_mean_170$,
  170,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bootstrap confidence intervals'
  );

-- ------------------------------------------------------------
-- 180 · Confidence distributions, Bayesian credible intervals and interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Confidence distributions, Bayesian credible intervals and interpretation',
  $mat_sampling_confidence_interval_mean_180$
A frequentist confidence interval and a Bayesian credible interval can have similar numerical endpoints while representing different probability statements.

A Bayesian interval is computed from a posterior distribution

$$
p(\theta\mid y),
$$

and may satisfy

$$
P(
\theta\in A\mid y
)
=0.95.
$$

A frequentist confidence interval is defined through repeated-sampling coverage.

Neither interpretation should be silently substituted for the other.

In research reporting, the inferential framework should be stated explicitly when interpretation depends on it.
  $mat_sampling_confidence_interval_mean_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Confidence distributions, Bayesian credible intervals and interpretation'
  );

-- ------------------------------------------------------------
-- 190 · Mean confidence intervals in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Mean confidence intervals in R and Python',
  $mat_sampling_confidence_interval_mean_190$
## R

```r
x <- c(
  11.2, 9.8, 10.4, 12.1,
  10.7, 9.9, 11.5, 10.9
)

t.test(x)$conf.int
```

## Python

```python
import numpy as np
from scipy.stats import t

x = np.array([
    11.2, 9.8, 10.4, 12.1,
    10.7, 9.9, 11.5, 10.9
])

n = len(x)
mean = x.mean()
se = x.std(ddof=1) / np.sqrt(n)

crit = t.ppf(
    0.975,
    df=n-1
)

(mean-crit*se, mean+crit*se)
```
  $mat_sampling_confidence_interval_mean_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean confidence intervals in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: repeated intervals and coverage
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: repeated intervals and coverage',
  $mat_sampling_confidence_interval_mean_200$
![Repeated confidence intervals showing long-run coverage of a fixed mean](/academic/sampling-estimation/confidence-interval-mean.svg)

Each horizontal segment is an interval computed from a different random sample.

The true mean is fixed.

Most intervals cross the true mean, but a fraction do not.

For a correctly calibrated 95% procedure, approximately 95% of repeated intervals cover the truth in the long run.
  $mat_sampling_confidence_interval_mean_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: repeated intervals and coverage'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: confidence interval for a mean
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: confidence interval for a mean',
  $mat_sampling_confidence_interval_mean_210$
Common errors include:

1. saying there is a 95% frequentist probability that the already-fixed parameter lies in the observed interval;
2. using a z critical value merely because the sample size is “large enough” without understanding the approximation;
3. ignoring pairing or clustering;
4. treating interval width as evidence of absence of bias;
5. assuming a 95% CI contains 95% of individual observations;
6. interpreting non-significance as evidence that every value in the interval is scientifically plausible.

### Mastery check

Under exact normal sampling with unknown variance, the classical one-sample mean interval uses

$$
t_{n-1}
$$

rather than a standard normal critical value.
  $mat_sampling_confidence_interval_mean_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'BSc interval estimation through robust, bootstrap and research-level inference.',
  'Sampling distributions, standard errors, normal and t distributions.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-mean'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: confidence interval for a mean'
  );


-- ============================================================
-- CONFIDENCE-INTERVAL-PROPORTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Confidence intervals for a binomial proportion
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Confidence intervals for a binomial proportion',
  $mat_sampling_confidence_interval_proportion_100$
Suppose

$$
X\sim\operatorname{Binomial}(n,p)
$$

and

$$
\hat p=\frac Xn.
$$

A confidence interval for $p$ is a data-dependent interval designed to achieve specified repeated-sampling coverage.

Because the binomial distribution is discrete, exact nominal coverage is mathematically subtle.

Different interval procedures trade off:

- coverage accuracy;
- conservatism;
- expected length;
- symmetry;
- and behaviour near $0$ or $1$.

There is no single interval that is uniformly best under every criterion.
  $mat_sampling_confidence_interval_proportion_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish a precise inferential definition and the mathematical object being studied.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Confidence intervals for a binomial proportion'
  );

-- ------------------------------------------------------------
-- 110 · Wald interval from asymptotic normality
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Wald interval from asymptotic normality',
  $mat_sampling_confidence_interval_proportion_110$
The CLT gives approximately

$$
\frac{
\hat p-p
}{
\sqrt{
p(1-p)/n
}
}
\sim N(0,1)
$$

for sufficiently regular large samples.

Replacing $p$ by $\hat p$ in the SE gives the Wald interval

$$
\hat p
\pm
z_{1-\alpha/2}
\sqrt{
\frac{
\hat p(1-\hat p)
}{
n
}
}.
$$

The derivation is simple but the method can perform poorly.

When $\hat p$ is near $0$ or $1$, its estimated SE can become unrealistically small.

The interval may also extend outside $[0,1]$ before ad hoc truncation.
  $mat_sampling_confidence_interval_proportion_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Wald interval from asymptotic normality'
  );

-- ------------------------------------------------------------
-- 120 · Why the Wald interval can fail badly
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Why the Wald interval can fail badly',
  $mat_sampling_confidence_interval_proportion_120$
Suppose

$$
n=20
$$

and no successes are observed:

$$
X=0,
\qquad
\hat p=0.
$$

The Wald standard error is

$$
\sqrt{
\frac{0(1-0)}{20}
}
=0.
$$

The resulting interval is

$$
[0,0].
$$

This falsely suggests perfect precision.

Yet observing zero successes in only 20 trials is entirely compatible with non-zero population probabilities.

The failure occurs because plug-in normal approximation breaks down at the boundary.

This is why the Wald interval is generally not preferred for small or moderate binomial samples.
  $mat_sampling_confidence_interval_proportion_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Expose the limits of a tempting but false inferential rule through a concrete counterexample.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why the Wald interval can fail badly'
  );

-- ------------------------------------------------------------
-- 130 · Wilson score interval by inversion of the score test
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Wilson score interval by inversion of the score test',
  $mat_sampling_confidence_interval_proportion_130$
The score statistic for testing

$$
H_0:p=p_0
$$

is approximately

$$
Z
=
\frac{
\hat p-p_0
}{
\sqrt{
p_0(1-p_0)/n
}
}.
$$

The set of parameter values $p_0$ satisfying

$$
|Z|\le z_{1-\alpha/2}
$$

forms the Wilson confidence interval.

Solving the resulting quadratic inequality yields

$$
\frac{
\hat p+\frac{z^2}{2n}
\pm
z
\sqrt{
\frac{\hat p(1-\hat p)}{n}
+
\frac{z^2}{4n^2}
}
}{
1+\frac{z^2}{n}
}.
$$

Unlike the Wald interval, the Wilson interval naturally remains inside the probability parameter space and has much better coverage behaviour.
  $mat_sampling_confidence_interval_proportion_130$,
  130,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Derive a core inferential formula from sampling theory, probability or algebra.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Wilson score interval by inversion of the score test'
  );

-- ------------------------------------------------------------
-- 140 · Agresti-Coull interval as an adjusted Wald method
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Agresti-Coull interval as an adjusted Wald method',
  $mat_sampling_confidence_interval_proportion_140$
For a 95% interval, the Agresti-Coull idea is approximately equivalent to adding two successes and two failures before applying a Wald-like formula.

More generally define

$$
\tilde n=n+z^2
$$

and

$$
\tilde p
=
\frac{
X+z^2/2
}{
n+z^2
}.
$$

Then use

$$
\tilde p
\pm
z
\sqrt{
\frac{
\tilde p(1-\tilde p)
}{
\tilde n
}
}.
$$

The adjustment stabilises behaviour near the boundaries and often performs much better than the unadjusted Wald interval.
  $mat_sampling_confidence_interval_proportion_140$,
  140,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Build conceptual precision and separate closely related inferential ideas.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Agresti-Coull interval as an adjusted Wald method'
  );

-- ------------------------------------------------------------
-- 150 · Clopper-Pearson exact interval
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Clopper-Pearson exact interval',
  $mat_sampling_confidence_interval_proportion_150$
The Clopper-Pearson interval is obtained by inverting exact binomial tail tests.

Its endpoints can be expressed using Beta distribution quantiles.

For observed count $x$, a two-sided equal-tail interval is closely related to

$$
p_L
=
B^{-1}\left(
\frac\alpha2;
x,n-x+1
\right)
$$

and

$$
p_U
=
B^{-1}\left(
1-\frac\alpha2;
x+1,n-x
\right),
$$

with boundary conventions when $x=0$ or $x=n$.

The procedure guarantees coverage at least at the nominal level but is often conservative because binomial discreteness prevents exact equality for all $p$.
  $mat_sampling_confidence_interval_proportion_150$,
  150,
  'draft',
  'advanced_undergraduate',
  4,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Clopper-Pearson exact interval'
  );

-- ------------------------------------------------------------
-- 160 · Bayesian Beta intervals and Jeffreys intervals
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bayesian Beta intervals and Jeffreys intervals',
  $mat_sampling_confidence_interval_proportion_160$
With a Beta prior

$$
p\sim\operatorname{Beta}(a,b)
$$

and binomial data $X=x$, the posterior is

$$
p\mid X=x
\sim
\operatorname{Beta}(a+x,b+n-x).
$$

A Bayesian credible interval is then obtained from posterior quantiles.

The Jeffreys prior uses

$$
a=b=\frac12.
$$

Jeffreys equal-tail intervals often have favourable frequentist coverage properties while retaining a Bayesian interpretation.

However, a credible interval and a confidence interval remain conceptually distinct even when they are numerically similar.
  $mat_sampling_confidence_interval_proportion_160$,
  160,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bayesian Beta intervals and Jeffreys intervals'
  );

-- ------------------------------------------------------------
-- 170 · Coverage probability and expected interval length
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Coverage probability and expected interval length',
  $mat_sampling_confidence_interval_proportion_170$
For an interval procedure $C(X)$, frequentist coverage at parameter $p$ is

$$
P_p(
p\in C(X)
).
$$

Because $X$ is discrete, coverage is a step-like function of $p$.

An interval may have nominal 95% coverage on average or approximately while under-covering at particular parameter values.

Another criterion is expected length:

$$
E_p[
U(X)-L(X)
].
$$

Good interval design therefore balances coverage reliability against informativeness.

This is why interval comparison should use operating characteristics across the whole parameter space, not a single example.
  $mat_sampling_confidence_interval_proportion_170$,
  170,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Coverage probability and expected interval length'
  );

-- ------------------------------------------------------------
-- 180 · Clustered and survey-weighted proportions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Clustered and survey-weighted proportions',
  $mat_sampling_confidence_interval_proportion_180$
If binary outcomes are clustered, the IID binomial variance

$$
\frac{p(1-p)}{n}
$$

is usually too small.

Intracluster correlation creates a design effect.

For equal cluster size $m$ and intraclass correlation $\rho$, a simple approximation is

$$
\operatorname{DEFF}
=
1+(m-1)\rho.
$$

Variance is then inflated relative to simple random sampling.

Complex surveys may also require weights, stratification and finite-population corrections.

Confidence intervals for proportions should therefore use design-based or model-based SEs appropriate to the actual sampling structure.
  $mat_sampling_confidence_interval_proportion_180$,
  180,
  'draft',
  'research',
  5,
  12,
  'Bridge classical theory to advanced asymptotic, robust, likelihood, bootstrap or modern research methods.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Clustered and survey-weighted proportions'
  );

-- ------------------------------------------------------------
-- 190 · Wilson and exact proportion intervals in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Wilson and exact proportion intervals in R and Python',
  $mat_sampling_confidence_interval_proportion_190$
## R

```r
x <- 3
n <- 20

prop.test(
  x,
  n,
  correct = FALSE
)$conf.int

binom.test(
  x,
  n
)$conf.int
```

## Python

```python
from statsmodels.stats.proportion import proportion_confint

x = 3
n = 20

proportion_confint(
    count=x,
    nobs=n,
    method="wilson"
)

proportion_confint(
    count=x,
    nobs=n,
    method="beta"
)
```

Software defaults differ, so the interval method should always be named explicitly.
  $mat_sampling_confidence_interval_proportion_190$,
  190,
  'draft',
  'masters',
  4,
  12,
  'Verify and explore inferential theory using reproducible R and Python workflows.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Wilson and exact proportion intervals in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: Wald versus Wilson interval behaviour
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: Wald versus Wilson interval behaviour',
  $mat_sampling_confidence_interval_proportion_200$
![Comparison of Wald and Wilson interval widths across observed proportions](/academic/sampling-estimation/confidence-interval-proportion.svg)

The Wald interval behaves erratically near the boundaries because its plug-in variance collapses when

$$
\hat p
$$

approaches $0$ or $1$.

The Wilson interval remains stabilised by score-test inversion.

The figure illustrates why apparently simple symmetric formulas can be unreliable for bounded parameters.
  $mat_sampling_confidence_interval_proportion_200$,
  200,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Build visual intuition while preserving exact repeated-sampling interpretation.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: Wald versus Wilson interval behaviour'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: confidence interval for a proportion
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: confidence interval for a proportion',
  $mat_sampling_confidence_interval_proportion_210$
Common errors include:

1. using the Wald interval automatically;
2. truncating impossible Wald endpoints to $0$ or $1$ and assuming coverage is repaired;
3. interpreting exact Clopper-Pearson as shortest or optimal;
4. failing to state which interval method software used;
5. ignoring clustering or survey design;
6. treating a confidence interval as a posterior probability statement.

### Mastery check

If $x=0$ in a small sample, a valid interval should generally still allow positive values of $p$.

The degenerate Wald interval

$$
[0,0]
$$

is a warning sign, not evidence of certainty.
  $mat_sampling_confidence_interval_proportion_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  9,
  'Correct common inferential errors and consolidate mastery.',
  'BSc binomial inference through advanced coverage analysis and complex designs.',
  'Binomial distribution, standard errors, normal approximation and basic likelihood.',
  'MAT Advanced Statistical Inference Standard v0.1. Canonical synthesis spanning BSc mathematical statistics, MSc inference and research-level asymptotic and robust reasoning; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'confidence-interval-proportion'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: confidence interval for a proportion'
  );
