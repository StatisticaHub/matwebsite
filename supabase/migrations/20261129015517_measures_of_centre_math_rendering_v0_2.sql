-- ============================================================
-- MAT MEASURES OF CENTRE — MATHEMATICAL TYPESETTING v0.2
--
-- Converts equation-heavy scholarly content to Markdown +
-- LaTeX for KaTeX rendering.
-- ============================================================


-- ============================================================
-- ARITHMETIC MEAN — DEFINITION
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
For observed numerical values

$$
x_1,x_2,\ldots,x_n,
$$

the **sample arithmetic mean** is

$$
\boxed{
\bar{x}
=
\frac{1}{n}
\sum_{i=1}^{n}x_i
}.
$$

The symbol $\bar{x}$ denotes the mean calculated from an observed sample.

For a finite population containing

$$
x_1,x_2,\ldots,x_N,
$$

the population mean is

$$
\boxed{
\mu
=
\frac{1}{N}
\sum_{i=1}^{N}x_i
}.
$$

In a probability model, the same symbol $\mu$ is commonly used for the expectation

$$
\mu=\operatorname{E}(X),
$$

provided the expectation exists.

## Descriptive and inferential roles

The mean has two distinct roles.

- **Descriptive:** $\bar{x}$ summarises the observed data.
- **Inferential:** $\bar{X}$ is a random statistic used to estimate the unknown population mean $\mu$.

These should not be confused.

## Example

For the data

$$
4,\ 7,\ 7,\ 10,\ 12,
$$

we have

$$
\begin{aligned}
\sum_{i=1}^{5}x_i
&=
4+7+7+10+12\\
&=
40.
\end{aligned}
$$

Therefore,

$$
\bar{x}
=
\frac{40}{5}
=
8.
$$

The mean does not have to be one of the observed values.

## Units

The mean has the same measurement units as the original variable.

If height is measured in centimetres, then $\bar{x}$ is also measured in centimetres.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title =
    'Arithmetic mean: definition, notation and interpretation';


-- ============================================================
-- ARITHMETIC MEAN — BALANCING PROPERTY
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
The arithmetic mean can be interpreted as the **balancing point** of the observations.

For an arbitrary location $a$, the signed displacement of observation $x_i$ is

$$
x_i-a.
$$

At the arithmetic mean,

$$
\boxed{
\sum_{i=1}^{n}
(x_i-\bar{x})
=
0
}.
$$

## Derivation

Starting with the total deviation,

$$
\begin{aligned}
\sum_{i=1}^{n}(x_i-\bar{x})
&=
\sum_{i=1}^{n}x_i
-
\sum_{i=1}^{n}\bar{x}\\[4pt]
&=
\sum_{i=1}^{n}x_i
-
n\bar{x}.
\end{aligned}
$$

By definition,

$$
n\bar{x}
=
\sum_{i=1}^{n}x_i.
$$

Hence,

$$
\sum_{i=1}^{n}(x_i-\bar{x})
=
0.
$$

Positive deviations above the mean therefore balance negative deviations below it.

## Example

For

$$
2,\ 4,\ 9,
$$

the mean is

$$
\bar{x}=5.
$$

The deviations are

$$
-3,\ -1,\ 4,
$$

and

$$
-3-1+4=0.
$$

This balancing property is fundamental to variance calculations, least squares and regression.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title = 'The mean as a balancing point';


-- ============================================================
-- ARITHMETIC MEAN — LINEAR TRANSFORMATIONS
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
Suppose

$$
y_i=a+bx_i,
$$

where $a$ and $b$ are constants.

Then

$$
\boxed{
\bar{y}
=
a+b\bar{x}
}.
$$

## Derivation

$$
\begin{aligned}
\bar{y}
&=
\frac{1}{n}
\sum_{i=1}^{n}y_i\\[4pt]
&=
\frac{1}{n}
\sum_{i=1}^{n}(a+bx_i)\\[4pt]
&=
\frac{1}{n}
\left(
na+b\sum_{i=1}^{n}x_i
\right)\\[4pt]
&=
a+
b\left(
\frac{1}{n}
\sum_{i=1}^{n}x_i
\right)\\[4pt]
&=
a+b\bar{x}.
\end{aligned}
$$

Therefore,

$$
\overline{x+a}
=
\bar{x}+a
$$

and

$$
\overline{bx}
=
b\bar{x}.
$$

## Temperature example

If

$$
F
=
32+\frac{9}{5}C,
$$

then

$$
\bar{F}
=
32+\frac{9}{5}\bar{C}.
$$

This is an example of **affine equivariance**.

For nonlinear transformations, the corresponding identity generally fails. For example,

$$
\operatorname{mean}(\log X)
\neq
\log\{\operatorname{mean}(X)\}
$$

in general.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title =
    'Translation and scale equivariance of the mean';


-- ============================================================
-- ARITHMETIC MEAN — LEAST SQUARES
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
The arithmetic mean is the value that minimises the total squared distance from the observations.

Define

$$
S(a)
=
\sum_{i=1}^{n}(x_i-a)^2.
$$

We seek

$$
\operatorname*{arg\,min}_{a}S(a).
$$

## Calculus derivation

Differentiate:

$$
\begin{aligned}
\frac{dS(a)}{da}
&=
\frac{d}{da}
\sum_{i=1}^{n}(x_i-a)^2\\[4pt]
&=
-2
\sum_{i=1}^{n}(x_i-a)\\[4pt]
&=
-2\sum_{i=1}^{n}x_i
+
2na.
\end{aligned}
$$

At a stationary point,

$$
-2\sum_{i=1}^{n}x_i+2na=0.
$$

Therefore,

$$
\begin{aligned}
na
&=
\sum_{i=1}^{n}x_i,\\[4pt]
a
&=
\frac{1}{n}
\sum_{i=1}^{n}x_i,\\[4pt]
a
&=
\bar{x}.
\end{aligned}
$$

The second derivative is

$$
\frac{d^2S(a)}{da^2}
=
2n
>
0,
$$

so the stationary point is a strict minimum.

Thus,

$$
\boxed{
\bar{x}
=
\operatorname*{arg\,min}_{a}
\sum_{i=1}^{n}(x_i-a)^2
}.
$$

## Algebraic proof

Write

$$
x_i-a
=
(x_i-\bar{x})
+
(\bar{x}-a).
$$

Then

$$
\begin{aligned}
\sum_{i=1}^{n}(x_i-a)^2
&=
\sum_{i=1}^{n}
(x_i-\bar{x})^2\\
&\quad+
2(\bar{x}-a)
\sum_{i=1}^{n}(x_i-\bar{x})\\
&\quad+
n(\bar{x}-a)^2.
\end{aligned}
$$

Since

$$
\sum_{i=1}^{n}(x_i-\bar{x})=0,
$$

we obtain

$$
\boxed{
\sum_{i=1}^{n}(x_i-a)^2
=
\sum_{i=1}^{n}(x_i-\bar{x})^2
+
n(\bar{x}-a)^2
}.
$$

Because

$$
n(\bar{x}-a)^2\ge 0,
$$

the minimum occurs at

$$
a=\bar{x}.
$$

## Connection with regression

In the intercept-only model

$$
x_i
=
\beta_0+\varepsilon_i,
$$

ordinary least squares chooses $\hat{\beta}_0$ to minimise

$$
\sum_{i=1}^{n}(x_i-\beta_0)^2.
$$

Therefore,

$$
\boxed{
\hat{\beta}_0=\bar{x}
}.
$$
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title =
    'Why the mean minimises squared deviations';


-- ============================================================
-- ARITHMETIC MEAN — WEIGHTED MEAN
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
Suppose observations

$$
x_1,\ldots,x_n
$$

have non-negative weights

$$
w_1,\ldots,w_n,
$$

with

$$
\sum_{i=1}^{n}w_i>0.
$$

The weighted arithmetic mean is

$$
\boxed{
\bar{x}_w
=
\frac{
\sum_{i=1}^{n}w_ix_i
}{
\sum_{i=1}^{n}w_i
}
}.
$$

If

$$
\sum_{i=1}^{n}w_i=1,
$$

then

$$
\bar{x}_w
=
\sum_{i=1}^{n}w_ix_i.
$$

## Example

Suppose coursework contributes $30\%$ and an examination contributes $70\%$.

If

$$
x_1=72,
\qquad
x_2=64,
$$

then

$$
\begin{aligned}
\bar{x}_w
&=
0.30(72)+0.70(64)\\
&=
21.6+44.8\\
&=
66.4.
\end{aligned}
$$

The unweighted mean would be

$$
\frac{72+64}{2}
=
68,
$$

which answers a different question.

## Frequency weights

If value $x_j$ occurs $f_j$ times,

$$
\boxed{
\bar{x}
=
\frac{
\sum_jf_jx_j
}{
\sum_jf_j
}
}.
$$

Weights may represent frequencies, survey weights, population shares, inverse probabilities or analytic precision.

Their interpretation must therefore be justified statistically, not merely computationally.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title = 'Weighted arithmetic mean';


-- ============================================================
-- ARITHMETIC MEAN — EXPECTATION
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
Let

$$
X_1,\ldots,X_n
$$

have common finite expectation

$$
\operatorname{E}(X_i)=\mu.
$$

Define the sample mean

$$
\bar{X}
=
\frac{1}{n}
\sum_{i=1}^{n}X_i.
$$

Using linearity of expectation,

$$
\begin{aligned}
\operatorname{E}(\bar{X})
&=
\operatorname{E}
\left[
\frac{1}{n}
\sum_{i=1}^{n}X_i
\right]\\[4pt]
&=
\frac{1}{n}
\sum_{i=1}^{n}
\operatorname{E}(X_i)\\[4pt]
&=
\frac{1}{n}
\sum_{i=1}^{n}\mu\\[4pt]
&=
\frac{n\mu}{n}\\[4pt]
&=
\mu.
\end{aligned}
$$

Therefore,

$$
\boxed{
\operatorname{E}(\bar{X})=\mu
}
$$

and $\bar{X}$ is an unbiased estimator of $\mu$.

## Independence is not required

The derivation uses **linearity of expectation**.

Independence is therefore not needed for

$$
\operatorname{E}(\bar{X})=\mu.
$$

If instead

$$
\operatorname{E}(X_i)=\mu_i,
$$

then

$$
\operatorname{E}(\bar{X})
=
\frac{1}{n}
\sum_{i=1}^{n}\mu_i.
$$

## Interpretation

Unbiasedness does not imply

$$
\bar{X}=\mu
$$

for every realised sample.

It means the estimator is centred on $\mu$ across repeated sampling:

$$
\operatorname{E}(\bar{X})=\mu.
$$
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title =
    'Expectation and unbiasedness of the sample mean';


-- ============================================================
-- ARITHMETIC MEAN — VARIANCE AND STANDARD ERROR
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
Let

$$
X_1,\ldots,X_n
$$

be independent random variables with

$$
\operatorname{Var}(X_i)=\sigma^2.
$$

The sample mean is

$$
\bar{X}
=
\frac{1}{n}
\sum_{i=1}^{n}X_i.
$$

## Derivation

$$
\begin{aligned}
\operatorname{Var}(\bar{X})
&=
\operatorname{Var}
\left(
\frac{1}{n}
\sum_{i=1}^{n}X_i
\right)\\[6pt]
&=
\frac{1}{n^2}
\operatorname{Var}
\left(
\sum_{i=1}^{n}X_i
\right).
\end{aligned}
$$

Under independence,

$$
\operatorname{Var}
\left(
\sum_{i=1}^{n}X_i
\right)
=
\sum_{i=1}^{n}
\operatorname{Var}(X_i).
$$

Therefore,

$$
\begin{aligned}
\operatorname{Var}(\bar{X})
&=
\frac{1}{n^2}
\sum_{i=1}^{n}\sigma^2\\[4pt]
&=
\frac{1}{n^2}
(n\sigma^2)\\[4pt]
&=
\boxed{
\frac{\sigma^2}{n}
}.
\end{aligned}
$$

Hence,

$$
\boxed{
\operatorname{SD}(\bar{X})
=
\frac{\sigma}{\sqrt{n}}
}.
$$

The standard deviation of the sampling distribution of an estimator is its **standard error**:

$$
\boxed{
\operatorname{SE}(\bar{X})
=
\frac{\sigma}{\sqrt{n}}
}.
$$

When $\sigma$ is unknown,

$$
\widehat{\operatorname{SE}}(\bar{X})
=
\frac{s}{\sqrt{n}}.
$$

## Dependence

Without independence,

$$
\operatorname{Var}
\left(
\sum_{i=1}^{n}X_i
\right)
=
\sum_{i=1}^{n}\operatorname{Var}(X_i)
+
2\sum_{i<j}
\operatorname{Cov}(X_i,X_j).
$$

Therefore,

$$
\boxed{
\operatorname{Var}(\bar{X})
=
\frac{1}{n^2}
\left[
\sum_{i=1}^{n}\operatorname{Var}(X_i)
+
2\sum_{i<j}
\operatorname{Cov}(X_i,X_j)
\right]
}.
$$

The familiar $\sigma^2/n$ result is recovered when the relevant covariance terms vanish.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'arithmetic-mean'
  and b.title =
    'Variance and standard error of the sample mean';


-- ============================================================
-- MEDIAN — DEFINITION
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
Arrange the observations in non-decreasing order:

$$
x_{(1)}
\le
x_{(2)}
\le
\cdots
\le
x_{(n)}.
$$

Here, $x_{(j)}$ denotes the $j$-th **order statistic**.

## Odd sample size

If

$$
n=2k+1,
$$

then the sample median is

$$
\boxed{
\tilde{x}
=
x_{(k+1)}
}.
$$

## Even sample size

If

$$
n=2k,
$$

then the conventional sample median is

$$
\boxed{
\tilde{x}
=
\frac{
x_{(k)}+x_{(k+1)}
}{2}
}.
$$

## Example: odd sample size

For

$$
9,\ 3,\ 12,\ 5,\ 7,
$$

the ordered data are

$$
3,\ 5,\ 7,\ 9,\ 12.
$$

Hence,

$$
\tilde{x}=7.
$$

## Example: even sample size

For

$$
2,\ 3,\ 8,\ 10,
$$

we have

$$
\tilde{x}
=
\frac{3+8}{2}
=
5.5.
$$

## Population median

For a random variable $X$, a median $m$ satisfies

$$
P(X\le m)\ge\frac12
$$

and

$$
P(X\ge m)\ge\frac12.
$$

For a continuous distribution with a unique median,

$$
\boxed{
F(m)=0.5
}.
$$

Thus the median is the **0.5 quantile**, or 50th percentile.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'median'
  and b.title =
    'Median: definition using ordered data and quantiles';


-- ============================================================
-- MEDIAN — ABSOLUTE DEVIATION
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
Consider the objective function

$$
A(a)
=
\sum_{i=1}^{n}|x_i-a|.
$$

A median minimises this total absolute deviation.

## Intuition

Move $a$ slightly to the right.

- Observations to the left become farther from $a$.
- Observations to the right become closer to $a$.

If more than half the observations lie to the right, moving right decreases total absolute deviation.

If more than half lie to the left, moving left decreases total absolute deviation.

A minimum therefore occurs when neither side contains more than half the observations.

That is precisely the defining property of a median.

## Odd sample size

For

$$
n=2k+1,
$$

the unique minimiser, when the ordered observations are distinct around the centre, is

$$
\boxed{
x_{(k+1)}
}.
$$

## Even sample size

For

$$
n=2k,
$$

every value

$$
a
\in
[x_{(k)},x_{(k+1)}]
$$

minimises

$$
\sum_{i=1}^{n}|x_i-a|.
$$

The conventional median chooses

$$
\tilde{x}
=
\frac{
x_{(k)}+x_{(k+1)}
}{2}.
$$

## Mean versus median

The arithmetic mean satisfies

$$
\boxed{
\bar{x}
=
\operatorname*{arg\,min}_{a}
\sum_{i=1}^{n}(x_i-a)^2
}
$$

whereas the median satisfies

$$
\boxed{
\tilde{x}
\in
\operatorname*{arg\,min}_{a}
\sum_{i=1}^{n}|x_i-a|
}.
$$

Squared loss penalises large deviations more strongly than absolute loss.

This provides a mathematical explanation for the median's greater resistance to extreme observations.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'median'
  and b.title =
    'Why medians minimise absolute deviations';


-- ============================================================
-- MEDIAN — QUANTILE REGRESSION
-- ============================================================

update public.academic_content_blocks b
set
  body = $mat$
The median is the $0.5$ quantile.

More generally, the conditional $\tau$-quantile of $Y$ given $X=x$ may be written

$$
Q_Y(\tau\mid X=x),
\qquad
0<\tau<1.
$$

This leads naturally to **quantile regression**.

## Mean regression

Ordinary least-squares regression targets the conditional mean:

$$
\operatorname{E}(Y\mid X=x).
$$

## Median regression

Median regression targets

$$
\boxed{
Q_Y(0.5\mid X=x)
}.
$$

## General quantile regression

A model may instead target

$$
Q_Y(\tau\mid X=x)
$$

for values such as

$$
\tau=0.10,\quad 0.50,\quad 0.90.
$$

This allows predictors to affect different parts of the outcome distribution differently.

## Loss-function connection

The mean is connected to squared loss:

$$
\bar{x}
=
\operatorname*{arg\,min}_{a}
\sum_{i=1}^{n}(x_i-a)^2.
$$

The median is connected to absolute loss:

$$
\tilde{x}
\in
\operatorname*{arg\,min}_{a}
\sum_{i=1}^{n}|x_i-a|.
$$

For a general quantile, define the check-loss function

$$
\boxed{
\rho_{\tau}(u)
=
u\left[
\tau-\mathbf{1}(u<0)
\right]
}.
$$

Then quantile estimation is based on minimising

$$
\sum_{i=1}^{n}
\rho_{\tau}(y_i-q).
$$

This gives the conceptual progression

$$
\text{mean}
\longrightarrow
\text{squared loss}
\longrightarrow
\text{least squares}
$$

and

$$
\text{median}
\longrightarrow
\text{absolute loss}
\longrightarrow
\text{median regression}.
$$

Thus a basic descriptive statistic leads directly into a major modern modelling framework.
$mat$,
  updated_at = now()
from public.academic_concepts c
where b.concept_id = c.id
  and c.slug = 'median'
  and b.title =
    'From the median to quantile regression';


-- ============================================================
-- VALIDATION
-- ============================================================

do $validation$
declare
  v_latex_blocks integer;
  v_aligned_blocks integer;
begin

  select count(*)
  into v_latex_blocks
  from public.academic_content_blocks b
  join public.academic_concepts c
    on c.id = b.concept_id
  where c.slug in ('arithmetic-mean', 'median')
    and b.body like '%$$%';

  select count(*)
  into v_aligned_blocks
  from public.academic_content_blocks b
  join public.academic_concepts c
    on c.id = b.concept_id
  where c.slug in ('arithmetic-mean', 'median')
    and b.body like '%\begin{aligned}%';

  if v_latex_blocks < 9 then
    raise exception
      'Expected at least 9 LaTeX-enabled blocks, found %.',
      v_latex_blocks;
  end if;

  if v_aligned_blocks < 4 then
    raise exception
      'Expected at least 4 aligned derivation blocks, found %.',
      v_aligned_blocks;
  end if;

end
$validation$;
