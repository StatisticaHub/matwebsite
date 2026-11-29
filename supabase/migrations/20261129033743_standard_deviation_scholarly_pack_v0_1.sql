-- ============================================================
-- STANDARD DEVIATION SCHOLARLY PACK v0.1
-- Blocks 100–190
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Definition and conceptual meaning
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id,
  block_type,
  title,
  body,
  sort_order,
  lifecycle_status,
  academic_level,
  rigor_level,
  estimated_reading_minutes,
  learning_purpose,
  audience_note,
  prerequisites_note,
  source_note
)
select
  c.id,
  'definition',
  'Standard deviation: definition, notation and conceptual meaning',
  $body100$
Standard deviation is a measure of **dispersion** that describes the scale of variation around a mean.

For a population

$$
x_1,x_2,\ldots,x_N
$$

with population mean

$$
\mu
=
\frac{1}{N}
\sum_{i=1}^{N}x_i,
$$

the population variance is

$$
\sigma^2
=
\frac{1}{N}
\sum_{i=1}^{N}
(x_i-\mu)^2.
$$

The population standard deviation is the positive square root of this variance:

$$
\sigma
=
\sqrt{
\frac{1}{N}
\sum_{i=1}^{N}
(x_i-\mu)^2
}.
$$

For a random variable $X$ with finite variance,

$$
\sigma
=
\sqrt{\operatorname{Var}(X)}.
$$

For sample observations

$$
x_1,x_2,\ldots,x_n,
$$

the conventional sample standard deviation is

$$
s
=
\sqrt{
\frac{1}{n-1}
\sum_{i=1}^{n}
(x_i-\bar{x})^2
}.
$$

## Conceptual interpretation

Standard deviation answers a question of the form:

> On what numerical scale do observations vary around their mean?

A small standard deviation indicates that observations are concentrated relatively close to their mean.

A large standard deviation indicates that observations are more widely dispersed.

Standard deviation is always non-negative:

$$
\sigma\ge 0,
\qquad
s\ge 0.
$$

For a population or random variable,

$$
\sigma=0
$$

only when there is no variation: all probability mass is concentrated at one value.

## Original measurement units

Unlike variance, standard deviation is expressed in the same units as the original variable.

If height is measured in centimetres, standard deviation is also measured in centimetres.

This is one of the main reasons standard deviation is often more directly interpretable than variance.
$body100$,
  100,
  'draft',
  'foundation',
  2,
  10,
  'Establish precise population, random-variable and sample definitions of standard deviation and develop an intuitive interpretation of dispersion.',
  'Learners beginning descriptive statistics and introductory university statistics.',
  'Arithmetic mean, deviations from the mean, square roots and introductory variance.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Standard deviation: definition, notation and conceptual meaning'
  );

-- ------------------------------------------------------------
-- 110 · Population and sample standard deviation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Population and sample standard deviation',
  $body110$
Population and sample standard deviations look similar, but they answer slightly different statistical questions.

## Population standard deviation

If the available observations constitute the complete population of interest, the population variance is

$$
\sigma^2
=
\frac{1}{N}
\sum_{i=1}^{N}
(x_i-\mu)^2,
$$

and therefore

$$
\sigma
=
\sqrt{
\frac{1}{N}
\sum_{i=1}^{N}
(x_i-\mu)^2
}.
$$

The denominator is $N$ because the population mean $\mu$ is calculated from the complete population being described.

## Sample standard deviation

When observations form a sample from a larger population, the conventional sample variance is

$$
s^2
=
\frac{1}{n-1}
\sum_{i=1}^{n}
(x_i-\bar{x})^2.
$$

The corresponding sample standard deviation is

$$
s
=
\sqrt{
\frac{1}{n-1}
\sum_{i=1}^{n}
(x_i-\bar{x})^2
}.
$$

The use of $n-1$ rather than $n$ is associated with **Bessel's correction**.

Because the sample mean $\bar{x}$ is estimated from the same observations, the deviations

$$
x_i-\bar{x}
$$

have only $n-1$ independent degrees of freedom.

Under independent identically distributed sampling with finite variance,

$$
\operatorname{E}(s^2)
=
\sigma^2.
$$

Thus, the conventional sample variance $s^2$ is an unbiased estimator of the population variance.

However, it is important not to overextend this statement.

In general,

$$
\operatorname{E}(s)
\ne
\sigma.
$$

Taking the square root is nonlinear, so the ordinary sample standard deviation is not generally an exactly unbiased estimator of the population standard deviation.

## Descriptive versus inferential purpose

The appropriate denominator depends on what is being calculated and why.

A purely descriptive calculation for a complete finite dataset may legitimately use denominator $N$.

An inferential sample variance intended to estimate an underlying population variance conventionally uses denominator $n-1$.

Software output should therefore always be interpreted with its denominator convention in mind.
$body110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Distinguish population and sample standard deviations, explain the n versus n-minus-one denominator, and clarify the unbiasedness properties of variance and standard deviation.',
  'Introductory statistics, health science, economics and data-science learners.',
  'Mean, variance, square roots and elementary sampling concepts.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Population and sample standard deviation'
  );

-- ------------------------------------------------------------
-- 120 · Why the square root matters
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'intuition',
  'Why standard deviation is the square root of variance',
  $body120$
Variance is built from squared deviations:

$$
(x_i-\mu)^2.
$$

Squaring solves the cancellation problem that would occur if positive and negative deviations were simply averaged, but it changes the measurement scale.

If $X$ is measured in kilograms, then

$$
(X-\mu)^2
$$

is measured in square kilograms.

Consequently,

$$
\operatorname{Var}(X)
$$

is measured in

$$
\mathrm{kg}^2.
$$

Taking the positive square root restores the original scale:

$$
\sigma
=
\sqrt{\operatorname{Var}(X)}.
$$

Therefore,

$$
\sqrt{\mathrm{kg}^2}
=
\mathrm{kg}.
$$

## Root-mean-square interpretation

For a finite population,

$$
\sigma
=
\sqrt{
\frac{1}{N}
\sum_{i=1}^{N}
(x_i-\mu)^2
}.
$$

This has the form of a **root mean square deviation** from the population mean.

The calculation can be understood in three stages:

1. calculate deviations from the mean;
2. square those deviations and average them;
3. take the square root.

The result converts a squared measure of dispersion back into the original measurement units.

## Why the positive square root?

Every variance satisfies

$$
\sigma^2\ge 0.
$$

Although a positive number mathematically has both positive and negative square roots, dispersion is represented by a non-negative magnitude.

Standard deviation is therefore defined as the **non-negative square root**:

$$
\sigma
=
\sqrt{\sigma^2}
\ge 0.
$$

A negative standard deviation has no statistical meaning.

## Important interpretation caution

Standard deviation is related to distance from the mean, but it is not generally equal to the ordinary arithmetic mean of absolute distances

$$
|x_i-\bar{x}|.
$$

Those are different measures of dispersion.

Standard deviation specifically arises from squared deviations followed by a square root.
$body120$,
  120,
  'draft',
  'foundation',
  3,
  9,
  'Explain why taking the square root of variance restores the original measurement scale and connect standard deviation to root-mean-square deviation.',
  'Learners seeking conceptual understanding rather than formula memorisation.',
  'Variance, square roots, units of measurement and deviations from a mean.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Why standard deviation is the square root of variance'
  );

-- ------------------------------------------------------------
-- 130 · Detailed hand calculation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Calculating standard deviation by hand: a complete worked example',
  $body130$
Consider the observations

$$
4,\ 7,\ 7,\ 10,\ 12.
$$

There are

$$
n=5
$$

observations.

## Step 1: calculate the mean

$$
\bar{x}
=
\frac{4+7+7+10+12}{5}
=
\frac{40}{5}
=
8.
$$

## Step 2: calculate deviations from the mean

The deviations are

$$
4-8=-4,
$$

$$
7-8=-1,
$$

$$
7-8=-1,
$$

$$
10-8=2,
$$

and

$$
12-8=4.
$$

Their sum is

$$
-4-1-1+2+4=0,
$$

as expected for deviations from the sample mean.

## Step 3: square the deviations

$$
(-4)^2=16,
$$

$$
(-1)^2=1,
$$

$$
(-1)^2=1,
$$

$$
2^2=4,
$$

and

$$
4^2=16.
$$

Therefore the sum of squared deviations is

$$
16+1+1+4+16
=
38.
$$

## Step 4A: population standard deviation

If these five values constitute the complete population of interest,

$$
\sigma^2
=
\frac{38}{5}
=
7.6.
$$

Hence

$$
\sigma
=
\sqrt{7.6}
\approx
2.757.
$$

## Step 4B: sample standard deviation

If the observations are treated as a sample from a larger population,

$$
s^2
=
\frac{38}{5-1}
=
\frac{38}{4}
=
9.5.
$$

Therefore

$$
s
=
\sqrt{9.5}
\approx
3.082.
$$

## Why are the answers different?

The numerator is identical in both calculations.

The difference comes entirely from the denominator.

The population calculation divides by

$$
N=5,
$$

whereas the conventional sample calculation divides by

$$
n-1=4.
$$

Consequently the sample standard deviation is larger for this dataset.

A complete answer should therefore state whether a population or sample convention has been used.
$body130$,
  130,
  'draft',
  'foundation',
  3,
  12,
  'Develop reliable manual calculation of population and sample standard deviations and connect each step to its statistical meaning.',
  'Students preparing for introductory statistics exercises and examinations.',
  'Arithmetic mean, deviations, squaring, square roots and population-versus-sample notation.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Calculating standard deviation by hand: a complete worked example'
  );

-- ------------------------------------------------------------
-- 140 · Interpretation in original units
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Interpreting standard deviation in the original measurement units',
  $body140$
The main interpretive advantage of standard deviation is that it is expressed in the same units as the variable itself.

Suppose body weight has mean

$$
\bar{x}=72.4\ \mathrm{kg}
$$

and sample standard deviation

$$
s=6.3\ \mathrm{kg}.
$$

The value

$$
6.3\ \mathrm{kg}
$$

describes the scale of variation around the mean.

It should not be reported as

$$
6.3\ \mathrm{kg}^2,
$$

because square kilograms are the units of the variance, not the standard deviation.

## Relative interpretation

Consider two datasets:

- Dataset A has standard deviation $2$.
- Dataset B has standard deviation $10$.

Provided the quantities are measured on a comparable scale, Dataset B shows substantially greater absolute dispersion around its mean.

However, standard deviation alone does not necessarily establish which dataset is more variable **relative to its mean**.

For that purpose, a dimensionless measure such as the coefficient of variation may sometimes be useful:

$$
\operatorname{CV}
=
\frac{s}{\bar{x}},
$$

when such a ratio is scientifically meaningful and the measurement scale supports it.

## Standard deviation is not automatically a universal typical distance

It is common to describe standard deviation informally as a typical distance from the mean.

This can be useful intuition, but the statement should not be interpreted too literally.

Standard deviation is based on squared deviations:

$$
s
=
\sqrt{
\frac{1}{n-1}
\sum_{i=1}^{n}
(x_i-\bar{x})^2
}.
$$

It is not the same quantity as the mean absolute deviation.

Its interpretation also depends on distributional shape.

For approximately symmetric, bell-shaped distributions, standard deviation provides an especially useful summary of spread around the mean.

For highly skewed distributions or datasets with influential extreme observations, the median and interquartile range may provide a more representative descriptive summary.
$body140$,
  140,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop careful unit-aware interpretation of standard deviation and distinguish absolute dispersion from relative dispersion and robust spread measures.',
  'Applied statistics, health science, economics and data-science learners.',
  'Mean, standard deviation, measurement units and introductory descriptive statistics.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Interpreting standard deviation in the original measurement units'
  );

-- ------------------------------------------------------------
-- 150 · Transformations and mathematical properties
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Transformation rules and mathematical properties of standard deviation',
  $body150$
Standard deviation has useful transformation properties that follow directly from the corresponding rules for variance.

Let $X$ be a random variable with standard deviation

$$
\sigma_X.
$$

For constants $a$ and $b$, define

$$
Y=aX+b.
$$

Then

$$
\operatorname{Var}(Y)
=
a^2\operatorname{Var}(X).
$$

Taking square roots gives

$$
\sigma_Y
=
|a|\sigma_X.
$$

Therefore,

$$
\operatorname{SD}(aX+b)
=
|a|\operatorname{SD}(X).
$$

## Adding a constant

If

$$
Y=X+b,
$$

then

$$
\operatorname{SD}(Y)
=
\operatorname{SD}(X).
$$

Adding a constant shifts every observation by the same amount.

It changes the mean but does not change the distances between observations.

## Multiplying by a constant

If

$$
Y=aX,
$$

then

$$
\operatorname{SD}(Y)
=
|a|\operatorname{SD}(X).
$$

Doubling all observations doubles the standard deviation.

Multiplying every observation by $-3$ multiplies the standard deviation by

$$
|-3|=3.
$$

The sign disappears because standard deviation represents a non-negative magnitude.

## Standardisation

If

$$
Z
=
\frac{X-\mu}{\sigma},
$$

with

$$
\sigma>0,
$$

then

$$
\operatorname{E}(Z)=0
$$

and

$$
\operatorname{SD}(Z)=1.
$$

This transformation expresses observations in standard-deviation units.

## Standard deviations do not generally add

In general,

$$
\operatorname{SD}(X+Y)
\ne
\operatorname{SD}(X)
+
\operatorname{SD}(Y).
$$

Instead,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y)
+
2\operatorname{Cov}(X,Y).
$$

The covariance term means that the spread of a sum depends on the relationship between the variables.

Only under appropriate assumptions can simpler expressions be used.
$body150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  11,
  'Establish transformation rules for standard deviation and connect them to standardisation, scale changes and covariance.',
  'University statistics, quantitative science and data-science learners.',
  'Variance rules, absolute value, linear transformations and introductory covariance.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Transformation rules and mathematical properties of standard deviation'
  );

-- ------------------------------------------------------------
-- 160 · Outliers and skewness
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Standard deviation, outliers and skewed distributions',
  $body160$
Standard deviation is sensitive to extreme observations because it is derived from squared deviations.

Suppose one observation lies $10$ units from the mean.

Its contribution to the sum of squared deviations is

$$
10^2=100.
$$

An observation only $2$ units from the mean contributes

$$
2^2=4.
$$

The first observation therefore contributes twenty-five times as much to the squared-deviation total.

## Consequence for outliers

A single extreme observation can affect both:

- the mean, which determines the centre from which deviations are measured;
- the standard deviation, because the resulting large deviation is squared.

Thus standard deviation is not a robust measure of dispersion.

## Skewed distributions

For a strongly positively skewed distribution, a small number of large observations may substantially increase both the mean and the standard deviation.

For a strongly negatively skewed distribution, unusually small observations can have a similar effect.

When a distribution is highly skewed, it is often informative to report the median together with the interquartile range.

The interquartile range is

$$
\operatorname{IQR}
=
Q_3-Q_1.
$$

Because it is determined by the middle half of the ordered observations, it is much less sensitive to extreme values.

## Extreme does not automatically mean erroneous

An unusual observation should not be deleted merely because it increases the standard deviation.

It may represent:

- a data-entry or measurement error;
- a genuine but rare observation;
- a distinct subgroup;
- a heavy-tailed data-generating process;
- an important scientific event.

The appropriate response is investigation, not automatic removal.

Analysts should inspect the data-generating context and, where appropriate, perform sensitivity analyses comparing conclusions with and without influential observations.
$body160$,
  160,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Explain why standard deviation is sensitive to extreme observations and develop appropriate interpretation for skewed or contaminated datasets.',
  'Applied statistics, health research, economics and data-science learners.',
  'Standard deviation, mean, quartiles, skewness and basic understanding of outliers.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Standard deviation, outliers and skewed distributions'
  );

-- ------------------------------------------------------------
-- 170 · Z-scores and normal distributions
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Standard deviation, z-scores and the normal distribution',
  $body170$
Standard deviation provides the natural scale for **standardisation**.

For a population value $x$ with mean $\mu$ and standard deviation $\sigma>0$, the corresponding z-score is

$$
z
=
\frac{x-\mu}{\sigma}.
$$

A z-score describes position in standard-deviation units.

For example,

$$
z=2
$$

means that the observation lies two population standard deviations above the mean.

Similarly,

$$
z=-1.5
$$

means that it lies one and a half standard deviations below the mean.

## Standardised random variable

For

$$
Z
=
\frac{X-\mu}{\sigma},
$$

we have

$$
\operatorname{E}(Z)=0
$$

and

$$
\operatorname{Var}(Z)=1.
$$

Hence,

$$
\operatorname{SD}(Z)=1.
$$

This property does **not** require $X$ to be normally distributed.

It follows from the linear transformation itself.

## Connection with the normal distribution

If

$$
X
\sim
N(\mu,\sigma^2),
$$

then

$$
Z
=
\frac{X-\mu}{\sigma}
\sim
N(0,1).
$$

For a normal distribution, approximately:

$$
68.27\%
$$

of observations lie within one standard deviation of the mean,

$$
95.45\%
$$

lie within two standard deviations, and

$$
99.73\%
$$

lie within three standard deviations.

These percentages are consequences of the normal distribution.

They are **not universal rules for every dataset**.

## Sample standardisation

For observed data, analysts often calculate

$$
z_i
=
\frac{x_i-\bar{x}}{s}.
$$

These values describe each observation relative to the sample mean and sample standard deviation.

However, a sample z-score should not automatically be interpreted as a probability or as a standard-normal random variable.

Such probability interpretations require an appropriate statistical model or reference distribution.
$body170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  11,
  'Connect standard deviation to z-scores and standardisation while separating universal transformation properties from normal-distribution-specific probability statements.',
  'Statistics, epidemiology, psychology, economics and data-science learners.',
  'Mean, standard deviation, probability distributions and introductory normal-distribution concepts.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Standard deviation, z-scores and the normal distribution'
  );

-- ------------------------------------------------------------
-- 180 · R and Python implementation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible standard deviation computation in R and Python',
  $body180$
Consider the observations

$$
4,\ 7,\ 7,\ 10,\ 12.
$$

Their sample standard deviation is approximately

$$
3.082.
$$

Their population standard deviation is approximately

$$
2.757.
$$

## R

```r
x <- c(4, 7, 7, 10, 12)

mean(x)
var(x)
sd(x)
```

In R, `sd(x)` calculates the conventional sample standard deviation based on denominator

$$
n-1.
$$

The calculation is equivalent to

```r
sqrt(var(x))
```

for ordinary numeric data.

To calculate the population standard deviation explicitly:

```r
sqrt(mean((x - mean(x))^2))
```

## Python with NumPy

```python
import numpy as np

x = np.array([4, 7, 7, 10, 12])

# Population standard deviation
np.std(x, ddof=0)

# Sample standard deviation
np.std(x, ddof=1)
```

NumPy uses

$$
n-\operatorname{ddof}
$$

in the denominator of the corresponding variance calculation.

Therefore, `np.std(x, ddof=0)` uses denominator $n$, while `np.std(x, ddof=1)` uses denominator $n-1$.

This difference is important because NumPy's default is `ddof=0`, whereas R's `sd()` uses the conventional sample denominator $n-1$.

## Missing values in R

```r
x_missing <- c(4, 7, NA, 10, 12)

sd(x_missing)
sd(x_missing, na.rm = TRUE)
```

Without `na.rm = TRUE`, the missing value propagates into the result.

## Missing values in NumPy

```python
x_missing = np.array([4, 7, np.nan, 10, 12])

np.std(x_missing, ddof=1)
np.nanstd(x_missing, ddof=1)
```

The first calculation returns a missing result because `np.nan` is present.

`np.nanstd()` excludes the missing entries from the numerical calculation.

## Computational verification

For the complete dataset,

```python
np.sum((x - x.mean())**2)
```

gives

$$
38.
$$

Therefore the population calculation is

$$
\sqrt{\frac{38}{5}}
\approx
2.757,
$$

while the sample calculation is

$$
\sqrt{\frac{38}{4}}
\approx
3.082.
$$

Software should support statistical reasoning, not replace it.

Always verify:

- whether the calculation is population or sample based;
- which denominator is being used;
- how missing observations are treated;
- whether weights or grouped observations are involved;
- whether the reported quantity is variance, standard deviation or standard error.
$body180$,
  180,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Connect mathematical definitions of standard deviation to reproducible R and Python calculations and make software denominator conventions explicit.',
  'Statistics and data-science learners using R or Python.',
  'Basic R or Python syntax, sample variance, square roots and missing-data notation.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Reproducible standard deviation computation in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: standard deviation',
  $body190$
Standard deviation is straightforward to calculate mechanically, but several conceptual errors are common.

## Error 1: confusing variance and standard deviation

If

$$
s^2=25,
$$

then

$$
s=5,
$$

not $25$.

Variance and standard deviation describe related dispersion but on different numerical scales.

## Error 2: reporting squared units

If observations are measured in metres, standard deviation is measured in metres.

Variance is measured in

$$
\mathrm{m}^2.
$$

## Error 3: forgetting the denominator convention

For a sample,

$$
s
=
\sqrt{
\frac{
\sum_{i=1}^{n}(x_i-\bar{x})^2
}{
n-1
}
}.
$$

A population calculation instead uses the population denominator $N$.

The correct choice depends on the statistical target.

## Error 4: assuming standard deviation can be negative

Standard deviation is defined as a non-negative square root:

$$
s\ge 0.
$$

A negative standard deviation is impossible.

## Error 5: assuming a large standard deviation always means poor data

A large standard deviation indicates greater dispersion.

It does not by itself tell us whether that variability is desirable, undesirable, erroneous or scientifically meaningful.

Context determines the interpretation.

## Error 6: applying the 68–95–99.7 rule universally

The familiar proportions associated with one, two and three standard deviations are properties of a normal distribution.

They should not be assumed for arbitrary skewed, multimodal or heavy-tailed data.

## Error 7: assuming standard deviations add

In general,

$$
\operatorname{SD}(X+Y)
\ne
\operatorname{SD}(X)
+
\operatorname{SD}(Y).
$$

Covariance must usually be considered through the corresponding variance calculation.

## Error 8: deleting observations merely because they increase the standard deviation

Extreme observations require investigation.

They may be errors, but they may also be scientifically important genuine values.

## Mastery check 1

A dataset has variance

$$
36\ \mathrm{cm}^2.
$$

Its standard deviation is

$$
\sqrt{36}
=
6\ \mathrm{cm}.
$$

## Mastery check 2

Suppose a variable has standard deviation

$$
4.
$$

Every value is transformed using

$$
Y=3X+10.
$$

Then

$$
\operatorname{SD}(Y)
=
|3|\times4
=
12.
$$

The added constant $10$ does not affect the spread.

## Mastery check 3

A researcher reports:

> Mean blood pressure was 128 mmHg with standard deviation 11 mmHg.

The value

$$
11\ \mathrm{mmHg}
$$

describes the scale of dispersion around the reported mean in the same measurement units as blood pressure.

It does not mean that every observation lies exactly $11$ mmHg from the mean.

## Mastery check 4

Two datasets have the same mean but different standard deviations.

The dataset with the larger standard deviation has greater dispersion around that mean, although the reason for that dispersion should still be investigated.

## Final checklist

A strong interpretation of standard deviation should answer:

1. Is this a population or sample calculation?
2. What denominator convention was used?
3. What are the original measurement units?
4. Is the distribution approximately symmetric or strongly skewed?
5. Are influential extreme observations present?
6. Is standard deviation an appropriate summary for the scientific question?
7. Is any probability interpretation being justified by an explicit distributional model?

Standard deviation is most useful when calculation, units, distributional shape and scientific context are interpreted together.
$body190$,
  190,
  'draft',
  'introductory_undergraduate',
  3,
  12,
  'Consolidate standard-deviation understanding by identifying common conceptual and computational errors and applying interpretation checks.',
  'Learners preparing for examinations, applied analysis or transition to inferential statistics.',
  'Mean, variance, standard deviation, units, z-scores, skewness and elementary covariance.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'standard-deviation'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Common errors and mastery checks: standard deviation'
  );
