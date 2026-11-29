-- 160 · Interpretation and outliers
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Variance, standard deviation and sensitivity to extreme observations',
  $body160$
Variance and standard deviation describe the same underlying dispersion but on different scales.

If

$$
\sigma^2
=
\operatorname{Var}(X),
$$

then the population standard deviation is

$$
\sigma
=
\sqrt{\sigma^2}.
$$

For sample data,

$$
s
=
\sqrt{s^2}.
$$

Variance is mathematically convenient because squared quantities combine cleanly. Standard deviation is often easier to interpret because it is expressed in the original measurement units.

## Sensitivity to extreme observations

Because variance squares deviations, large deviations receive disproportionate weight.

An observation $10$ units from the mean contributes

$$
10^2=100
$$

to the sum of squares.

An observation only $2$ units from the mean contributes

$$
2^2=4.
$$

The first contribution is therefore twenty-five times as large.

This sensitivity may be useful when large deviations are scientifically important. It can be problematic when extreme observations arise from recording errors, contamination, heavy-tailed distributions, or unusual but valid subgroups.

## Comparison with robust measures

Measures such as the interquartile range depend much less on extreme observations.

Variance should therefore not automatically be treated as the best measure of spread for every dataset. The appropriate measure depends on the scientific question, distributional shape and data quality.
$body160$,
  160, 'draft', 'intermediate_undergraduate', 4, 9,
  'Develop principled interpretation of variance relative to standard deviation and explain its sensitivity to extreme observations.',
  'Applied statistics, health science, economics and data-science learners.',
  'Variance, standard deviation and basic understanding of outliers and skewness.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Variance, standard deviation and sensitivity to extreme observations'
  );

-- ------------------------------------------------------------

-- ------------------------------------------------------------
-- 170 · R and Python computation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible variance computation in R and Python',
  $body170$
Consider the observations

$$
4,\ 7,\ 7,\ 10,\ 12.
$$

## R

```r
x <- c(4, 7, 7, 10, 12)

mean(x)
var(x)
sd(x)
```

In R, `var(x)` calculates the conventional sample variance using denominator

$$
n-1.
$$

To calculate the population variance explicitly:

```r
mean((x - mean(x))^2)
```

## Python with NumPy

```python
import numpy as np

x = np.array([4, 7, 7, 10, 12])

x.mean()

# Population variance
np.var(x, ddof=0)

# Sample variance
np.var(x, ddof=1)

# Sample standard deviation
np.std(x, ddof=1)
```

NumPy divides by

$$
n-\operatorname{ddof}.
$$

Therefore, `ddof=0` uses denominator $n$, while `ddof=1` uses denominator $n-1$.

## Missing values in R

```r
x_missing <- c(4, 7, NA, 10, 12)

var(x_missing)
var(x_missing, na.rm = TRUE)
```

## Missing values in NumPy

```python
x_missing = np.array([4, 7, np.nan, 10, 12])

np.var(x_missing, ddof=1)
np.nanvar(x_missing, ddof=1)
```

Software defaults must be understood rather than accepted mechanically.

In particular, analysts should verify:

- whether the denominator is $n$ or $n-1$,
- how missing values are handled,
- whether weights are being used,
- whether the calculation targets descriptive or inferential variance.

Removing observations with missing data can also change the population represented by the analysis.
$body170$,
  170, 'draft', 'introductory_undergraduate', 3, 11,
  'Connect mathematical variance definitions to reproducible R and Python workflows while making denominator and missing-data choices explicit.',
  'Statistics and data-science learners using R or Python.',
  'Basic R or Python syntax, arithmetic mean and sample variance.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Reproducible variance computation in R and Python'
  );


-- ------------------------------------------------------------
-- 180 · Covariance and linear combinations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Variance of linear combinations and covariance structure',
  $body180$
Variance extends naturally from one random variable to combinations of several random variables.

For random variables $X$ and $Y$,

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y)
+
2\operatorname{Cov}(X,Y).
$$

Similarly,

$$
\operatorname{Var}(X-Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y)
-
2\operatorname{Cov}(X,Y).
$$

If $X$ and $Y$ are independent, then

$$
\operatorname{Cov}(X,Y)=0,
$$

and therefore

$$
\operatorname{Var}(X+Y)
=
\operatorname{Var}(X)
+
\operatorname{Var}(Y).
$$

Independence is sufficient for zero covariance, but zero covariance does not in general imply independence.

## General linear combination

Let

$$
Y
=
\sum_{j=1}^{p}a_jX_j.
$$

Then

$$
\operatorname{Var}(Y)
=
\sum_{j=1}^{p}
\sum_{k=1}^{p}
a_ja_k
\operatorname{Cov}(X_j,X_k).
$$

Using vector notation,

$$
Y
=
\mathbf{a}^{\mathsf T}\mathbf{X},
$$

where $\boldsymbol{\Sigma}$ is the covariance matrix of $\mathbf{X}$.

Then

$$
\operatorname{Var}(Y)
=
\mathbf{a}^{\mathsf T}
\boldsymbol{\Sigma}
\mathbf{a}.
$$

This quadratic-form representation is fundamental in regression, multivariate statistics, portfolio theory, meta-analysis, mixed models, measurement-error models and Gaussian processes.

The elementary idea of variance therefore becomes the foundation for modelling dependence and uncertainty in high-dimensional statistical systems.
$body180$,
  180, 'draft', 'masters', 5, 14,
  'Connect scalar variance to covariance, linear combinations and covariance-matrix quadratic forms used in advanced statistical modelling.',
  'Masters students and advanced undergraduate learners progressing toward multivariate and regression methods.',
  'Variance, covariance, random variables and introductory linear algebra.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Variance of linear combinations and covariance structure'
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
  'common_error',
  'Common errors and mastery checks: variance',
  $body190$
## Common errors

### Error 1 — Using $n$ and $n-1$ interchangeably

The denominator depends on the statical target.

For an entire finite population,

$$
\sigma^2
=
\frac{1}{N}
\sum_{i=1}^{N}(x_i-\mu)^2.
$$

For the conventional unbiased estimator of an i.i.d. population variance,

$$
s^2
=
\frac{1}{n-1}
\sum_{i=1}^{n}(x_i-\bar{x})^2.
$$

### Error 2 — Interpreting variance in original units

Variance is expressed in squared units.

If height is measured in centimetres, variance is measured in

$$
\mathrm{cm}^2.
$$

### Error 3 — Forgetting to centre observations

In general,

$$
\frac{1}{n}
\sum_{i=1}^{n}x_i^2
$$

is not a variance.

The observations must be centred, or the correct raw-moment identity must be used.

### Error 4 — Assuming low variance means good data

A dataset can have low variance and still be biased, unrepresentative or poorly measured.

Variance describes dispersion, not overall data quality.

### Error 5 — Assuming variance is robust

Squared deviations make variance sensitive to extreme observations.

## Mastery checks

1. Explain why signed deviations cannot be averaged directly to measure spread.
2. State the difference between population variance and conventional sample variance.
3. Why does adding a constant not change variance?
4. If every observation is multiplied by $3$, by what factor does variance change?
5. Derive

$$
\operatorname{Var}(X)
=
\operatorname{E}(X^2)
-
[\operatorname{E}(X)]^2.
$$

6. For the data

$$
3,\ 5,\ 6,\ 10,
$$

calculate the mean, sum of squared deviations, population variance and sample variance.

7. Explain the meaning of the $n-1$ degrees of freedom.
8. Explain why variance is more sensitive to extreme values than the interquartile range.
9. Show that

$$
\operatorname{Var}(a+bX)
=
b^2\operatorname{Var}(X).
$$

10. For correlated $X$ and $Y$, explain why

$$
\operatorname{Var}(X+Y)
$$

cannot generally be obtained by simply adding their variances.

## Extension

Suppose

$$
\operatorname{Var}(X)=4,
\qquad
\operatorname{Var}(Y)=9,
\qquad
\operatorname{Cov}(X,Y)=3.
$$

Then

$$
\begin{aligned}
\operatorname{Var}(2X-Y)
&=
4\operatorname{Var}(X)
+
\operatorname{Var}(Y)
-
4\operatorname{Cov}(X,Y)\\[4pt]
&=
4(4)+9-4(3)\\[4pt]
&=
13.
\end{aligned}
$$

This is an early example of variance propagation through a linear model.
$body190$,
  190, 'draft', 'advanced_undergraduate', 4, 15,
  'Consolidate variance through conceptual, computational, derivational and interpretation checks while preventing common mistakes.',
  'Undergraduate and early postgraduate learners preparing for assessment or applied statistical work.',
  'Variance definitions, algebra, expectation and covariance.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'variance'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title =
        'Common errors and mastery checks: variance'
  );


-- ---------------------------------------------------------------------------
-- Validation
-- ---------------------------------------------------------------------------

do $validation$
declare
  v_concept_count integer;
  v_scholarly_count integer;
  v_latex_count integer;
  v_code_count integer;
begin
  select count(*)
  into v_concept_count
  from public.academic_concepts
  where slug = 'variance';

  if v_concept_count <> 1 then
    raise exception 'Variance validation failed: expected exactly 1 concept, found %', v_concept_count;
  end if;

  select count(*)
  into v_scholarly_count
  from public.academic_content_blocks b
  join public.academic_concepts c on c.id = b.concept_id
  where c.slug = 'variance'
    and b.academic_level <> 'general';

  if v_scholarly_count < 10 then
    raise exception 'Variance validation failed: expected at least 10 scholarly blocks, found %', v_scholarly_count;
  end if;

  select count(*)
  into v_latex_count
  from public.academic_content_blocks b
  join public.academic_concepts c on c.id = b.concept_id
  where c.slug = 'variance'
    and b.academic_level <> 'general'
    and b.body like '%$$%';

  if v_latex_count < 9 then
    raise exception 'Variance validation failed: expected at least 9 LaTeX blocks, found %', v_latex_count;
  end if;

  select count(*)
  into v_code_count
  from public.academic_content_blocks b
  join public.academic_concepts c on c.id = b.concept_id
  where c.slug = 'variance'
    and b.academic_level <> 'general'
    and b.body like '%```%';

  if v_code_count < 1 then
    raise exception 'Variance validation failed: expected at least 1 code block, found %', v_code_count;
  end if;
end
$validation$;
