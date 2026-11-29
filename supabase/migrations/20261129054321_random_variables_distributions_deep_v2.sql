begin;

-- ================================================================
-- MAT DEEP CONTENT V2 — RANDOM VARIABLES & DISTRIBUTIONS
-- Replace existing draft content/objectives for this domain.
-- Preserve review/approved/published content.
-- ================================================================

delete from public.academic_content_blocks
where lifecycle_status = 'draft'
  and concept_id in (
    select id
    from public.academic_concepts
    where slug in ('discrete-random-variable', 'continuous-random-variable', 'expected-value', 'variance-random-variable', 'bernoulli-distribution', 'binomial-distribution', 'poisson-distribution', 'exponential-distribution', 'gamma-distribution', 'normal-distribution')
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
  'Define a discrete random variable, support, PMF and CDF rigorously.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove PMF normalization and CDF jump relationships.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute probabilities, expectations and transformed distributions.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use indicator variables and LOTUS for discrete expectations.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect discrete laws to PGFs, MGFs and convolution.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish support, probability mass and numerical value.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate and verify discrete distributions in R/Python.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define continuous random variables, PDFs and CDFs.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove interval probabilities from CDF/PDF relationships.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Normalize densities and compute probabilities and expectations.',
  'apply',
  30
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive one-dimensional transformation/Jacobian formulas.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish density height from probability.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect PDFs to hazard, quantiles and likelihood.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate and integrate continuous laws computationally.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define expectation for discrete and continuous laws.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove linearity of expectation without independence.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use LOTUS and indicator methods.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect expectation to conditional expectation and tower property.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise integrability conditions and undefined expectations.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Jensen''s inequality for convex functions.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute expectations analytically and by Monte Carlo.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define variance and covariance for random variables.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive variance identities and covariance bilinearity.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive variance of linear combinations and independent sums.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove the law of total variance.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect covariance matrices to positive semidefinite geometry.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand moment existence and heavy-tail limitations.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute theoretical and simulated variances.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Bernoulli trials and parameter p.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive mean, variance, MGF and exponential-family form.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Bernoulli to indicators, binomial sums and logistic regression.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish Bernoulli sampling from dependent binary outcomes.',
  'evaluate',
  40
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Fit/simulate Bernoulli models computationally.',
  'apply',
  50
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define binomial counts from iid Bernoulli trials.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the binomial PMF combinatorially.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive mean, variance, MGF and additive properties.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect binomial to normal and Poisson approximations.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise overdispersion, dependence and unequal-probability failures.',
  'evaluate',
  50
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute/simulate binomial probabilities.',
  'apply',
  60
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define Poisson counts and rate parameter.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive normalization, moments and MGF.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Poisson counts to a Poisson process and independent increments.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove additivity of independent Poisson variables.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive Poisson approximation to binomial.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise overdispersion/zero inflation.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute/simulate Poisson laws.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define exponential waiting time using rate or scale.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive CDF, survival and hazard.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove the memoryless property and characterize its uniqueness among continuous laws.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect exponential waiting times to Poisson processes.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive moments/MGF and likelihood.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise nonconstant hazards.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute/simulate exponential probabilities.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define gamma distribution with shape and rate/scale.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive normalization using the Gamma function.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive mean, variance and MGF.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove additivity for common-rate independent gammas.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect exponential, Erlang and chi-square distributions.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand hazard flexibility and parameterization traps.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute/simulate gamma laws.',
  'apply',
  70
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the normal family and standard normal transformation.',
  'understand',
  10
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive normalization via the Gaussian integral.',
  'analyse',
  20
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive mean, variance, MGF and affine closure.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove sums of independent normals are normal.',
  'analyse',
  40
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect normality to CLT, least squares and exponential-family theory.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Distinguish exact normal models from asymptotic normal approximations.',
  'evaluate',
  60
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Assess tail/outlier sensitivity.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Compute/simulate normal probabilities.',
  'apply',
  80
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;


-- ---------------------------------------------------------------
-- discrete-random-variable
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Discrete random variables, support, PMF and CDF',
  $mat_pre_v2_discrete_random_variable_100$
A random variable is a measurable function from outcomes in a probability space to real numbers. A **discrete** random variable has finite or countably infinite support

$$
\mathcal S=\{x_1,x_2,\ldots\}.
$$

Its probability mass function is

$$
p_X(x)=P(X=x),
$$

with

$$
p_X(x)\ge0
$$

and

$$
\sum_{x\in\mathcal S}p_X(x)=1.
$$

Its cumulative distribution function is

$$
F_X(x)=P(X\le x)
=
\sum_{t\in\mathcal S:t\le x}p_X(t).
$$

A discrete CDF is a right-continuous step function whose jump at $x$ is exactly

$$
F_X(x)-F_X(x^-)=P(X=x).
$$

Support is not the same as probability. A value can belong to a declared numerical range but have zero mass; conversely, countably infinite support can still carry total probability one.

## Visual intuition

![Discrete Random Variable](/academic/random-variables-distributions/discrete-random-variable.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_discrete_random_variable_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'CDF jump theorem and normalization',
  $mat_pre_v2_discrete_random_variable_200$
For discrete $X$, define

$$
F_X(x^-)=\lim_{t\uparrow x}F_X(t)=P(X<x).
$$

Then

$$
F_X(x)-F_X(x^-)
=
P(X\le x)-P(X<x)
=
P(X=x).
$$

Thus every point mass is a CDF jump.

Conversely, if masses $p(x)$ are nonnegative and sum to one, define

$$
F(x)=\sum_{t\le x}p(t).
$$

Then $F$ is nondecreasing, right-continuous, tends to zero at $-\infty$ and one at $+\infty$, hence is a valid CDF.

This shows PMFs and CDFs contain equivalent information in the discrete case.
  $mat_pre_v2_discrete_random_variable_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'LOTUS, indicators and transformed discrete variables',
  $mat_pre_v2_discrete_random_variable_300$
For a function $g$,

$$
E[g(X)]
=
\sum_x g(x)p_X(x),
$$

provided the sum is absolutely integrable or otherwise well-defined.

This is the law of the unconscious statistician (LOTUS): one need not first derive the distribution of $g(X)$ just to calculate its expectation.

Indicator variables are especially useful. If $I_A$ equals 1 on event $A$ and 0 otherwise,

$$
E(I_A)=P(A).
$$

For

$$
N=\sum_{i=1}^n I_i,
$$

linearity gives

$$
E(N)=\sum_iP(I_i=1)
$$

without requiring independence.

For a transformed variable $Y=g(X)$,

$$
P(Y=y)
=
\sum_{x:g(x)=y}P(X=x).
$$

When $g$ is many-to-one, all preimages must be combined.
  $mat_pre_v2_discrete_random_variable_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Generating functions, convolution and discrete sums',
  $mat_pre_v2_discrete_random_variable_400$
The probability generating function for nonnegative integer-valued $X$ is

$$
G_X(s)=E(s^X).
$$

When derivatives exist,

$$
G_X'(1)=E(X),
$$

and factorial moments follow from higher derivatives.

The moment generating function is

$$
M_X(t)=E(e^{tX}).
$$

For independent $X,Y$,

$$
M_{X+Y}(t)=M_X(t)M_Y(t).
$$

At the PMF level, sums are obtained by convolution:

$$
p_{X+Y}(z)
=
\sum_xp_X(x)p_Y(z-x).
$$

These tools explain why families such as Poisson and binomial possess useful additive structures.
  $mat_pre_v2_discrete_random_variable_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked discrete law from PMF to CDF and transformed expectation',
  $mat_pre_v2_discrete_random_variable_500$
Suppose

$$
P(X=0)=0.2,\quad P(X=1)=0.5,\quad P(X=2)=0.3.
$$

Then

$$
F_X(x)=
\begin{cases}
0,&x<0,\\
0.2,&0\le x<1,\\
0.7,&1\le x<2,\\
1,&x\ge2.
\end{cases}
$$

Expectation:

$$
E(X)=0(0.2)+1(0.5)+2(0.3)=1.1.
$$

For $Y=X^2$,

$$
E(Y)=E(X^2)=0+0.5+4(0.3)=1.7.
$$

Variance:

$$
1.7-(1.1)^2=0.49.
$$
  $mat_pre_v2_discrete_random_variable_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python lab: custom PMF, CDF and simulation',
  $mat_pre_v2_discrete_random_variable_600$
## R

```r
support <- c(0,1,2)
p <- c(.2,.5,.3)

sum(p)
sum(support*p)
sum(support^2*p)

set.seed(10)
x <- sample(support, 1e5, replace=TRUE, prob=p)
table(x)/length(x)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(10)

support=np.array([0,1,2])
p=np.array([.2,.5,.3])

np.sum(p)
np.sum(support*p)
np.sum(support**2*p)

x=rng.choice(support,size=100000,p=p)
np.bincount(x,minlength=3)/len(x)
```
  $mat_pre_v2_discrete_random_variable_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Discrete random-variable mastery',
  $mat_pre_v2_discrete_random_variable_700$
### 1. What two conditions define a valid PMF?

Nonnegativity and total mass one.

### 2. How do you recover a point mass from a CDF?

By its jump: $F(x)-F(x^-)$.

### 3. Is independence needed for $E(X+Y)=E(X)+E(Y)$?

No.

### 4. When transforming a discrete variable, what if several $x$ values map to the same $y$?

Add their probabilities.
  $mat_pre_v2_discrete_random_variable_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'A countable support can be infinite, and support values need not be equally likely',
  $mat_pre_v2_discrete_random_variable_800$
A discrete random variable need not have a finite number of values. Geometric and Poisson variables have countably infinite support.

Nor does discreteness imply equal probabilities. A six-sided die may be loaded; a count variable can have rapidly decaying mass; a categorical score can assign arbitrary masses to ordered values.

A second misconception is to treat the numerical spacing between support values as probability spacing. The support

$$
\{0,1,100\}
$$

can carry probabilities

$$
(0.49,0.49,0.02).
$$

The large numerical gap to 100 affects moments strongly but does not create extra probability mass.

Finally, an observed sample may fail to contain some support values even when their population probability is positive. Absence from one dataset is not proof of zero probability.
  $mat_pre_v2_discrete_random_variable_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_discrete_random_variable_900$
## Discrete random variables turn event probability into algebra

The key conceptual shift from elementary probability to random variables is that outcomes are mapped to numbers.

Once a random variable is defined, the probability model can be summarized by a distribution rather than by the underlying sample-space narrative.

### PMF and CDF

The PMF answers

$$
P(X=x).
$$

The CDF answers

$$
P(X\le x).
$$

For a discrete law, every PMF value is visible as a jump in the CDF.

This makes CDFs especially powerful because the same object works for discrete, continuous and mixed distributions.

### Expectations as weighted sums

Any function of $X$ can be averaged without first deriving its full transformed distribution:

$$
E[g(X)]=\sum_xg(x)p(x).
$$

This is LOTUS.

Indicator functions turn probabilities into expectations and are one of the most useful proof devices in probability.

### Sums

When independent discrete variables are added, the PMF of the sum is a convolution.

Generating functions convert convolution into multiplication.

This algebra explains why binomial counts arise from Bernoulli sums and why Poisson rates add.

### Modelling judgment

A discrete model should respect support and mechanism.

Counts with an upper bound may be binomial; unbounded event counts may be Poisson-like; waiting numbers until success may be geometric.

Simply seeing integer data is not enough to select a distribution.

### Empirical versus theoretical distributions

Observed relative frequencies estimate PMF values but are noisy.

A value not observed in a finite sample may still have positive probability.

Conversely, an observed rare value does not invalidate the model merely because its theoretical probability is small.

The right question is whether the whole distributional pattern is compatible with the scientific mechanism and sampling design.
  $mat_pre_v2_discrete_random_variable_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_discrete_random_variable_1000$
For **discrete random variable**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_discrete_random_variable_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_discrete_random_variable_1100$
## Characteristic functions, entropy and convergence of discrete laws

For any random variable, the characteristic function

$$
\varphi_X(t)=E(e^{itX})
$$

exists because $|e^{itX}|=1$.

For discrete $X$,

$$
\varphi_X(t)
=
\sum_xe^{itx}p(x).
$$

Characteristic functions uniquely determine distributions and multiply under independence:

$$
\varphi_{X+Y}(t)=\varphi_X(t)\varphi_Y(t).
$$

This remains useful even when an MGF does not exist.

### Entropy

For a discrete PMF,

$$
H(X)
=
-\sum_xp(x)\log p(x)
$$

measures uncertainty on an information scale.

Among distributions on a fixed finite support, the uniform distribution maximizes entropy.

Among nonnegative integer distributions with a fixed mean, geometric-type maximum-entropy results arise under appropriate constraints.

Entropy is not variance: two distributions can have similar variance but different informational uncertainty.

### Modes of convergence

A sequence of discrete distributions can converge in distribution even when point masses shift.

For integer-valued variables, convergence of PMFs at every integer under suitable conditions can establish distributional convergence.

The Poisson approximation to binomial is a canonical example.

### Compound distributions

If

$$
S=\sum_{i=1}^N X_i
$$

where the count $N$ is itself random, the law is compound.

Compound Poisson models describe aggregate insurance claims and clustered event counts.

PGFs are especially effective:

$$
G_S(s)=G_N(G_X(s)).
$$

This demonstrates how elementary discrete random-variable algebra scales into actuarial and stochastic-process modelling.
  $mat_pre_v2_discrete_random_variable_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable';


-- ---------------------------------------------------------------
-- continuous-random-variable
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Continuous distributions: density is not probability',
  $mat_pre_v2_continuous_random_variable_100$
A continuous random variable may admit a probability density function $f_X$ satisfying

$$
f_X(x)\ge0
$$

and

$$
\int_{-\infty}^{\infty}f_X(x)\,dx=1.
$$

Probabilities are areas:

$$
P(a<X\le b)=\int_a^bf_X(x)\,dx.
$$

The CDF is

$$
F_X(x)=\int_{-\infty}^xf_X(t)\,dt.
$$

Where differentiable,

$$
f_X(x)=F_X'(x).
$$

For any single point,

$$
P(X=x)=0.
$$

A density value can exceed one; density has units of inverse measurement units. Only integrated area is probability.

## Visual intuition

![Continuous Random Variable](/academic/random-variables-distributions/continuous-random-variable.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_continuous_random_variable_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Why point probabilities vanish and endpoints do not matter',
  $mat_pre_v2_continuous_random_variable_200$
For a continuous law with density,

$$
P(X=x)
=
\int_x^xf_X(t)\,dt
=
0.
$$

Therefore

$$
P(a<X<b)
=
P(a\le X\le b)
=
P(a<X\le b),
$$

because adding or removing finitely many endpoints changes probability by zero.

This property is specific to atom-free continuous distributions. Mixed distributions can contain both a continuous density and point masses.
  $mat_pre_v2_continuous_random_variable_200$,
  200,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Transformation of variables and the Jacobian',
  $mat_pre_v2_continuous_random_variable_300$
Let $Y=g(X)$ where $g$ is differentiable and one-to-one with inverse $x=g^{-1}(y)$.

Probability conservation gives

$$
f_Y(y)\,dy
\approx
f_X(x)\,dx.
$$

Hence

$$
f_Y(y)
=
f_X(g^{-1}(y))
\left|
\frac{d}{dy}g^{-1}(y)
\right|.
$$

The absolute derivative is the one-dimensional Jacobian.

If $g$ is many-to-one, sum contributions over all inverse branches:

$$
f_Y(y)
=
\sum_{x:g(x)=y}
f_X(x)
\left|
\frac{dx}{dy}
\right|.
$$

This method underlies transformations such as normal-to-chi-square and uniform-to-exponential simulation.
  $mat_pre_v2_continuous_random_variable_300$,
  300,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Density, survival, hazard and likelihood',
  $mat_pre_v2_continuous_random_variable_400$
For continuous nonnegative $T$, survival function is

$$
S(t)=P(T>t)=1-F(t).
$$

Hazard is

$$
h(t)=\frac{f(t)}{S(t)},
$$

the instantaneous event rate among those surviving to $t$.

The same density also enters likelihood. If $X_i$ are iid observations from density $f(x;\theta)$,

$$
L(\theta)
=
\prod_i f(x_i;\theta).
$$

Although $f(x_i;\theta)$ is not a point probability, its dependence on $\theta$ provides relative evidence about parameter values.
  $mat_pre_v2_continuous_random_variable_400$,
  400,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Normalize a density and derive its CDF',
  $mat_pre_v2_continuous_random_variable_500$
Suppose

$$
f(x)=cx,\qquad 0<x<2.
$$

Normalization requires

$$
\int_0^2cx\,dx
=
2c
=
1,
$$

so

$$
c=\frac12.
$$

For $0<x<2$,

$$
F(x)
=
\int_0^x\frac12t\,dt
=
\frac{x^2}{4}.
$$

Then

$$
P(1<X<1.5)
=
F(1.5)-F(1)
=
\frac{2.25-1}{4}
=
0.3125.
$$
  $mat_pre_v2_continuous_random_variable_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python numerical integration and inverse-CDF simulation',
  $mat_pre_v2_continuous_random_variable_600$
## R

```r
f <- function(x) .5*x

integrate(f,0,2)

# inverse CDF: F(x)=x^2/4 => x=2*sqrt(u)
set.seed(11)
u <- runif(1e5)
x <- 2*sqrt(u)

mean(x)
```

## Python

```python
import numpy as np
from scipy.integrate import quad

f=lambda x:.5*x
quad(f,0,2)

rng=np.random.default_rng(11)
u=rng.random(100000)
x=2*np.sqrt(u)

x.mean()
```

Inverse-transform simulation converts uniform probability scale into the target CDF.
  $mat_pre_v2_continuous_random_variable_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Continuous random-variable mastery',
  $mat_pre_v2_continuous_random_variable_700$
### 1. Can a PDF exceed one?

Yes; only its total integral must equal one.

### 2. What is $P(X=x)$ for a continuous density?

Zero.

### 3. Why is the Jacobian needed?

Transformations stretch or compress intervals, so density must compensate to preserve probability.

### 4. What is the relationship between density and CDF?

The CDF integrates the density; the density differentiates the CDF where differentiable.
  $mat_pre_v2_continuous_random_variable_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Continuous distributions need not have smooth densities—and not every continuous CDF has an ordinary PDF',
  $mat_pre_v2_continuous_random_variable_800$
Many elementary examples have smooth densities, but continuity of a distribution is not synonymous with a nice differentiable PDF.

A distribution can be continuous while its density is discontinuous. More subtly, there exist singular continuous distributions, such as the Cantor distribution, whose CDF is continuous but which has no ordinary density with respect to Lebesgue measure.

At the applied level, this warns against defining "continuous variable" merely as "has a bell-shaped smooth curve."

A mixed distribution can also contain a point mass at zero plus a continuous positive component. Healthcare costs, rainfall and semicontinuous biomarkers often have this structure. A single ordinary density on the real line then fails to represent the atom at zero.
  $mat_pre_v2_continuous_random_variable_800$,
  800,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_continuous_random_variable_900$
## Continuous probability is about probability density over regions

The most important conceptual distinction is:

> density at a point is not probability at a point.

Probability requires integration.

### CDF as the fundamental distribution object

Every real-valued random variable has a CDF, whether discrete, continuous or mixed.

A PDF is an additional representation available when the distribution is absolutely continuous.

This hierarchy prevents the common error of assuming every continuous-looking phenomenon must possess a simple differentiable density.

### Change of variables

When a transformation stretches the measurement axis, density must shrink correspondingly so total probability is preserved.

The Jacobian is the local scale correction.

This idea generalizes to multivariate transformations, polar coordinates and likelihood reparameterization.

### Hazard representation

For time-to-event variables, the density can be represented through survival and hazard:

$$
f(t)=h(t)S(t).
$$

The cumulative hazard

$$
H(t)=\int_0^th(u)\,du
$$

gives

$$
S(t)=e^{-H(t)}.
$$

This links elementary continuous distributions to survival analysis.

### Quantiles

For continuous strictly increasing CDF $F$,

$$
Q(p)=F^{-1}(p).
$$

Quantile transformations allow simulation:

$$
U\sim Uniform(0,1)
\quad\Rightarrow\quad
F^{-1}(U)\sim F.
$$

### Likelihood

A density evaluated at observed data is not the probability of observing that exact value, but likelihood compares how density changes with model parameters.

That distinction is essential in continuous-data inference.
  $mat_pre_v2_continuous_random_variable_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_continuous_random_variable_1000$
For **continuous random variable**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_continuous_random_variable_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_continuous_random_variable_1100$
## Multivariate transformations and measure-preserving probability

For a one-to-one differentiable map

$$
Y=g(X)
$$

between $p$-dimensional vectors, densities transform as

$$
f_Y(y)
=
f_X(g^{-1}(y))
\left|
\det
\frac{\partial g^{-1}(y)}{\partial y^\top}
\right|.
$$

The determinant is the local volume-scaling factor.

### Polar-coordinate example

For standard bivariate normal $(X,Y)$,

$$
f(x,y)=\frac1{2\pi}e^{-(x^2+y^2)/2}.
$$

Set

$$
x=r\cos\theta,
\qquad
y=r\sin\theta.
$$

The Jacobian determinant is $r$.

Thus the joint density of radius and angle is proportional to

$$
re^{-r^2/2},
$$

which gives

$$
R^2=X^2+Y^2\sim\chi^2_2.
$$

This transformation underlies Gaussian geometry and chi-square theory.

### Probability integral transform

If $F$ is continuous,

$$
U=F(X)\sim Uniform(0,1).
$$

Conversely,

$$
X=F^{-1}(U)
$$

has CDF $F$.

This result powers simulation, probability plots and copula modelling.

### Copulas

For continuous multivariate distributions, Sklar's theorem separates marginal CDFs from dependence structure:

$$
F(x_1,\ldots,x_p)
=
C(F_1(x_1),\ldots,F_p(x_p)).
$$

Thus continuous random-variable theory naturally leads from univariate densities to flexible multivariate dependence modelling.
  $mat_pre_v2_continuous_random_variable_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable';


-- ---------------------------------------------------------------
-- expected-value
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Expectation as probability-weighted averaging',
  $mat_pre_v2_expected_value_100$
For discrete $X$,

$$
E(X)=\sum_xxp_X(x).
$$

For continuous $X$ with density,

$$
E(X)=\int_{-\infty}^{\infty}xf_X(x)\,dx,
$$

when the integral is absolutely well-defined.

More generally,

$$
E[g(X)]
=
\sum_xg(x)p_X(x)
$$

or

$$
E[g(X)]
=
\int g(x)f_X(x)\,dx.
$$

Expectation is a property of the distribution, not necessarily a value the variable can actually take.

## Visual intuition

![Expected Value](/academic/random-variables-distributions/expected-value.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_expected_value_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Linearity of expectation without independence',
  $mat_pre_v2_expected_value_200$
For integrable $X,Y$ and constants $a,b$,

$$
E(aX+bY)
=
aE(X)+bE(Y).
$$

In the discrete joint case,

$$
E(X+Y)
=
\sum_{x,y}(x+y)p(x,y)
$$

$$
=
\sum_xx\sum_yp(x,y)
+
\sum_yy\sum_xp(x,y)
=
E(X)+E(Y).
$$

No factorization of $p(x,y)$ was used.

This is why expected counts can often be calculated by indicator variables even under dependence.
  $mat_pre_v2_expected_value_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Jensen''s inequality and convexity',
  $mat_pre_v2_expected_value_300$
If $\phi$ is convex and $X$ is integrable under suitable conditions,

$$
\phi(E(X))
\le
E[\phi(X)].
$$

For strictly convex $\phi$, equality typically requires $X$ to be constant almost surely.

Choosing

$$
\phi(x)=x^2
$$

gives

$$
[E(X)]^2\le E(X^2),
$$

equivalent to nonnegative variance.

Choosing $\phi(x)=e^x$ underlies exponential concentration arguments and moment-generating-function bounds.

Jensen's inequality formalizes why nonlinear transformation and averaging generally do not commute.
  $mat_pre_v2_expected_value_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Conditional expectation and the tower property',
  $mat_pre_v2_expected_value_400$
Conditional expectation

$$
E(X\mid Y)
$$

is itself a random variable—a function of $Y$.

The law of iterated expectations states

$$
E[E(X\mid Y)]
=
E(X).
$$

Conditional expectation also acts as an $L^2$ projection: among functions of $Y$, it minimizes mean squared prediction error for $X$.

The law of total variance follows from this projection structure:

$$
\operatorname{Var}(X)
=
E[\operatorname{Var}(X\mid Y)]
+
\operatorname{Var}(E[X\mid Y]).
$$
  $mat_pre_v2_expected_value_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Expectation need not exist',
  $mat_pre_v2_expected_value_500$
For a standard Cauchy variable,

$$
f(x)=\frac{1}{\pi(1+x^2)},
$$

the positive and negative parts of the integral for $E(X)$ are both infinite.

A symmetric principal-value calculation may appear to give zero, but the Lebesgue expectation is undefined.

Therefore symmetry alone does not guarantee a finite mean.

Similarly, sample averages can behave erratically when population expectations do not exist.
  $mat_pre_v2_expected_value_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked expectation using LOTUS and indicators',
  $mat_pre_v2_expected_value_600$
Let $X$ have PMF

$$
P(X=0)=0.2,\quad P(X=1)=0.5,\quad P(X=3)=0.3.
$$

Then

$$
E(X)=0(0.2)+1(0.5)+3(0.3)=1.4.
$$

To find

$$
E[(X-1)^2],
$$

LOTUS gives

$$
(0-1)^2(0.2)
+
(1-1)^2(0.5)
+
(3-1)^2(0.3)
=
0.2+0+1.2
=
1.4.
$$

For an indicator

$$
I=I(X\ge1),
$$

$$
E(I)=P(X\ge1)=0.8.
$$

This illustrates three distinct but unified expectations: the mean of the variable, the mean of a nonlinear transform, and an event probability expressed as an indicator expectation.
  $mat_pre_v2_expected_value_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python Monte Carlo expectation and indicator tricks',
  $mat_pre_v2_expected_value_700$
## R

```r
set.seed(12)
x <- rexp(1e6, rate=2)

mean(x)          # should approach 1/2
mean(x > 1)      # indicator expectation estimates P(X>1)
```

## Python

```python
import numpy as np
rng=np.random.default_rng(12)

x=rng.exponential(scale=.5,size=1_000_000)

x.mean()
np.mean(x>1)
```

Monte Carlo estimates expectation by sample averaging when the law of large numbers applies.
  $mat_pre_v2_expected_value_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Expectation mastery',
  $mat_pre_v2_expected_value_800$
### 1. Is independence required for linearity?

No.

### 2. What does $E(I_A)$ equal?

$P(A)$.

### 3. State Jensen's inequality.

For convex $\phi$, $\phi(E X)\le E[\phi(X)]$.

### 4. State the tower property.

$$
E[E(X\mid Y)]=E(X).
$$

### 5. Can an expectation be undefined?

Yes, when integrability fails.
  $mat_pre_v2_expected_value_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_expected_value_900$
## Expectation is the central averaging operator of probability

Expectation behaves like integration with respect to a probability measure.

This viewpoint unifies discrete sums and continuous integrals.

### Linearity is fundamental

Because integration is linear,

$$
E(aX+bY+c)=aE(X)+bE(Y)+c
$$

without independence.

This simple result powers expected-count calculations, unbiasedness proofs and random-sum arguments.

### Indicators

For event $A$,

$$
E(I_A)=P(A).
$$

If $N$ counts how many of $n$ events occur,

$$
N=\sum_iI_i,
$$

then

$$
E(N)=\sum_iP(A_i)
$$

even if the events are dependent.

This often makes difficult counting expectations trivial.

### Nonlinear functions

In general,

$$
E[g(X)]\ne g(E[X]).
$$

Jensen's inequality tells the direction when $g$ is convex or concave.

This matters in risk, economics, transformations and back-transforming regression predictions.

### Conditional expectation

Conditional expectation is both a probabilistic average and the optimal squared-error predictor given information.

This makes it the mathematical foundation of regression:

$$
m(X)=E(Y\mid X)
$$

is the population regression function.

### Existence matters

A formal integral can fail to define an expectation.

The Cauchy example teaches that probability distributions need not possess finite means or variances.

Any theorem using moments should therefore state moment assumptions explicitly.
  $mat_pre_v2_expected_value_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_expected_value_1000$
For **expected value**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_expected_value_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_expected_value_1100$
## Tonelli, Fubini and interchanging expectation with sums/integrals

Many statistical derivations casually swap expectations, integrals and infinite sums.

The legitimacy of those operations depends on analysis.

### Tonelli's theorem

For nonnegative measurable $g$,

$$
E\left[
\sum_i g_i
\right]
=
\sum_iE(g_i)
$$

even if the value is infinite.

### Fubini's theorem

For integrable functions, absolute integrability allows order of integration to be exchanged.

These theorems justify many probabilistic calculations involving joint densities and stochastic processes.

### Tail-sum formula

For nonnegative integer-valued $X$,

$$
E(X)
=
\sum_{k=1}^{\infty}P(X\ge k).
$$

For nonnegative continuous $X$,

$$
E(X)
=
\int_0^\infty P(X>t)\,dt.
$$

This survival representation is powerful in reliability and survival analysis.

### Wald's equation

Under suitable independence and integrability conditions, if $N$ is a stopping/count variable and $X_i$ are iid,

$$
E\left[
\sum_{i=1}^N X_i
\right]
=
E(N)E(X_1).
$$

The conditions matter; arbitrary data-dependent stopping can violate naive interchange arguments.

### Expected utility and decision theory

If utility $u$ is concave,

$$
u(E X)\ge E[u(X)]
$$

by Jensen.

This mathematical inequality formalizes risk aversion: variability can reduce expected utility even when the mean is unchanged.

Expectation is therefore not only a descriptive average; it is the core integration operator underlying prediction, likelihood, risk and decision theory.
  $mat_pre_v2_expected_value_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'expected-value';


-- ---------------------------------------------------------------
-- variance-random-variable
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Variance and covariance of random variables',
  $mat_pre_v2_variance_random_variable_100$
For square-integrable $X$,

$$
\operatorname{Var}(X)
=
E[(X-E X)^2].
$$

For $X,Y$,

$$
\operatorname{Cov}(X,Y)
=
E[(X-E X)(Y-E Y)].
$$

Covariance carries joint linear dependence information. Its units are product units, so correlation standardizes it.

The variance identity

$$
\operatorname{Var}(X)=E(X^2)-E(X)^2
$$

requires a finite second moment.

## Visual intuition

![Variance Random Variable](/academic/random-variables-distributions/variance-random-variable.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_variance_random_variable_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Variance of linear combinations',
  $mat_pre_v2_variance_random_variable_200$
For constants $a_i$,

$$
\operatorname{Var}\left(\sum_i a_iX_i\right)
=
\sum_i a_i^2\operatorname{Var}(X_i)
+
2\sum_{i<j}a_ia_j\operatorname{Cov}(X_i,X_j).
$$

In matrix notation, if $a$ is a coefficient vector and covariance matrix is $\Sigma$,

$$
\operatorname{Var}(a^\top X)=a^\top\Sigma a.
$$

For independent variables covariance terms vanish, so variances add.

For iid $X_i$ with variance $\sigma^2$,

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n}.
$$

This is the source of the $1/\sqrt n$ standard-error rate.
  $mat_pre_v2_variance_random_variable_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Law of total variance',
  $mat_pre_v2_variance_random_variable_300$
Write

$$
X-E(X)
=
[X-E(X\mid Y)]
+
[E(X\mid Y)-E(X)].
$$

Square and take expectation.

The cross term is zero because

$$
E[X-E(X\mid Y)\mid Y]=0.
$$

Therefore

$$
\operatorname{Var}(X)
=
E[\operatorname{Var}(X\mid Y)]
+
\operatorname{Var}(E[X\mid Y]).
$$

Interpretation:

- first term = average within-group uncertainty;
- second term = between-group variation in conditional means.

This decomposition is the probability analogue of ANOVA.
  $mat_pre_v2_variance_random_variable_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Covariance matrices and positive semidefiniteness',
  $mat_pre_v2_variance_random_variable_400$
For random vector $X$,

$$
\Sigma
=
E[(X-\mu)(X-\mu)^\top].
$$

For any $a$,

$$
a^\top\Sigma a
=
E[(a^\top(X-\mu))^2]\ge0.
$$

Thus $\Sigma$ is positive semidefinite.

Zero eigenvalues correspond to exact linear combinations with zero variance, hence deterministic linear constraints.

Covariance geometry is foundational in multivariate normal theory, principal components, generalized least squares and random-effects models.
  $mat_pre_v2_variance_random_variable_400$,
  400,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'Independence, covariance and infinite variance',
  $mat_pre_v2_variance_random_variable_500$
Uncorrelated variables need not be independent.

Also, covariance may be undefined if second moments do not exist.

For Cauchy variables, variance is infinite/undefined, so standard variance algebra cannot be invoked casually.

A finite sample will still produce a numerical variance, but that statistic does not estimate a finite population variance.
  $mat_pre_v2_variance_random_variable_500$,
  500,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked law-of-total-variance decomposition',
  $mat_pre_v2_variance_random_variable_600$
Suppose group indicator $G$ equals 0 with probability 0.6 and 1 with probability 0.4.

Conditional means are

$$
E(X\mid G=0)=0,
\qquad
E(X\mid G=1)=3.
$$

Conditional variances are

$$
\operatorname{Var}(X\mid G=0)=1,
\qquad
\operatorname{Var}(X\mid G=1)=4.
$$

Average within-group variance is

$$
E[\operatorname{Var}(X\mid G)]
=
0.6(1)+0.4(4)
=
2.2.
$$

The conditional-mean random variable takes values 0 and 3. Its mean is

$$
1.2,
$$

and variance is

$$
0.6(0-1.2)^2+0.4(3-1.2)^2
=
2.16.
$$

Therefore

$$
\operatorname{Var}(X)
=
2.2+2.16
=
4.36.
$$

Total variability is the sum of average within-group variation and between-group mean variation.
  $mat_pre_v2_variance_random_variable_600$,
  600,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R/Python verify total variance by simulation',
  $mat_pre_v2_variance_random_variable_700$
## R

```r
set.seed(13)
n <- 1e6

G <- rbinom(n,1,.4)
X <- rnorm(n, mean=3*G, sd=ifelse(G==1,2,1))

var(X)

within <- mean(c(
  var(X[G==0]),
  var(X[G==1])
)) # illustrative only; use probability weights below

p <- mean(G)
weighted_within <- (1-p)*var(X[G==0]) + p*var(X[G==1])
between <- var(ifelse(G==1, mean(X[G==1]), mean(X[G==0])))

weighted_within + between
```

## Python

```python
import numpy as np
rng=np.random.default_rng(13)

n=1_000_000
G=rng.binomial(1,.4,n)
X=rng.normal(3*G,np.where(G==1,2,1))

p=G.mean()
within=(1-p)*X[G==0].var() + p*X[G==1].var()
means=np.where(G==1,X[G==1].mean(),X[G==0].mean())
between=means.var()

X.var(),within+between
```
  $mat_pre_v2_variance_random_variable_700$,
  700,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Random-variable variance mastery',
  $mat_pre_v2_variance_random_variable_800$
### 1. Variance of $aX+b$?

$$
a^2\operatorname{Var}(X).
$$

### 2. Variance of sum of independent variables?

Sum of variances.

### 3. State total variance.

$$
\operatorname{Var}(X)=E[\operatorname{Var}(X|Y)]+\operatorname{Var}(E[X|Y]).
$$

### 4. Why is a covariance matrix PSD?

Every quadratic form equals a variance.
  $mat_pre_v2_variance_random_variable_800$,
  800,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_variance_random_variable_900$
## Variance extends expectation into uncertainty geometry

Variance is expectation applied to a squared centered variable.

Covariance extends the same idea to paired deviations.

### Bilinearity

Covariance satisfies

$$
\operatorname{Cov}(aX+bY,Z)
=
a\operatorname{Cov}(X,Z)+b\operatorname{Cov}(Y,Z).
$$

This makes variance of linear combinations systematic rather than a collection of formulas.

### Averages

For iid observations,

$$
\operatorname{Var}(\bar X)=\sigma^2/n.
$$

The $1/n$ variance rate and $1/\sqrt n$ standard-error rate appear throughout asymptotic statistics.

### Dependence

If observations are positively correlated, averaging may reduce variance much more slowly.

For equal pairwise correlation $\rho$,

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n}[1+(n-1)\rho].
$$

When $\rho>0$, effective information can be far smaller than row count suggests.

### Total variance

The law

$$
\operatorname{Var}(X)
=
E[\operatorname{Var}(X\mid Z)]
+
\operatorname{Var}(E[X\mid Z])
$$

separates within-stratum noise from between-stratum heterogeneity.

It reappears in random-effects models, ANOVA and predictive uncertainty decompositions.

### Multivariate extension

Covariance matrices must be positive semidefinite because every linear combination must have nonnegative variance.

Eigenvectors/eigenvalues reveal principal directions of variability.

This is the bridge from elementary variance to multivariate statistics.
  $mat_pre_v2_variance_random_variable_900$,
  900,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_variance_random_variable_1000$
For **variance random variable**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_variance_random_variable_1000$,
  1000,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_variance_random_variable_1100$
## Conditional covariance, variance decomposition and random-effects structure

The scalar total-variance identity generalizes to covariance matrices.

For random vector $X$ and conditioning variable $Z$,

$$
\operatorname{Cov}(X)
=
E[\operatorname{Cov}(X\mid Z)]
+
\operatorname{Cov}(E[X\mid Z]).
$$

This separates average within-stratum covariance from covariance generated by changing conditional means.

### Random-intercept example

Suppose

$$
Y_{ij}=\mu+B_j+\varepsilon_{ij},
$$

with

$$
\operatorname{Var}(B_j)=\tau^2,
\qquad
\operatorname{Var}(\varepsilon_{ij})=\sigma^2.
$$

Then

$$
\operatorname{Var}(Y_{ij})=\tau^2+\sigma^2.
$$

Two observations in the same cluster satisfy

$$
\operatorname{Cov}(Y_{ij},Y_{ik})=\tau^2.
$$

The intraclass correlation is

$$
\rho=
\frac{\tau^2}{\tau^2+\sigma^2}.
$$

Thus covariance structure can be generated by latent shared effects.

### Portfolio/linear-combination optimization

For weights $w$,

$$
\operatorname{Var}(w^\top X)=w^\top\Sigma w.
$$

Minimizing this subject to linear constraints is a quadratic optimization problem. The same mathematics appears in portfolio theory, best linear unbiased estimation and generalized least squares.

### Positive definiteness and estimation

A sample covariance matrix can become singular when dimension exceeds sample size or predictors are exactly dependent.

Regularized covariance estimators shrink eigenvalues to stabilize high-dimensional inference.

This extends elementary variance into modern multivariate statistics.
  $mat_pre_v2_variance_random_variable_1100$,
  1100,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'variance-random-variable';


-- ---------------------------------------------------------------
-- bernoulli-distribution
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Bernoulli distribution: definition, support and parameterization',
  $mat_pre_v2_bernoulli_distribution_100$
Bernoulli distribution is defined on support $\{0,1\}$ with

$$
P(X=x)=p^x(1-p)^{1-x},
\qquad x\in\{0,1\}.
$$

Its mean is

$$
E(X)=$p$,
$$

and variance is

$$
\operatorname{Var}(X)=$p(1-p)$.
$$

Parameterization matters. Different textbooks/software can use rate versus scale or alternative symbols. A professional analysis states the exact PMF/PDF rather than relying only on the distribution name.

The support is part of the model: assigning a Bernoulli distribution law to data outside its support is structurally incoherent.

## Visual intuition

![Bernoulli Distribution](/academic/random-variables-distributions/bernoulli-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_bernoulli_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving moments and core properties of the Bernoulli distribution',
  $mat_pre_v2_bernoulli_distribution_200$
Because $X^2=X$ for binary indicators,

$$
E(X)=p
$$

and

$$
\operatorname{Var}(X)
=
E(X^2)-E(X)^2
=
p-p^2
=
p(1-p).
$$

The MGF is

$$
M_X(t)
=
(1-p)+pe^t.
$$

Every event indicator $I_A$ is Bernoulli with parameter $P(A)$, making Bernoulli variables the algebraic atoms of counting problems.
  $mat_pre_v2_bernoulli_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Advanced structure and connections for the Bernoulli distribution',
  $mat_pre_v2_bernoulli_distribution_300$
The Bernoulli belongs to the one-parameter exponential family. Write

$$
\eta=\log\frac{p}{1-p}.
$$

Then

$$
P(X=x)
=
\exp\{x\eta-\log(1+e^\eta)\}.
$$

This is the foundation of logistic regression. Independent Bernoulli variables with common $p$ sum to a binomial variable. Independent non-identical Bernoulli variables produce a Poisson-binomial distribution.
  $mat_pre_v2_bernoulli_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'When the Bernoulli distribution model is inappropriate',
  $mat_pre_v2_bernoulli_distribution_400$
A Bernoulli model does not imply repeated binary observations are independent. Repeated measures on the same subject, clustered outcomes or contagion can create dependence even though each marginal outcome is binary.
  $mat_pre_v2_bernoulli_distribution_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Bernoulli distribution probability calculation',
  $mat_pre_v2_bernoulli_distribution_500$
A good distribution calculation begins by identifying the support and parameterization, then translating the scientific event into a probability statement.

For the Bernoulli distribution, verify the chosen formula integrates or sums to one, calculate the requested probability using the CDF/PMF/PDF as appropriate, and then check whether the numerical answer is consistent with the mean $p$ and variance $p(1-p)$.

The key exam habit is to write the event first and only then substitute into a formula. This prevents common errors involving complements, tails, discrete versus continuous endpoints, and rate-versus-scale conventions.
  $mat_pre_v2_bernoulli_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: Bernoulli distribution',
  $mat_pre_v2_bernoulli_distribution_600$
## R

```r
p <- .3
dbinom(0:1,1,p)
rbinom(100000,1,p)

```

## Python

```python
import numpy as np
from scipy.stats import bernoulli
p=.3
bernoulli.pmf([0,1],p)
bernoulli.rvs(p,size=100000)

```

Use simulation to verify analytic moments and probabilities. Monte Carlo discrepancy should shrink at roughly the expected $1/\sqrt n$ scale when variance is finite.
  $mat_pre_v2_bernoulli_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Bernoulli distribution mastery checklist',
  $mat_pre_v2_bernoulli_distribution_700$
1. State the support exactly.
2. State the parameterization exactly.
3. Derive or verify the mean and variance.
4. Identify at least one limiting, additive, memoryless or exponential-family property where relevant.
5. Explain a real setting where the model fails.
6. Use a simulation to check one theoretical probability.
  $mat_pre_v2_bernoulli_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_bernoulli_distribution_800$
## Bernoulli variables are the atomic building blocks of binary-data statistics

A Bernoulli variable records whether an event occurs.

Because

$$
X\in\{0,1\},
$$

powers collapse:

$$
X^k=X
$$

for any positive integer $k$.

This makes moment calculations exceptionally simple.

### Indicator calculus

Every event can be represented as Bernoulli indicator.

Counting problems become sums of Bernoulli variables.

This representation is foundational for binomial models, sample proportions, survey indicators and causal treatment assignment.

### Variance and information

Variance

$$
p(1-p)
$$

is largest at $p=0.5$ and shrinks near the boundaries.

Binary observations therefore carry the greatest local variance/information when event probability is uncertain near one half.

### Likelihood and logit

For one observation,

$$
L(p)=p^x(1-p)^{1-x}.
$$

For independent observations, log-likelihood adds.

Reparameterizing with log-odds produces the canonical Bernoulli exponential-family representation and logistic regression.

### Dependence

Binary does not mean iid.

Repeated infections, family outcomes or classroom responses can be correlated.

Marginal Bernoulli distributions can coexist with complex joint dependence, changing the variance of totals and proportions.
  $mat_pre_v2_bernoulli_distribution_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_bernoulli_distribution_900$
For **bernoulli distribution**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_bernoulli_distribution_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_bernoulli_distribution_1000$
## Likelihood, Fisher information and the geometry of binary uncertainty

For iid Bernoulli observations $X_1,\ldots,X_n$,

$$
\ell(p)
=
\sum_i[
X_i\log p+(1-X_i)\log(1-p)
].
$$

Differentiate:

$$
\ell'(p)
=
\frac{\sum X_i}{p}
-
\frac{n-\sum X_i}{1-p}.
$$

Setting this to zero yields

$$
\hat p=\bar X.
$$

The second derivative gives Fisher information per observation

$$
I(p)
=
\frac{1}{p(1-p)}.
$$

For $n$ observations,

$$
I_n(p)=\frac{n}{p(1-p)}.
$$

The asymptotic variance of the MLE is therefore

$$
I_n(p)^{-1}
=
\frac{p(1-p)}{n},
$$

matching the exact variance of $\hat p$.

### Boundary behavior

When $p$ is near zero or one, the logit parameter

$$
\eta=\log[p/(1-p)]
$$

moves toward $\mp\infty$.

This explains numerical issues such as separation in logistic regression.

### Bayesian conjugacy

With

$$
p\sim Beta(a,b),
$$

Bernoulli data yield a beta posterior:

$$
p\mid x
\sim
Beta(a+\sum x_i,b+n-\sum x_i).
$$

This is one of the simplest examples where frequentist likelihood and Bayesian updating can be compared exactly.
  $mat_pre_v2_bernoulli_distribution_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution';


-- ---------------------------------------------------------------
-- binomial-distribution
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Binomial distribution: definition, support and parameterization',
  $mat_pre_v2_binomial_distribution_100$
Binomial distribution is defined on support $\{0,1,\ldots,n\}$ with

$$
P(X=x)
=
\binom nxp^x(1-p)^{n-x}.
$$

Its mean is

$$
E(X)=$np$,
$$

and variance is

$$
\operatorname{Var}(X)=$np(1-p)$.
$$

Parameterization matters. Different textbooks/software can use rate versus scale or alternative symbols. A professional analysis states the exact PMF/PDF rather than relying only on the distribution name.

The support is part of the model: assigning a Binomial distribution law to data outside its support is structurally incoherent.

## Visual intuition

![Binomial Distribution](/academic/random-variables-distributions/binomial-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_binomial_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving moments and core properties of the Binomial distribution',
  $mat_pre_v2_binomial_distribution_200$
Let $X=\sum_{i=1}^nI_i$ with iid Bernoulli$(p)$ indicators.

For exactly $x$ successes, any specified sequence has probability

$$
p^x(1-p)^{n-x}.
$$

There are

$$
\binom nx
$$

ways to choose the success positions, yielding the PMF.

Linearity gives $E(X)=np$. Independence gives

$$
\operatorname{Var}(X)=np(1-p).
$$

The MGF is

$$
[(1-p)+pe^t]^n.
$$
  $mat_pre_v2_binomial_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Advanced structure and connections for the Binomial distribution',
  $mat_pre_v2_binomial_distribution_300$
For large $n$, standardized binomial counts are approximately normal by the CLT:

$$
\frac{X-np}{\sqrt{np(1-p)}}\approx N(0,1).
$$

When $n$ is large, $p$ small and $\lambda=np$ moderate, the binomial approaches Poisson$(\lambda)$.

Binomial likelihood leads to canonical inference for proportions and is the grouped-data form of Bernoulli likelihood.
  $mat_pre_v2_binomial_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'When the Binomial distribution model is inappropriate',
  $mat_pre_v2_binomial_distribution_400$
The binomial requires a fixed number of trials, common success probability and suitable independence. Clustered or heterogeneous probabilities often create overdispersion relative to $np(1-p)$. Beta-binomial or mixed models may be more appropriate.
  $mat_pre_v2_binomial_distribution_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Binomial distribution probability calculation',
  $mat_pre_v2_binomial_distribution_500$
A good distribution calculation begins by identifying the support and parameterization, then translating the scientific event into a probability statement.

For the Binomial distribution, verify the chosen formula integrates or sums to one, calculate the requested probability using the CDF/PMF/PDF as appropriate, and then check whether the numerical answer is consistent with the mean $np$ and variance $np(1-p)$.

The key exam habit is to write the event first and only then substitute into a formula. This prevents common errors involving complements, tails, discrete versus continuous endpoints, and rate-versus-scale conventions.
  $mat_pre_v2_binomial_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: Binomial distribution',
  $mat_pre_v2_binomial_distribution_600$
## R

```r
n <- 20; p <- .3
dbinom(0:n,n,p)
pbinom(5,n,p)
rbinom(100000,n,p)

```

## Python

```python
import numpy as np
from scipy.stats import binom
n=20; p=.3
binom.pmf(np.arange(n+1),n,p)
binom.cdf(5,n,p)
binom.rvs(n,p,size=100000)

```

Use simulation to verify analytic moments and probabilities. Monte Carlo discrepancy should shrink at roughly the expected $1/\sqrt n$ scale when variance is finite.
  $mat_pre_v2_binomial_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Binomial distribution mastery checklist',
  $mat_pre_v2_binomial_distribution_700$
1. State the support exactly.
2. State the parameterization exactly.
3. Derive or verify the mean and variance.
4. Identify at least one limiting, additive, memoryless or exponential-family property where relevant.
5. Explain a real setting where the model fails.
6. Use a simulation to check one theoretical probability.
  $mat_pre_v2_binomial_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_binomial_distribution_800$
## The binomial is a model of repeated exchangeable Bernoulli success counts

The combinatorial coefficient

$$
\binom nx
$$

counts how many success/failure sequences produce $x$ successes.

This derivation reveals every assumption: fixed $n$, binary trials, common $p$ and independence.

### Mean and variance

Writing the count as a sum of indicators makes moments immediate.

The same representation makes the CLT and normal approximation natural.

### Likelihood

For observed count $x$,

$$
L(p)\propto p^x(1-p)^{n-x}.
$$

Differentiating log-likelihood gives

$$
\hat p=x/n.
$$

The binomial therefore supports classical proportion estimation, score tests and likelihood intervals.

### Approximations

Normal approximation works when both expected successes and failures contain adequate information.

Poisson approximation works for rare events with large $n$ and moderate $np$.

Neither approximation should be chosen by a memorized rule alone; compare the probability region of interest.

### Overdispersion

If success probabilities vary across individuals or trials are positively correlated, observed variance can exceed $np(1-p)$.

Beta-binomial and random-effects models explicitly represent such heterogeneity.

### Underdispersion

Negative dependence or constrained sampling can produce less variability than the binomial.

Thus the binomial is a mechanism model, not merely "the distribution for counts between zero and n."
  $mat_pre_v2_binomial_distribution_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_binomial_distribution_900$
For **binomial distribution**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_binomial_distribution_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_binomial_distribution_1000$
## Binomial likelihood, score information and approximation theory

For observed $X=x$,

$$
\ell(p)
=
x\log p+(n-x)\log(1-p)+constant.
$$

The score is

$$
U(p)
=
\frac{x-np}{p(1-p)}.
$$

Fisher information is

$$
I(p)=\frac{n}{p(1-p)}.
$$

These expressions generate the score test and Wilson confidence interval.

### De Moivre-Laplace normal approximation

Standardized counts satisfy

$$
\frac{X-np}{\sqrt{np(1-p)}}\Rightarrow N(0,1)
$$

when $p$ is fixed away from degenerate boundaries and $n$ grows.

Continuity correction improves approximation because discrete probability masses are represented by continuous intervals.

### Poisson limit derivation

Set

$$
p_n=\lambda/n.
$$

For fixed $k$,

$$
P(X_n=k)
=
\binom nk
(\lambda/n)^k
(1-\lambda/n)^{n-k}.
$$

As $n\to\infty$,

$$
\binom nk n^{-k}\to1/k!
$$

and

$$
(1-\lambda/n)^n\to e^{-\lambda},
$$

giving the Poisson PMF.

### Conditional binomial structure

If independent Poisson counts $X\sim Pois(\lambda_1)$ and $Y\sim Pois(\lambda_2)$, then conditional on total $N=X+Y$,

$$
X\mid N
\sim
Binomial\left(
N,
\frac{\lambda_1}{\lambda_1+\lambda_2}
\right).
$$

This duality connects Poisson rate models with binomial composition models.
  $mat_pre_v2_binomial_distribution_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'binomial-distribution';


-- ---------------------------------------------------------------
-- poisson-distribution
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Poisson distribution: definition, support and parameterization',
  $mat_pre_v2_poisson_distribution_100$
Poisson distribution is defined on support $\{0,1,2,\ldots\}$ with

$$
P(X=x)
=
e^{-\lambda}\frac{\lambda^x}{x!},
\qquad \lambda>0.
$$

Its mean is

$$
E(X)=$\lambda$,
$$

and variance is

$$
\operatorname{Var}(X)=$\lambda$.
$$

Parameterization matters. Different textbooks/software can use rate versus scale or alternative symbols. A professional analysis states the exact PMF/PDF rather than relying only on the distribution name.

The support is part of the model: assigning a Poisson distribution law to data outside its support is structurally incoherent.

## Visual intuition

![Poisson Distribution](/academic/random-variables-distributions/poisson-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_poisson_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving moments and core properties of the Poisson distribution',
  $mat_pre_v2_poisson_distribution_200$
Normalization follows from the exponential series:

$$
\sum_{x=0}^{\infty}
e^{-\lambda}\frac{\lambda^x}{x!}
=
e^{-\lambda}e^\lambda=1.
$$

For expectation,

$$
E(X)
=
\sum_{x=1}^\infty
x e^{-\lambda}\frac{\lambda^x}{x!}
=
\lambda
\sum_{x=1}^\infty
e^{-\lambda}\frac{\lambda^{x-1}}{(x-1)!}
=
\lambda.
$$

Using $E[X(X-1)]=\lambda^2$ gives $\operatorname{Var}(X)=\lambda$.
  $mat_pre_v2_poisson_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Advanced structure and connections for the Poisson distribution',
  $mat_pre_v2_poisson_distribution_300$
The MGF is

$$
M_X(t)
=
\exp\{\lambda(e^t-1)\}.
$$

Products of MGFs show that independent Poisson variables add:

$$
X_i\sim Pois(\lambda_i)
\Rightarrow
\sum_iX_i\sim Pois\left(\sum_i\lambda_i\right).
$$

In a homogeneous Poisson process, counts over interval length $t$ are $Pois(\lambda t)$ and disjoint increments are independent. Waiting times are exponential.
  $mat_pre_v2_poisson_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'When the Poisson distribution model is inappropriate',
  $mat_pre_v2_poisson_distribution_400$
Real count data often show variance greater than mean because of unobserved heterogeneity, clustering or temporal dependence. Zero inflation can also exceed Poisson expectations. A Poisson PMF can fit the mean while badly misrepresenting uncertainty.
  $mat_pre_v2_poisson_distribution_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Poisson distribution probability calculation',
  $mat_pre_v2_poisson_distribution_500$
A good distribution calculation begins by identifying the support and parameterization, then translating the scientific event into a probability statement.

For the Poisson distribution, verify the chosen formula integrates or sums to one, calculate the requested probability using the CDF/PMF/PDF as appropriate, and then check whether the numerical answer is consistent with the mean $\lambda$ and variance $\lambda$.

The key exam habit is to write the event first and only then substitute into a formula. This prevents common errors involving complements, tails, discrete versus continuous endpoints, and rate-versus-scale conventions.
  $mat_pre_v2_poisson_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: Poisson distribution',
  $mat_pre_v2_poisson_distribution_600$
## R

```r
lambda <- 4
dpois(0:15,lambda)
ppois(3,lambda)
rpois(100000,lambda)

```

## Python

```python
import numpy as np
from scipy.stats import poisson
lam=4
poisson.pmf(np.arange(16),lam)
poisson.cdf(3,lam)
poisson.rvs(lam,size=100000)

```

Use simulation to verify analytic moments and probabilities. Monte Carlo discrepancy should shrink at roughly the expected $1/\sqrt n$ scale when variance is finite.
  $mat_pre_v2_poisson_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Poisson distribution mastery checklist',
  $mat_pre_v2_poisson_distribution_700$
1. State the support exactly.
2. State the parameterization exactly.
3. Derive or verify the mean and variance.
4. Identify at least one limiting, additive, memoryless or exponential-family property where relevant.
5. Explain a real setting where the model fails.
6. Use a simulation to check one theoretical probability.
  $mat_pre_v2_poisson_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_poisson_distribution_800$
## Poisson probability links event counts, waiting times and rate models

The Poisson law is characterized by a single rate parameter $\lambda$ controlling both mean and variance.

### Rare-event limit

For

$$
X_n\sim Binomial(n,\lambda/n),
$$

holding $\lambda$ fixed while $n\to\infty$ gives

$$
P(X_n=k)\to e^{-\lambda}\lambda^k/k!.
$$

This is the law-of-small-numbers connection between Bernoulli opportunities and Poisson events.

### Process interpretation

A homogeneous Poisson process has:

- independent increments;
- stationary rate;
- count $N(t)\sim Pois(\lambda t)$;
- exponential interarrival times.

Thus count and waiting-time models are two views of the same process.

### Regression

Poisson regression models

$$
\log E(Y\mid X)
=
X^\top\beta.
$$

Exposure time can enter as an offset:

$$
\log E(Y)=\log(\text{time})+X^\top\beta.
$$

Exponentiated coefficients are rate ratios.

### Diagnostics

The equality of mean and variance is not a requirement to check mechanically on raw data; covariate heterogeneity can inflate marginal variance even if the conditional Poisson model is correct.

Model diagnostics should examine conditional residuals, exposure and dependence.

### Alternatives

Negative binomial models address gamma-type unobserved rate heterogeneity. Zero-inflated/hurdle models address distinct zero-generating mechanisms when scientifically justified.
  $mat_pre_v2_poisson_distribution_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_poisson_distribution_900$
For **poisson distribution**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_poisson_distribution_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_poisson_distribution_1000$
## Poisson likelihood, exposure and process asymptotics

For iid Poisson observations,

$$
\ell(\lambda)
=
\sum_i[x_i\log\lambda-\lambda-\log(x_i!)].
$$

The score is

$$
U(\lambda)
=
\frac{\sum x_i}{\lambda}-n.
$$

Hence

$$
\hat\lambda=\bar X.
$$

Fisher information is

$$
I_n(\lambda)=n/\lambda,
$$

so asymptotic variance is $\lambda/n$.

### Unequal exposure

If subject $i$ is observed for exposure $t_i$,

$$
Y_i\sim Pois(\lambda t_i).
$$

The likelihood gives

$$
\hat\lambda
=
\frac{\sum_iY_i}{\sum_it_i},
$$

total events divided by total exposure.

This is the foundation of incidence-rate estimation.

### Poisson thinning

If each event from a Poisson process is independently retained with probability $p$, the retained process is Poisson with rate $p\lambda$, and discarded events form an independent Poisson process with rate $(1-p)\lambda$.

Thinning is important in queueing, epidemiology and point-process simulation.

### Conditional multinomial property

Independent Poisson cell counts, conditional on their total, follow a multinomial distribution with probabilities proportional to rates.

This provides a deep connection among Poisson, multinomial and log-linear models.

### Dispersion diagnostics

A Poisson GLM assumes conditional variance equals conditional mean.

Pearson/deviance dispersion statistics can diagnose excess variation, but overdispersion may arise from omitted covariates, dependence or heterogeneity rather than a single generic mechanism.
  $mat_pre_v2_poisson_distribution_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'poisson-distribution';


-- ---------------------------------------------------------------
-- exponential-distribution
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Exponential distribution: definition, support and parameterization',
  $mat_pre_v2_exponential_distribution_100$
Exponential distribution is defined on support $x\ge0$ with

$$
f(x)=\lambda e^{-\lambda x},
\qquad \lambda>0.
$$

Its mean is

$$
E(X)=$1/\lambda$,
$$

and variance is

$$
\operatorname{Var}(X)=$1/\lambda^2$.
$$

Parameterization matters. Different textbooks/software can use rate versus scale or alternative symbols. A professional analysis states the exact PMF/PDF rather than relying only on the distribution name.

The support is part of the model: assigning a Exponential distribution law to data outside its support is structurally incoherent.

## Visual intuition

![Exponential Distribution](/academic/random-variables-distributions/exponential-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_exponential_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving moments and core properties of the Exponential distribution',
  $mat_pre_v2_exponential_distribution_200$
Integrating gives

$$
F(x)=1-e^{-\lambda x},
$$

so survival is

$$
S(x)=e^{-\lambda x}.
$$

Hazard is

$$
h(x)=\frac{f(x)}{S(x)}=\lambda,
$$

constant over time.

Memorylessness follows:

$$
P(X>s+t\mid X>s)
=
\frac{e^{-\lambda(s+t)}}{e^{-\lambda s}}
=
e^{-\lambda t}
=
P(X>t).
$$

Among continuous distributions on the nonnegative line satisfying mild regularity, exponential is uniquely memoryless.
  $mat_pre_v2_exponential_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Advanced structure and connections for the Exponential distribution',
  $mat_pre_v2_exponential_distribution_300$
Exponential waiting times arise as interarrival times in a homogeneous Poisson process.

The MGF is

$$
M_X(t)=\frac{\lambda}{\lambda-t},
\qquad t<\lambda.
$$

For iid observations, log-likelihood is

$$
\ell(\lambda)
=
n\log\lambda-\lambda\sum x_i,
$$

so

$$
\hat\lambda=\frac{n}{\sum x_i}=\frac1{\bar X}.
$$

With censoring, the likelihood includes both density and survival contributions, linking exponential models to survival analysis.
  $mat_pre_v2_exponential_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'When the Exponential distribution model is inappropriate',
  $mat_pre_v2_exponential_distribution_400$
The exponential assumes constant hazard. Ageing mechanical components, disease relapse or recovery processes may have increasing/decreasing hazards. Weibull, gamma or more flexible survival models may better represent such data.
  $mat_pre_v2_exponential_distribution_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Exponential distribution probability calculation',
  $mat_pre_v2_exponential_distribution_500$
A good distribution calculation begins by identifying the support and parameterization, then translating the scientific event into a probability statement.

For the Exponential distribution, verify the chosen formula integrates or sums to one, calculate the requested probability using the CDF/PMF/PDF as appropriate, and then check whether the numerical answer is consistent with the mean $1/\lambda$ and variance $1/\lambda^2$.

The key exam habit is to write the event first and only then substitute into a formula. This prevents common errors involving complements, tails, discrete versus continuous endpoints, and rate-versus-scale conventions.
  $mat_pre_v2_exponential_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: Exponential distribution',
  $mat_pre_v2_exponential_distribution_600$
## R

```r
lambda <- 2
dexp(1,rate=lambda)
pexp(1,rate=lambda)
rexp(100000,rate=lambda)

```

## Python

```python
import numpy as np
from scipy.stats import expon
lam=2
expon.pdf(1,scale=1/lam)
expon.cdf(1,scale=1/lam)
expon.rvs(scale=1/lam,size=100000)

```

Use simulation to verify analytic moments and probabilities. Monte Carlo discrepancy should shrink at roughly the expected $1/\sqrt n$ scale when variance is finite.
  $mat_pre_v2_exponential_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Exponential distribution mastery checklist',
  $mat_pre_v2_exponential_distribution_700$
1. State the support exactly.
2. State the parameterization exactly.
3. Derive or verify the mean and variance.
4. Identify at least one limiting, additive, memoryless or exponential-family property where relevant.
5. Explain a real setting where the model fails.
6. Use a simulation to check one theoretical probability.
  $mat_pre_v2_exponential_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_exponential_distribution_800$
## Exponential waiting times are the continuous analogue of geometric memorylessness

The exponential model is completely characterized by a constant hazard.

### Rate versus scale

Rate $\lambda$ has units of events per time.

Scale

$$
\theta=1/\lambda
$$

has units of time and equals the mean.

Confusing rate with scale reverses parameter interpretation.

### Memorylessness

If an event has not occurred by time $s$, the residual waiting-time distribution is unchanged:

$$
P(T>s+t\mid T>s)=P(T>t).
$$

This is appropriate only for processes with no ageing or duration dependence.

### Poisson-process duality

If events arrive according to a homogeneous Poisson process, the time to first event is exponential, and the time to the $k$th event is gamma/Erlang.

### Survival likelihood

With right censoring, an observed event at $t$ contributes $f(t)$; a censored subject contributes $S(t)$.

For exponential survival this gives a simple likelihood in total exposure time and event count.

### Scientific limitation

Most biological or engineering hazards are not truly constant over long periods.

The exponential remains important because it provides a baseline model, mathematical tractability and a building block for piecewise-exponential models.
  $mat_pre_v2_exponential_distribution_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_exponential_distribution_900$
For **exponential distribution**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_exponential_distribution_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_exponential_distribution_1000$
## Exponential order statistics, censoring and competing risks

For iid exponential variables with common rate $\lambda$, the minimum

$$
T_{(1)}=\min(T_1,\ldots,T_n)
$$

is exponential with rate $n\lambda$ because

$$
P(T_{(1)}>t)
=
\prod_iP(T_i>t)
=
e^{-n\lambda t}.
$$

This property is fundamental in competing-risk and reliability systems.

### Competing exponential clocks

If

$$
T_j\sim Exp(\lambda_j)
$$

independently, then

$$
T_{\min}\sim Exp\left(\sum_j\lambda_j\right).
$$

The probability cause $j$ occurs first is

$$
\frac{\lambda_j}{\sum_k\lambda_k}.
$$

This gives a simple continuous-time race model.

### Censored likelihood

For observations $(t_i,\delta_i)$ where $\delta_i=1$ indicates event and $0$ censoring,

$$
L(\lambda)
=
\prod_i
[\lambda e^{-\lambda t_i}]^{\delta_i}
[e^{-\lambda t_i}]^{1-\delta_i}
$$

$$
=
\lambda^{\sum\delta_i}
e^{-\lambda\sum t_i}.
$$

Therefore

$$
\hat\lambda
=
\frac{\text{number of events}}
{\text{total time at risk}}.
$$

This clean result is why exponential models are a natural entry point to survival likelihood theory.

### Piecewise exponential models

Allowing different constant hazards across time intervals produces a flexible model closely connected to Poisson regression with exposure offsets.
  $mat_pre_v2_exponential_distribution_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'exponential-distribution';


-- ---------------------------------------------------------------
-- gamma-distribution
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Gamma distribution: definition, support and parameterization',
  $mat_pre_v2_gamma_distribution_100$
Gamma distribution is defined on support $x>0$ with

Using shape $\alpha$ and rate $\beta$,

$$
f(x)
=
\frac{\beta^\alpha}{\Gamma(\alpha)}
x^{\alpha-1}e^{-\beta x}.
$$

Its mean is

$$
E(X)=$\alpha/\beta$,
$$

and variance is

$$
\operatorname{Var}(X)=$\alpha/\beta^2$.
$$

Parameterization matters. Different textbooks/software can use rate versus scale or alternative symbols. A professional analysis states the exact PMF/PDF rather than relying only on the distribution name.

The support is part of the model: assigning a Gamma distribution law to data outside its support is structurally incoherent.

## Visual intuition

![Gamma Distribution](/academic/random-variables-distributions/gamma-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_gamma_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving moments and core properties of the Gamma distribution',
  $mat_pre_v2_gamma_distribution_200$
The Gamma function is

$$
\Gamma(\alpha)
=
\int_0^\infty t^{\alpha-1}e^{-t}\,dt.
$$

Use substitution $t=\beta x$ to verify normalization.

The MGF is

$$
M_X(t)
=
\left(
\frac{\beta}{\beta-t}
\right)^\alpha,
\qquad t<\beta.
$$

Differentiation yields

$$
E(X)=\alpha/\beta,
\qquad
\operatorname{Var}(X)=\alpha/\beta^2.
$$
  $mat_pre_v2_gamma_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Advanced structure and connections for the Gamma distribution',
  $mat_pre_v2_gamma_distribution_300$
If independent

$$
X_i\sim Gamma(\alpha_i,\beta)
$$

with common rate, then MGF multiplication gives

$$
\sum_iX_i
\sim
Gamma\left(\sum_i\alpha_i,\beta\right).
$$

Exponential is Gamma$(1,\beta)$.

For integer shape, gamma is Erlang—the waiting time to a specified Poisson-process event.

Chi-square with $\nu$ degrees of freedom is Gamma$(\nu/2,\text{rate}=1/2)$.
  $mat_pre_v2_gamma_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'When the Gamma distribution model is inappropriate',
  $mat_pre_v2_gamma_distribution_400$
Rate/scale confusion can change results dramatically because scale is $1/\beta$. Gamma is also not appropriate for data containing structural zeros or negative values without an additional model component or transformation.
  $mat_pre_v2_gamma_distribution_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Gamma distribution probability calculation',
  $mat_pre_v2_gamma_distribution_500$
A good distribution calculation begins by identifying the support and parameterization, then translating the scientific event into a probability statement.

For the Gamma distribution, verify the chosen formula integrates or sums to one, calculate the requested probability using the CDF/PMF/PDF as appropriate, and then check whether the numerical answer is consistent with the mean $\alpha/\beta$ and variance $\alpha/\beta^2$.

The key exam habit is to write the event first and only then substitute into a formula. This prevents common errors involving complements, tails, discrete versus continuous endpoints, and rate-versus-scale conventions.
  $mat_pre_v2_gamma_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: Gamma distribution',
  $mat_pre_v2_gamma_distribution_600$
## R

```r
shape <- 3; rate <- 2
dgamma(1,shape=shape,rate=rate)
pgamma(1,shape=shape,rate=rate)
rgamma(100000,shape=shape,rate=rate)

```

## Python

```python
import numpy as np
from scipy.stats import gamma
shape=3; rate=2
gamma.pdf(1,a=shape,scale=1/rate)
gamma.cdf(1,a=shape,scale=1/rate)
gamma.rvs(a=shape,scale=1/rate,size=100000)

```

Use simulation to verify analytic moments and probabilities. Monte Carlo discrepancy should shrink at roughly the expected $1/\sqrt n$ scale when variance is finite.
  $mat_pre_v2_gamma_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Gamma distribution mastery checklist',
  $mat_pre_v2_gamma_distribution_700$
1. State the support exactly.
2. State the parameterization exactly.
3. Derive or verify the mean and variance.
4. Identify at least one limiting, additive, memoryless or exponential-family property where relevant.
5. Explain a real setting where the model fails.
6. Use a simulation to check one theoretical probability.
  $mat_pre_v2_gamma_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_gamma_distribution_800$
## Gamma distributions generalize exponential waiting times and positive continuous heterogeneity

Shape $\alpha$ and rate $\beta$ separately control geometry and scale.

For $\alpha=1$, the gamma is exponential.

For integer $\alpha$, it is Erlang and can represent time to the $\alpha$th Poisson event.

### Shape behavior

When $\alpha<1$, density is strongly concentrated near zero.

At $\alpha=1$, hazard is constant.

For larger $\alpha$, the density becomes more mound-shaped and relatively less skewed.

### Additivity

Common-rate independent gamma variables add by summing shape parameters.

This is why chi-square variables add in degrees of freedom.

### Gamma function

The identity

$$
\Gamma(\alpha+1)=\alpha\Gamma(\alpha)
$$

extends factorials because

$$
\Gamma(n)=(n-1)!
$$

for positive integers.

This makes gamma normalization a central bridge between probability and special functions.

### Statistical uses

Gamma laws appear in waiting times, continuous positive outcomes, conjugate priors for Poisson/exponential rates, chi-square theory and generalized linear models.

A gamma GLM models mean-variance relationships differently from simply fitting a gamma marginal distribution.
  $mat_pre_v2_gamma_distribution_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_gamma_distribution_900$
For **gamma distribution**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_gamma_distribution_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_gamma_distribution_1000$
## Gamma likelihood, digamma functions and conjugacy

For iid gamma observations with shape $\alpha$ and rate $\beta$,

$$
\ell(\alpha,\beta)
=
n\alpha\log\beta
-
n\log\Gamma(\alpha)
+
(\alpha-1)\sum_i\log x_i
-
\beta\sum_ix_i.
$$

If $\alpha$ is known, differentiating in $\beta$ gives

$$
\hat\beta
=
\frac{n\alpha}{\sum x_i}
=
\frac{\alpha}{\bar x}.
$$

If both parameters are unknown, estimating $\alpha$ involves the digamma function

$$
\psi(\alpha)
=
\frac{d}{d\alpha}\log\Gamma(\alpha),
$$

so numerical optimization is required.

### Poisson-gamma mixture

Suppose

$$
Y\mid\Lambda\sim Pois(\Lambda)
$$

and

$$
\Lambda\sim Gamma(\alpha,\beta).
$$

Integrating over $\Lambda$ yields a negative-binomial marginal distribution.

Thus overdispersed counts can arise from gamma heterogeneity in latent Poisson rates.

### Conjugate prior

Gamma is conjugate for Poisson and exponential rates.

For Poisson data with total count $S$ and exposure $n$ under unit intervals, a Gamma$(a,b)$ prior updates to

$$
Gamma(a+S,b+n)
$$

under rate parameterization.

These relationships make gamma a central distribution linking continuous positive uncertainty and discrete count models.
  $mat_pre_v2_gamma_distribution_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'gamma-distribution';


-- ---------------------------------------------------------------
-- normal-distribution
-- ---------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Normal distribution: definition, support and parameterization',
  $mat_pre_v2_normal_distribution_100$
Normal distribution is defined on support $x\in\mathbb R$ with

$$
f(x)
=
\frac{1}{\sigma\sqrt{2\pi}}
\exp\left[
-\frac{(x-\mu)^2}{2\sigma^2}
\right].
$$

Its mean is

$$
E(X)=$\mu$,
$$

and variance is

$$
\operatorname{Var}(X)=$\sigma^2$.
$$

Parameterization matters. Different textbooks/software can use rate versus scale or alternative symbols. A professional analysis states the exact PMF/PDF rather than relying only on the distribution name.

The support is part of the model: assigning a Normal distribution law to data outside its support is structurally incoherent.

## Visual intuition

![Normal Distribution](/academic/random-variables-distributions/normal-distribution.svg)

Use the figure as a structural aid rather than as a substitute for the mathematics: identify which distributional, geometric, sampling, or inferential feature in the diagram corresponds to the formal definition above.
  $mat_pre_v2_normal_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving moments and core properties of the Normal distribution',
  $mat_pre_v2_normal_distribution_200$
The Gaussian integral satisfies

$$
\int_{-\infty}^{\infty}e^{-x^2/2}\,dx=\sqrt{2\pi}.
$$

A standard proof squares the integral, converts to a double integral and uses polar coordinates.

Standardization gives

$$
Z=\frac{X-\mu}{\sigma}\sim N(0,1).
$$

The MGF is

$$
M_X(t)
=
\exp\left(
\mu t+\frac12\sigma^2t^2
\right),
$$

from which mean and variance follow.
  $mat_pre_v2_normal_distribution_200$,
  200,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Advanced structure and connections for the Normal distribution',
  $mat_pre_v2_normal_distribution_300$
MGF multiplication shows independent normals are closed under linear combinations:

$$
\sum_i a_iX_i
\sim
N\left(
\sum_i a_i\mu_i,
\sum_i a_i^2\sigma_i^2
\right).
$$

Multivariate normal theory extends this to vector linear algebra. Normal likelihood yields least squares under constant variance. The CLT explains why approximately normal estimators arise even when raw data are not normal.
  $mat_pre_v2_normal_distribution_300$,
  300,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'counterexample',
  'When the Normal distribution model is inappropriate',
  $mat_pre_v2_normal_distribution_400$
Normal models have exponentially light symmetric tails. Heavy-tailed, skewed, bounded or multimodal data can be poorly represented. A normal residual assumption is also different from assuming every observed variable is marginally normal.
  $mat_pre_v2_normal_distribution_400$,
  400,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Normal distribution probability calculation',
  $mat_pre_v2_normal_distribution_500$
A good distribution calculation begins by identifying the support and parameterization, then translating the scientific event into a probability statement.

For the Normal distribution, verify the chosen formula integrates or sums to one, calculate the requested probability using the CDF/PMF/PDF as appropriate, and then check whether the numerical answer is consistent with the mean $\mu$ and variance $\sigma^2$.

The key exam habit is to write the event first and only then substitute into a formula. This prevents common errors involving complements, tails, discrete versus continuous endpoints, and rate-versus-scale conventions.
  $mat_pre_v2_normal_distribution_500$,
  500,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'R and Python lab: Normal distribution',
  $mat_pre_v2_normal_distribution_600$
## R

```r
mu <- 10; sigma <- 2
dnorm(12,mu,sigma)
pnorm(12,mu,sigma)
rnorm(100000,mu,sigma)

```

## Python

```python
import numpy as np
from scipy.stats import norm
mu=10; sigma=2
norm.pdf(12,mu,sigma)
norm.cdf(12,mu,sigma)
norm.rvs(mu,sigma,size=100000)

```

Use simulation to verify analytic moments and probabilities. Monte Carlo discrepancy should shrink at roughly the expected $1/\sqrt n$ scale when variance is finite.
  $mat_pre_v2_normal_distribution_600$,
  600,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Normal distribution mastery checklist',
  $mat_pre_v2_normal_distribution_700$
1. State the support exactly.
2. State the parameterization exactly.
3. Derive or verify the mean and variance.
4. Identify at least one limiting, additive, memoryless or exponential-family property where relevant.
5. Explain a real setting where the model fails.
6. Use a simulation to check one theoretical probability.
  $mat_pre_v2_normal_distribution_700$,
  700,
  'draft',
  'advanced_undergraduate',
  4,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'summary',
  'Canonical chapter synthesis',
  $mat_pre_v2_normal_distribution_800$
## The normal distribution is both a model and a limiting approximation

Its special role comes from several independent properties.

### Stability under linear combinations

Independent normal variables remain normal after linear combination. This makes Gaussian models algebraically closed.

### Maximum entropy

Among distributions on the real line with fixed mean and variance, the normal maximizes differential entropy.

This provides one information-theoretic reason for its role as a default uncertainty model under limited moment information.

### Central limit behavior

Normalized sums of many weak contributions are often approximately normal even when individual contributions are not.

This justifies normal approximations for estimators, not an assumption that raw data themselves must be Gaussian.

### Gaussian likelihood

Under

$$
Y=X\beta+\varepsilon,
\qquad
\varepsilon\sim N(0,\sigma^2I),
$$

maximizing likelihood in $\beta$ is ordinary least squares.

Exact t/F theory follows from Gaussian projection geometry.

### Tail sensitivity

Normal tails are light. Extreme observations that occur frequently under heavy-tailed data can look astronomically unlikely under a normal model.

Robust or heavy-tailed alternatives such as Student t distributions may be more realistic.

### Multivariate normal

A multivariate normal vector is fully determined by mean vector and covariance matrix. Zero covariance then implies independence—an exceptional property not shared by general distributions.

### Modelling discipline

Use normality where its structural assumptions or approximation theory are credible. Do not choose it solely because a histogram appears roughly bell-shaped.
  $mat_pre_v2_normal_distribution_800$,
  800,
  'draft',
  'masters',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'exam_strategy',
  'Extended mastery and research prompts',
  $mat_pre_v2_normal_distribution_900$
For **normal distribution**, demonstrate mastery beyond formula recall:

1. State the support and distributional object (PMF, PDF or general CDF) precisely.
2. Verify normalization analytically.
3. Derive at least the first two moments from the defining distribution or generating function.
4. Derive one transformation, additive, limiting, memoryless or exponential-family property where relevant.
5. Explain how the distribution arises from a stochastic mechanism rather than merely fitting a shape.
6. Construct a counterexample where the distribution would be scientifically inappropriate.
7. Verify one analytic probability and one moment by simulation in R or Python.
8. Explain the relationship to at least one neighboring distribution in the MAT curriculum.
9. State which parameters are rate, scale, shape, probability or location and give their units.
10. Distinguish an exact distributional statement from an asymptotic approximation.

An excellent answer should make clear why the distribution exists mathematically, when it is useful scientifically, and what breaks when its mechanism is violated.
  $mat_pre_v2_normal_distribution_900$,
  900,
  'draft',
  'advanced_undergraduate',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Deep theory and research extensions',
  $mat_pre_v2_normal_distribution_1000$
## Gaussian integral, exponential family and quadratic-form theory

The normalization constant comes from

$$
I=\int_{-\infty}^{\infty}e^{-x^2/2}\,dx.
$$

Square:

$$
I^2
=
\iint_{\mathbb R^2}
e^{-(x^2+y^2)/2}\,dx\,dy.
$$

Switch to polar coordinates:

$$
I^2
=
\int_0^{2\pi}\int_0^\infty
e^{-r^2/2}r\,dr\,d\theta
=
2\pi.
$$

Hence

$$
I=\sqrt{2\pi}.
$$

### Exponential-family representation

With known variance, normal likelihood belongs to the exponential family.

With both mean and variance unknown, sufficient statistics include

$$
\sum X_i
$$

and

$$
\sum X_i^2.
$$

This supports exact finite-sample inference.

### Quadratic forms

If

$$
Z\sim N_p(0,I)
$$

and $A$ is a symmetric idempotent matrix of rank $r$,

$$
Z^\top AZ\sim\chi^2_r.
$$

Orthogonal projection matrices produce independent quadratic forms.

This theorem is the engine behind sample variance, regression SSE and ANOVA F distributions.

### Conditional normal distributions

For jointly normal partition

$$
\begin{pmatrix}X\\Y\end{pmatrix},
$$

the conditional distribution $Y\mid X=x$ is normal with a mean linear in $x$ and covariance reduced by the cross-covariance structure.

This property gives a probabilistic foundation for Gaussian linear prediction, Kalman filtering and multivariate regression.
  $mat_pre_v2_normal_distribution_1000$,
  1000,
  'draft',
  'research',
  5,
  2,
  'Full chapter treatment with formal definitions, derivations/proofs, worked examples, computation, limitations, research extensions and mastery.',
  'Learners progressing from undergraduate foundations through MSc/research-level statistics.',
  'Prior MAT concepts in the curriculum sequence plus algebra, calculus and probability as appropriate.',
  'MAT Deep Statistical Learning Standard v2.0 — Random Variables & Distributions. Independent MAT university-level material spanning distribution theory, transformations, moments, likelihood and stochastic-process connections; prepared for human academic review.'
from public.academic_concepts c
where c.slug = 'normal-distribution';

commit;
