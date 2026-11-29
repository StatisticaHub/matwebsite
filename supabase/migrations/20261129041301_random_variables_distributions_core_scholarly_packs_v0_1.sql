-- ============================================================
-- MAT RANDOM VARIABLES & DISTRIBUTIONS — CORE SCHOLARLY PACKS v0.1
-- 10 concepts · 80 learning objectives · 120 scholarly blocks
-- BSc foundations -> MSc mathematical statistics -> research connections
-- Includes visual-intuition blocks referencing 10 SVG assets
-- ============================================================

-- Visual asset expectation:
-- copy SVG files into public/academic/random-variables-distributions/
-- before publishing the visual-intuition blocks.

-- ============================================================
-- LEARNING OBJECTIVES
-- ============================================================

-- discrete-random-variable

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a discrete random variable formally as a measurable numerical mapping with finite or countable support.',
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
  'Construct and validate probability mass functions and cumulative distribution functions for discrete random variables.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Translate between outcome spaces, events, supports, PMFs and CDF jumps without confusing outcomes with random-variable values.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive probabilities and transformed distributions for functions of a discrete random variable.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use indicator variables and probability-generating functions to simplify counting and moment calculations.',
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
  'Extend from one-dimensional discrete variables to joint, marginal and conditional distributions.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect discrete random variables to likelihood construction, simulation and empirical distributions.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise when a model is discrete, continuous or mixed and state the mathematical consequences of that classification.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
on conflict (concept_id, objective) do nothing;

-- continuous-random-variable

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define a continuous random variable through an absolutely continuous distribution and distinguish density from point probability.',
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
  'Validate PDFs, derive CDFs and calculate interval probabilities by integration.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect PDFs and CDFs through differentiation and integration, including support and boundary behaviour.',
  'analyse',
  30
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Transform continuous random variables using monotone transformations and Jacobian methods.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Work with quantiles, survival functions and hazard functions derived from continuous distributions.',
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
  'Extend to joint, marginal and conditional densities and identify independence through density factorisation.',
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
  'Recognise the limits of density-based descriptions, including mixed and singular distributions.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect continuous distributions to likelihoods, Monte Carlo simulation and measure-theoretic probability.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
on conflict (concept_id, objective) do nothing;

-- expected-value

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define expectation for discrete and continuous random variables and interpret it as an integral with respect to a probability distribution.',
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
  'Calculate expectations of random variables and functions using the law of the unconscious statistician.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove and use linearity of expectation without assuming independence.',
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
  'Use indicator variables to obtain expected counts and combinatorial expectations.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Work with conditional expectation, the tower property and conditioning as an information operator.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Jensen''s inequality and convexity to compare expectations of transformed variables.',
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
  'Connect moments, MGFs and derivatives to expectations and distributional characterisation.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Relate expectation to Monte Carlo integration, unbiased estimation and research-level statistical functionals.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'expected-value'
on conflict (concept_id, objective) do nothing;

-- variance-random-variable

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define variance as a second central moment and interpret it as mean squared dispersion about expectation.',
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
  'Derive and use Var(X)=E(X^2)-[E(X)]^2.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove affine transformation rules and variance formulas for sums using covariance.',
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
  'Calculate variances for functions, indicators and linear combinations of random variables.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use the law of total variance to decompose within-group and between-group uncertainty.',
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
  'Connect variance to mean squared error, bias-variance decomposition and estimator precision.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Interpret covariance matrices and quadratic forms as multivariate extensions of variance.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect variance estimation to simulation, sample variance and asymptotic statistical theory.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'variance-random-variable'
on conflict (concept_id, objective) do nothing;

-- bernoulli-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the Bernoulli distribution, its support, PMF, CDF and parameter interpretation.',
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
  'Derive the Bernoulli mean, variance, MGF, PGF and higher moments.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Use Bernoulli variables as indicators and building blocks for counts.',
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
  'Construct and interpret Bernoulli likelihoods and derive the MLE of the success probability.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Bernoulli models to odds, logits and binary regression.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Recognise Bernoulli as a one-parameter exponential-family distribution and identify its sufficient statistic.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Bernoulli sampling to Beta conjugacy, Bayesian updating and sequential learning.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate, visualise and diagnose Bernoulli models in reproducible statistical workflows.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
on conflict (concept_id, objective) do nothing;

-- binomial-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the binomial PMF from independent Bernoulli trials and combinatorial counting.',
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
  'Calculate binomial probabilities, tails, moments and recurrence relations.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the mean, variance, MGF and PGF from Bernoulli sums.',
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
  'Use complement, symmetry and recursive calculations for efficient probability evaluation.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive and assess Poisson and normal approximations to the binomial distribution.',
  'analyse',
  50
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct the binomial likelihood and derive the MLE for p.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect the binomial model to exact confidence methods, logistic/binomial GLMs and overdispersion.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate and visualise how n and p control shape, concentration and asymmetry.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'binomial-distribution'
on conflict (concept_id, objective) do nothing;

-- poisson-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the Poisson distribution and interpret its rate parameter for event counts.',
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
  'Derive probabilities, moments, MGF, PGF and recurrence identities.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the Poisson distribution as a rare-event limit of the binomial distribution.',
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
  'Use additivity, thinning and superposition properties of independent Poisson variables.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Poisson counts to the Poisson process and exponential waiting times.',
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
  'Construct the Poisson likelihood and derive the MLE of the rate.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect Poisson models to count regression, exposure offsets and overdispersion diagnostics.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate and visualise Poisson models and assess large-rate normal approximations.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'poisson-distribution'
on conflict (concept_id, objective) do nothing;

-- exponential-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the exponential distribution using PDF, CDF, survival and hazard functions.',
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
  'Derive probabilities, moments, quantiles, MGF and inverse-CDF simulation.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Prove the memoryless property and explain its uniqueness among continuous lifetime laws.',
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
  'Use affine scaling and rate/mean parameterisations consistently.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect exponential waiting times to homogeneous Poisson processes.',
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
  'Construct complete-data and censored-data likelihoods for exponential survival models.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the MLE and connect exponential models to hazard-based inference.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate and visualise density, survival and constant-hazard behaviour.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'exponential-distribution'
on conflict (concept_id, objective) do nothing;

-- gamma-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the gamma distribution under shape-rate and shape-scale parameterisations.',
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
  'Verify normalisation using the Gamma function and derive moments, MGF and quantiles conceptually.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive the exponential and Erlang distributions as gamma special cases.',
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
  'Use additivity of independent gamma variables with common rate and scaling rules.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect gamma waiting times to Poisson-process arrival times and chi-square theory.',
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
  'Construct the gamma likelihood and discuss estimation of shape and rate parameters.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Connect gamma models to GLMs, frailty, Bayesian priors and positive continuous outcomes.',
  'evaluate',
  70
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Simulate and visualise how the shape parameter changes density geometry and skewness.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'gamma-distribution'
on conflict (concept_id, objective) do nothing;

-- normal-distribution

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Define the normal location-scale family and interpret its parameters, support and symmetry.',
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
  'Standardise normal variables and calculate probabilities and quantiles through the standard normal distribution.',
  'apply',
  20
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Derive key moments, MGF and affine transformation properties.',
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
  'Use closure of independent normal sums and linear combinations.',
  'apply',
  40
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Understand the Gaussian integral and why the density normalising constant is sqrt(2π).',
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
  'Connect the normal distribution to quadratic forms, z-scores and multivariate Gaussian theory.',
  'analyse',
  60
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;

insert into public.academic_learning_objectives (
  concept_id, objective, objective_type, sort_order
)
select
  c.id,
  'Construct normal likelihoods and derive MLEs for mean and variance under standard assumptions.',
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
  'Explain the role and limitations of normal models in CLT-based inference, asymptotics and research applications.',
  'evaluate',
  80
from public.academic_concepts c
where c.slug = 'normal-distribution'
on conflict (concept_id, objective) do nothing;


-- ============================================================
-- DISCRETE-RANDOM-VARIABLE
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Discrete random variables: formal definition, support and distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Discrete random variables: formal definition, support and distribution',
  $mat_discrete_random_variable_100$
A random variable is not a random number produced directly by chance. Formally, it is a measurable function

$$
X:\Omega\to\mathbb{R}
$$

from an underlying sample space $\Omega$ into the real numbers.

A **discrete random variable** has a finite or countably infinite support

$$
\mathcal{X}
=
\{x:P(X=x)>0\}.
$$

The induced probability distribution of $X$ is obtained from the underlying probability measure through

$$
P_X(B)
=
P(X\in B).
$$

For a discrete variable this distribution is encoded by its probability mass function

$$
p_X(x)
=
P(X=x).
$$

A valid PMF satisfies

$$
p_X(x)\ge 0
$$

for every $x$, and

$$
\sum_{x\in\mathcal X}p_X(x)=1.
$$

The distinction between **outcomes** and **values of a random variable** is fundamental. If two coins are tossed, the sample-space outcome may be $HT$, while a random variable such as the number of heads takes the numerical value $1$.

At BSc level, this distinction prevents many basic errors. At higher levels it becomes the basis for pushforward probability measures and statistical models built from measurable mappings.
  $mat_discrete_random_variable_100$,
  100,
  'draft',
  'foundation',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Discrete random variables: formal definition, support and distribution'
  );

-- ------------------------------------------------------------
-- 110 · PMFs, supports and cumulative distribution functions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'PMFs, supports and cumulative distribution functions',
  $mat_discrete_random_variable_110$
For a discrete random variable $X$, the cumulative distribution function is

$$
F_X(x)
=
P(X\le x).
$$

Because the distribution has point masses, the CDF is a right-continuous step function.

At any support point $x_0$,

$$
P(X=x_0)
=
F_X(x_0)-F_X(x_0^-),
$$

where

$$
F_X(x_0^-)
=
\lim_{x\uparrow x_0}F_X(x).
$$

Thus the size of each CDF jump equals the probability mass at that point.

For any $a<b$,

$$
P(a<X\le b)
=
F_X(b)-F_X(a).
$$

The CDF remains meaningful even when a convenient PMF description is unavailable, and every probability distribution—discrete, continuous, mixed or otherwise—has a CDF.

The support is not merely the list of values written in a formula. It is the set of values receiving positive mass. Correctly identifying support is essential for normalisation, expectation, likelihood construction and simulation.
  $mat_discrete_random_variable_110$,
  110,
  'draft',
  'foundation',
  3,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'PMFs, supports and cumulative distribution functions'
  );

-- ------------------------------------------------------------
-- 120 · Constructing and normalising a discrete probability model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Constructing and normalising a discrete probability model',
  $mat_discrete_random_variable_120$
Suppose

$$
P(X=x)=c(x+1),
\qquad
x=0,1,2,3.
$$

A probability mass function must sum to one:

$$
\sum_{x=0}^{3}c(x+1)=1.
$$

Hence

$$
c(1+2+3+4)=1,
$$

so

$$
10c=1
$$

and

$$
c=\frac1{10}.
$$

Therefore,

$$
p_X(0)=0.1,
\quad
p_X(1)=0.2,
\quad
p_X(2)=0.3,
\quad
p_X(3)=0.4.
$$

The CDF follows by cumulative summation:

$$
F_X(x)
=
\begin{cases}
0,&x<0,\\
0.1,&0\le x<1,\\
0.3,&1\le x<2,\\
0.6,&2\le x<3,\\
1,&x\ge 3.
\end{cases}
$$

This workflow—identify support, enforce non-negativity, normalise, and accumulate—is the standard construction pattern for discrete distributions.
  $mat_discrete_random_variable_120$,
  120,
  'draft',
  'foundation',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Constructing and normalising a discrete probability model'
  );

-- ------------------------------------------------------------
-- 130 · Transformations and the discrete law of the unconscious statistician
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Transformations and the discrete law of the unconscious statistician',
  $mat_discrete_random_variable_130$
Let $Y=g(X)$ for a discrete random variable $X$.

The distribution of $Y$ is obtained by collecting probability mass from every $x$ mapping to the same transformed value:

$$
P(Y=y)
=
\sum_{x:g(x)=y}P(X=x).
$$

Expectation of a transformed variable can often be calculated without explicitly deriving the PMF of $Y$:

$$
E[g(X)]
=
\sum_{x\in\mathcal X}g(x)p_X(x),
$$

provided the sum is absolutely convergent whenever required.

This result is commonly called the **law of the unconscious statistician**.

For example, if

$$
Y=X^2,
$$

then

$$
E(Y)
=
E(X^2)
=
\sum_x x^2p_X(x).
$$

At higher levels this is an instance of integration with respect to the distribution measure of $X$:

$$
E[g(X)]
=
\int g(x)\,dF_X(x).
$$
  $mat_discrete_random_variable_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Transformations and the discrete law of the unconscious statistician'
  );

-- ------------------------------------------------------------
-- 140 · Indicator variables and counting arguments
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Indicator variables and counting arguments',
  $mat_discrete_random_variable_140$
For an event $A$, define the indicator random variable

$$
I_A
=
\begin{cases}
1,&A\text{ occurs},\\
0,&A^c\text{ occurs}.
\end{cases}
$$

Then

$$
E(I_A)=P(A).
$$

If

$$
N=\sum_{i=1}^{m}I_{A_i},
$$

then $N$ counts how many of the events occur.

By linearity of expectation,

$$
E(N)
=
\sum_{i=1}^{m}P(A_i),
$$

without requiring the events to be independent.

This simple device is extraordinarily powerful. It appears in occupancy problems, random graphs, survey sampling, capture-recapture, reliability and probabilistic combinatorics.

The higher-level principle is that a discrete count can often be decomposed into a sum of Bernoulli indicators, after which expectation and variance can be studied algebraically.
  $mat_discrete_random_variable_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Indicator variables and counting arguments'
  );

-- ------------------------------------------------------------
-- 150 · Probability-generating functions and distributional encoding
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Probability-generating functions and distributional encoding',
  $mat_discrete_random_variable_150$
For a non-negative integer-valued random variable $X$, its probability-generating function is

$$
G_X(s)
=
E(s^X)
=
\sum_{x=0}^{\infty}p_X(x)s^x.
$$

When derivatives exist at $s=1$,

$$
G_X'(1)=E(X),
$$

and

$$
G_X''(1)
=
E[X(X-1)].
$$

Hence

$$
\operatorname{Var}(X)
=
G_X''(1)+G_X'(1)-[G_X'(1)]^2.
$$

For independent non-negative integer-valued variables,

$$
G_{X+Y}(s)
=
G_X(s)G_Y(s).
$$

This product property makes PGFs especially useful for sums, branching processes and compound distributions.

At MSc level, PGFs sit alongside moment-generating functions and characteristic functions as transforms that encode distributional information.
  $mat_discrete_random_variable_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Probability-generating functions and distributional encoding'
  );

-- ------------------------------------------------------------
-- 160 · Joint, marginal and conditional discrete distributions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Joint, marginal and conditional discrete distributions',
  $mat_discrete_random_variable_160$
For discrete random variables $X$ and $Y$, the joint PMF is

$$
p_{X,Y}(x,y)
=
P(X=x,Y=y).
$$

Marginal distributions are obtained by summing over the other variable:

$$
p_X(x)
=
\sum_y p_{X,Y}(x,y),
$$

and

$$
p_Y(y)
=
\sum_x p_{X,Y}(x,y).
$$

If $p_Y(y)>0$, the conditional PMF is

$$
p_{X\mid Y}(x\mid y)
=
\frac{p_{X,Y}(x,y)}{p_Y(y)}.
$$

Independence is equivalent to factorisation:

$$
p_{X,Y}(x,y)
=
p_X(x)p_Y(y)
$$

for all support points.

These constructions form the discrete template for multivariate probability and later reappear in contingency tables, hierarchical models, hidden-state models and Bayesian networks.
  $mat_discrete_random_variable_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Joint, marginal and conditional discrete distributions'
  );

-- ------------------------------------------------------------
-- 170 · Worked discrete transformation example
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked discrete transformation example',
  $mat_discrete_random_variable_170$
Suppose $X$ has PMF

$$
P(X=-1)=0.2,
\qquad
P(X=0)=0.5,
\qquad
P(X=2)=0.3.
$$

Define

$$
Y=X^2.
$$

The transformed support is

$$
\{0,1,4\}.
$$

Because only $X=0$ maps to $Y=0$,

$$
P(Y=0)=0.5.
$$

Because only $X=-1$ maps to $Y=1$,

$$
P(Y=1)=0.2.
$$

Because only $X=2$ maps to $Y=4$,

$$
P(Y=4)=0.3.
$$

Therefore,

$$
E(Y)
=
0(0.5)+1(0.2)+4(0.3)
=
1.4.
$$

Directly from LOTUS,

$$
E(X^2)
=
(-1)^2(0.2)+0^2(0.5)+2^2(0.3)
=
1.4.
$$

Both methods agree.
  $mat_discrete_random_variable_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop complete mathematical problem-solving through a worked example.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked discrete transformation example'
  );

-- ------------------------------------------------------------
-- 180 · Discrete random variables in likelihoods and statistical models
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Discrete random variables in likelihoods and statistical models',
  $mat_discrete_random_variable_180$
If observations

$$
X_1,\ldots,X_n
$$

are modelled as independent draws from a discrete PMF

$$
p(x;\theta),
$$

the likelihood is

$$
L(\theta)
=
\prod_{i=1}^{n}p(X_i;\theta).
$$

The log-likelihood is

$$
\ell(\theta)
=
\sum_{i=1}^{n}\log p(X_i;\theta).
$$

This connects elementary PMFs directly to statistical inference.

For Bernoulli, binomial and Poisson models, the distributional assumptions determine not only probabilities but also likelihood functions, score equations, Fisher information and asymptotic estimators.

Thus a discrete random variable is not just a classroom probability object; it is the mathematical foundation of count-data and categorical-data models used throughout applied research.
  $mat_discrete_random_variable_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Discrete random variables in likelihoods and statistical models'
  );

-- ------------------------------------------------------------
-- 190 · Simulation and empirical PMFs in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Simulation and empirical PMFs in R and Python',
  $mat_discrete_random_variable_190$
A discrete distribution can be simulated by sampling support values with their assigned probabilities.

## R

```r
set.seed(1)

x <- sample(
  c(0, 1, 2, 3),
  size = 100000,
  replace = TRUE,
  prob = c(0.1, 0.2, 0.3, 0.4)
)

prop.table(table(x))
mean(x)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(1)

x = rng.choice(
    [0, 1, 2, 3],
    size=100_000,
    p=[0.1, 0.2, 0.3, 0.4]
)

values, counts = np.unique(x, return_counts=True)
counts / counts.sum()
x.mean()
```

As simulation size increases, empirical relative frequencies converge toward the theoretical PMF under the law of large numbers.
  $mat_discrete_random_variable_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Simulation and empirical PMFs in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: probability mass lives at countable support points
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: probability mass lives at countable support points',
  $mat_discrete_random_variable_200$
![Illustrative discrete probability mass function](/academic/random-variables-distributions/discrete-random-variable.svg)

A discrete distribution places probability **mass** at isolated support points.

The vertical height at $x$ is

$$
P(X=x),
$$

not a density requiring integration.

A discrete CDF therefore accumulates probability through jumps rather than smooth area.

This visual distinction becomes important when comparing discrete and continuous distributions: in the discrete case, a single point can carry positive probability.
  $mat_discrete_random_variable_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: probability mass lives at countable support points'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: discrete random variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: discrete random variables',
  $mat_discrete_random_variable_210$
Common errors include:

1. treating a random variable as though it were an event;
2. forgetting to identify the support;
3. using a PMF that does not sum to one;
4. assuming all integer-valued functions automatically define valid PMFs;
5. confusing a CDF value $F(x)$ with a point mass $P(X=x)$;
6. forgetting that transformed values can merge probability mass from several original support points.

### Mastery check

If

$$
p_X(x)=k2^{-x},
\qquad
x=1,2,\ldots,
$$

then

$$
1
=
k\sum_{x=1}^{\infty}2^{-x}
=
k,
$$

so

$$
k=1.
$$

A complete solution should state support, verify normalisation and use the correct sum or CDF identity for the requested probability.
  $mat_discrete_random_variable_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Probability spaces, events, functions, basic summation and set notation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'discrete-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: discrete random variables'
  );


-- ============================================================
-- CONTINUOUS-RANDOM-VARIABLE
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Continuous random variables, densities and absolute continuity
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Continuous random variables, densities and absolute continuity',
  $mat_continuous_random_variable_100$
A random variable $X$ is commonly called **continuous** when its distribution is absolutely continuous with respect to Lebesgue measure.

Then there exists a non-negative density $f_X$ such that

$$
P(X\in A)
=
\int_A f_X(x)\,dx
$$

for measurable sets $A$.

The density must satisfy

$$
f_X(x)\ge0
$$

and

$$
\int_{-\infty}^{\infty}f_X(x)\,dx=1.
$$

The cumulative distribution function is

$$
F_X(x)
=
P(X\le x)
=
\int_{-\infty}^{x}f_X(t)\,dt.
$$

If $F_X$ is differentiable at $x$, then

$$
f_X(x)=F_X'(x).
$$

For a continuous random variable,

$$
P(X=x)=0
$$

for every exact point $x$.

This does not mean the density is zero at that point. Density and point probability are different mathematical objects.
  $mat_continuous_random_variable_100$,
  100,
  'draft',
  'foundation',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Continuous random variables, densities and absolute continuity'
  );

-- ------------------------------------------------------------
-- 110 · Probability as area: interval probabilities and endpoint irrelevance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Probability as area: interval probabilities and endpoint irrelevance',
  $mat_continuous_random_variable_110$
For a continuous random variable,

$$
P(a<X\le b)
=
\int_a^b f_X(x)\,dx
=
F_X(b)-F_X(a).
$$

Because individual points have probability zero,

$$
P(a<X<b)
=
P(a\le X\le b)
=
P(a<X\le b).
$$

Thus endpoint inclusion does not affect interval probabilities.

A density can exceed $1$ at some points. This is not a violation of probability axioms because probability is obtained from **area**, not vertical height alone.

For example, the uniform distribution on

$$
(0,0.2)
$$

has density

$$
f(x)=5
$$

inside its support, yet the total area is

$$
5(0.2)=1.
$$

The density therefore measures local probability concentration per unit of the measurement scale.
  $mat_continuous_random_variable_110$,
  110,
  'draft',
  'foundation',
  3,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Probability as area: interval probabilities and endpoint irrelevance'
  );

-- ------------------------------------------------------------
-- 120 · Normalising a PDF and deriving its CDF
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Normalising a PDF and deriving its CDF',
  $mat_continuous_random_variable_120$
Suppose

$$
f_X(x)=cx^2,
\qquad
0<x<2,
$$

and $f_X(x)=0$ otherwise.

Normalisation requires

$$
\int_0^2 cx^2\,dx=1.
$$

Hence

$$
c\left[\frac{x^3}{3}\right]_0^2=1,
$$

so

$$
c\frac83=1
$$

and

$$
c=\frac38.
$$

For $0<x<2$,

$$
F_X(x)
=
\int_0^x \frac38t^2\,dt
=
\frac{x^3}{8}.
$$

Therefore,

$$
F_X(x)
=
\begin{cases}
0,&x\le0,\\
x^3/8,&0<x<2,\\
1,&x\ge2.
\end{cases}
$$

The CDF must be non-decreasing, right-continuous, approach $0$ at $-\infty$ and approach $1$ at $+\infty$.
  $mat_continuous_random_variable_120$,
  120,
  'draft',
  'foundation',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normalising a PDF and deriving its CDF'
  );

-- ------------------------------------------------------------
-- 130 · Transformations of continuous variables: inverse mapping and Jacobians
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Transformations of continuous variables: inverse mapping and Jacobians',
  $mat_continuous_random_variable_130$
Let

$$
Y=g(X)
$$

where $g$ is strictly monotone and differentiable.

If

$$
x=g^{-1}(y),
$$

then

$$
f_Y(y)
=
f_X(g^{-1}(y))
\left|
\frac{d}{dy}g^{-1}(y)
\right|.
$$

The absolute derivative is the one-dimensional **Jacobian correction**.

It compensates for stretching or compressing the measurement axis.

For example, if

$$
Y=aX+b
$$

with $a\ne0$, then

$$
f_Y(y)
=
\frac1{|a|}
f_X\left(\frac{y-b}{a}\right).
$$

For non-monotone transformations, all inverse branches contributing to the same $y$ must be summed.

The multivariate extension uses the absolute determinant of the Jacobian matrix and becomes central in transformed densities, Bayesian computation and change-of-variable integrals.
  $mat_continuous_random_variable_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Transformations of continuous variables: inverse mapping and Jacobians'
  );

-- ------------------------------------------------------------
-- 140 · Quantiles, survival functions and hazard functions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Quantiles, survival functions and hazard functions',
  $mat_continuous_random_variable_140$
The $p$th quantile $q_p$ satisfies

$$
F_X(q_p)\ge p
$$

with the usual infimum definition

$$
q_p
=
\inf\{x:F_X(x)\ge p\}.
$$

For continuous strictly increasing CDFs,

$$
q_p=F_X^{-1}(p).
$$

The survival function is

$$
S(x)
=
P(X>x)
=
1-F_X(x).
$$

For non-negative lifetime variables with density $f$, the hazard function is

$$
h(x)
=
\frac{f(x)}{S(x)}
$$

whenever $S(x)>0$.

Equivalently,

$$
h(x)
=
-\frac{d}{dx}\log S(x).
$$

These functions provide different but mathematically linked descriptions of the same distribution and are fundamental in survival analysis, reliability and event-time modelling.
  $mat_continuous_random_variable_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Quantiles, survival functions and hazard functions'
  );

-- ------------------------------------------------------------
-- 150 · Joint, marginal and conditional continuous densities
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Joint, marginal and conditional continuous densities',
  $mat_continuous_random_variable_150$
For continuous random variables $X$ and $Y$, a joint density satisfies

$$
f_{X,Y}(x,y)\ge0
$$

and

$$
\iint f_{X,Y}(x,y)\,dx\,dy=1.
$$

Marginal densities are obtained by integration:

$$
f_X(x)
=
\int_{-\infty}^{\infty}f_{X,Y}(x,y)\,dy.
$$

If $f_Y(y)>0$, the conditional density is

$$
f_{X\mid Y}(x\mid y)
=
\frac{f_{X,Y}(x,y)}{f_Y(y)}.
$$

Independence is characterised by factorisation:

$$
f_{X,Y}(x,y)
=
f_X(x)f_Y(y)
$$

almost everywhere.

At research level these ideas extend to regular conditional distributions and Radon-Nikodym derivatives, which provide a more general framework than ordinary density ratios.
  $mat_continuous_random_variable_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Joint, marginal and conditional continuous densities'
  );

-- ------------------------------------------------------------
-- 160 · Not every non-discrete distribution has an ordinary PDF
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'edge_case',
  'Not every non-discrete distribution has an ordinary PDF',
  $mat_continuous_random_variable_160$
The distinction between discrete and continuous distributions is important, but it is not exhaustive.

A **mixed distribution** can contain both point masses and a continuous component.

For example,

$$
P(X=0)=\pi
$$

and, conditional on $X>0$, $X$ may have a continuous density.

Such models arise naturally in zero-inflated outcomes, semicontinuous costs and precipitation data.

There are also singular continuous distributions, such as the Cantor distribution, whose CDF is continuous but which does not possess an ordinary density with respect to Lebesgue measure.

The universal object is the probability distribution or measure.

PMFs and PDFs are specialised representations that exist under additional structure.
  $mat_continuous_random_variable_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Clarify the limits of elementary formulations and introduce the correct advanced framework.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Not every non-discrete distribution has an ordinary PDF'
  );

-- ------------------------------------------------------------
-- 170 · Worked monotone transformation example
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked monotone transformation example',
  $mat_continuous_random_variable_170$
Let

$$
X\sim\operatorname{Uniform}(0,1)
$$

and define

$$
Y=-\log X.
$$

For $y\ge0$,

$$
P(Y\le y)
=
P(-\log X\le y).
$$

Because the logarithm is increasing,

$$
-\log X\le y
$$

is equivalent to

$$
X\ge e^{-y}.
$$

Therefore,

$$
F_Y(y)
=
1-e^{-y}.
$$

Differentiating,

$$
f_Y(y)
=
e^{-y},
\qquad
y>0.
$$

Hence

$$
Y\sim\operatorname{Exponential}(1).
$$

This derivation explains the inverse-transform simulation formula for exponential random variables.
  $mat_continuous_random_variable_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop complete mathematical problem-solving through a worked example.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked monotone transformation example'
  );

-- ------------------------------------------------------------
-- 180 · Continuous likelihoods and why density values can be multiplied
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Continuous likelihoods and why density values can be multiplied',
  $mat_continuous_random_variable_180$
If independent observations

$$
X_1,\ldots,X_n
$$

have density

$$
f(x;\theta),
$$

the likelihood is

$$
L(\theta)
=
\prod_{i=1}^{n}f(X_i;\theta).
$$

Although an individual density value is not a point probability, the product of densities is the correct likelihood contribution relative to the underlying dominating measure.

The log-likelihood is

$$
\ell(\theta)
=
\sum_{i=1}^{n}\log f(X_i;\theta).
$$

Continuous statistical inference therefore relies directly on the density representation.

At more advanced levels, likelihood can be formulated through Radon-Nikodym derivatives, clarifying why the same principle extends beyond ordinary Euclidean densities.
  $mat_continuous_random_variable_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Continuous likelihoods and why density values can be multiplied'
  );

-- ------------------------------------------------------------
-- 190 · Inverse-CDF simulation and numerical integration
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Inverse-CDF simulation and numerical integration',
  $mat_continuous_random_variable_190$
A general method for simulating a continuous variable with strictly increasing CDF $F$ is:

1. generate
   $$
   U\sim\operatorname{Uniform}(0,1);
   $$
2. set
   $$
   X=F^{-1}(U).
   $$

Then $X$ has CDF $F$.

## Python example

```python
import numpy as np

rng = np.random.default_rng(1)
u = rng.random(100_000)

# Exponential(1)
x = -np.log(1-u)

x.mean()
```

## R example

```r
set.seed(1)
u <- runif(100000)

x <- -log(1-u)

mean(x)
```

Numerical integration can also verify density normalisation and calculate probabilities when closed forms are unavailable.
  $mat_continuous_random_variable_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Inverse-CDF simulation and numerical integration'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: density height versus probability area
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: density height versus probability area',
  $mat_continuous_random_variable_200$
![Illustrative continuous density with shaded probability area](/academic/random-variables-distributions/continuous-random-variable.svg)

The shaded region represents an interval probability.

The essential graphical principle is

$$
P(a<X<b)
=
\int_a^b f_X(x)\,dx.
$$

The density curve describes how probability is distributed across the axis; probability itself is represented by accumulated area.

This is why a single exact point contributes zero probability even when the density at that point is large.
  $mat_continuous_random_variable_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: density height versus probability area'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: continuous random variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: continuous random variables',
  $mat_continuous_random_variable_210$
Common errors include:

1. writing
   $$
   P(X=x)=f_X(x);
   $$
2. forgetting to verify that a proposed PDF integrates to one;
3. integrating over values outside the support;
4. treating the CDF and PDF as interchangeable;
5. forgetting the Jacobian under transformation;
6. assuming every continuous-looking distribution has an ordinary PDF;
7. interpreting a density above one as impossible.

### Mastery check

If

$$
f(x)=2x,
\qquad
0<x<1,
$$

then

$$
F(x)=x^2
$$

on $(0,1)$ and

$$
P(0.2<X<0.8)
=
0.8^2-0.2^2
=
0.60.
$$
  $mat_continuous_random_variable_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through MSc mathematical statistics and research modelling.',
  'Calculus, probability axioms, CDFs and basic transformations.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'continuous-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: continuous random variables'
  );


-- ============================================================
-- EXPECTED-VALUE
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Expectation as a probability-weighted integral
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Expectation as a probability-weighted integral',
  $mat_expected_value_100$
Expectation is a central functional of a probability distribution.

For a discrete random variable,

$$
E(X)
=
\sum_x xp_X(x),
$$

provided the relevant series converges appropriately.

For an absolutely continuous random variable,

$$
E(X)
=
\int_{-\infty}^{\infty}xf_X(x)\,dx,
$$

provided the integral exists.

The unified formulation is

$$
E(X)
=
\int_{\Omega}X(\omega)\,dP(\omega)
=
\int_{\mathbb R}x\,dF_X(x).
$$

This measure-theoretic form shows that expectation is fundamentally an integral with respect to probability.

Expectation need not be a value the random variable can actually take. It represents the distribution's probability-weighted centre rather than a guaranteed observation.
  $mat_expected_value_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Expectation as a probability-weighted integral'
  );

-- ------------------------------------------------------------
-- 110 · The law of the unconscious statistician
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'The law of the unconscious statistician',
  $mat_expected_value_110$
For a measurable function $g$,

$$
E[g(X)]
=
\sum_x g(x)p_X(x)
$$

in the discrete case, and

$$
E[g(X)]
=
\int g(x)f_X(x)\,dx
$$

in the continuous case.

Crucially, one does not need to derive the distribution of $Y=g(X)$ first.

More generally,

$$
E[g(X)]
=
\int g(x)\,dF_X(x).
$$

This identity is one of the most frequently used expectation tools in mathematical statistics.

For example,

$$
E(X^2)
$$

is obtained directly by replacing $g(x)$ with $x^2$.

Moments, transforms, loss functions and estimator risks are all expectations of functions.
  $mat_expected_value_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The law of the unconscious statistician'
  );

-- ------------------------------------------------------------
-- 120 · Linearity of expectation does not require independence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Linearity of expectation does not require independence',
  $mat_expected_value_120$
For constants $a$ and $b$,

$$
E(aX+bY)
=
aE(X)+bE(Y),
$$

whenever the expectations exist.

In the continuous joint-density case,

$$
E(aX+bY)
=
\iint (ax+by)f_{X,Y}(x,y)\,dx\,dy.
$$

By linearity of integration,

$$
=
a\iint xf_{X,Y}(x,y)\,dx\,dy
+
b\iint yf_{X,Y}(x,y)\,dx\,dy.
$$

Therefore,

$$
E(aX+bY)
=
aE(X)+bE(Y).
$$

No factorisation of the joint density is required.

Hence independence is irrelevant to linearity of expectation.

This is why expected counts can often be calculated by indicator decomposition even when the underlying events are dependent.
  $mat_expected_value_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Provide a rigorous proof and make explicit where each assumption enters.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Linearity of expectation does not require independence'
  );

-- ------------------------------------------------------------
-- 130 · Indicator variables and expected counts
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Indicator variables and expected counts',
  $mat_expected_value_130$
Let

$$
N=\sum_{i=1}^{m}I_i,
$$

where each $I_i$ indicates whether a particular event occurs.

Then

$$
E(N)
=
\sum_{i=1}^{m}E(I_i)
=
\sum_{i=1}^{m}P(I_i=1).
$$

This method can replace difficult combinatorial derivations.

For example, if $n$ people independently choose one of $m$ boxes uniformly and $N$ counts the number of empty boxes, define

$$
I_j
=
1
$$

if box $j$ is empty.

Then

$$
P(I_j=1)
=
\left(1-\frac1m\right)^n.
$$

Therefore,

$$
E(N)
=
m\left(1-\frac1m\right)^n.
$$

The argument uses linearity of expectation and does not require the empty-box indicators themselves to be independent.
  $mat_expected_value_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Indicator variables and expected counts'
  );

-- ------------------------------------------------------------
-- 140 · Conditional expectation and the tower property
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Conditional expectation and the tower property',
  $mat_expected_value_140$
Conditional expectation generalises ordinary conditioning from events to random variables and sigma-algebras.

For random variables $X$ and $Y$, the quantity

$$
E(X\mid Y)
$$

is itself a random variable measurable with respect to the information in $Y$.

A foundational identity is the **law of iterated expectation** or tower property:

$$
E[E(X\mid Y)]
=
E(X).
$$

More generally, if

$$
\mathcal G\subseteq\mathcal H,
$$

then

$$
E[E(X\mid\mathcal H)\mid\mathcal G]
=
E(X\mid\mathcal G).
$$

Conditional expectation is central to regression, martingales, Bayesian inference, missing-data theory and causal inference.

At research level it is best understood as an $L^2$ projection or, more generally, an integrable random variable satisfying a defining integral property.
  $mat_expected_value_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Conditional expectation and the tower property'
  );

-- ------------------------------------------------------------
-- 150 · Jensen's inequality and expectations of nonlinear transformations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Jensen''s inequality and expectations of nonlinear transformations',
  $mat_expected_value_150$
If $\varphi$ is convex and the expectations exist, Jensen's inequality states

$$
\varphi(E[X])
\le
E[\varphi(X)].
$$

If $\varphi$ is strictly convex and $X$ is non-degenerate, the inequality is typically strict.

For

$$
\varphi(x)=x^2,
$$

Jensen gives

$$
[E(X)]^2
\le
E(X^2).
$$

Rearranging,

$$
E(X^2)-[E(X)]^2\ge0,
$$

which is precisely non-negativity of variance.

For concave $\varphi$, the inequality reverses.

Jensen's inequality appears throughout statistics, economics, information theory, optimisation and asymptotic analysis.
  $mat_expected_value_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Jensen''s inequality and expectations of nonlinear transformations'
  );

-- ------------------------------------------------------------
-- 160 · Moments, MGFs and expectation through derivatives
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Moments, MGFs and expectation through derivatives',
  $mat_expected_value_160$
The $r$th raw moment is

$$
\mu_r'
=
E(X^r).
$$

The moment-generating function is

$$
M_X(t)
=
E(e^{tX}),
$$

for values of $t$ where the expectation is finite.

If $M_X$ exists in a neighbourhood of zero, then

$$
M_X^{(r)}(0)
=
E(X^r).
$$

Hence

$$
M_X'(0)=E(X),
$$

and

$$
M_X''(0)=E(X^2).
$$

The cumulant-generating function is

$$
K_X(t)=\log M_X(t).
$$

Its first derivative at zero is the mean and its second derivative is the variance.

These transform methods provide compact distributional calculations and underpin exponential-family and asymptotic theory.
  $mat_expected_value_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Moments, MGFs and expectation through derivatives'
  );

-- ------------------------------------------------------------
-- 170 · Worked expectation example with a transformed variable
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked expectation example with a transformed variable',
  $mat_expected_value_170$
Let $X$ have density

$$
f_X(x)=2x,
\qquad
0<x<1.
$$

First,

$$
E(X)
=
\int_0^1 x(2x)\,dx
=
2\int_0^1x^2\,dx
=
\frac23.
$$

Now let

$$
Y=\log X.
$$

By LOTUS,

$$
E(Y)
=
E(\log X)
=
\int_0^1\log(x)\,2x\,dx.
$$

Integration by parts yields

$$
E(\log X)
=
-\frac12.
$$

The transformed distribution of $Y$ need not be derived first.

This illustrates why expectation of functions is a more general and useful concept than expectation of the identity function alone.
  $mat_expected_value_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop complete mathematical problem-solving through a worked example.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked expectation example with a transformed variable'
  );

-- ------------------------------------------------------------
-- 180 · Expectation as an estimand and statistical functional
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Expectation as an estimand and statistical functional',
  $mat_expected_value_180$
In statistics, parameters are often functionals of an unknown distribution $F$.

The mean is

$$
T(F)
=
\int x\,dF(x).
$$

A sample estimator is

$$
\bar X_n
=
\frac1n\sum_{i=1}^{n}X_i.
$$

Under appropriate integrability assumptions, the law of large numbers gives

$$
\bar X_n
\to
E(X)
$$

in probability, and under stronger conditions almost surely.

Thus expectation connects population distributions to empirical averages.

Research-level statistics studies how such functionals behave under sampling, perturbation, contamination and asymptotic approximation.
  $mat_expected_value_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Expectation as an estimand and statistical functional'
  );

-- ------------------------------------------------------------
-- 190 · Monte Carlo expectation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Monte Carlo expectation in R and Python',
  $mat_expected_value_190$
If

$$
X_1,\ldots,X_n
$$

are independent draws from the distribution of $X$, then

$$
\frac1n\sum_{i=1}^{n}g(X_i)
$$

estimates

$$
E[g(X)].
$$

## R

```r
set.seed(2)
x <- rexp(100000, rate = 2)

mean(x)
mean(x^2)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(2)
x = rng.exponential(scale=1/2, size=100_000)

x.mean()
np.mean(x**2)
```

Monte Carlo integration generalises this idea to expectations that may be analytically difficult or high-dimensional.

The standard Monte Carlo error typically decreases at order

$$
n^{-1/2},
$$

which is powerful but relatively slow in high-precision computation.
  $mat_expected_value_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Monte Carlo expectation in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: expectation as a probability-weighted balance point
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: expectation as a probability-weighted balance point',
  $mat_expected_value_200$
![Expectation as a probability-weighted centre](/academic/random-variables-distributions/expected-value.svg)

The marker size represents probability mass, while the dashed line marks

$$
E(X).
$$

Expectation behaves like a centre of mass: outcomes farther from the centre exert greater leverage in proportion to their value and probability.

This analogy is useful, but it should not obscure the more general definition as an integral with respect to the probability distribution.
  $mat_expected_value_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: expectation as a probability-weighted balance point'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: expected value
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: expected value',
  $mat_expected_value_210$
Common errors include:

1. assuming expectation must be an attainable outcome;
2. assuming linearity requires independence;
3. using a formula without checking that the expectation exists;
4. confusing
   $$
   E[g(X)]
   $$
   with
   $$
   g(E[X]);
   $$
5. ignoring heavy-tailed cases where moments may diverge;
6. forgetting that conditional expectation is a random variable, not always a scalar.

### Mastery check

If

$$
P(X=0)=0.7,
\qquad
P(X=10)=0.3,
$$

then

$$
E(X)=3,
$$

even though $X$ never equals $3$.
  $mat_expected_value_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability, MSc mathematical statistics and research methods.',
  'Random variables, PMFs/PDFs, integration and summation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'expected-value'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: expected value'
  );


-- ============================================================
-- VARIANCE-RANDOM-VARIABLE
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Variance as a second central moment
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Variance as a second central moment',
  $mat_variance_random_variable_100$
For a random variable $X$ with finite second moment, variance is

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2],
$$

where

$$
\mu=E(X).
$$

Variance measures average squared deviation from the population mean.

It is always non-negative:

$$
\operatorname{Var}(X)\ge0.
$$

Moreover,

$$
\operatorname{Var}(X)=0
$$

if and only if $X$ is constant almost surely.

Because deviations are squared, variance emphasises large departures from the mean and has squared measurement units.

The standard deviation

$$
\sigma=\sqrt{\operatorname{Var}(X)}
$$

returns the scale to the original units.
  $mat_variance_random_variable_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance as a second central moment'
  );

-- ------------------------------------------------------------
-- 110 · Deriving Var(X)=E(X²)-[E(X)]²
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving Var(X)=E(X²)-[E(X)]²',
  $mat_variance_random_variable_110$
Starting from

$$
\operatorname{Var}(X)
=
E[(X-\mu)^2],
$$

expand the square:

$$
(X-\mu)^2
=
X^2-2\mu X+\mu^2.
$$

Take expectations:

$$
\operatorname{Var}(X)
=
E(X^2)-2\mu E(X)+\mu^2.
$$

Since

$$
E(X)=\mu,
$$

we obtain

$$
\operatorname{Var}(X)
=
E(X^2)-2\mu^2+\mu^2.
$$

Therefore,

$$
\operatorname{Var}(X)
=
E(X^2)-[E(X)]^2.
$$

This computational identity is often easier to use than evaluating squared deviations directly.
  $mat_variance_random_variable_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving Var(X)=E(X²)-[E(X)]²'
  );

-- ------------------------------------------------------------
-- 120 · Affine transformations and scale invariance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Affine transformations and scale invariance',
  $mat_variance_random_variable_120$
For constants $a$ and $b$,

$$
\operatorname{Var}(aX+b)
=
a^2\operatorname{Var}(X).
$$

Indeed,

$$
E(aX+b)
=
a\mu+b.
$$

Hence

$$
aX+b-E(aX+b)
=
a(X-\mu).
$$

Therefore,

$$
\operatorname{Var}(aX+b)
=
E[a^2(X-\mu)^2]
=
a^2\operatorname{Var}(X).
$$

Adding a constant changes location but not dispersion.

Multiplying by $a$ scales standard deviation by

$$
|a|
$$

and variance by

$$
a^2.
$$
  $mat_variance_random_variable_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Provide a rigorous proof and make explicit where each assumption enters.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Affine transformations and scale invariance'
  );

-- ------------------------------------------------------------
-- 130 · Variance of sums and the role of covariance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Variance of sums and the role of covariance',
  $mat_variance_random_variable_130$
For random variables $X$ and $Y$ with finite second moments,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y)
+
2\operatorname{Cov}(X,Y).
$$

More generally,

$$
\operatorname{Var}\left(\sum_{i=1}^{n}a_iX_i\right)
=
\sum_i a_i^2\operatorname{Var}(X_i)
+
2\sum_{i<j}a_ia_j\operatorname{Cov}(X_i,X_j).
$$

If the variables are independent, the covariance terms vanish, so

$$
\operatorname{Var}\left(\sum_iX_i\right)
=
\sum_i\operatorname{Var}(X_i).
$$

Independence is sufficient but not necessary; zero covariance is enough for variance additivity.

This formula is fundamental in portfolio theory, meta-analysis, measurement error and sampling-distribution derivations.
  $mat_variance_random_variable_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance of sums and the role of covariance'
  );

-- ------------------------------------------------------------
-- 140 · Law of total variance
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'theorem',
  'Law of total variance',
  $mat_variance_random_variable_140$
The law of total variance decomposes uncertainty into within-group and between-group components:

$$
\operatorname{Var}(X)
=
E[\operatorname{Var}(X\mid Y)]
+
\operatorname{Var}[E(X\mid Y)].
$$

The first term measures average residual variation after conditioning on $Y$.

The second term measures how much conditional means vary across values of $Y$.

This identity is also called the **EVE decomposition**:

$$
\text{Expected conditional Variance}
+
\text{Variance of conditional Expectation}.
$$

It underlies random-effects models, ANOVA decompositions, hierarchical models and prediction theory.
  $mat_variance_random_variable_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'State and explain a reusable theorem with its assumptions and consequences.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Law of total variance'
  );

-- ------------------------------------------------------------
-- 150 · Variance, mean squared error and bias-variance decomposition
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Variance, mean squared error and bias-variance decomposition',
  $mat_variance_random_variable_150$
For an estimator $\hat\theta$ of a parameter $\theta$,

$$
\operatorname{MSE}(\hat\theta)
=
E[(\hat\theta-\theta)^2].
$$

Add and subtract $E(\hat\theta)$:

$$
\operatorname{MSE}(\hat\theta)
=
\operatorname{Var}(\hat\theta)
+
\operatorname{Bias}(\hat\theta)^2,
$$

where

$$
\operatorname{Bias}(\hat\theta)
=
E(\hat\theta)-\theta.
$$

Thus estimator quality involves both dispersion and systematic error.

A slightly biased estimator can sometimes have lower MSE than an unbiased estimator if the variance reduction is sufficiently large.

This trade-off appears in shrinkage estimation, regularisation, machine learning and Bayesian procedures.
  $mat_variance_random_variable_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance, mean squared error and bias-variance decomposition'
  );

-- ------------------------------------------------------------
-- 160 · Covariance matrices and quadratic forms
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Covariance matrices and quadratic forms',
  $mat_variance_random_variable_160$
For a random vector

$$
X=
(X_1,\ldots,X_p)^\top,
$$

the covariance matrix is

$$
\Sigma
=
E[(X-\mu)(X-\mu)^\top].
$$

For any fixed vector $a$,

$$
\operatorname{Var}(a^\top X)
=
a^\top\Sigma a.
$$

Because variance cannot be negative,

$$
a^\top\Sigma a\ge0
$$

for every $a$.

Therefore every covariance matrix is positive semidefinite.

This quadratic-form perspective generalises one-dimensional variance and is fundamental in multivariate normal theory, generalised least squares, principal components and uncertainty propagation.
  $mat_variance_random_variable_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Covariance matrices and quadratic forms'
  );

-- ------------------------------------------------------------
-- 170 · Worked variance calculation from moments
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked variance calculation from moments',
  $mat_variance_random_variable_170$
Suppose $X$ has PMF

$$
P(X=0)=0.2,
\quad
P(X=1)=0.5,
\quad
P(X=3)=0.3.
$$

Then

$$
E(X)
=
0(0.2)+1(0.5)+3(0.3)
=
1.4.
$$

Also,

$$
E(X^2)
=
0^2(0.2)+1^2(0.5)+3^2(0.3)
=
3.2.
$$

Therefore,

$$
\operatorname{Var}(X)
=
3.2-(1.4)^2
=
1.24.
$$

The standard deviation is

$$
\sqrt{1.24}
\approx1.114.
$$
  $mat_variance_random_variable_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop complete mathematical problem-solving through a worked example.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked variance calculation from moments'
  );

-- ------------------------------------------------------------
-- 180 · Population variance, sample variance and degrees of freedom
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Population variance, sample variance and degrees of freedom',
  $mat_variance_random_variable_180$
For IID observations

$$
X_1,\ldots,X_n
$$

with population variance $\sigma^2$, the sample variance is

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^{n}(X_i-\bar X)^2.
$$

Under finite second moments,

$$
E(S^2)=\sigma^2.
$$

The denominator $n-1$ corrects the downward bias that would arise from dividing the centred sum of squares by $n$ after estimating the mean from the same sample.

For normal populations, the stronger exact result holds:

$$
\frac{(n-1)S^2}{\sigma^2}
\sim
\chi^2_{n-1}.
$$

This connects descriptive variance to exact inferential theory.
  $mat_variance_random_variable_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Population variance, sample variance and degrees of freedom'
  );

-- ------------------------------------------------------------
-- 190 · Variance verification and simulation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Variance verification and simulation in R and Python',
  $mat_variance_random_variable_190$
## R

```r
set.seed(3)
x <- rnorm(100000, mean = 5, sd = 2)

mean(x)
var(x)
sd(x)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(3)
x = rng.normal(loc=5, scale=2, size=100_000)

x.mean()
x.var(ddof=1)
x.std(ddof=1)
```

The simulated sample variance should be close to the population value

$$
\sigma^2=4.
$$

Repeated simulation also reveals the sampling variability of $S^2$, which becomes a central object in inference for variance parameters.
  $mat_variance_random_variable_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Variance verification and simulation in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: variance changes spread, not centre
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: variance changes spread, not centre',
  $mat_variance_random_variable_200$
![Two densities with the same centre and different variances](/academic/random-variables-distributions/variance-random-variable.svg)

The two curves share the same mean but differ in dispersion.

A larger variance produces a wider distribution because probability is spread farther from the centre.

The figure also illustrates why comparing variances across different measurement scales can be misleading unless units and transformations are considered.
  $mat_variance_random_variable_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: variance changes spread, not centre'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: variance of a random variable
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: variance of a random variable',
  $mat_variance_random_variable_210$
Common errors include:

1. forgetting that variance uses squared units;
2. assuming
   $$
   \operatorname{Var}(X+Y)
   =
   \operatorname{Var}(X)+\operatorname{Var}(Y)
   $$
   without checking covariance;
3. treating variance as signed;
4. confusing population variance with sample variance;
5. assuming unbiasedness of $S^2$ implies unbiasedness of $S$;
6. ignoring whether second moments exist.

### Mastery check

If

$$
\operatorname{Var}(X)=9,
$$

then

$$
\operatorname{Var}(3X+7)
=
3^2(9)
=
81.
$$
  $mat_variance_random_variable_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability, MSc mathematical statistics and research inference.',
  'Expectation, second moments, covariance and elementary algebra.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance-random-variable'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: variance of a random variable'
  );


-- ============================================================
-- BERNOULLI-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Bernoulli distribution: the elementary binary model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Bernoulli distribution: the elementary binary model',
  $mat_bernoulli_distribution_100$
A Bernoulli random variable models one binary trial.

Write

$$
X\sim\operatorname{Bernoulli}(p),
\qquad
0\le p\le1.
$$

Its support is

$$
\{0,1\},
$$

with

$$
P(X=1)=p
$$

and

$$
P(X=0)=1-p.
$$

The PMF can be written compactly as

$$
P(X=x)
=
p^x(1-p)^{1-x},
\qquad
x\in\{0,1\}.
$$

The parameter $p$ is simultaneously:

- the probability of success;
- the mean;
- the expected value of the indicator.

Bernoulli variables are the atomic building blocks of binomial counts, binary regression and many indicator-based probability arguments.
  $mat_bernoulli_distribution_100$,
  100,
  'draft',
  'foundation',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bernoulli distribution: the elementary binary model'
  );

-- ------------------------------------------------------------
-- 110 · Mean, variance and higher moments of a Bernoulli variable
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mean, variance and higher moments of a Bernoulli variable',
  $mat_bernoulli_distribution_110$
Because

$$
X\in\{0,1\},
$$

we have

$$
X^r=X
$$

for every positive integer $r$.

Therefore,

$$
E(X)=p,
$$

and

$$
E(X^2)=p.
$$

Hence

$$
\operatorname{Var}(X)
=
E(X^2)-[E(X)]^2
=
p-p^2
=
p(1-p).
$$

The variance is maximised at

$$
p=\frac12,
$$

where

$$
\operatorname{Var}(X)=\frac14.
$$

Near $p=0$ or $p=1$, outcomes are nearly deterministic and variance approaches zero.
  $mat_bernoulli_distribution_110$,
  110,
  'draft',
  'foundation',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean, variance and higher moments of a Bernoulli variable'
  );

-- ------------------------------------------------------------
-- 120 · CDF, odds and logit parameterisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'CDF, odds and logit parameterisation',
  $mat_bernoulli_distribution_120$
The Bernoulli CDF is

$$
F_X(x)
=
\begin{cases}
0,&x<0,\\
1-p,&0\le x<1,\\
1,&x\ge1.
\end{cases}
$$

The success odds are

$$
\frac{p}{1-p}.
$$

The logit transformation is

$$
\operatorname{logit}(p)
=
\log\left(\frac{p}{1-p}\right).
$$

Its inverse is

$$
p
=
\frac{e^\eta}{1+e^\eta}.
$$

This unconstrained parameterisation maps

$$
\eta\in\mathbb R
$$

to probabilities in $(0,1)$ and forms the basis of logistic regression.
  $mat_bernoulli_distribution_120$,
  120,
  'draft',
  'foundation',
  3,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'CDF, odds and logit parameterisation'
  );

-- ------------------------------------------------------------
-- 130 · MGF, PGF and cumulants
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'MGF, PGF and cumulants',
  $mat_bernoulli_distribution_130$
The moment-generating function is

$$
M_X(t)
=
E(e^{tX})
=
(1-p)+pe^t.
$$

Hence

$$
M_X'(0)=p.
$$

The probability-generating function is

$$
G_X(s)
=
(1-p)+ps.
$$

For independent Bernoulli variables, products of these transforms produce the transform of their sum.

The cumulant-generating function is

$$
K_X(t)
=
\log[(1-p)+pe^t].
$$

Its first two derivatives at zero recover the mean and variance.

These transform relationships provide an efficient route from Bernoulli trials to the binomial distribution.
  $mat_bernoulli_distribution_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'MGF, PGF and cumulants'
  );

-- ------------------------------------------------------------
-- 140 · Bernoulli likelihood and maximum likelihood estimation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bernoulli likelihood and maximum likelihood estimation',
  $mat_bernoulli_distribution_140$
For IID Bernoulli observations

$$
X_1,\ldots,X_n,
$$

the likelihood is

$$
L(p)
=
\prod_{i=1}^{n}
p^{X_i}(1-p)^{1-X_i}.
$$

Let

$$
S=\sum_{i=1}^{n}X_i.
$$

Then

$$
L(p)
=
p^S(1-p)^{n-S}.
$$

The log-likelihood is

$$
\ell(p)
=
S\log p+(n-S)\log(1-p).
$$

Differentiating and setting the score to zero gives

$$
\hat p
=
\frac{S}{n}
=
\bar X.
$$

Thus the sample proportion is the Bernoulli MLE.
  $mat_bernoulli_distribution_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bernoulli likelihood and maximum likelihood estimation'
  );

-- ------------------------------------------------------------
-- 150 · Bernoulli distribution as an exponential family
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bernoulli distribution as an exponential family',
  $mat_bernoulli_distribution_150$
The Bernoulli PMF can be rewritten as

$$
p(x;\eta)
=
\exp\{x\eta-\log(1+e^\eta)\},
$$

where

$$
\eta=\log\frac{p}{1-p}.
$$

This is canonical exponential-family form.

The sufficient statistic for an IID sample is

$$
\sum_iX_i.
$$

The log-partition function is

$$
A(\eta)
=
\log(1+e^\eta).
$$

Its derivatives yield

$$
A'(\eta)=p
$$

and

$$
A''(\eta)=p(1-p).
$$

This structure explains why the logit is the canonical link for Bernoulli/binomial GLMs.
  $mat_bernoulli_distribution_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bernoulli distribution as an exponential family'
  );

-- ------------------------------------------------------------
-- 160 · Bernoulli variables, logistic regression and binary outcomes
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Bernoulli variables, logistic regression and binary outcomes',
  $mat_bernoulli_distribution_160$
In logistic regression,

$$
Y_i\mid X_i
\sim
\operatorname{Bernoulli}(p_i),
$$

with

$$
\log\frac{p_i}{1-p_i}
=
X_i^\top\beta.
$$

The Bernoulli model supplies the conditional variance

$$
\operatorname{Var}(Y_i\mid X_i)
=
p_i(1-p_i).
$$

Regression coefficients act on the log-odds scale.

Exponentiating a coefficient gives an odds ratio for a one-unit predictor change, holding other model terms fixed.

Thus the elementary Bernoulli distribution is directly embedded in a major class of applied statistical models.
  $mat_bernoulli_distribution_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bernoulli variables, logistic regression and binary outcomes'
  );

-- ------------------------------------------------------------
-- 170 · Beta-Bernoulli Bayesian updating
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Beta-Bernoulli Bayesian updating',
  $mat_bernoulli_distribution_170$
Suppose

$$
p\sim\operatorname{Beta}(\alpha,\beta)
$$

before observing a Bernoulli trial.

After observing

$$
X=x,
$$

the posterior is

$$
p\mid X=x
\sim
\operatorname{Beta}(\alpha+x,\beta+1-x).
$$

After $n$ IID Bernoulli observations with $S$ successes,

$$
p\mid X_1,\ldots,X_n
\sim
\operatorname{Beta}(\alpha+S,\beta+n-S).
$$

This conjugate structure makes the Bernoulli model a canonical introduction to Bayesian learning.
  $mat_bernoulli_distribution_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Beta-Bernoulli Bayesian updating'
  );

-- ------------------------------------------------------------
-- 180 · Worked Bernoulli inference example
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'worked_example',
  'Worked Bernoulli inference example',
  $mat_bernoulli_distribution_180$
Suppose $n=20$ independent binary trials produce $13$ successes.

The MLE is

$$
\hat p=\frac{13}{20}=0.65.
$$

The fitted Bernoulli variance is

$$
\hat p(1-\hat p)
=
0.65(0.35)
=
0.2275.
$$

For a Beta$(2,2)$ prior, the posterior is

$$
p\mid\text{data}
\sim
\operatorname{Beta}(15,9).
$$

The posterior mean is

$$
\frac{15}{24}
=
0.625.
$$

The posterior mean is pulled toward the prior centre relative to the raw sample proportion.
  $mat_bernoulli_distribution_180$,
  180,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Develop complete mathematical problem-solving through a worked example.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Worked Bernoulli inference example'
  );

-- ------------------------------------------------------------
-- 190 · Bernoulli simulation and likelihood in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Bernoulli simulation and likelihood in R and Python',
  $mat_bernoulli_distribution_190$
## R

```r
set.seed(4)
x <- rbinom(100000, size = 1, prob = 0.35)

mean(x)
var(x)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(4)
x = rng.binomial(1, 0.35, size=100_000)

x.mean()
x.var(ddof=1)
```

The theoretical mean is

$$
0.35,
$$

and the variance is

$$
0.35(0.65)=0.2275.
$$
  $mat_bernoulli_distribution_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Bernoulli simulation and likelihood in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: Bernoulli probability mass
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: Bernoulli probability mass',
  $mat_bernoulli_distribution_200$
![Bernoulli probability mass at zero and one](/academic/random-variables-distributions/bernoulli-distribution.svg)

A Bernoulli distribution has only two support points.

Changing $p$ transfers mass between $0$ and $1$.

At $p=0.5$, uncertainty is largest. As $p$ approaches $0$ or $1$, the distribution becomes increasingly concentrated at one outcome.
  $mat_bernoulli_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: Bernoulli probability mass'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: Bernoulli distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Bernoulli distribution',
  $mat_bernoulli_distribution_210$
Common errors include:

1. using Bernoulli for more than one trial without clarifying the model;
2. forgetting that support is exactly $\{0,1\}$ under the standard coding;
3. confusing $p$ with odds;
4. assuming variance equals $p$ rather than $p(1-p)$;
5. treating logistic-regression coefficients as probability differences;
6. forgetting that recoding success/failure changes the interpretation of $p$.

### Mastery check

If

$$
X\sim\operatorname{Bernoulli}(0.8),
$$

then

$$
E(X)=0.8
$$

and

$$
\operatorname{Var}(X)=0.16.
$$
  $mat_bernoulli_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through binary-data modelling and Bayesian inference.',
  'Discrete random variables, PMFs and elementary likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'bernoulli-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Bernoulli distribution'
  );


-- ============================================================
-- BINOMIAL-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Binomial distribution from repeated Bernoulli trials
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Binomial distribution from repeated Bernoulli trials',
  $mat_binomial_distribution_100$
Let

$$
X=\sum_{i=1}^{n}X_i,
$$

where

$$
X_i\overset{\text{iid}}{\sim}\operatorname{Bernoulli}(p).
$$

Then

$$
X\sim\operatorname{Binomial}(n,p).
$$

The support is

$$
\{0,1,\ldots,n\}.
$$

The PMF is

$$
P(X=k)
=
\binom{n}{k}p^k(1-p)^{n-k}.
$$

The model requires a fixed number of trials, binary outcomes, common success probability and independence under the classical formulation.
  $mat_binomial_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Binomial distribution from repeated Bernoulli trials'
  );

-- ------------------------------------------------------------
-- 110 · Deriving the binomial PMF combinatorially
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Deriving the binomial PMF combinatorially',
  $mat_binomial_distribution_110$
For one particular sequence containing $k$ successes and $n-k$ failures, independence gives probability

$$
p^k(1-p)^{n-k}.
$$

There are

$$
\binom{n}{k}
$$

ways to choose which $k$ trial positions are successes.

Therefore,

$$
P(X=k)
=
\binom{n}{k}p^k(1-p)^{n-k}.
$$

Normalisation follows from the binomial theorem:

$$
\sum_{k=0}^{n}
\binom{n}{k}p^k(1-p)^{n-k}
=
[p+(1-p)]^n
=
1.
$$
  $mat_binomial_distribution_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Deriving the binomial PMF combinatorially'
  );

-- ------------------------------------------------------------
-- 120 · Mean, variance, MGF and PGF
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mean, variance, MGF and PGF',
  $mat_binomial_distribution_120$
Because

$$
X=\sum_{i=1}^{n}X_i
$$

with independent Bernoulli variables,

$$
E(X)
=
np,
$$

and

$$
\operatorname{Var}(X)
=
np(1-p).
$$

The MGF is

$$
M_X(t)
=
[1-p+pe^t]^n.
$$

The PGF is

$$
G_X(s)
=
[1-p+ps]^n.
$$

These expressions follow directly from independence and product factorisation of transforms.

They also show why binomial moments scale naturally with $n$.
  $mat_binomial_distribution_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean, variance, MGF and PGF'
  );

-- ------------------------------------------------------------
-- 130 · Recurrence, mode and shape of the binomial PMF
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Recurrence, mode and shape of the binomial PMF',
  $mat_binomial_distribution_130$
Adjacent probabilities satisfy

$$
\frac{P(X=k+1)}{P(X=k)}
=
\frac{n-k}{k+1}
\frac{p}{1-p}.
$$

This recurrence is useful computationally and reveals where the PMF changes from increasing to decreasing.

A mode is typically near

$$
(n+1)p.
$$

The distribution is symmetric when

$$
p=\frac12.
$$

For $p<1/2$ it is usually right-skewed, while for $p>1/2$ it is left-skewed.

As $n$ grows with $p$ fixed away from the boundaries, the distribution becomes increasingly concentrated relative to its mean.
  $mat_binomial_distribution_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Recurrence, mode and shape of the binomial PMF'
  );

-- ------------------------------------------------------------
-- 140 · Tail probabilities, complements and exact calculations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'application',
  'Tail probabilities, complements and exact calculations',
  $mat_binomial_distribution_140$
Binomial questions often concern tail events.

For example,

$$
P(X\ge1)
=
1-P(X=0)
=
1-(1-p)^n.
$$

More generally,

$$
P(X\ge k)
=
1-P(X\le k-1).
$$

CDF methods are usually more numerically stable than manually summing many upper-tail terms.

Exact binomial calculations remain important in quality control, genetics, clinical response counts and finite repeated-trial designs.
  $mat_binomial_distribution_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Connect the mathematical result to an applied probability or statistical setting.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Tail probabilities, complements and exact calculations'
  );

-- ------------------------------------------------------------
-- 150 · Poisson approximation to the binomial
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Poisson approximation to the binomial',
  $mat_binomial_distribution_150$
Let

$$
X_n\sim\operatorname{Binomial}(n,p_n)
$$

with

$$
np_n\to\lambda
$$

while

$$
p_n\to0.
$$

For fixed $k$,

$$
P(X_n=k)
=
\binom{n}{k}p_n^k(1-p_n)^{n-k}.
$$

Using

$$
p_n\approx\frac{\lambda}{n}
$$

and standard limits,

$$
\binom{n}{k}\left(\frac{\lambda}{n}\right)^k
\to
\frac{\lambda^k}{k!},
$$

while

$$
\left(1-\frac{\lambda}{n}\right)^n
\to
e^{-\lambda}.
$$

Therefore,

$$
P(X_n=k)
\to
e^{-\lambda}\frac{\lambda^k}{k!}.
$$

This is the classical rare-event Poisson limit.
  $mat_binomial_distribution_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson approximation to the binomial'
  );

-- ------------------------------------------------------------
-- 160 · Normal approximation and continuity correction
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Normal approximation and continuity correction',
  $mat_binomial_distribution_160$
For large $n$, when neither $np$ nor $n(1-p)$ is too small,

$$
X\sim\operatorname{Binomial}(n,p)
$$

can be approximated by

$$
Y\sim N(np,np(1-p)).
$$

Because $X$ is discrete and $Y$ continuous, a continuity correction improves approximation.

For example,

$$
P(X\le k)
$$

is approximated by

$$
P(Y\le k+0.5).
$$

The approximation is a specific manifestation of the central limit theorem applied to a sum of IID Bernoulli variables.
  $mat_binomial_distribution_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal approximation and continuity correction'
  );

-- ------------------------------------------------------------
-- 170 · Binomial likelihood, score and MLE
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Binomial likelihood, score and MLE',
  $mat_binomial_distribution_170$
For an observed count $X=x$ from $n$ Bernoulli trials,

$$
L(p)
\propto
p^x(1-p)^{n-x}.
$$

The combinatorial factor does not depend on $p$ and therefore does not affect the MLE.

The log-likelihood is

$$
\ell(p)
=
x\log p+(n-x)\log(1-p)+\text{constant}.
$$

Differentiating gives the score

$$
U(p)
=
\frac{x}{p}
-
\frac{n-x}{1-p}.
$$

Setting $U(p)=0$ yields

$$
\hat p=\frac{x}{n}.
$$

This likelihood is also the foundation for likelihood-ratio inference and binomial GLMs.
  $mat_binomial_distribution_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Binomial likelihood, score and MLE'
  );

-- ------------------------------------------------------------
-- 180 · Binomial GLMs, overdispersion and dependence
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Binomial GLMs, overdispersion and dependence',
  $mat_binomial_distribution_180$
A binomial GLM models

$$
Y_i\sim\operatorname{Binomial}(n_i,p_i)
$$

with a link such as

$$
\operatorname{logit}(p_i)=X_i^\top\beta.
$$

The classical conditional variance is

$$
n_ip_i(1-p_i).
$$

Observed variance larger than this model expects may indicate **overdispersion**.

Possible causes include heterogeneity in $p_i$, clustering or unmodelled dependence between binary trials.

Thus real research applications often require checking whether the elementary independent-trial assumptions are credible.
  $mat_binomial_distribution_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Binomial GLMs, overdispersion and dependence'
  );

-- ------------------------------------------------------------
-- 190 · Binomial probabilities and simulation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Binomial probabilities and simulation in R and Python',
  $mat_binomial_distribution_190$
## R

```r
dbinom(3, size = 10, prob = 0.3)
pbinom(3, size = 10, prob = 0.3)

set.seed(5)
x <- rbinom(100000, size = 10, prob = 0.3)

mean(x)
var(x)
```

## Python

```python
import numpy as np
from scipy.stats import binom

binom.pmf(3, n=10, p=0.3)
binom.cdf(3, n=10, p=0.3)

rng = np.random.default_rng(5)
x = rng.binomial(10, 0.3, size=100_000)

x.mean()
x.var(ddof=1)
```
  $mat_binomial_distribution_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Binomial probabilities and simulation in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: the shape of a binomial count distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: the shape of a binomial count distribution',
  $mat_binomial_distribution_200$
![Illustrative binomial probability mass function](/academic/random-variables-distributions/binomial-distribution.svg)

The binomial PMF is discrete and bounded between $0$ and $n$.

Its centre is controlled by

$$
np,
$$

while its spread is controlled by

$$
np(1-p).
$$

Changing $p$ shifts the centre and alters skewness; increasing $n$ generally makes the distribution look smoother on an appropriate scale.
  $mat_binomial_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: the shape of a binomial count distribution'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: binomial distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: binomial distribution',
  $mat_binomial_distribution_210$
Common errors include:

1. using a binomial model when trials are not independent;
2. allowing the success probability to change across trials without changing the model;
3. confusing a binomial count with a Bernoulli single trial;
4. forgetting the coefficient
   $$
   \binom nk;
   $$
5. applying normal or Poisson approximations without checking the regime;
6. ignoring overdispersion in grouped binary data.

### Mastery check

If

$$
X\sim\operatorname{Binomial}(20,0.2),
$$

then

$$
E(X)=4
$$

and

$$
\operatorname{Var}(X)=3.2.
$$
  $mat_binomial_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through GLMs and asymptotic approximation.',
  'Bernoulli trials, independence, combinations and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'binomial-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: binomial distribution'
  );


-- ============================================================
-- POISSON-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Poisson distribution for event counts
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Poisson distribution for event counts',
  $mat_poisson_distribution_100$
A Poisson random variable with rate parameter $\lambda>0$ has PMF

$$
P(X=k)
=
e^{-\lambda}\frac{\lambda^k}{k!},
\qquad
k=0,1,2,\ldots
$$

and notation

$$
X\sim\operatorname{Poisson}(\lambda).
$$

The parameter $\lambda$ is both the mean and variance:

$$
E(X)=\lambda,
$$

$$
\operatorname{Var}(X)=\lambda.
$$

Poisson models are natural for counts of events in a fixed exposure interval when an underlying constant-rate, independent-increments mechanism is plausible.
  $mat_poisson_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson distribution for event counts'
  );

-- ------------------------------------------------------------
-- 110 · Normalisation and recurrence of the Poisson PMF
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Normalisation and recurrence of the Poisson PMF',
  $mat_poisson_distribution_110$
The PMF sums to one because

$$
\sum_{k=0}^{\infty}
e^{-\lambda}\frac{\lambda^k}{k!}
=
e^{-\lambda}
\sum_{k=0}^{\infty}\frac{\lambda^k}{k!}
=
e^{-\lambda}e^\lambda
=
1.
$$

Adjacent probabilities satisfy

$$
\frac{P(X=k+1)}{P(X=k)}
=
\frac{\lambda}{k+1}.
$$

This recurrence reveals that probabilities increase while

$$
k+1<\lambda
$$

and decrease after the mode region.

It is also computationally useful because large factorials need not be evaluated directly.
  $mat_poisson_distribution_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normalisation and recurrence of the Poisson PMF'
  );

-- ------------------------------------------------------------
-- 120 · Mean, variance, MGF and PGF of a Poisson variable
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mean, variance, MGF and PGF of a Poisson variable',
  $mat_poisson_distribution_120$
The probability-generating function is

$$
G_X(s)
=
E(s^X)
=
\exp\{\lambda(s-1)\}.
$$

The MGF follows by substituting

$$
s=e^t:
$$

$$
M_X(t)
=
\exp\{\lambda(e^t-1)\}.
$$

Differentiating,

$$
E(X)=\lambda.
$$

The second derivative gives

$$
E[X(X-1)]=\lambda^2.
$$

Therefore,

$$
E(X^2)=\lambda^2+\lambda,
$$

and

$$
\operatorname{Var}(X)=\lambda.
$$
  $mat_poisson_distribution_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean, variance, MGF and PGF of a Poisson variable'
  );

-- ------------------------------------------------------------
-- 130 · Additivity of independent Poisson random variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Additivity of independent Poisson random variables',
  $mat_poisson_distribution_130$
If

$$
X\sim\operatorname{Poisson}(\lambda_1)
$$

and

$$
Y\sim\operatorname{Poisson}(\lambda_2)
$$

are independent, then

$$
X+Y
\sim
\operatorname{Poisson}(\lambda_1+\lambda_2).
$$

Using MGFs,

$$
M_{X+Y}(t)
=
M_X(t)M_Y(t).
$$

Hence

$$
M_{X+Y}(t)
=
\exp\{\lambda_1(e^t-1)\}
\exp\{\lambda_2(e^t-1)\},
$$

so

$$
M_{X+Y}(t)
=
\exp\{(\lambda_1+\lambda_2)(e^t-1)\}.
$$

This is the MGF of a Poisson distribution with summed rate.
  $mat_poisson_distribution_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Provide a rigorous proof and make explicit where each assumption enters.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Additivity of independent Poisson random variables'
  );

-- ------------------------------------------------------------
-- 140 · Poisson thinning and superposition
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Poisson thinning and superposition',
  $mat_poisson_distribution_140$
Suppose

$$
N\sim\operatorname{Poisson}(\lambda),
$$

and each event is independently classified as type A with probability $p$.

Then the number of type-A events satisfies

$$
N_A\sim\operatorname{Poisson}(p\lambda),
$$

while the remaining count satisfies

$$
N_B\sim\operatorname{Poisson}((1-p)\lambda).
$$

Moreover, $N_A$ and $N_B$ are independent.

Conversely, independent Poisson processes can be superposed, adding their rates.

These properties are fundamental in queueing, epidemiological incidence, insurance claims, telecommunications and spatial point processes.
  $mat_poisson_distribution_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson thinning and superposition'
  );

-- ------------------------------------------------------------
-- 150 · Poisson as a rare-event limit of the binomial
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Poisson as a rare-event limit of the binomial',
  $mat_poisson_distribution_150$
If

$$
X_n\sim\operatorname{Binomial}(n,p_n)
$$

with

$$
np_n\to\lambda
$$

and $p_n\to0$, then for fixed $k$,

$$
P(X_n=k)
\to
e^{-\lambda}\frac{\lambda^k}{k!}.
$$

This limiting mechanism explains why Poisson models often approximate counts arising from many opportunities for individually rare events.

The approximation is not simply about a small probability: it also requires the number of opportunities to be large in a way that keeps the expected count finite.
  $mat_poisson_distribution_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson as a rare-event limit of the binomial'
  );

-- ------------------------------------------------------------
-- 160 · Poisson processes and exponential waiting times
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Poisson processes and exponential waiting times',
  $mat_poisson_distribution_160$
For a homogeneous Poisson process with rate $\lambda$,

$$
N(t)\sim\operatorname{Poisson}(\lambda t).
$$

The waiting time $T_1$ to the first event satisfies

$$
P(T_1>t)
=
P(N(t)=0)
=
e^{-\lambda t}.
$$

Therefore,

$$
T_1\sim\operatorname{Exponential}(\lambda).
$$

The waiting time to the $r$th event has a gamma/Erlang distribution.

This count-waiting-time duality unifies the Poisson, exponential and gamma families.
  $mat_poisson_distribution_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson processes and exponential waiting times'
  );

-- ------------------------------------------------------------
-- 170 · Poisson likelihood and maximum likelihood estimation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Poisson likelihood and maximum likelihood estimation',
  $mat_poisson_distribution_170$
For IID observations

$$
X_1,\ldots,X_n
\sim
\operatorname{Poisson}(\lambda),
$$

the likelihood is

$$
L(\lambda)
=
\prod_{i=1}^{n}
e^{-\lambda}\frac{\lambda^{X_i}}{X_i!}.
$$

The log-likelihood is

$$
\ell(\lambda)
=
-n\lambda
+
\left(\sum_iX_i\right)\log\lambda
-
\sum_i\log(X_i!).
$$

Differentiating,

$$
U(\lambda)
=
-n+\frac{\sum_iX_i}{\lambda}.
$$

Thus

$$
\hat\lambda
=
\bar X.
$$
  $mat_poisson_distribution_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson likelihood and maximum likelihood estimation'
  );

-- ------------------------------------------------------------
-- 180 · Poisson regression, exposure and overdispersion
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Poisson regression, exposure and overdispersion',
  $mat_poisson_distribution_180$
For count outcomes with varying exposure $t_i$, a common model is

$$
Y_i\sim\operatorname{Poisson}(\mu_i)
$$

with

$$
\log\mu_i
=
\log t_i
+
X_i^\top\beta.
$$

The term

$$
\log t_i
$$

acts as an **offset**, allowing rates to be compared across different exposure durations or population sizes.

The Poisson model imposes

$$
\operatorname{Var}(Y_i\mid X_i)=E(Y_i\mid X_i).
$$

When observed variation greatly exceeds the mean, analysts may consider quasi-Poisson, negative-binomial or hierarchical models.
  $mat_poisson_distribution_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson regression, exposure and overdispersion'
  );

-- ------------------------------------------------------------
-- 190 · Poisson simulation and probability calculations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Poisson simulation and probability calculations',
  $mat_poisson_distribution_190$
## R

```r
dpois(4, lambda = 3.5)
ppois(4, lambda = 3.5)

set.seed(6)
x <- rpois(100000, lambda = 3.5)

mean(x)
var(x)
```

## Python

```python
import numpy as np
from scipy.stats import poisson

poisson.pmf(4, mu=3.5)
poisson.cdf(4, mu=3.5)

rng = np.random.default_rng(6)
x = rng.poisson(3.5, size=100_000)

x.mean()
x.var(ddof=1)
```
  $mat_poisson_distribution_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Poisson simulation and probability calculations'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: Poisson count probabilities
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: Poisson count probabilities',
  $mat_poisson_distribution_200$
![Illustrative Poisson probability mass function](/academic/random-variables-distributions/poisson-distribution.svg)

The Poisson distribution is concentrated on non-negative integers.

For small $\lambda$ it is strongly right-skewed.

As $\lambda$ increases, the distribution becomes more symmetric and can often be approximated by a normal distribution with mean and variance both equal to $\lambda$.
  $mat_poisson_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: Poisson count probabilities'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: Poisson distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: Poisson distribution',
  $mat_poisson_distribution_210$
Common errors include:

1. using Poisson merely because an outcome is a count;
2. ignoring exposure time or population size;
3. assuming mean equals variance in real data without checking fit;
4. forgetting independence or independent-increment assumptions in process interpretations;
5. treating overdispersion as a harmless detail;
6. using the binomial-to-Poisson approximation outside a rare-event regime.

### Mastery check

If

$$
X\sim\operatorname{Poisson}(4),
$$

then

$$
P(X=0)=e^{-4}
$$

and

$$
E(X)=\operatorname{Var}(X)=4.
$$
  $mat_poisson_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through count-process and regression modelling.',
  'Discrete random variables, exponential series and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'poisson-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: Poisson distribution'
  );


-- ============================================================
-- EXPONENTIAL-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Exponential distribution: density, CDF, survival and hazard
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Exponential distribution: density, CDF, survival and hazard',
  $mat_exponential_distribution_100$
For rate $\lambda>0$,

$$
X\sim\operatorname{Exponential}(\lambda)
$$

has density

$$
f_X(x)
=
\lambda e^{-\lambda x},
\qquad
x\ge0.
$$

The CDF is

$$
F_X(x)
=
1-e^{-\lambda x},
\qquad
x\ge0.
$$

The survival function is

$$
S_X(x)
=
e^{-\lambda x}.
$$

The hazard is constant:

$$
h(x)
=
\frac{f(x)}{S(x)}
=
\lambda.
$$

The constant-hazard property distinguishes the exponential model within standard lifetime distributions.
  $mat_exponential_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exponential distribution: density, CDF, survival and hazard'
  );

-- ------------------------------------------------------------
-- 110 · Mean, variance, quantiles and MGF
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mean, variance, quantiles and MGF',
  $mat_exponential_distribution_110$
The mean is

$$
E(X)
=
\int_0^\infty x\lambda e^{-\lambda x}\,dx
=
\frac1\lambda.
$$

The variance is

$$
\operatorname{Var}(X)
=
\frac1{\lambda^2}.
$$

The $p$th quantile solves

$$
1-e^{-\lambda q_p}=p,
$$

giving

$$
q_p
=
-\frac{\log(1-p)}{\lambda}.
$$

The MGF is

$$
M_X(t)
=
\frac{\lambda}{\lambda-t},
\qquad
t<\lambda.
$$
  $mat_exponential_distribution_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean, variance, quantiles and MGF'
  );

-- ------------------------------------------------------------
-- 120 · Memoryless property of the exponential distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Memoryless property of the exponential distribution',
  $mat_exponential_distribution_120$
For $s,t\ge0$,

$$
P(X>s+t\mid X>s)
=
\frac{P(X>s+t)}{P(X>s)}.
$$

Using the survival function,

$$
=
\frac{e^{-\lambda(s+t)}}{e^{-\lambda s}}
=
e^{-\lambda t}.
$$

But

$$
e^{-\lambda t}
=
P(X>t).
$$

Therefore,

$$
P(X>s+t\mid X>s)
=
P(X>t).
$$

The remaining waiting-time distribution does not depend on elapsed time.

Under suitable regularity conditions, the exponential distribution is the unique continuous distribution with this memoryless property.
  $mat_exponential_distribution_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Provide a rigorous proof and make explicit where each assumption enters.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Memoryless property of the exponential distribution'
  );

-- ------------------------------------------------------------
-- 130 · Rate, mean and scale parameterisations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Rate, mean and scale parameterisations',
  $mat_exponential_distribution_130$
The exponential distribution is often parameterised either by rate

$$
\lambda
$$

or by scale

$$
\theta=\frac1\lambda.
$$

Under the rate parameterisation,

$$
E(X)=\frac1\lambda.
$$

Under the scale parameterisation,

$$
E(X)=\theta.
$$

Confusing these conventions is a common source of numerical errors across software and textbooks.

A good analysis should always state explicitly which parameterisation is being used.
  $mat_exponential_distribution_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Rate, mean and scale parameterisations'
  );

-- ------------------------------------------------------------
-- 140 · Inverse-transform simulation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Inverse-transform simulation',
  $mat_exponential_distribution_140$
Let

$$
U\sim\operatorname{Uniform}(0,1).
$$

For an exponential variable,

$$
F(x)=1-e^{-\lambda x}.
$$

Set

$$
U=F(X).
$$

Then

$$
U=1-e^{-\lambda X}.
$$

Therefore,

$$
X
=
-\frac1\lambda\log(1-U).
$$

Since $1-U$ is also uniform on $(0,1)$,

$$
X
=
-\frac1\lambda\log U
$$

is an equivalent simulation formula.
  $mat_exponential_distribution_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Inverse-transform simulation'
  );

-- ------------------------------------------------------------
-- 150 · Exponential waiting times in a Poisson process
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Exponential waiting times in a Poisson process',
  $mat_exponential_distribution_150$
If $N(t)$ is a homogeneous Poisson process with rate $\lambda$, the waiting time $T_1$ to the first event satisfies

$$
P(T_1>t)
=
P(N(t)=0)
=
e^{-\lambda t}.
$$

Thus

$$
T_1\sim\operatorname{Exponential}(\lambda).
$$

Independent inter-arrival times are also exponential with the same rate.

Summing $r$ such waiting times yields an Erlang, hence gamma, distribution.

This provides a structural link among three major distribution families.
  $mat_exponential_distribution_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exponential waiting times in a Poisson process'
  );

-- ------------------------------------------------------------
-- 160 · Exponential likelihood with complete and censored data
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Exponential likelihood with complete and censored data',
  $mat_exponential_distribution_160$
For complete IID observations,

$$
X_i\sim\operatorname{Exponential}(\lambda),
$$

the likelihood is

$$
L(\lambda)
=
\lambda^n
\exp\left(
-\lambda\sum_iX_i
\right).
$$

With right censoring, individual likelihood contributions take the form

$$
f(t_i)^{\delta_i}S(t_i)^{1-\delta_i},
$$

where $\delta_i=1$ denotes an observed event.

For the exponential model,

$$
L(\lambda)
=
\lambda^{\sum_i\delta_i}
\exp\left(
-\lambda\sum_i t_i
\right).
$$

This illustrates why survival functions are as important as densities in event-time inference.
  $mat_exponential_distribution_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exponential likelihood with complete and censored data'
  );

-- ------------------------------------------------------------
-- 170 · MLE of the exponential rate
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'MLE of the exponential rate',
  $mat_exponential_distribution_170$
For complete observations,

$$
\ell(\lambda)
=
n\log\lambda
-
\lambda\sum_iX_i.
$$

The score is

$$
U(\lambda)
=
\frac n\lambda
-
\sum_iX_i.
$$

Setting the score to zero gives

$$
\hat\lambda
=
\frac n{\sum_iX_i}
=
\frac1{\bar X}.
$$

The MLE of mean lifetime

$$
\theta=\frac1\lambda
$$

is therefore

$$
\hat\theta=\bar X.
$$
  $mat_exponential_distribution_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'MLE of the exponential rate'
  );

-- ------------------------------------------------------------
-- 180 · Hazard interpretation and limitations of the exponential model
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Hazard interpretation and limitations of the exponential model',
  $mat_exponential_distribution_180$
The exponential model assumes

$$
h(t)=\lambda,
$$

a constant instantaneous event rate.

This may be plausible for some memoryless failure mechanisms but unrealistic for ageing, disease progression or recovery processes whose risk changes over time.

A Weibull model allows monotone changing hazards, while gamma waiting-time structures arise from accumulated event stages.

Thus the exponential distribution is both a useful model and an important benchmark against which richer survival models are compared.
  $mat_exponential_distribution_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Hazard interpretation and limitations of the exponential model'
  );

-- ------------------------------------------------------------
-- 190 · Exponential probabilities and simulation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Exponential probabilities and simulation in R and Python',
  $mat_exponential_distribution_190$
## R

```r
pexp(2, rate = 0.5)
1 - pexp(2, rate = 0.5)

set.seed(7)
x <- rexp(100000, rate = 0.5)

mean(x)
var(x)
```

## Python

```python
import numpy as np
from scipy.stats import expon

expon.cdf(2, scale=2)
expon.sf(2, scale=2)

rng = np.random.default_rng(7)
x = rng.exponential(scale=2, size=100_000)

x.mean()
x.var(ddof=1)
```
  $mat_exponential_distribution_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exponential probabilities and simulation in R and Python'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: exponential density and survival
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: exponential density and survival',
  $mat_exponential_distribution_200$
![Exponential density and survival function](/academic/random-variables-distributions/exponential-distribution.svg)

The density declines exponentially while the survival function also decays exponentially.

Because

$$
-\log S(t)=\lambda t,
$$

a plot of cumulative hazard against time is linear under an exponential model.

This graphical relationship is frequently used when assessing lifetime models.
  $mat_exponential_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: exponential density and survival'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: exponential distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: exponential distribution',
  $mat_exponential_distribution_210$
Common errors include:

1. confusing rate and scale;
2. applying memorylessness to arbitrary lifetime distributions;
3. interpreting a decreasing density as a decreasing hazard;
4. ignoring censoring in likelihood construction;
5. forgetting that support begins at zero;
6. treating the mean as $\lambda$ instead of $1/\lambda$ under rate parameterisation.

### Mastery check

If

$$
X\sim\operatorname{Exponential}(0.5),
$$

then

$$
E(X)=2
$$

and

$$
P(X>3)=e^{-1.5}.
$$
  $mat_exponential_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through survival and event-history modelling.',
  'Continuous random variables, integration, survival functions and likelihood.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'exponential-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: exponential distribution'
  );


-- ============================================================
-- GAMMA-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Gamma distribution: shape-rate and shape-scale forms
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Gamma distribution: shape-rate and shape-scale forms',
  $mat_gamma_distribution_100$
Under the shape-rate parameterisation,

$$
X\sim\operatorname{Gamma}(\alpha,\beta)
$$

has density

$$
f(x)
=
\frac{\beta^\alpha}{\Gamma(\alpha)}
x^{\alpha-1}e^{-\beta x},
\qquad
x>0,
$$

with

$$
\alpha>0,
\qquad
\beta>0.
$$

Here $\alpha$ is the shape and $\beta$ is the rate.

Under the shape-scale parameterisation,

$$
\theta=\frac1\beta
$$

and

$$
f(x)
=
\frac{1}{\Gamma(\alpha)\theta^\alpha}
x^{\alpha-1}e^{-x/\theta}.
$$

Always identify which convention is used before interpreting software output.
  $mat_gamma_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gamma distribution: shape-rate and shape-scale forms'
  );

-- ------------------------------------------------------------
-- 110 · Gamma function and density normalisation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Gamma function and density normalisation',
  $mat_gamma_distribution_110$
The Gamma function is

$$
\Gamma(\alpha)
=
\int_0^\infty
u^{\alpha-1}e^{-u}\,du.
$$

To verify gamma-density normalisation, consider

$$
\int_0^\infty
\frac{\beta^\alpha}{\Gamma(\alpha)}
x^{\alpha-1}e^{-\beta x}\,dx.
$$

Use

$$
u=\beta x,
\qquad
dx=\frac{du}{\beta}.
$$

Then the integral becomes

$$
\frac1{\Gamma(\alpha)}
\int_0^\infty
u^{\alpha-1}e^{-u}\,du
=
1.
$$

For positive integers $n$,

$$
\Gamma(n)=(n-1)!.
$$
  $mat_gamma_distribution_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gamma function and density normalisation'
  );

-- ------------------------------------------------------------
-- 120 · Mean, variance and MGF of the gamma distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Mean, variance and MGF of the gamma distribution',
  $mat_gamma_distribution_120$
For the shape-rate parameterisation,

$$
E(X)
=
\frac{\alpha}{\beta},
$$

and

$$
\operatorname{Var}(X)
=
\frac{\alpha}{\beta^2}.
$$

The MGF is

$$
M_X(t)
=
\left(
\frac{\beta}{\beta-t}
\right)^\alpha,
\qquad
t<\beta.
$$

Therefore,

$$
K_X(t)
=
-\alpha\log\left(1-\frac t\beta\right).
$$

Differentiating $K_X$ at zero yields the first two cumulants directly.
  $mat_gamma_distribution_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Mean, variance and MGF of the gamma distribution'
  );

-- ------------------------------------------------------------
-- 130 · Exponential, Erlang and chi-square special cases
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Exponential, Erlang and chi-square special cases',
  $mat_gamma_distribution_130$
If

$$
\alpha=1,
$$

then

$$
\operatorname{Gamma}(1,\beta)
=
\operatorname{Exponential}(\beta).
$$

If $\alpha=r$ is a positive integer, the distribution is often called **Erlang**.

A chi-square random variable with $\nu$ degrees of freedom satisfies

$$
\chi^2_\nu
\sim
\operatorname{Gamma}\left(
\frac\nu2,\frac12
\right)
$$

under the shape-rate convention.

These special cases make the gamma family central across probability, survival analysis and exact sampling theory.
  $mat_gamma_distribution_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Exponential, Erlang and chi-square special cases'
  );

-- ------------------------------------------------------------
-- 140 · Additivity of independent gamma variables with common rate
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Additivity of independent gamma variables with common rate',
  $mat_gamma_distribution_140$
Suppose

$$
X\sim\operatorname{Gamma}(\alpha_1,\beta)
$$

and

$$
Y\sim\operatorname{Gamma}(\alpha_2,\beta)
$$

independently.

Their MGFs are

$$
M_X(t)
=
\left(\frac{\beta}{\beta-t}\right)^{\alpha_1},
$$

and

$$
M_Y(t)
=
\left(\frac{\beta}{\beta-t}\right)^{\alpha_2}.
$$

Therefore,

$$
M_{X+Y}(t)
=
M_X(t)M_Y(t)
=
\left(\frac{\beta}{\beta-t}\right)^{\alpha_1+\alpha_2}.
$$

Hence

$$
X+Y
\sim
\operatorname{Gamma}(\alpha_1+\alpha_2,\beta).
$$

The common-rate condition is essential for this simple form.
  $mat_gamma_distribution_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Provide a rigorous proof and make explicit where each assumption enters.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Additivity of independent gamma variables with common rate'
  );

-- ------------------------------------------------------------
-- 150 · Gamma waiting times and Poisson-process arrival times
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Gamma waiting times and Poisson-process arrival times',
  $mat_gamma_distribution_150$
Let

$$
T_r
$$

denote the waiting time to the $r$th event in a homogeneous Poisson process with rate $\lambda$.

Because inter-arrival times are IID exponential,

$$
T_r
=
E_1+\cdots+E_r.
$$

Using gamma additivity,

$$
T_r
\sim
\operatorname{Gamma}(r,\lambda).
$$

This provides a process interpretation of integer-shape gamma distributions.

The density describes how long one waits for a specified number of Poisson-process arrivals.
  $mat_gamma_distribution_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gamma waiting times and Poisson-process arrival times'
  );

-- ------------------------------------------------------------
-- 160 · Scaling and parameter transformations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Scaling and parameter transformations',
  $mat_gamma_distribution_160$
If

$$
X\sim\operatorname{Gamma}(\alpha,\beta)
$$

under the shape-rate convention and

$$
Y=cX,
\qquad c>0,
$$

then

$$
Y
\sim
\operatorname{Gamma}\left(
\alpha,\frac{\beta}{c}
\right).
$$

Under shape-scale parameterisation,

$$
X\sim\operatorname{Gamma}(\alpha,\theta)
$$

implies

$$
cX\sim\operatorname{Gamma}(\alpha,c\theta).
$$

This simple rule is another reason parameterisation must be stated explicitly.
  $mat_gamma_distribution_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Scaling and parameter transformations'
  );

-- ------------------------------------------------------------
-- 170 · Gamma likelihood and parameter estimation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Gamma likelihood and parameter estimation',
  $mat_gamma_distribution_170$
For IID gamma data under shape-rate parameterisation,

$$
\ell(\alpha,\beta)
=
n\alpha\log\beta
-
n\log\Gamma(\alpha)
+
(\alpha-1)\sum_i\log X_i
-
\beta\sum_iX_i.
$$

For fixed $\alpha$, maximisation over $\beta$ gives

$$
\hat\beta
=
\frac{n\alpha}{\sum_iX_i}
=
\frac{\alpha}{\bar X}.
$$

Estimating $\alpha$ jointly requires solving an equation involving the digamma function.

Thus gamma estimation illustrates how special functions naturally arise in likelihood theory.
  $mat_gamma_distribution_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gamma likelihood and parameter estimation'
  );

-- ------------------------------------------------------------
-- 180 · Gamma models in research: GLMs, frailty and Bayesian priors
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Gamma models in research: GLMs, frailty and Bayesian priors',
  $mat_gamma_distribution_180$
Gamma distributions are widely used for positive right-skewed outcomes such as costs, durations and concentrations.

Gamma GLMs commonly use a log or inverse link.

Gamma distributions also appear as frailty distributions in survival analysis and as priors for positive rate or precision parameters.

Under certain parameterisations, gamma priors are conjugate to Poisson rates and exponential hazards.

This broad applicability comes from the family's flexible shape and analytically convenient transform structure.
  $mat_gamma_distribution_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gamma models in research: GLMs, frailty and Bayesian priors'
  );

-- ------------------------------------------------------------
-- 190 · Gamma simulation and parameterisation checks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Gamma simulation and parameterisation checks',
  $mat_gamma_distribution_190$
## R

```r
set.seed(8)
x <- rgamma(
  100000,
  shape = 3,
  rate = 2
)

mean(x)
var(x)
```

## Python

```python
import numpy as np

rng = np.random.default_rng(8)

# NumPy uses shape and scale
x = rng.gamma(
    shape=3,
    scale=1/2,
    size=100_000
)

x.mean()
x.var(ddof=1)
```

The theoretical mean is

$$
\frac32,
$$

and the variance is

$$
\frac34.
$$
  $mat_gamma_distribution_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Gamma simulation and parameterisation checks'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: how gamma shape changes distribution geometry
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: how gamma shape changes distribution geometry',
  $mat_gamma_distribution_200$
![Gamma densities for several shape parameters](/academic/random-variables-distributions/gamma-distribution.svg)

When the shape parameter is below $1$, the density can be strongly concentrated near zero.

At shape $1$, the gamma becomes exponential.

As shape increases, the distribution becomes less skewed and more bell-like.

This progression helps explain why sums of many exponential waiting times become increasingly symmetric.
  $mat_gamma_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: how gamma shape changes distribution geometry'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: gamma distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: gamma distribution',
  $mat_gamma_distribution_210$
Common errors include:

1. confusing rate and scale;
2. forgetting that support is positive;
3. assuming gamma means integer shape only;
4. overlooking the exponential and chi-square special cases;
5. adding gamma variables with different rates as though the result were automatically gamma;
6. using a gamma model without considering whether zero values are structurally possible.

### Mastery check

If

$$
X\sim\operatorname{Gamma}(4,2)
$$

under shape-rate parameterisation, then

$$
E(X)=2
$$

and

$$
\operatorname{Var}(X)=1.
$$
  $mat_gamma_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'Upper-BSc probability through MSc survival, Bayesian and GLM applications.',
  'Integration, Gamma function, exponential distribution and transforms.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'gamma-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: gamma distribution'
  );


-- ============================================================
-- NORMAL-DISTRIBUTION
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Normal distribution: location-scale Gaussian family
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Normal distribution: location-scale Gaussian family',
  $mat_normal_distribution_100$
A normal random variable with mean $\mu$ and variance $\sigma^2>0$ has density

$$
f(x)
=
\frac{1}{\sigma\sqrt{2\pi}}
\exp\left[
-\frac{(x-\mu)^2}{2\sigma^2}
\right],
\qquad
-\infty<x<\infty.
$$

We write

$$
X\sim N(\mu,\sigma^2).
$$

The distribution is symmetric about $\mu$.

Its mean, median and mode coincide at $\mu$.

The parameter $\sigma$ controls spread, while $\mu$ controls location.

The standard normal distribution is

$$
Z\sim N(0,1).
$$
  $mat_normal_distribution_100$,
  100,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Establish the canonical mathematical definition, notation, support and interpretation.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal distribution: location-scale Gaussian family'
  );

-- ------------------------------------------------------------
-- 110 · The Gaussian normalising constant
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'The Gaussian normalising constant',
  $mat_normal_distribution_110$
Consider

$$
I
=
\int_{-\infty}^{\infty}e^{-x^2/2}\,dx.
$$

Then

$$
I^2
=
\iint_{\mathbb R^2}
e^{-(x^2+y^2)/2}\,dx\,dy.
$$

Transform to polar coordinates:

$$
x=r\cos\theta,
\qquad
y=r\sin\theta,
$$

with Jacobian $r$.

Therefore,

$$
I^2
=
\int_0^{2\pi}
\int_0^\infty
e^{-r^2/2}r\,dr\,d\theta.
$$

The radial integral equals $1$, so

$$
I^2=2\pi.
$$

Hence

$$
I=\sqrt{2\pi}.
$$

This produces the density normalising constant.
  $mat_normal_distribution_110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The Gaussian normalising constant'
  );

-- ------------------------------------------------------------
-- 120 · Standardisation and probability calculation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Standardisation and probability calculation',
  $mat_normal_distribution_120$
If

$$
X\sim N(\mu,\sigma^2),
$$

then

$$
Z
=
\frac{X-\mu}{\sigma}
\sim
N(0,1).
$$

Therefore,

$$
P(X\le x)
=
\Phi\left(
\frac{x-\mu}{\sigma}
\right),
$$

where $\Phi$ is the standard normal CDF.

Similarly,

$$
P(a<X<b)
=
\Phi\left(
\frac{b-\mu}{\sigma}
\right)
-
\Phi\left(
\frac{a-\mu}{\sigma}
\right).
$$

Standardisation converts all members of the normal location-scale family to a single reference distribution.
  $mat_normal_distribution_120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Develop precise conceptual understanding and connect equivalent distributional representations.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Standardisation and probability calculation'
  );

-- ------------------------------------------------------------
-- 130 · Moments, MGF and cumulants
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'derivation',
  'Moments, MGF and cumulants',
  $mat_normal_distribution_130$
For

$$
X\sim N(\mu,\sigma^2),
$$

the MGF is

$$
M_X(t)
=
\exp\left(
\mu t+\frac12\sigma^2t^2
\right).
$$

Therefore,

$$
K_X(t)
=
\mu t+\frac12\sigma^2t^2.
$$

The first two cumulants are

$$
\kappa_1=\mu,
$$

and

$$
\kappa_2=\sigma^2.
$$

All cumulants of order greater than two are zero.

This vanishing higher-cumulant structure is one mathematical signature of Gaussianity.
  $mat_normal_distribution_130$,
  130,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Derive a core result from probability axioms, calculus or transform methods.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Moments, MGF and cumulants'
  );

-- ------------------------------------------------------------
-- 140 · Affine transformations and sums of independent normal variables
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'proof',
  'Affine transformations and sums of independent normal variables',
  $mat_normal_distribution_140$
If

$$
X\sim N(\mu,\sigma^2),
$$

then for constants $a$ and $b$,

$$
aX+b
\sim
N(a\mu+b,a^2\sigma^2).
$$

If independent variables satisfy

$$
X_i\sim N(\mu_i,\sigma_i^2),
$$

then

$$
\sum_i a_iX_i
$$

is also normal with mean

$$
\sum_i a_i\mu_i
$$

and variance

$$
\sum_i a_i^2\sigma_i^2.
$$

This closure under linear combinations is one of the defining practical strengths of the Gaussian family.
  $mat_normal_distribution_140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Provide a rigorous proof and make explicit where each assumption enters.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Affine transformations and sums of independent normal variables'
  );

-- ------------------------------------------------------------
-- 150 · Normal distribution and the central limit theorem
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Normal distribution and the central limit theorem',
  $mat_normal_distribution_150$
Suppose

$$
X_1,\ldots,X_n
$$

are IID with mean $\mu$ and finite positive variance $\sigma^2$.

Under standard conditions,

$$
\frac{
\sqrt n(\bar X_n-\mu)
}{
\sigma
}
\Rightarrow
N(0,1).
$$

This is the classical central limit theorem.

It does **not** state that the original data become normally distributed.

It states that an appropriately standardised sum or sample mean approaches a normal distribution.

This distinction is fundamental in asymptotic inference.
  $mat_normal_distribution_150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal distribution and the central limit theorem'
  );

-- ------------------------------------------------------------
-- 160 · Quadratic forms, chi-square and exact normal-theory inference
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Quadratic forms, chi-square and exact normal-theory inference',
  $mat_normal_distribution_160$
If

$$
Z_1,\ldots,Z_\nu
\overset{\text{iid}}{\sim}N(0,1),
$$

then

$$
\sum_{i=1}^{\nu}Z_i^2
\sim
\chi^2_\nu.
$$

For a normal sample,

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

These exact properties generate Student's $t$ and $F$ distributions and underpin classical finite-sample normal-theory inference.
  $mat_normal_distribution_160$,
  160,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Quadratic forms, chi-square and exact normal-theory inference'
  );

-- ------------------------------------------------------------
-- 170 · Normal likelihood and maximum likelihood estimation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Normal likelihood and maximum likelihood estimation',
  $mat_normal_distribution_170$
For IID

$$
X_i\sim N(\mu,\sigma^2),
$$

the log-likelihood is

$$
\ell(\mu,\sigma^2)
=
-\frac n2\log(2\pi)
-\frac n2\log\sigma^2
-\frac{1}{2\sigma^2}
\sum_i(X_i-\mu)^2.
$$

Maximisation gives

$$
\hat\mu=\bar X.
$$

The MLE of $\sigma^2$ is

$$
\hat\sigma^2_{\text{MLE}}
=
\frac1n
\sum_i(X_i-\bar X)^2.
$$

This differs from the unbiased sample variance, which uses denominator $n-1$.

MLE and unbiasedness target different optimality principles.
  $mat_normal_distribution_170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal likelihood and maximum likelihood estimation'
  );

-- ------------------------------------------------------------
-- 180 · Multivariate normal distribution and covariance geometry
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Multivariate normal distribution and covariance geometry',
  $mat_normal_distribution_180$
A $p$-dimensional Gaussian vector has density

$$
f(x)
=
\frac{
1
}{
(2\pi)^{p/2}|\Sigma|^{1/2}
}
\exp\left[
-\frac12
(x-\mu)^\top
\Sigma^{-1}
(x-\mu)
\right],
$$

when $\Sigma$ is positive definite.

Contours of equal density are ellipsoids determined by the quadratic form

$$
(x-\mu)^\top\Sigma^{-1}(x-\mu).
$$

In the multivariate normal family, zero covariance implies independence.

This is a special Gaussian property and does not hold for arbitrary distributions.
  $mat_normal_distribution_180$,
  180,
  'draft',
  'research',
  5,
  10,
  'Bridge the core concept to advanced statistical theory and research methodology.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Multivariate normal distribution and covariance geometry'
  );

-- ------------------------------------------------------------
-- 190 · Normal probabilities, quantiles and simulation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Normal probabilities, quantiles and simulation',
  $mat_normal_distribution_190$
## R

```r
pnorm(1.96)
qnorm(0.975)

set.seed(9)
x <- rnorm(100000, mean = 10, sd = 3)

mean(x)
sd(x)
```

## Python

```python
import numpy as np
from scipy.stats import norm

norm.cdf(1.96)
norm.ppf(0.975)

rng = np.random.default_rng(9)
x = rng.normal(10, 3, size=100_000)

x.mean()
x.std(ddof=1)
```

Simulation is useful for studying normal approximations, sampling distributions and estimator behaviour.
  $mat_normal_distribution_190$,
  190,
  'draft',
  'advanced_masters',
  4,
  10,
  'Connect theory to reproducible numerical calculation, simulation and verification.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Normal probabilities, quantiles and simulation'
  );

-- ------------------------------------------------------------
-- 200 · Graphical intuition: the normal location-scale family
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Graphical intuition: the normal location-scale family',
  $mat_normal_distribution_200$
![Normal densities under different means and standard deviations](/academic/random-variables-distributions/normal-distribution.svg)

Changing $\mu$ translates the distribution horizontally.

Changing $\sigma$ changes spread and peak height while preserving total probability area equal to one.

After standardisation, every curve in this location-scale family maps to the same standard normal reference distribution.
  $mat_normal_distribution_200$,
  200,
  'draft',
  'introductory_undergraduate',
  4,
  10,
  'Build graphical intuition while preserving the exact underlying mathematical statement.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Graphical intuition: the normal location-scale family'
  );

-- ------------------------------------------------------------
-- 210 · Common errors and mastery checks: normal distribution
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: normal distribution',
  $mat_normal_distribution_210$
Common errors include:

1. using $\sigma$ where a formula requires $\sigma^2$, or vice versa;
2. assuming all symmetric data are normal;
3. interpreting the central limit theorem as a claim that raw data become normal;
4. applying the 68-95-99.7 rule to arbitrary distributions;
5. forgetting the difference between MLE and unbiased variance estimators;
6. assuming zero correlation implies independence outside the Gaussian family.

### Mastery check

If

$$
X\sim N(50,9),
$$

then

$$
\mu=50,
\qquad
\sigma=3.
$$

The standardised value corresponding to $x=56$ is

$$
z=2.
$$
  $mat_normal_distribution_210$,
  210,
  'draft',
  'advanced_undergraduate',
  4,
  10,
  'Consolidate mastery by correcting common errors and testing conceptual understanding.',
  'BSc probability through MSc asymptotic and multivariate theory.',
  'Continuous random variables, calculus, variance and standardisation.',
  'MAT Core Mathematical Statistics Standard v0.1. Canonical synthesis spanning BSc foundations, MSc mathematical statistics and research-facing connections; prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'normal-distribution'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: normal distribution'
  );
