
-- ============================================================
-- VARIANCE SCHOLARLY PACK v0.1
-- Chunk 1: definition, intuition, computational identity
-- ============================================================


-- ------------------------------------------------------------
-- 100 · Definition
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
  'Variance: definition, notation and interpretation',
  $body100$
Variance measures **dispersion** by quantifying squared deviations from a centre.

For a finite population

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
\sum_{i=1}^{N}(x_i-\mu)^2.
$$

For a random variable $X$ with finite second moment,

$$
\operatorname{Var}(X)
=
\operatorname{E}
\left[
(X-\mu)^2
\right],
\qquad
\mu=\operatorname{E}(X).
$$

For observed sample data

$$
x_1,x_2,\ldots,x_n,
$$

the conventional sample variance is

$$
s^2
=
\frac{1}{n-1}
\sum_{i=1}^{n}
(x_i-\bar{x})^2.
$$

The denominator $n-1$ is used when $s^2$ is intended as the conventional unbiased estimator of a population variance under independent identically distributed sampling.

## Interpretation

Variance is small when observations cluster tightly around their mean and large when observations are more dispersed.

Because every contribution is squared,

$$
\operatorname{Var}(X)\ge 0.
$$

Furthermore,

$$
\operatorname{Var}(X)=0
$$

if and only if $X$ is constant with probability one.

## Units

Variance is measured in **squared units**.

If height is measured in centimetres, variance is measured in

$$
\mathrm{cm}^2.
$$

This makes variance mathematically convenient but often less directly interpretable than standard deviation.
$body100$,
  100,
  'draft',
  'foundation',
  2,
  10,
  'Establish precise population, random-variable and sample definitions of variance and distinguish descriptive variance from estimation of population variance.',
  'Learners beginning descriptive statistics and introductory university statistics.',
  'Arithmetic mean, squared numbers, summation notation and basic probability notation.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Variance: definition, notation and interpretation'
  );


-- ------------------------------------------------------------
-- 110 · Intuition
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
  'intuition',
  'Why variance uses squared deviations',
  $body110$
Variance begins with deviations from the mean:

$$
x_i-\bar{x}.
$$

However, the signed deviations always satisfy

$$
\sum_{i=1}^{n}
(x_i-\bar{x})
=
0.
$$

Therefore, simply averaging signed deviations cannot measure spread: positive and negative deviations cancel exactly.

Variance resolves this by squaring each deviation:

$$
(x_i-\bar{x})^2.
$$

Squaring has three important consequences.

1. Every contribution becomes non-negative.
2. Larger deviations receive greater weight.
3. The resulting quantity has strong algebraic and geometric properties.

For example, deviations of $1$, $2$ and $5$ contribute

$$
1^2=1,
\qquad
2^2=4,
\qquad
5^2=25.
$$

The observation five units from the centre therefore contributes twenty-five times as much as an observation one unit away.

## Geometric interpretation

Define the centred data vector

$$
\mathbf{d}
=
\begin{pmatrix}
x_1-\bar{x}\\
x_2-\bar{x}\\
\vdots\\
x_n-\bar{x}
\end{pmatrix}.
$$

Its squared Euclidean length is

$$
\|\mathbf{d}\|^2
=
\sum_{i=1}^{n}
(x_i-\bar{x})^2.
$$

Variance is therefore a scaled squared distance between the observed data and their common centre.

This geometric structure helps explain why variance and sums of squares appear throughout:

- least squares,
- regression,
- analysis of variance,
- Gaussian models,
- multivariate statistics.

## Why not absolute deviations?

Absolute deviations,

$$
|x_i-\bar{x}|,
$$

also prevent sign cancellation.

But squared deviations interact especially cleanly with differentiation, expectation and linear algebra.

That does **not** mean squared loss is always preferable. Robust procedures often use absolute or bounded losses when extreme observations are problematic.
$body110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Develop structural intuition for squared deviations and connect variance with geometry and least-squares reasoning.',
  'Introductory undergraduate statistics and data-science learners.',
  'Arithmetic mean, deviations from the mean and basic algebra.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Why variance uses squared deviations'
  );


-- ------------------------------------------------------------
-- 120 · Derivation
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
  'derivation',
  'Computational identity for variance',
  $body120$
A fundamental identity expresses variance in terms of the first two raw moments.

Start with

$$
\operatorname{Var}(X)
=
\operatorname{E}
\left[
(X-\mu)^2
\right],
$$

where

$$
\mu=\operatorname{E}(X).
$$

Expand the square:

$$
(X-\mu)^2
=
X^2-2\mu X+\mu^2.
$$

Taking expectations gives

$$
\begin{aligned}
\operatorname{Var}(X)
&=
\operatorname{E}
\left[
X^2-2\mu X+\mu^2
\right]\\[4pt]
&=
\operatorname{E}(X^2)
-
2\mu\operatorname{E}(X)
+
\mu^2\\[4pt]
&=
\operatorname{E}(X^2)
-
2\mu^2
+
\mu^2\\[4pt]
&=
\operatorname{E}(X^2)-\mu^2.
\end{aligned}
$$

Therefore,

$$
\operatorname{Var}(X)
=
\operatorname{E}(X^2)
-
\left[
\operatorname{E}(X)
\right]^2.
$$

## Finite-population form

For a finite population,

$$
\sigma^2
=
\frac{1}{N}
\sum_{i=1}^{N}
(x_i-\mu)^2.
$$

Expanding,

$$
\begin{aligned}
\sigma^2
&=
\frac{1}{N}
\sum_{i=1}^{N}
\left(
x_i^2-2\mu x_i+\mu^2
\right)\\[4pt]
&=
\frac{1}{N}
\sum_{i=1}^{N}x_i^2
-
2\mu
\left(
\frac{1}{N}
\sum_{i=1}^{N}x_i
\right)
+
\mu^2\\[4pt]
&=
\frac{1}{N}
\sum_{i=1}^{N}x_i^2
-
\mu^2.
\end{aligned}
$$

Hence,

$$
\sigma^2
=
\frac{1}{N}
\sum_{i=1}^{N}x_i^2
-
\mu^2.
$$

## Sample sum-of-squares identity

For observed sample data,

$$
\sum_{i=1}^{n}
(x_i-\bar{x})^2
=
\sum_{i=1}^{n}x_i^2
-
n\bar{x}^2.
$$

Therefore,

$$
s^2
=
\frac{
\sum_{i=1}^{n}x_i^2
-
n\bar{x}^2
}{
n-1
}.
$$

This identity is algebraically important.

For numerical computation, however, software should generally use stable variance algorithms rather than naively subtracting two large, nearly equal quantities.
$body120$,
  120,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Derive the raw-moment and computational identities for variance and connect them with sums of squares.',
  'Undergraduate learners studying probability, mathematical statistics or statistical computing.',
  'Expectation, summation notation, arithmetic mean and algebraic expansion.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Computational identity for variance'
  );



-- ------------------------------------------------------------
-- 130 · Worked example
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
  'worked_example',
  'Worked example: population and sample variance',
  $body130$
Consider the observations

$$
2,\ 4,\ 4,\ 6.
$$

The arithmetic mean is

$$
\bar{x}
=
\frac{2+4+4+6}{4}
=
4.
$$

The deviations from the mean are

$$
-2,\ 0,\ 0,\ 2.
$$

Squaring gives

$$
4,\ 0,\ 0,\ 4.
$$

Therefore,

$$
\sum_{i=1}^{4}
(x_i-\bar{x})^2
=
8.
$$

## If these four observations are the entire population

The population variance is

$$
\sigma^2
=
\frac{8}{4}
=
2.
$$

## If these four observations are a sample

The conventional sample variance is

$$
s^2
=
\frac{8}{4-1}
=
\frac{8}{3}
\approx
2.667.
$$

The same squared deviations lead to different numerical quantities because the statistical purpose is different.

The denominator $4$ describes dispersion of the complete four-value population.

The denominator $3$ is used when estimating an underlying population variance from a sample.

## Interpretation

A variance of approximately $2.667$ does **not** mean that observations are typically $2.667$ units away from the mean.

Variance is measured in squared units.

The corresponding sample standard deviation is

$$
s
=
\sqrt{\frac{8}{3}}
\approx
1.633.
$$

## Check using the computational identity

First calculate

$$
\sum_{i=1}^{4}x_i^2
=
2^2+4^2+4^2+6^2
=
72.
$$

Also,

$$
n\bar{x}^2
=
4(4^2)
=
64.
$$

Hence,

$$
\sum_{i=1}^{4}(x_i-\bar{x})^2
=
72-64
=
8.
$$

Both approaches agree.
$body130$,
  130,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop reliable calculation and interpretation of population and sample variance using a transparent worked example.',
  'Learners moving from the definition of variance to practical calculation.',
  'Arithmetic mean, deviations, squared numbers and the distinction between a population and a sample.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Worked example: population and sample variance'
  );


-- ------------------------------------------------------------
-- 140 · Bessel correction and unbiasedness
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
  'theorem',
  'Bessel correction and unbiasedness of sample variance',
  $body140$
Suppose

$$
X_1,\ldots,X_n
$$

are independent and identically distributed random variables with

$$
\operatorname{E}(X_i)=\mu
$$

and

$$
\operatorname{Var}(X_i)=\sigma^2.
$$

Define the sample mean

$$
\bar{X}
=
\frac{1}{n}
\sum_{i=1}^{n}X_i.
$$

The sample sum of squares satisfies the decomposition

$$
\sum_{i=1}^{n}
(X_i-\bar{X})^2
=
\sum_{i=1}^{n}
(X_i-\mu)^2
-
n(\bar{X}-\mu)^2.
$$

Taking expectations,

$$
\begin{aligned}
\operatorname{E}
\left[
\sum_{i=1}^{n}(X_i-\bar{X})^2
\right]
&=
\operatorname{E}
\left[
\sum_{i=1}^{n}(X_i-\mu)^2
\right]\\[4pt]
&\quad
-
n\operatorname{E}
\left[
(\bar{X}-\mu)^2
\right].
\end{aligned}
$$

For the first term,

$$
\operatorname{E}
\left[
\sum_{i=1}^{n}(X_i-\mu)^2
\right]
=
n\sigma^2.
$$

Because

$$
\operatorname{E}(\bar{X})=\mu,
$$

we have

$$
\operatorname{E}
\left[
(\bar{X}-\mu)^2
\right]
=
\operatorname{Var}(\bar{X}).
$$

Under independence,

$$
\operatorname{Var}(\bar{X})
=
\frac{\sigma^2}{n}.
$$

Therefore,

$$
\begin{aligned}
\operatorname{E}
\left[
\sum_{i=1}^{n}(X_i-\bar{X})^2
\right]
&=
n\sigma^2
-
n\left(
\frac{\sigma^2}{n}
\right)\\[4pt]
&=
(n-1)\sigma^2.
\end{aligned}
$$

Dividing by $n-1$ gives

$$
\operatorname{E}(s^2)
=
\sigma^2,
$$

where

$$
s^2
=
\frac{1}{n-1}
\sum_{i=1}^{n}
(X_i-\bar{X})^2.
$$

Thus $s^2$ is an unbiased estimator of $\sigma^2$ under the stated assumptions.

## Why is one degree of freedom lost?

The centred sample deviations satisfy

$$
\sum_{i=1}^{n}
(X_i-\bar{X})
=
0.
$$

If the first $n-1$ deviations are known, the final deviation is determined automatically.

Only $n-1$ centred deviations can therefore vary independently.

This is the geometric source of the $n-1$ degrees of freedom.

## Important qualification

The term **unbiased** refers to repeated sampling:

$$
\operatorname{E}(s^2)=\sigma^2.
$$

It does not imply that the variance calculated from any particular realised sample equals the population variance.
$body140$,
  140,
  'draft',
  'advanced_undergraduate',
  5,
  15,
  'Derive Bessel correction, establish unbiasedness of conventional sample variance and explain the lost degree of freedom.',
  'Advanced undergraduate mathematical statistics learners and early postgraduate students.',
  'Expectation, variance, sample mean, independence and algebraic manipulation of sums of squares.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Bessel correction and unbiasedness of sample variance'
  );


-- ------------------------------------------------------------
-- 150 · Transformation properties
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
  'proposition',
  'Translation and scale properties of variance',
  $body150$
Variance behaves predictably under affine transformations.

Let

$$
Y=a+bX,
$$

where $a$ and $b$ are constants.

The mean of $Y$ is

$$
\operatorname{E}(Y)
=
a+b\operatorname{E}(X).
$$

Therefore,

$$
\begin{aligned}
Y-\operatorname{E}(Y)
&=
a+bX
-
\left[
a+b\operatorname{E}(X)
\right]\\[4pt]
&=
b
\left[
X-\operatorname{E}(X)
\right].
\end{aligned}
$$

Squaring and taking expectations gives

$$
\begin{aligned}
\operatorname{Var}(Y)
&=
\operatorname{E}
\left[
\left(
Y-\operatorname{E}(Y)
\right)^2
\right]\\[4pt]
&=
\operatorname{E}
\left[
b^2
\left(
X-\operatorname{E}(X)
\right)^2
\right]\\[4pt]
&=
b^2\operatorname{Var}(X).
\end{aligned}
$$

Hence,

$$
\operatorname{Var}(a+bX)
=
b^2\operatorname{Var}(X).
$$

## Translation invariance

Set $b=1$:

$$
\operatorname{Var}(X+a)
=
\operatorname{Var}(X).
$$

Adding a constant changes location but does not change spread.

For example, converting every temperature by adding the same offset shifts the centre but leaves the variance unchanged.

## Scale dependence

Set $a=0$:

$$
\operatorname{Var}(bX)
=
b^2\operatorname{Var}(X).
$$

If every observation is doubled,

$$
\operatorname{Var}(2X)
=
4\operatorname{Var}(X).
$$

If every observation is multiplied by $10$,

$$
\operatorname{Var}(10X)
=
100\operatorname{Var}(X).
$$

This quadratic scaling explains why variance is measured in squared units.

## Special case

For $b=-1$,

$$
\operatorname{Var}(-X)
=
\operatorname{Var}(X).
$$

Reflection changes direction but not dispersion.
$body150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  9,
  'Establish translation invariance and quadratic scaling of variance and connect these properties to units of measurement.',
  'Undergraduate statistics, probability and data-science learners.',
  'Variance definition, expectation and elementary algebra.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Translation and scale properties of variance'
  );

