-- ============================================================
-- MAT MEASURES OF CENTRE — SCHOLARLY PACK v0.1
--
-- Canonical concepts:
--   • Arithmetic Mean
--   • Median
--
-- Standard:
--   MAT Scholarly Academic Standard
--
-- This pack intentionally contains real teaching material,
-- not curriculum headings or short metadata descriptions.
--
-- New scholarly material remains DRAFT until human review.
-- Existing legacy/general content is preserved.
-- ============================================================


-- ============================================================
-- 1. LEARNING OBJECTIVES
-- ============================================================

with objectives(concept_slug, objective, objective_type, sort_order) as (
  values

  -- Arithmetic Mean
  (
    'arithmetic-mean',
    'Define and compute population, sample and weighted arithmetic means using appropriate statistical notation.',
    'understand',
    100
  ),
  (
    'arithmetic-mean',
    'Explain the balancing-point interpretation of the arithmetic mean and prove that deviations from the sample mean sum to zero.',
    'analyse',
    110
  ),
  (
    'arithmetic-mean',
    'Derive the arithmetic mean as the unique minimiser of the sum of squared deviations.',
    'analyse',
    120
  ),
  (
    'arithmetic-mean',
    'Derive the expectation, variance and standard error of the sample mean under independent and identically distributed sampling.',
    'analyse',
    130
  ),
  (
    'arithmetic-mean',
    'Evaluate when the arithmetic mean is an informative measure of centre and when skewness, outliers, weighting or dependence make interpretation more difficult.',
    'evaluate',
    140
  ),
  (
    'arithmetic-mean',
    'Implement and interpret arithmetic and weighted means reproducibly in R and Python, including explicit treatment of missing values.',
    'apply',
    150
  ),

  -- Median
  (
    'median',
    'Define the sample and population median using order statistics and quantiles.',
    'understand',
    100
  ),
  (
    'median',
    'Compute medians correctly for odd and even sample sizes and interpret the result in context.',
    'apply',
    110
  ),
  (
    'median',
    'Explain and derive the relationship between the median and minimisation of absolute deviations.',
    'analyse',
    120
  ),
  (
    'median',
    'Compare the robustness of the median and arithmetic mean under skewness, contamination and extreme observations.',
    'evaluate',
    130
  ),
  (
    'median',
    'Connect the median to quantiles, robust statistics and quantile regression.',
    'analyse',
    140
  ),
  (
    'median',
    'Compute medians reproducibly in R and Python and diagnose common errors involving sorting, missingness and inappropriate data scales.',
    'apply',
    150
  )
)
insert into public.academic_learning_objectives (
  concept_id,
  objective,
  objective_type,
  sort_order
)
select
  c.id,
  o.objective,
  o.objective_type,
  o.sort_order
from objectives o
join public.academic_concepts c
  on c.slug = o.concept_slug
where not exists (
  select 1
  from public.academic_learning_objectives existing
  where existing.concept_id = c.id
    and existing.objective = o.objective
);


-- ============================================================
-- 2. SCHOLARLY CONTENT
-- ============================================================

with content(
  concept_slug,
  block_type,
  title,
  body,
  academic_level,
  rigor_level,
  estimated_reading_minutes,
  learning_purpose,
  audience_note,
  prerequisites_note,
  sort_order
) as (
  values

-- ============================================================
-- ARITHMETIC MEAN
-- ============================================================

(
'arithmetic-mean',
'definition',
'Arithmetic mean: definition, notation and interpretation',
$mat$
For observed numerical values x₁, x₂, …, xₙ, the sample arithmetic mean is

x̄ = (1/n) Σᵢ₌₁ⁿ xᵢ.

It is obtained by adding all observations and dividing the total by the number of observations.

The symbol x̄ (“x-bar”) normally denotes a SAMPLE mean. If an entire finite population contains values x₁, …, x_N, its population mean may be written

μ = (1/N) Σᵢ₌₁ᴺ xᵢ.

In probability models, μ is also commonly used for the expected value E(X) of a random variable X when that expectation exists.

The arithmetic mean is therefore both a descriptive statistic and, in inferential settings, an estimator. Those two roles should be distinguished carefully:

• Descriptive role: x̄ summarises the observed data.
• Inferential role: X̄ is a random statistic used to learn about an unknown population mean μ.

Example

For the observations

4, 7, 7, 10, 12

the total is 40 and n = 5, so

x̄ = 40/5 = 8.

The value 8 need not occur in the dataset. A measure of centre is a summary of the distribution, not necessarily one of the observations.

Units

The arithmetic mean has the same measurement units as the original variable. If heights are measured in centimetres, their mean is also measured in centimetres.

Appropriate data

The arithmetic mean is most naturally used for quantitative variables for which addition and meaningful numerical differences are appropriate. It is not a meaningful summary for nominal category labels such as eye colour or country code.
$mat$,
'foundation',
2,
8,
'Establish a precise and usable definition of the arithmetic mean and distinguish sample, population and inferential notation.',
'Learners beginning descriptive statistics and introductory university statistics.',
'Basic arithmetic, summation and the distinction between a dataset and a population.',
100
),

(
'arithmetic-mean',
'intuition',
'The mean as a balancing point',
$mat$
The arithmetic mean has a useful physical interpretation: it is the balancing point of the observations when every observation receives equal weight.

Suppose observations are placed as equal masses on a number line. Relative to an arbitrary point a, the signed displacement of observation xᵢ is xᵢ − a.

At the arithmetic mean,

Σᵢ₌₁ⁿ (xᵢ − x̄) = 0.

Proof:

Σ(xᵢ − x̄)
= Σxᵢ − Σx̄
= Σxᵢ − n x̄.

But by definition,

n x̄ = Σxᵢ.

Therefore,

Σ(xᵢ − x̄) = 0.

Positive deviations above the mean exactly balance negative deviations below the mean.

This identity explains several important features of the mean.

1. Moving a large observation upward shifts the balancing point upward.
2. Every observation contributes to the mean.
3. Extreme values can have substantial influence because their numerical distances matter.
4. The mean incorporates both position and magnitude, not merely rank.

Example

For

2, 4, 9

the mean is 5.

Deviations from 5 are

−3, −1, +4,

and their sum is zero.

This balancing interpretation is often more useful conceptually than the instruction “add and divide,” because it begins to explain WHY the mean appears naturally throughout least squares, regression, estimation and probability theory.
$mat$,
'introductory_undergraduate',
3,
7,
'Develop structural intuition for the mean through the zero-sum deviation and balancing-point properties.',
'Introductory undergraduate statistics learners.',
'Definition of the arithmetic mean and elementary algebra.',
110
),

(
'arithmetic-mean',
'proposition',
'Translation and scale equivariance of the mean',
$mat$
The arithmetic mean behaves predictably under linear changes of measurement.

Let

yᵢ = a + b xᵢ

for constants a and b.

Then

ȳ = a + b x̄.

Derivation

ȳ
= (1/n) Σ(a + b xᵢ)
= (1/n)(na + bΣxᵢ)
= a + b(1/n)Σxᵢ
= a + b x̄.

Consequences

TRANSLATION

If every observation increases by the same constant a, the mean increases by a.

For example, if every employee receives a £2 hourly increase, the mean hourly wage also rises by £2.

SCALING

If every observation is multiplied by b, the mean is multiplied by b.

For example, converting metres to centimetres multiplies every value and the mean by 100.

UNIT CONVERSION

For Fahrenheit temperature

F = 32 + (9/5)C,

the mean satisfies

F̄ = 32 + (9/5)C̄.

This property is called affine equivariance. It allows results obtained on one linear measurement scale to be translated directly to another.

It also provides a useful computational check: if a transformation is linear, averaging before or after transformation gives compatible results. For nonlinear transformations this generally fails. For example,

mean(log X) ≠ log(mean X)

in general.
$mat$,
'introductory_undergraduate',
3,
8,
'Show how arithmetic means behave under common linear transformations and distinguish linear from nonlinear transformations.',
'Undergraduate learners studying descriptive statistics, transformations and introductory modelling.',
'Arithmetic mean, algebra and summation notation.',
120
),

(
'arithmetic-mean',
'derivation',
'Why the mean minimises squared deviations',
$mat$
One of the deepest elementary properties of the arithmetic mean is that it is the point that minimises the total squared distance from the observations.

Define

S(a) = Σᵢ₌₁ⁿ (xᵢ − a)².

We want the value of a that minimises S(a).

Differentiate:

dS/da
= Σ 2(xᵢ − a)(−1)
= −2Σxᵢ + 2na.

Set the derivative equal to zero:

−2Σxᵢ + 2na = 0.

Therefore

a = (1/n)Σxᵢ = x̄.

The second derivative is

d²S/da² = 2n > 0,

so the stationary point is a strict minimum.

Thus

x̄ = arg minₐ Σ(xᵢ − a)².

AN ALTERNATIVE ALGEBRAIC DERIVATION

For any a,

xᵢ − a = (xᵢ − x̄) + (x̄ − a).

Squaring and summing gives

Σ(xᵢ − a)²
=
Σ(xᵢ − x̄)²
+
2(x̄ − a)Σ(xᵢ − x̄)
+
n(x̄ − a)².

Because

Σ(xᵢ − x̄) = 0,

the middle term vanishes:

Σ(xᵢ − a)²
=
Σ(xᵢ − x̄)² + n(x̄ − a)².

The second term is nonnegative and equals zero only when a = x̄.

WHY THIS MATTERS

This property is not an isolated curiosity. Least-squares regression is built on the same squared-error principle. The sample mean can be viewed as the simplest least-squares model: a model containing only an intercept.

If

xᵢ = β₀ + εᵢ,

the ordinary least-squares estimate of β₀ is exactly x̄.

This gives a direct conceptual bridge from descriptive statistics to linear regression.
$mat$,
'advanced_undergraduate',
4,
12,
'Derive the arithmetic mean as the least-squares minimiser and connect descriptive statistics with regression.',
'Undergraduate statistics, mathematics and data-science learners progressing toward regression.',
'Mean definition, algebra; elementary calculus is useful for the derivative proof.',
130
),

(
'arithmetic-mean',
'worked_example',
'Worked example: mean, deviations and effect of an extreme value',
$mat$
Consider systolic blood-pressure measurements

110, 116, 118, 121, 125.

STEP 1 — Calculate the mean

The total is

110 + 116 + 118 + 121 + 125 = 590.

Therefore

x̄ = 590/5 = 118.

STEP 2 — Examine deviations from the mean

110 − 118 = −8
116 − 118 = −2
118 − 118 = 0
121 − 118 = 3
125 − 118 = 7

Their sum is

−8 − 2 + 0 + 3 + 7 = 0,

confirming the zero-sum deviation property.

STEP 3 — Introduce an extreme observation

Suppose 125 was entered incorrectly as 225.

The new dataset is

110, 116, 118, 121, 225.

The total becomes 690 and

x̄ = 690/5 = 138.

A single changed observation has increased the mean from 118 to 138.

STEP 4 — Interpretation

The mean has not “failed.” It is accurately summarising the numerical total of the recorded values. The issue is that the scientific question may require a summary that is less sensitive to an extreme or erroneous observation.

This distinction is crucial:

• an extreme value may be a genuine observation;
• it may be a data error;
• it may arise from a heavy-tailed population;
• or it may indicate that a single-number summary is inadequate.

The correct response is not automatically to delete the observation. Investigate its provenance, examine the distribution, and choose the summary statistic in relation to the scientific objective.
$mat$,
'introductory_undergraduate',
3,
10,
'Use a realistic example to connect calculation, deviations, sensitivity and responsible interpretation.',
'Learners moving from mechanical calculation toward statistical interpretation.',
'Arithmetic mean and basic data interpretation.',
140
),

(
'arithmetic-mean',
'definition',
'Weighted arithmetic mean',
$mat$
Not every observation must contribute equally.

If observations x₁, …, xₙ receive nonnegative weights w₁, …, wₙ, with total weight greater than zero, the weighted mean is

x̄_w = (Σ wᵢxᵢ)/(Σ wᵢ).

If the weights sum to one, this simplifies to

x̄_w = Σ wᵢxᵢ.

EXAMPLE: COURSE ASSESSMENT

Suppose a course mark is constructed from

Coursework: 72, weight 30%
Exam: 64, weight 70%.

Then

weighted mean
= 0.30(72) + 0.70(64)
= 21.6 + 44.8
= 66.4.

The unweighted mean, 68, would answer a different question because it would incorrectly give the coursework and exam equal influence.

FREQUENCY WEIGHTS

If the value x_j occurs f_j times, then

x̄ = (Σ f_jx_j)/(Σ f_j).

This is exactly the ordinary mean calculated without expanding the repeated observations.

SURVEY AND ANALYTIC WEIGHTS

Weights can also represent unequal sampling probabilities, population counts, precision or other design features. These uses are not interchangeable.

A weighted mean is therefore not merely a computational variation. Its interpretation depends on what the weights represent.

Before reporting a weighted mean, ask:

1. Why does each observation receive this weight?
2. Are the weights frequencies, probabilities, survey weights or analytic precision weights?
3. Should the weights be normalised?
4. Does the inferential variance calculation need to account for the weighting mechanism?

A correct numerical formula with inappropriate weights can still produce a scientifically misleading result.
$mat$,
'intermediate_undergraduate',
3,
10,
'Define weighted means and emphasise that the meaning of weights is part of the statistical model.',
'Undergraduate statistics and applied data-analysis learners.',
'Ordinary arithmetic mean, proportions and basic statistical weighting concepts.',
150
),

(
'arithmetic-mean',
'theorem',
'Expectation and unbiasedness of the sample mean',
$mat$
Let X₁, …, Xₙ be random variables with common finite mean

E(Xᵢ) = μ.

Define the sample mean

X̄ = (1/n) Σᵢ₌₁ⁿ Xᵢ.

Using linearity of expectation,

E(X̄)
=
E[(1/n)ΣXᵢ]
=
(1/n)ΣE(Xᵢ)
=
(1/n)(nμ)
=
μ.

Therefore,

E(X̄) = μ.

So X̄ is an unbiased estimator of μ.

IMPORTANT POINT

Independence is NOT required for this expectation result.

Linearity of expectation holds whether or not the observations are independent.

What is required here is that the expectations exist and that the observations share the target mean μ.

More generally, if E(Xᵢ) = μᵢ,

E(X̄) = (1/n)Σμᵢ.

Thus the ordinary sample mean estimates the average of the individual expectations.

UNBIASEDNESS DOES NOT MEAN ERROR-FREE

An unbiased estimator is not guaranteed to equal the true parameter in a particular sample.

Unbiasedness is a repeated-sampling property:

if the sampling process were repeated many times, the average value of X̄ across those repetitions would equal μ.

Individual sample means fluctuate around μ.

This distinction between an estimator’s EXPECTATION and its realised VALUE is fundamental to statistical inference.
$mat$,
'intermediate_undergraduate',
4,
9,
'Derive unbiasedness of the sample mean and distinguish repeated-sampling expectation from realised sample error.',
'Undergraduate mathematical statistics learners.',
'Random variables, expectation and linearity of expectation.',
160
),

(
'arithmetic-mean',
'derivation',
'Variance and standard error of the sample mean',
$mat$
Let X₁, …, Xₙ be independent random variables with

Var(Xᵢ) = σ².

The sample mean is

X̄ = (1/n)ΣXᵢ.

Using the scaling rule for variance,

Var(X̄)
=
Var[(1/n)ΣXᵢ]
=
(1/n²) Var(ΣXᵢ).

Under independence,

Var(ΣXᵢ) = ΣVar(Xᵢ) = nσ².

Therefore

Var(X̄)
=
(1/n²)(nσ²)
=
σ²/n.

Hence

SD(X̄) = σ/√n.

The standard deviation of the sampling distribution of an estimator is called its STANDARD ERROR. Thus,

SE(X̄) = σ/√n

when σ is known.

In practice σ is usually unknown, so it is commonly estimated using the sample standard deviation s:

estimated SE(X̄) = s/√n.

WHY THE SQUARE ROOT OF n?

Increasing sample size reduces uncertainty, but not in direct proportion to n.

To halve the standard error, approximately four times as many independent observations are needed because

1/√(4n) = (1/2)(1/√n).

DEPENDENT OBSERVATIONS

If observations are not independent,

Var(X̄)
=
(1/n²)
[
Σ Var(Xᵢ)
+
2 Σ_{i<j} Cov(Xᵢ,Xⱼ)
].

The covariance terms no longer vanish.

Positive dependence can therefore make the true variance of the mean substantially larger than σ²/n.

This is why clustered, longitudinal, spatial and time-series data require variance methods that respect their dependence structure.
$mat$,
'advanced_undergraduate',
4,
13,
'Derive the variance and standard error of the mean and show exactly where independence enters the calculation.',
'Advanced undergraduate and early postgraduate statistics learners.',
'Variance rules, covariance, expectation and the definition of the sample mean.',
170
),

(
'arithmetic-mean',
'interpretation',
'Mean versus median under skewness and outliers',
$mat$
The arithmetic mean uses the numerical magnitude of every observation. This is both its strength and its vulnerability.

If a distribution is approximately symmetric and not strongly contaminated by extreme values, the mean often provides an efficient and interpretable measure of location.

For strongly skewed data, however, the mean can be pulled toward the long tail.

Consider annual incomes

£24k, £26k, £27k, £29k, £31k, £250k.

The mean is

£64.5k,

while the median is

(£27k + £29k)/2 = £28k.

Neither statistic is mathematically “wrong.”

They answer different descriptive questions.

The mean describes the total income divided equally across the six individuals.

The median describes the central ranked position: half of observations lie at or below it and half at or above it.

Consequently:

• Mean is closely connected to totals, expectations and squared-error models.
• Median is closely connected to ranks, quantiles and absolute-error loss.
• Mean can be highly sensitive to extreme values.
• Median is substantially more resistant to a small number of extremes.

CHOOSING BETWEEN THEM

Do not use the rule “skewed = always median” mechanically.

Ask:

1. What scientific quantity is of interest?
2. Does the total or expected value matter?
3. Are extreme observations genuine and scientifically important?
4. Is the population distribution itself the object of interest?
5. Would reporting both centre and distributional spread communicate the data better?

Good statistical reporting often shows more than one summary and includes a graphical representation of the distribution.
$mat$,
'intermediate_undergraduate',
4,
11,
'Develop principled selection between mean and median rather than relying on mechanical rules.',
'Applied statistics, health science, economics and data-science learners.',
'Definitions of mean and median and basic understanding of skewness.',
180
),

(
'arithmetic-mean',
'common_error',
'Common errors when using the arithmetic mean',
$mat$
ERROR 1 — Averaging averages without considering group sizes

Suppose Group A has 10 students with mean 80 and Group B has 90 students with mean 60.

The overall mean is NOT

(80 + 60)/2 = 70.

The correct weighted calculation is

(10×80 + 90×60)/100 = 62.

ERROR 2 — Ignoring missing-value behaviour

Many software functions return a missing result if any input value is missing unless missing values are explicitly handled.

Removing missing observations changes the effective sample and can introduce bias when missingness is systematic.

ERROR 3 — Treating ordinal category codes as quantitative measurements

If categories are coded

1 = poor,
2 = fair,
3 = good,
4 = excellent,

a mean of 2.8 may sometimes be used pragmatically, but it relies on assumptions about numerical spacing that the labels themselves do not guarantee.

ERROR 4 — Assuming the mean must be observed

The mean may lie between observed values.

ERROR 5 — Thinking unbiased means “correct in this sample”

Unbiasedness refers to the expected value of an estimator across repeated samples.

ERROR 6 — Using σ/√n under dependence without justification

The familiar standard-error expression assumes an appropriate independence structure.

ERROR 7 — Deleting an observation solely because it changes the mean

Influence is not proof of error. Data validation and scientific reasoning must precede exclusion.

ERROR 8 — Confusing mean of ratios with ratio of means

In general,

mean(X/Y) ≠ mean(X)/mean(Y).

The estimand must be defined before calculation.
$mat$,
'introductory_undergraduate',
3,
10,
'Prevent common conceptual and computational mistakes involving arithmetic means.',
'All learners using means in descriptive or inferential analysis.',
'Basic arithmetic mean and introductory data-analysis concepts.',
190
),

(
'arithmetic-mean',
'computational_example',
'Reproducible computation of means in R and Python',
$mat$
R

x <- c(4, 7, 7, 10, 12)

mean(x)
# 8

Weighted mean:

w <- c(1, 1, 2, 1, 1)

weighted.mean(x, w)

MISSING VALUES IN R

x_missing <- c(4, 7, NA, 10, 12)

mean(x_missing)
# NA

mean(x_missing, na.rm = TRUE)

The second calculation excludes the missing observation. That is a computational choice, not automatically a valid missing-data strategy.

PYTHON WITH NUMPY

import numpy as np

x = np.array([4, 7, 7, 10, 12])

np.mean(x)

Weighted mean:

w = np.array([1, 1, 2, 1, 1])

np.average(x, weights=w)

MISSING VALUES

x_missing = np.array([4, 7, np.nan, 10, 12])

np.mean(x_missing)
# nan

np.nanmean(x_missing)

REPRODUCIBILITY CHECKLIST

When computing a mean in a real analysis, record:

• variable definition;
• units;
• sample inclusion criteria;
• treatment of missing observations;
• treatment of implausible or extreme values;
• whether weighting was used;
• the meaning of those weights;
• software and relevant function behaviour.

The numerical operation is simple. Reproducible statistical analysis requires documenting the decisions surrounding that operation.
$mat$,
'introductory_undergraduate',
3,
9,
'Connect mathematical definitions to reproducible R and Python analysis while making missing-data behaviour explicit.',
'Statistics and data-science learners using R or Python.',
'Basic R or Python syntax and the arithmetic mean.',
200
),

(
'arithmetic-mean',
'research_connection',
'Influence, contamination and robust alternatives to the mean',
$mat$
The ordinary mean has unbounded sensitivity to the magnitude of an observation.

For a dataset of size n, replacing one value x_j by x_j + Δ changes the sample mean by

Δ/n.

The effect is proportional to the size of the perturbation. There is no finite upper bound if Δ can be arbitrarily large.

This observation motivates ROBUST statistics.

Under a contamination model, data may be conceptualised as arising predominantly from a target distribution F with a small proportion ε from another distribution G:

F_ε = (1 − ε)F + εG.

A location estimator is attractive when its behaviour does not deteriorate catastrophically under small contamination.

The sample mean is highly efficient under the classical normal model, but it has poor robustness to gross contamination.

Alternatives include:

• the median;
• trimmed means;
• Winsorised means;
• M-estimators such as Huber location estimates.

The choice involves a trade-off between efficiency under an assumed model and robustness when that model is imperfect.

This is especially important in biomedical, economic and environmental datasets where heavy tails, measurement errors or heterogeneous subpopulations may occur.

A mature analysis therefore asks not only

“What is the mean?”

but also

“How stable is the scientific conclusion to reasonable perturbations of the data and modelling assumptions?”
$mat$,
'masters',
5,
12,
'Connect the elementary arithmetic mean to influence, contamination models and robust estimation.',
'Masters students and advanced analysts.',
'Estimation, probability distributions, mean and median; familiarity with statistical modelling is helpful.',
210
),

(
'arithmetic-mean',
'exam_strategy',
'Assessment and mastery checks: arithmetic mean',
$mat$
CONCEPTUAL

1. Explain why the arithmetic mean can be described as a balancing point.

2. State the difference between x̄ and μ.

3. Is independence required to prove E(X̄) = μ? Explain.

CALCULATION

4. For the data

3, 4, 6, 8, 14

calculate the mean and verify that deviations from the mean sum to zero.

5. Group A contains 20 observations with mean 5.2. Group B contains 80 observations with mean 7.1. Find the combined mean.

DERIVATION

6. Starting from

S(a) = Σ(xᵢ − a)²,

derive the value of a that minimises S(a).

7. Assuming independent observations with variance σ², derive Var(X̄).

INTERPRETATION

8. A hospital reports a mean waiting time of 42 minutes and median waiting time of 18 minutes. Give a plausible interpretation of this difference.

ERROR DIAGNOSIS

9. A student states:

“The sample mean is unbiased, therefore the sample mean from my dataset equals the population mean.”

Identify the error.

EXTENSION

10. Derive Var(X̄) when observations have common variance σ² and common pairwise covariance c.

Answer:

Var(X̄)
=
σ²/n + ((n−1)/n)c.

This shows how persistent positive correlation prevents uncertainty from declining as rapidly as under independence.
$mat$,
'advanced_undergraduate',
4,
12,
'Assess calculation, interpretation, derivation and error-diagnosis mastery of the arithmetic mean.',
'Undergraduate and Masters learners revising descriptive and mathematical statistics.',
'All preceding arithmetic-mean blocks.',
220
),


-- ============================================================
-- MEDIAN
-- ============================================================

(
'median',
'definition',
'Median: definition using ordered data and quantiles',
$mat$
Arrange observations in nondecreasing order:

x_(1) ≤ x_(2) ≤ … ≤ x_(n),

where x_(j) denotes the j-th ORDER STATISTIC.

For an odd sample size n = 2k + 1, the sample median is

x_(k+1).

For an even sample size n = 2k, the conventional sample median is

[x_(k) + x_(k+1)]/2.

EXAMPLE — ODD n

Data:

9, 3, 12, 5, 7.

Sorted:

3, 5, 7, 9, 12.

The median is 7.

EXAMPLE — EVEN n

Data:

2, 3, 8, 10.

The two central observations are 3 and 8, so the conventional median is

(3 + 8)/2 = 5.5.

POPULATION MEDIAN

For a distribution with cumulative distribution function F, a median m may be defined as a value satisfying

P(X ≤ m) ≥ 1/2

and

P(X ≥ m) ≥ 1/2.

For continuous distributions with a unique median this is commonly equivalent to

F(m) = 0.5.

The median is therefore the 0.5 quantile, or 50th percentile.

Unlike the arithmetic mean, the median depends primarily on ORDER rather than the numerical magnitude of every observation.
$mat$,
'foundation',
2,
8,
'Give a rigorous but accessible definition of sample and population medians using order statistics and quantiles.',
'Foundation and introductory undergraduate statistics learners.',
'Ordering numbers, proportions and basic distribution terminology.',
100
),

(
'median',
'intuition',
'The median as the central ranked position',
$mat$
The median divides ordered data into two halves.

Roughly half of the observations lie at or below the median and half lie at or above it.

This rank-based interpretation explains why the median behaves differently from the arithmetic mean.

Consider

2, 4, 5, 7, 9.

The median is 5.

Now replace the largest observation, 9, by 9,000,000:

2, 4, 5, 7, 9,000,000.

The median is still 5.

The numerical magnitude of the extreme value changed dramatically, but its rank remained the largest observation.

By contrast, the arithmetic mean changes enormously.

This does NOT mean that the median ignores data. Every observation can affect ordering, and enough changes can alter the median.

Rather, the median is resistant to the magnitude of a small number of extreme observations.

GEOMETRIC VIEW

The mean is naturally associated with squared distance.

The median is naturally associated with absolute distance.

That distinction leads to a fundamental optimisation result:

medians minimise the total absolute deviation

Σ |xᵢ − a|.

This connection explains why medians and other quantiles appear in robust estimation and quantile regression.
$mat$,
'introductory_undergraduate',
3,
8,
'Build rank-based intuition and prepare learners for the absolute-deviation characterisation of the median.',
'Introductory statistics learners.',
'Sorting data and the definition of a median.',
110
),

(
'median',
'derivation',
'Why medians minimise absolute deviations',
$mat$
Consider the objective function

A(a) = Σᵢ₌₁ⁿ |xᵢ − a|.

A median minimises A(a).

The intuition can be seen by considering what happens when a is moved slightly to the right.

Each observation to the LEFT of a increases its distance to a.

Each observation to the RIGHT of a decreases its distance to a.

If more than half the observations lie to the right, moving a rightward decreases the total absolute distance.

If more than half lie to the left, moving a leftward decreases the total absolute distance.

A minimum is therefore reached when a is positioned so that neither side contains more than half of the observations — exactly the defining condition for a median.

ODD SAMPLE SIZE

For n = 2k + 1 and strictly ordered observations, the unique minimiser is the central order statistic

x_(k+1).

EVEN SAMPLE SIZE

For n = 2k, every value in the interval

[x_(k), x_(k+1)]

minimises the total absolute deviation.

The conventional sample median chooses the midpoint of this interval.

COMPARISON WITH THE MEAN

Mean:

arg minₐ Σ(xᵢ − a)².

Median:

arg minₐ Σ|xᵢ − a|.

This difference in loss functions has major consequences.

Squared loss penalises large residuals very heavily and therefore makes the mean sensitive to extremes.

Absolute loss grows linearly and produces a more robust measure of location.
$mat$,
'advanced_undergraduate',
4,
12,
'Derive the median as an absolute-loss minimiser and compare its optimisation geometry with the mean.',
'Undergraduate statistics, mathematics and machine-learning learners.',
'Median, order statistics and the idea of an optimisation objective.',
120
),

(
'median',
'worked_example',
'Worked example: median under skewness and contamination',
$mat$
Suppose six household incomes, in thousands of pounds, are

24, 26, 27, 29, 31, 250.

The ordered data are already shown.

Because n = 6, the conventional sample median is the average of the third and fourth values:

median
=
(27 + 29)/2
=
28.

The arithmetic mean is

(24 + 26 + 27 + 29 + 31 + 250)/6
=
64.5.

WHY ARE THEY SO DIFFERENT?

Five observations lie between 24 and 31, while one value is 250.

The mean uses the numerical magnitude of the 250 value and is therefore pulled strongly upward.

The median depends on the central ranked observations, 27 and 29.

NOW CHANGE £250k TO £2,500k

The median remains 28.

The mean rises from 64.5 to 439.5.

INTERPRETATION

The median answers:

“What is the central position of the ordered observations?”

The mean answers:

“What value would everyone have if the observed total were distributed equally?”

For income distributions, both may be scientifically interesting.

The median often describes a “typical position” more effectively under severe right skewness.

The mean remains important for questions involving totals, aggregate resources or expectations.

Good analysis therefore chooses the measure according to the estimand and often reports both together with distributional information.
$mat$,
'introductory_undergraduate',
3,
10,
'Demonstrate robustness and interpretive differences between median and mean in a strongly skewed dataset.',
'Applied statistics and social-science learners.',
'Calculation of mean and median.',
130
),

(
'median',
'interpretation',
'Robustness and the breakdown point of the median',
$mat$
A robust estimator continues to behave reasonably when a minority of observations are contaminated or extreme.

The sample median has a particularly strong robustness property.

Approximately half the sample must be moved arbitrarily far before the median itself can be driven arbitrarily far.

This is expressed through the finite-sample BREAKDOWN POINT, which approaches 50% for the median.

By contrast, the ordinary arithmetic mean has breakdown point approximately 0% in large samples: a single arbitrarily extreme observation can move the mean arbitrarily far.

EXAMPLE

For

1, 2, 3, 4, 5,

the median is 3.

Changing 5 to 10¹⁰ leaves the median equal to 3.

Changing 4 and 5 to huge values also leaves the central observation at 3.

Only once enough observations are contaminated to alter the central ranked position can the median be moved without bound.

ROBUST DOES NOT MEAN ALWAYS BETTER

The median discards some information about numerical magnitudes.

Under a perfectly specified normal model, the sample mean is more statistically efficient for estimating the common location parameter.

Therefore the choice involves a trade-off:

• model-based efficiency;
• robustness to deviations from the model.

Robust statistical practice studies that trade-off explicitly instead of assuming one measure is universally preferable.
$mat$,
'masters',
5,
11,
'Introduce breakdown-point reasoning and the efficiency–robustness trade-off using the median.',
'Masters students and advanced applied statisticians.',
'Mean, median, contamination and elementary estimation concepts.',
140
),

(
'median',
'proposition',
'Median, monotone transformations and measurement scales',
$mat$
The median behaves naturally under strictly increasing transformations.

Let Y = g(X), where g is strictly increasing.

Then a median m_X of X is transformed into a median

m_Y = g(m_X)

of Y, subject to the usual care when medians are non-unique.

For ordered sample values, a strictly increasing transformation preserves their ranking.

This gives the median an important advantage for variables whose scientific interpretation is fundamentally ordinal or whose scale is transformed monotonically.

EXAMPLE

Suppose positive measurements have median 10.

Under the logarithmic transformation

Y = log(X),

the transformed median is

log(10),

provided the sample-median convention and transformation are handled consistently.

Contrast this with the mean:

mean(log X)

is generally not equal to

log(mean X).

WHY THIS MATTERS

Quantiles are naturally compatible with monotone transformations because they are defined through ordering.

Means are based on numerical magnitudes and linear averaging.

This distinction is important in:

• skewed biological measurements;
• income and cost data;
• log-transformed variables;
• ordinal outcomes;
• quantile-based modelling.

However, a median still requires an ordering. It is meaningless for purely nominal categories with no natural rank.
$mat$,
'advanced_undergraduate',
4,
9,
'Show why medians and quantiles behave naturally under monotone transformations and relate this to measurement scales.',
'Advanced undergraduate statistics and data-science learners.',
'Median, quantiles, transformations and basic function concepts.',
150
),

(
'median',
'common_error',
'Common errors when using the median',
$mat$
ERROR 1 — Forgetting to order the data

The median is defined through ranked position. Central positions must be identified after sorting.

ERROR 2 — Using the wrong positions for even n

For n = 10, the two central observations are the 5th and 6th ordered values.

ERROR 3 — Thinking the conventional even-sample median must be observed

If the two central values are 7 and 10, the conventional median is 8.5, which need not appear in the dataset.

ERROR 4 — Saying “exactly 50% are below the median”

Ties can make this statement false.

A safer statement is based on at least half the probability or observations lying on each side.

ERROR 5 — Assuming robustness means immunity

The median can still change substantially if enough observations move across the centre.

ERROR 6 — Using a median for nominal categories

A median requires a meaningful ordering.

ERROR 7 — Automatically preferring the median whenever data are skewed

The appropriate statistic depends on the scientific estimand.

ERROR 8 — Ignoring software quantile conventions

Different software and quantile definitions may interpolate differently for percentiles.

The ordinary sample median is usually consistent across common packages, but more general sample quantiles can differ.

ERROR 9 — Comparing medians without examining distributions

Two groups can have identical medians but very different spreads, tails or multimodality.

A centre statistic never replaces inspection of the distribution.
$mat$,
'introductory_undergraduate',
3,
9,
'Prevent conceptual and computational errors in median calculation and interpretation.',
'All learners using medians and quantiles.',
'Basic definition of the median.',
160
),

(
'median',
'computational_example',
'Reproducible computation of medians in R and Python',
$mat$
R

x <- c(24, 26, 27, 29, 31, 250)

median(x)
# 28

MISSING VALUES

x_missing <- c(24, 26, NA, 29, 31, 250)

median(x_missing)
# NA

median(x_missing, na.rm = TRUE)

As with the mean, removing missing observations is a computational decision. It does not by itself solve a missing-data problem.

PYTHON WITH NUMPY

import numpy as np

x = np.array([24, 26, 27, 29, 31, 250])

np.median(x)
# 28.0

With missing values:

x_missing = np.array(
    [24, 26, np.nan, 29, 31, 250]
)

np.median(x_missing)
# nan

np.nanmedian(x_missing)

PANDAS

import pandas as pd

s = pd.Series(
    [24, 26, None, 29, 31, 250]
)

s.median()

Pandas Series.median() normally skips missing values by default, which differs from some lower-level numerical functions.

That difference is exactly why reproducibility requires documenting software behaviour.

CHECKS TO RECORD

• sample definition;
• units;
• treatment of missingness;
• treatment of ties;
• software/package;
• whether the statistic is a sample median or another quantile;
• whether weighting or survey design is relevant.

A reproducible analysis should make these choices visible rather than allowing package defaults to become hidden statistical assumptions.
$mat$,
'introductory_undergraduate',
3,
9,
'Connect the median definition with reproducible R, NumPy and pandas workflows.',
'Statistics and data-science learners using R or Python.',
'Basic programming and the definition of a median.',
170
),

(
'median',
'application',
'When is the median scientifically useful?',
$mat$
The median is especially useful when the scientific question concerns a central rank or a 50th percentile.

COMMON SETTINGS

INCOME AND COST DATA

Economic variables are often strongly right-skewed. The median may describe the central household or patient experience more clearly than the mean.

WAITING TIMES

A small proportion of extremely long waits can strongly affect the mean. The median answers how long the central individual waited.

SURVIVAL ANALYSIS

Median survival time is the time t at which the estimated survival function reaches 0.5:

S(t) = 0.5.

This is not simply the ordinary median of observed follow-up times when censoring is present. It must be estimated using survival methods such as Kaplan–Meier estimation.

ORDINAL OUTCOMES

When categories have a meaningful ranking, medians or other quantiles may sometimes be interpretable even when arithmetic averaging is questionable.

HEAVY-TAILED DATA

For distributions with very heavy tails, the population mean may be unstable or may not even exist, while a population median can still be well defined.

LIMITATIONS

The median alone does not describe:

• spread;
• tail behaviour;
• multimodality;
• subgroup heterogeneity.

Therefore a median should normally be accompanied by appropriate measures of dispersion and graphical summaries.

Statistical practice is strongest when the reported measure of centre is explicitly connected to the scientific question.
$mat$,
'intermediate_undergraduate',
4,
10,
'Connect the median to real scientific estimands while distinguishing ordinary medians from specialised estimators such as median survival.',
'Applied health, economics, social-science and data-science learners.',
'Median, distributions and basic applied statistical interpretation.',
180
),

(
'median',
'research_connection',
'From the median to quantile regression',
$mat$
The median is the 0.5 quantile.

More generally, the τ-th population quantile q_τ satisfies a probability statement locating a proportion τ of the distribution at or below that value.

This leads naturally to QUANTILE REGRESSION.

Ordinary least-squares regression models a conditional mean:

E(Y | X = x).

Median regression instead models a conditional median.

More general quantile regression models

Q_Y(τ | X = x)

for selected τ values such as 0.1, 0.5 or 0.9.

WHY IS THIS USEFUL?

A predictor may affect different parts of an outcome distribution differently.

For example, an intervention could have little effect on the median hospital stay but a substantial effect among patients in the upper tail of the stay distribution.

Mean regression alone may hide that heterogeneity.

LOSS-FUNCTION CONNECTION

The sample median minimises absolute loss.

More general quantiles minimise an asymmetric “check” loss that penalises positive and negative residuals differently according to τ.

Thus there is a direct conceptual progression:

mean
→ squared-error minimisation
→ ordinary least squares

median
→ absolute-error minimisation
→ median regression

quantiles
→ asymmetric absolute loss
→ quantile regression.

This is an example of how a basic descriptive statistic develops into a major modern modelling framework.
$mat$,
'masters',
5,
12,
'Connect elementary median concepts with conditional quantiles and quantile regression.',
'Masters statistics, econometrics, health-data-science and machine-learning learners.',
'Regression concepts, median, quantiles and optimisation losses.',
190
),

(
'median',
'interpretation',
'Mean and median: choosing a measure of centre',
$mat$
Choosing a measure of centre is an estimand decision, not merely a descriptive convention.

USE THE MEAN WHEN

• the arithmetic total has scientific meaning;
• expected value is the target quantity;
• squared-error loss is relevant;
• the distribution is sufficiently well behaved for the intended analysis;
• model-based procedures target the conditional mean.

USE THE MEDIAN WHEN

• the central rank is scientifically meaningful;
• robustness to extreme magnitudes is valuable;
• the distribution is strongly skewed;
• a quantile is the natural estimand;
• absolute-error loss is relevant.

REPORT BOTH WHEN

the contrast itself reveals important distributional information.

For example, if mean hospital cost is £12,000 and median cost is £3,500, the difference indicates substantial right skewness and potentially influential high-cost cases.

DO NOT REDUCE THE DISTRIBUTION TO ONE NUMBER

A measure of centre should generally be considered together with:

• spread;
• shape;
• sample size;
• missingness;
• extreme values;
• subgroup structure;
• graphical summaries.

In rigorous statistical practice, “Which centre should I calculate?” is secondary to

“What population quantity am I trying to describe or estimate?”

Once the target quantity is explicit, the choice of statistic becomes much more principled.
$mat$,
'intermediate_undergraduate',
4,
10,
'Provide a principled decision framework for selecting mean, median or multiple summaries.',
'Applied undergraduate and postgraduate statistics learners.',
'Arithmetic mean, median, skewness and basic statistical interpretation.',
200
),

(
'median',
'exam_strategy',
'Assessment and mastery checks: median',
$mat$
CONCEPTUAL

1. Define the median for odd and even sample sizes.

2. Explain why the median is called a rank-based statistic.

3. Why is the median more resistant to extreme magnitudes than the mean?

CALCULATION

4. Find the median of

7, 2, 11, 5, 4, 19, 8.

5. Find the median of

1, 5, 9, 12, 20, 100.

DERIVATION

6. Explain why a median minimises

Σ|xᵢ − a|.

7. For an even sample size, explain why every a between the two central order statistics minimises absolute deviation.

INTERPRETATION

8. A dataset has mean 84 and median 51. What distributional feature might explain the difference?

9. A researcher reports only the median for a bimodal distribution. Why might this be inadequate?

ERROR DIAGNOSIS

10. A student calculates the median from unsorted data by selecting the middle row of the spreadsheet. Explain the error.

EXTENSION

11. Explain the conceptual link between

• sample median,
• 0.5 quantile,
• absolute-error loss,
• median regression.

A strong answer should connect descriptive statistics, optimisation and modelling rather than treating these as unrelated ideas.
$mat$,
'advanced_undergraduate',
4,
11,
'Assess conceptual, computational, derivational and interpretive mastery of the median.',
'Undergraduate and Masters learners.',
'All preceding median blocks.',
210
)

)

insert into public.academic_content_blocks (
  concept_id,
  block_type,
  title,
  body,
  lifecycle_status,
  sort_order,
  source_note,
  academic_level,
  rigor_level,
  estimated_reading_minutes,
  learning_purpose,
  audience_note,
  prerequisites_note
)
select
  c.id,
  x.block_type,
  x.title,
  x.body,
  'draft',
  x.sort_order,
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.',
  x.academic_level,
  x.rigor_level::smallint,
  x.estimated_reading_minutes,
  x.learning_purpose,
  x.audience_note,
  x.prerequisites_note
from content x
join public.academic_concepts c
  on c.slug = x.concept_slug
where not exists (
  select 1
  from public.academic_content_blocks existing
  where existing.concept_id = c.id
    and existing.title = x.title
    and existing.academic_level = x.academic_level
);


-- ============================================================
-- 3. CANONICAL SCHOLARLY REFERENCES
-- ============================================================

with refs(
  reference_type,
  title,
  authors,
  publication_year,
  publisher,
  citation_text,
  source_note
) as (
  values
  (
    'book',
    'Statistical Inference',
    'George Casella; Roger L. Berger',
    2002::smallint,
    'Duxbury',
    'Casella, G. and Berger, R. L. (2002). Statistical Inference, 2nd ed.',
    'General mathematical-statistics reference for expectation, variance and estimator properties.'
  ),
  (
    'book',
    'All of Statistics: A Concise Course in Statistical Inference',
    'Larry Wasserman',
    2004::smallint,
    'Springer',
    'Wasserman, L. (2004). All of Statistics: A Concise Course in Statistical Inference.',
    'General reference for statistical estimation, probability and inferential properties.'
  ),
  (
    'book',
    'Exploratory Data Analysis',
    'John W. Tukey',
    1977::smallint,
    'Addison-Wesley',
    'Tukey, J. W. (1977). Exploratory Data Analysis.',
    'Foundational reference for exploratory summaries and resistant statistical methods.'
  ),
  (
    'book',
    'Robust Statistics',
    'Peter J. Huber; Elvezio M. Ronchetti',
    2009::smallint,
    'Wiley',
    'Huber, P. J. and Ronchetti, E. M. (2009). Robust Statistics, 2nd ed.',
    'Reference for robustness, contamination, influence and robust location estimation.'
  ),
  (
    'book',
    'Quantile Regression',
    'Roger Koenker',
    2005::smallint,
    'Cambridge University Press',
    'Koenker, R. (2005). Quantile Regression.',
    'Reference for quantiles, median regression and conditional quantile modelling.'
  )
)
insert into public.academic_references (
  reference_type,
  title,
  authors,
  publication_year,
  publisher,
  citation_text,
  source_note
)
select
  r.reference_type,
  r.title,
  r.authors,
  r.publication_year,
  r.publisher,
  r.citation_text,
  r.source_note
from refs r
where not exists (
  select 1
  from public.academic_references existing
  where lower(existing.title) = lower(r.title)
    and coalesce(existing.publication_year, 0)
      = coalesce(r.publication_year, 0)
);


-- ============================================================
-- 4. STRUCTURED REFERENCE MAPPINGS
-- ============================================================

insert into public.academic_content_block_references (
  content_block_id,
  reference_id,
  citation_role,
  note,
  sort_order
)
select
  b.id,
  r.id,
  'supporting',
  'General supporting reference for the MAT scholarly treatment of measures of centre.',
  10
from public.academic_content_blocks b
join public.academic_concepts c
  on c.id = b.concept_id
join public.academic_references r
  on r.title =
    'All of Statistics: A Concise Course in Statistical Inference'
where c.slug in ('arithmetic-mean', 'median')
  and b.title in (
    'Arithmetic mean: definition, notation and interpretation',
    'Expectation and unbiasedness of the sample mean',
    'Variance and standard error of the sample mean',
    'Median: definition using ordered data and quantiles'
  )
on conflict (
  content_block_id,
  reference_id,
  citation_role
) do nothing;


insert into public.academic_content_block_references (
  content_block_id,
  reference_id,
  citation_role,
  note,
  sort_order
)
select
  b.id,
  r.id,
  'supporting',
  'Mathematical-statistics reference supporting estimator properties.',
  20
from public.academic_content_blocks b
join public.academic_concepts c
  on c.id = b.concept_id
join public.academic_references r
  on r.title = 'Statistical Inference'
where c.slug = 'arithmetic-mean'
  and b.title in (
    'Expectation and unbiasedness of the sample mean',
    'Variance and standard error of the sample mean'
  )
on conflict (
  content_block_id,
  reference_id,
  citation_role
) do nothing;


insert into public.academic_content_block_references (
  content_block_id,
  reference_id,
  citation_role,
  note,
  sort_order
)
select
  b.id,
  r.id,
  'supporting',
  'Robust-statistics reference supporting the discussion of contamination, influence and robust location.',
  30
from public.academic_content_blocks b
join public.academic_concepts c
  on c.id = b.concept_id
join public.academic_references r
  on r.title = 'Robust Statistics'
where (
    c.slug = 'arithmetic-mean'
    and b.title =
      'Influence, contamination and robust alternatives to the mean'
  )
  or (
    c.slug = 'median'
    and b.title =
      'Robustness and the breakdown point of the median'
  )
on conflict (
  content_block_id,
  reference_id,
  citation_role
) do nothing;


insert into public.academic_content_block_references (
  content_block_id,
  reference_id,
  citation_role,
  note,
  sort_order
)
select
  b.id,
  r.id,
  'supporting',
  'Reference supporting the link from medians and quantiles to quantile regression.',
  40
from public.academic_content_blocks b
join public.academic_concepts c
  on c.id = b.concept_id
join public.academic_references r
  on r.title = 'Quantile Regression'
where c.slug = 'median'
  and b.title = 'From the median to quantile regression'
on conflict (
  content_block_id,
  reference_id,
  citation_role
) do nothing;


-- ============================================================
-- 5. VALIDATION
-- ============================================================

do $$
declare
  v_mean_blocks integer;
  v_median_blocks integer;
  v_objectives integer;
begin

  select count(*)
  into v_mean_blocks
  from public.academic_content_blocks b
  join public.academic_concepts c
    on c.id = b.concept_id
  where c.slug = 'arithmetic-mean';

  select count(*)
  into v_median_blocks
  from public.academic_content_blocks b
  join public.academic_concepts c
    on c.id = b.concept_id
  where c.slug = 'median';

  select count(*)
  into v_objectives
  from public.academic_learning_objectives o
  join public.academic_concepts c
    on c.id = o.concept_id
  where c.slug in ('arithmetic-mean', 'median');

  if v_mean_blocks < 15 then
    raise exception
      'Arithmetic Mean scholarly pack incomplete: only % blocks found.',
      v_mean_blocks;
  end if;

  if v_median_blocks < 12 then
    raise exception
      'Median scholarly pack incomplete: only % blocks found.',
      v_median_blocks;
  end if;

  if v_objectives < 12 then
    raise exception
      'Measures of Centre objectives incomplete: only % found.',
      v_objectives;
  end if;

end
$$;
