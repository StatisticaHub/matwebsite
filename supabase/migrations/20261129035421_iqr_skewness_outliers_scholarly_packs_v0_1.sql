-- ============================================================
-- IQR, SKEWNESS AND OUTLIERS SCHOLARLY PACKS v0.1
-- 30 blocks total: 100–190 for each academic concept
-- ============================================================


-- ============================================================
-- INTERQUARTILE RANGE SCHOLARLY PACK
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Interquartile range: definition, notation and interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Interquartile range: definition, notation and interpretation',
  $interquart100$
The interquartile range (IQR) measures the spread of the middle fifty percent of an ordered distribution.

Let

$$
Q_1
$$

denote the first quartile and

$$
Q_3
$$

denote the third quartile.

The interquartile range is

$$
\operatorname{IQR}
=
Q_3-Q_1.
$$

The first quartile marks a value below which roughly one quarter of the observations lie, while the third quartile marks a value below which roughly three quarters lie.

Therefore the interval

$$
[Q_1,Q_3]
$$

contains the central half of the distribution.

## Interpretation

A small IQR indicates that the middle half of the observations is concentrated in a relatively narrow interval.

A large IQR indicates that the central half is more dispersed.

Unlike the range,

$$
\max(x)-\min(x),
$$

the IQR does not depend directly on the most extreme observed values.

This makes it much less sensitive to unusually large or small observations.

## Units

The IQR is expressed in the same measurement units as the original variable.

If weight is measured in kilograms, the IQR is measured in kilograms.

The IQR is especially useful when the distribution is skewed or when the dataset contains extreme observations.
$interquart100$,
  100,
  'draft',
  'foundation',
  2,
  10,
  'Establish the definition and interpretation of the interquartile range as the spread of the central half of a distribution.',
  'Learners beginning descriptive statistics and exploratory data analysis.',
  'Ordered data, median, quartiles and subtraction.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Interquartile range: definition, notation and interpretation'
  );

-- ------------------------------------------------------------
-- 110 · Quartiles, percentile conventions and why IQR values can differ
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Quartiles, percentile conventions and why IQR values can differ',
  $interquart110$
The formula

$$
\operatorname{IQR}=Q_3-Q_1
$$

is simple, but the numerical values of $Q_1$ and $Q_3$ can depend on the quartile convention used.

## Why conventions differ

For a finite sample, quartiles may fall between observed positions.

Statistical textbooks and software packages use several legitimate interpolation rules for estimating the twenty-fifth and seventy-fifth percentiles.

For ordered observations

$$
x_{(1)}\le x_{(2)}\le\cdots\le x_{(n)},
$$

a percentile method determines where the target probability lies among these ordered values.

Some methods choose an observed value directly.

Others interpolate between adjacent observations.

## Consequence

Two software packages can occasionally produce slightly different quartiles and therefore slightly different IQRs from the same small dataset.

This does not necessarily mean either calculation is wrong.

The analyst should know which convention is being used when exact reproducibility matters.

## Large samples

For large samples drawn from a continuous distribution, differences between common quartile conventions are usually small relative to the overall data scale.

For small samples, however, the differences can be noticeable.

## Reporting principle

When quartile definitions materially affect results, report the method or software convention used.

The most important conceptual point remains unchanged:

$$
\operatorname{IQR}=Q_3-Q_1
$$

measures the width of the central fifty percent of the distribution.
$interquart110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Explain why quartile and IQR values can differ across legitimate percentile conventions and software implementations.',
  'Statistics and data-science learners using hand calculations or software.',
  'Ordered observations, quartiles, percentiles and basic interpolation.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Quartiles, percentile conventions and why IQR values can differ'
  );

-- ------------------------------------------------------------
-- 120 · Calculating the interquartile range by hand: a worked example
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Calculating the interquartile range by hand: a worked example',
  $interquart120$
Consider the ordered observations

$$
2,\ 4,\ 5,\ 7,\ 8,\ 9,\ 12,\ 15,\ 18.
$$

There are

$$
n=9
$$

observations.

Using the common median-of-halves convention, the median is the fifth observation:

$$
Q_2=8.
$$

Exclude the median and consider the lower half:

$$
2,\ 4,\ 5,\ 7.
$$

The first quartile is the median of these four values:

$$
Q_1
=
\frac{4+5}{2}
=
4.5.
$$

Now consider the upper half:

$$
9,\ 12,\ 15,\ 18.
$$

The third quartile is

$$
Q_3
=
\frac{12+15}{2}
=
13.5.
$$

Therefore

$$
\operatorname{IQR}
=
Q_3-Q_1
=
13.5-4.5
=
9.
$$

## Interpretation

The central fifty percent of the observations spans an interval of width

$$
9.
$$

Specifically, under this quartile convention, the middle half is represented by the interval

$$
[4.5,13.5].
$$

## Important convention note

Another valid percentile algorithm may return slightly different values for $Q_1$ or $Q_3$.

A complete solution should therefore either state the quartile convention or use the convention expected by the course or software being used.
$interquart120$,
  120,
  'draft',
  'foundation',
  2,
  10,
  'Develop reliable manual calculation of quartiles and IQR and connect the arithmetic to the central-half interpretation.',
  'Students preparing for introductory statistics exercises and examinations.',
  'Ordering data, medians and arithmetic averages.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Calculating the interquartile range by hand: a worked example'
  );

-- ------------------------------------------------------------
-- 130 · Why the IQR is resistant to extreme observations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Why the IQR is resistant to extreme observations',
  $interquart130$
The interquartile range is a **resistant** measure of spread.

It depends only on

$$
Q_1
$$

and

$$
Q_3,
$$

rather than directly on the minimum and maximum.

Suppose a dataset has

$$
Q_1=10
$$

and

$$
Q_3=18.
$$

Then

$$
\operatorname{IQR}=8.
$$

If the largest observation changes from $25$ to $250$ while the quartile positions remain unchanged, the IQR can remain

$$
8.
$$

By contrast, the range changes dramatically.

## Why this matters

Extreme observations can arise from:

- genuine rare events;
- measurement or recording errors;
- heavy-tailed distributions;
- heterogeneous subgroups.

A spread measure that changes drastically whenever a single extreme value appears may poorly represent the central body of such data.

The IQR focuses deliberately on the middle half.

## Resistant does not mean unaffected

The IQR is less sensitive to extremes, but it is not mathematically immune to every data change.

If enough observations are altered to shift the quartile positions, then $Q_1$, $Q_3$ and the IQR will also change.

Resistance is therefore a relative property, not complete invariance.

## Appropriate pairing

For skewed data, the median and IQR are often reported together because both are resistant summaries:

- the median describes centre;
- the IQR describes spread.
$interquart130$,
  130,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Explain the robustness of the IQR and why it is often paired with the median for skewed or outlier-prone data.',
  'Applied statistics, health science and data-science learners.',
  'Quartiles, range, median and basic understanding of outliers.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Why the IQR is resistant to extreme observations'
  );

-- ------------------------------------------------------------
-- 140 · IQR, the five-number summary and boxplots
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'IQR, the five-number summary and boxplots',
  $interquart140$
The interquartile range is central to the five-number summary and the boxplot.

A five-number summary usually contains:

$$
\min,\ Q_1,\ Q_2,\ Q_3,\ \max.
$$

Here

$$
Q_2
$$

is the median.

The IQR is

$$
Q_3-Q_1.
$$

## Boxplot geometry

In a standard boxplot:

- the lower edge of the box represents $Q_1$;
- the line inside the box represents the median;
- the upper edge represents $Q_3$.

Therefore the physical height or width of the box corresponds to the IQR.

A larger box indicates greater spread in the middle half of the observations.

## What the boxplot can reveal

The relative positions of $Q_1$, the median and $Q_3$ can provide clues about asymmetry.

For example, if the median is much closer to $Q_1$ than to $Q_3$, the upper half of the central distribution is more spread out than the lower half.

However, a boxplot alone should not be treated as a complete description of distributional shape.

Different datasets can share the same five-number summary.

## Whiskers

In Tukey-style boxplots, whiskers usually do not extend automatically to the absolute minimum and maximum.

Instead, they commonly extend to the most extreme observations lying within specified IQR-based fences.

Points beyond the whiskers are then displayed individually as potential outliers.
$interquart140$,
  140,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Connect the IQR to the five-number summary, boxplot geometry and exploratory interpretation of distributional spread.',
  'Statistics and exploratory-data-analysis learners.',
  'Quartiles, median, minimum, maximum and basic graphical summaries.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'IQR, the five-number summary and boxplots'
  );

-- ------------------------------------------------------------
-- 150 · The 1.5 IQR rule and potential outlier fences
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'The 1.5 IQR rule and potential outlier fences',
  $interquart150$
A widely used exploratory rule identifies observations lying unusually far beyond the central half of the data.

The lower fence is

$$
Q_1-1.5\operatorname{IQR},
$$

and the upper fence is

$$
Q_3+1.5\operatorname{IQR}.
$$

Observations beyond these limits are commonly flagged as **potential outliers**.

## Example

Suppose

$$
Q_1=12
$$

and

$$
Q_3=20.
$$

Then

$$
\operatorname{IQR}=20-12=8.
$$

The lower fence is

$$
12-1.5(8)
=
0,
$$

and the upper fence is

$$
20+1.5(8)
=
32.
$$

Values below $0$ or above $32$ would therefore be flagged by the 1.5 IQR rule.

## Exploratory, not definitive

The rule does not prove that a flagged observation is erroneous.

It is a screening device.

A flagged value may be:

- a data error;
- a valid rare value;
- a member of a different subgroup;
- a consequence of a skewed or heavy-tailed distribution.

## Extreme fences

Some contexts also use

$$
Q_1-3\operatorname{IQR}
$$

and

$$
Q_3+3\operatorname{IQR}
$$

as more stringent exploratory boundaries.

Regardless of the threshold, scientific context should determine what happens after a value is flagged.
$interquart150$,
  150,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Explain Tukey-style IQR fences as exploratory outlier-screening rules rather than automatic deletion criteria.',
  'Applied statistics and exploratory-data-analysis learners.',
  'Quartiles, IQR, arithmetic and basic understanding of outliers.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'The 1.5 IQR rule and potential outlier fences'
  );

-- ------------------------------------------------------------
-- 160 · Transformation rules for quartiles and the IQR
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Transformation rules for quartiles and the IQR',
  $interquart160$
Quartiles and the IQR behave predictably under linear transformations.

Suppose

$$
Y=aX+b.
$$

If

$$
a>0,
$$

then order is preserved and

$$
Q_1(Y)=aQ_1(X)+b,
$$

$$
Q_3(Y)=aQ_3(X)+b.
$$

Therefore

$$
\operatorname{IQR}(Y)
=
a\operatorname{IQR}(X).
$$

More generally, allowing negative scale factors,

$$
\operatorname{IQR}(aX+b)
=
|a|\operatorname{IQR}(X).
$$

## Adding a constant

If every observation is increased by the same amount $b$, then both quartiles increase by $b$.

Their difference is unchanged:

$$
\operatorname{IQR}(X+b)
=
\operatorname{IQR}(X).
$$

## Multiplying by a constant

If every observation is multiplied by $a$, then all distances on the measurement scale are multiplied by

$$
|a|.
$$

Hence

$$
\operatorname{IQR}(aX)
=
|a|\operatorname{IQR}(X).
$$

## Unit conversion example

Suppose a length variable measured in metres has

$$
\operatorname{IQR}=0.35\ \mathrm{m}.
$$

Converting to centimetres multiplies every value by $100$, so

$$
\operatorname{IQR}
=
35\ \mathrm{cm}.
$$

This confirms that the IQR remains in the original type of measurement unit after linear rescaling.
$interquart160$,
  160,
  'draft',
  'intermediate_undergraduate',
  3,
  10,
  'Establish how the IQR changes under shifts, rescaling and unit conversion.',
  'University statistics and quantitative-science learners.',
  'Quartiles, absolute value and linear transformations.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Transformation rules for quartiles and the IQR'
  );

-- ------------------------------------------------------------
-- 170 · IQR versus standard deviation: choosing a measure of spread
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'IQR versus standard deviation: choosing a measure of spread',
  $interquart170$
The IQR and standard deviation both measure spread, but they emphasise different features of a distribution.

## Standard deviation

Standard deviation is based on squared deviations from the mean.

It uses information from every observation and is especially natural in methods built around means and Gaussian models.

However, it can be strongly influenced by extreme observations.

## Interquartile range

The IQR is based on the twenty-fifth and seventy-fifth percentiles:

$$
\operatorname{IQR}
=
Q_3-Q_1.
$$

It focuses on the central half of the distribution and is more resistant to extremes.

## Practical pairing

For approximately symmetric data without influential outliers, reporting

$$
\text{mean} \pm \text{standard deviation}
$$

may be informative.

For strongly skewed data or data with important extremes, the median and IQR are often more representative descriptive summaries.

## No automatic winner

The IQR is not universally superior to standard deviation, and standard deviation is not universally superior to the IQR.

The choice depends on:

- the scientific question;
- distributional shape;
- sensitivity to extremes;
- the inferential model;
- conventions in the field.

Good statistical reporting matches the summary measure to the structure of the data and the purpose of the analysis.
$interquart170$,
  170,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Compare the IQR and standard deviation and develop principled selection of descriptive spread measures.',
  'Applied statistics, epidemiology, economics and data-science learners.',
  'Median, mean, IQR, standard deviation, skewness and outliers.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'IQR versus standard deviation: choosing a measure of spread'
  );

-- ------------------------------------------------------------
-- 180 · Reproducible IQR computation in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible IQR computation in R and Python',
  $interquart180$
Consider the observations

$$
2,\ 4,\ 5,\ 7,\ 8,\ 9,\ 12,\ 15,\ 18.
$$

## R

```r
x <- c(2, 4, 5, 7, 8, 9, 12, 15, 18)

quantile(x, probs = c(0.25, 0.50, 0.75))
IQR(x)
```

R's `quantile()` supports several percentile algorithms through its `type` argument.

For reproducible work, analysts should know whether the default convention matches the intended definition.

For example:

```r
quantile(x, probs = c(0.25, 0.75), type = 7)
```

## Python with NumPy

```python
import numpy as np

x = np.array([2, 4, 5, 7, 8, 9, 12, 15, 18])

q1 = np.quantile(x, 0.25)
q3 = np.quantile(x, 0.75)
iqr = q3 - q1

q1, q3, iqr
```

NumPy also provides configurable percentile methods.

## SciPy

Where SciPy is available:

```python
from scipy.stats import iqr

iqr(x)
```

## Missing values

In R, missing values can be removed explicitly:

```r
IQR(x_with_na, na.rm = TRUE)
```

In NumPy, missing-aware quantiles can be calculated with:

```python
np.nanquantile(x_with_nan, [0.25, 0.75])
```

The key reproducibility questions are:

- which quartile algorithm is being used?
- how are missing values handled?
- are the same conventions being used across software and analyses?
$interquart180$,
  180,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Connect IQR definitions to reproducible R and Python workflows while making percentile algorithms and missing-data choices explicit.',
  'Statistics and data-science learners using R or Python.',
  'Basic R or Python syntax, quartiles and missing-value notation.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Reproducible IQR computation in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: interquartile range
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: interquartile range',
  $interquart190$
Several mistakes recur when interpreting or calculating the IQR.

## Error 1: using the full range

The IQR is

$$
Q_3-Q_1,
$$

not

$$
\max(x)-\min(x).
$$

## Error 2: subtracting in the wrong order

Because

$$
Q_3\ge Q_1,
$$

the IQR should be non-negative:

$$
\operatorname{IQR}\ge 0.
$$

## Error 3: assuming all quartile conventions are identical

Different legitimate percentile algorithms can produce slightly different IQRs in small samples.

## Error 4: treating an IQR fence as proof of error

A value outside

$$
Q_1-1.5\operatorname{IQR}
$$

or

$$
Q_3+1.5\operatorname{IQR}
$$

is flagged for investigation, not automatic deletion.

## Error 5: forgetting units

The IQR has the same measurement units as the original variable.

## Mastery check 1

If

$$
Q_1=14
$$

and

$$
Q_3=23,
$$

then

$$
\operatorname{IQR}=9.
$$

## Mastery check 2

If every value is increased by $20$, the IQR is unchanged.

## Mastery check 3

If every value is multiplied by $4$, the IQR is multiplied by $4$.

## Mastery check 4

If

$$
Q_1=10,\qquad Q_3=18,
$$

then

$$
\operatorname{IQR}=8.
$$

The upper 1.5 IQR fence is

$$
18+1.5(8)=30.
$$

An observation of $35$ would be flagged as a potential outlier.

A strong IQR interpretation should identify the quartile convention when relevant, state the measurement units and avoid treating exploratory outlier rules as automatic data-cleaning instructions.
$interquart190$,
  190,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Consolidate IQR understanding by identifying common calculation, interpretation and outlier-screening errors.',
  'Learners preparing for examinations or applied exploratory analysis.',
  'Quartiles, IQR, linear transformations and basic outlier rules.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'interquartile-range'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: interquartile range'
  );


-- ============================================================
-- SKEWNESS SCHOLARLY PACK
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Skewness: asymmetry, direction and interpretation
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Skewness: asymmetry, direction and interpretation',
  $skewness100$
Skewness describes **asymmetry** in a distribution.

A distribution is symmetric when its left and right sides are mirror-like around a central location.

A distribution is **positively skewed** or **right-skewed** when its right tail is longer or more pronounced.

A distribution is **negatively skewed** or **left-skewed** when its left tail is longer or more pronounced.

## Direction matters

Positive skewness refers to the direction of the longer tail, not to where most observations are located.

In a right-skewed distribution, many observations may be relatively small while a smaller number of large observations extend the right tail.

In a left-skewed distribution, a smaller number of unusually low observations extend the left tail.

## Zero skewness

A perfectly symmetric distribution has zero population skewness when the relevant moment exists.

However, zero skewness does not imply that a distribution is normal.

Many non-normal distributions are symmetric.

## Descriptive role

Skewness complements measures of centre and spread.

Two datasets can have similar means and standard deviations while having very different shapes.

Examining asymmetry therefore helps analysts judge whether mean-based summaries provide a representative description of the data.
$skewness100$,
  100,
  'draft',
  'foundation',
  2,
  9,
  'Establish skewness as a description of distributional asymmetry and distinguish right, left and symmetric shapes.',
  'Learners beginning distribution-shape analysis.',
  'Histograms, distributions, mean and median.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Skewness: asymmetry, direction and interpretation'
  );

-- ------------------------------------------------------------
-- 110 · Skewness, the mean and the median: useful heuristics and limits
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Skewness, the mean and the median: useful heuristics and limits',
  $skewness110$
A common descriptive heuristic links skewness to the relative positions of the mean and median.

For many unimodal right-skewed distributions,

$$
\text{mean}>\text{median}.
$$

Large observations in the right tail can pull the arithmetic mean upward.

For many unimodal left-skewed distributions,

$$
\text{mean}<\text{median}.
$$

Small observations in the left tail can pull the mean downward.

For a symmetric distribution, the mean and median often coincide or are close.

## Important limitation

These relationships are heuristics, not universal mathematical laws.

Distributional shape can be multimodal or otherwise irregular.

It is therefore unsafe to determine skewness solely from the ordering of the mean and median.

## Better practice

Assess skewness using several sources of information:

- histogram or density plot;
- boxplot;
- quantiles;
- mean and median;
- a numerical skewness coefficient when appropriate.

A numerical coefficient should support, not replace, graphical and scientific interpretation.
$skewness110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Use mean-median relationships as cautious descriptive heuristics rather than universal definitions of skewness.',
  'Introductory statistics and exploratory-data-analysis learners.',
  'Mean, median, histograms and basic distribution shapes.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Skewness, the mean and the median: useful heuristics and limits'
  );

-- ------------------------------------------------------------
-- 120 · Moment-based measures of skewness
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Moment-based measures of skewness',
  $skewness120$
A common population measure of skewness is the standardised third central moment.

For a random variable $X$ with mean $\mu$ and standard deviation $\sigma>0$,

$$
\gamma_1
=
\operatorname{E}
\left[
\left(
\frac{X-\mu}{\sigma}
\right)^3
\right].
$$

Equivalently,

$$
\gamma_1
=
\frac{
\operatorname{E}\left[(X-\mu)^3\right]
}{
\sigma^3
}.
$$

## Why the third power?

Cubing preserves the sign of a deviation.

Observations above the mean contribute positive terms, while observations below the mean contribute negative terms.

Because large deviations are cubed, observations far into a tail can exert strong influence.

## Interpretation

Typically:

$$
\gamma_1>0
$$

suggests right skewness,

$$
\gamma_1<0
$$

suggests left skewness, and

$$
\gamma_1=0
$$

indicates zero third-moment skewness.

Again, zero skewness does not imply normality.

## Sample skewness

Several finite-sample estimators of skewness exist.

They differ in bias corrections and scaling conventions.

Consequently, two software packages can return slightly different sample skewness values unless they use the same definition.

Exact numerical comparisons should therefore document the estimator used.
$skewness120$,
  120,
  'draft',
  'intermediate_undergraduate',
  4,
  11,
  'Introduce the standardised third central moment and explain why sample skewness estimates can vary by convention.',
  'University statistics and quantitative-science learners.',
  'Expectation, variance, standard deviation and central moments.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Moment-based measures of skewness'
  );

-- ------------------------------------------------------------
-- 130 · A worked comparison of symmetric and right-skewed data
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'A worked comparison of symmetric and right-skewed data',
  $skewness130$
Consider two small datasets.

Dataset A:

$$
2,\ 4,\ 6,\ 8,\ 10.
$$

Dataset B:

$$
2,\ 3,\ 4,\ 5,\ 16.
$$

## Dataset A

The mean is

$$
\bar{x}_A
=
\frac{2+4+6+8+10}{5}
=
6.
$$

The median is also

$$
6.
$$

The observations are evenly balanced around the centre.

Dataset A is symmetric.

## Dataset B

The mean is

$$
\bar{x}_B
=
\frac{2+3+4+5+16}{5}
=
6.
$$

The median is

$$
4.
$$

Although the two datasets have the same mean, Dataset B has a long extension to the right because of the observation $16$.

The mean is pulled upward relative to the central cluster.

This is characteristic of positive skewness.

## Lesson

A mean by itself does not describe distributional shape.

Two datasets can share the same mean while having very different:

- medians;
- tail behaviour;
- skewness;
- robustness properties.

Graphical inspection and quantiles should therefore accompany numerical summaries.
$skewness130$,
  130,
  'draft',
  'foundation',
  2,
  9,
  'Demonstrate how datasets with the same mean can have very different asymmetry and tail structure.',
  'Introductory statistics learners.',
  'Mean, median, ordered data and basic distribution shapes.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'A worked comparison of symmetric and right-skewed data'
  );

-- ------------------------------------------------------------
-- 140 · Recognising skewness in histograms, density plots and boxplots
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Recognising skewness in histograms, density plots and boxplots',
  $skewness140$
Skewness is often easier to recognise graphically than from a single numerical statistic.

## Histogram or density plot

A right-skewed distribution typically shows a longer or thinner tail extending toward larger values.

A left-skewed distribution shows the corresponding extension toward smaller values.

The key feature is tail direction.

## Boxplot

In a boxplot, asymmetry may appear through:

- an off-centre median within the box;
- unequal distances from the median to $Q_1$ and $Q_3$;
- unequal whisker lengths;
- more extreme observations on one side.

These are clues rather than formal proofs.

## Quantiles

Comparing distances around the median can also reveal asymmetry.

For example, if

$$
Q_3-Q_2
$$

is much larger than

$$
Q_2-Q_1,
$$

the upper half of the central distribution is more dispersed.

## Why use several views?

A histogram can reveal multimodality that a boxplot hides.

A boxplot can make extreme observations easy to identify.

Numerical skewness can summarise asymmetry in a single number but can be sensitive to extremes.

Good exploratory analysis combines these perspectives rather than relying on one diagnostic.
$skewness140$,
  140,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Develop graphical recognition of skewness while clarifying the strengths and limitations of histograms, boxplots and quantiles.',
  'Exploratory-data-analysis learners.',
  'Histograms, boxplots, quartiles and medians.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Recognising skewness in histograms, density plots and boxplots'
  );

-- ------------------------------------------------------------
-- 150 · How skewness changes under linear transformations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'How skewness changes under linear transformations',
  $skewness150$
Skewness behaves predictably under linear transformations.

Suppose

$$
Y=aX+b.
$$

Adding a constant $b$ shifts the entire distribution without changing its shape.

Therefore translation does not change skewness.

If

$$
a>0,
$$

multiplying by $a$ stretches or compresses the horizontal scale but preserves the direction of asymmetry.

Thus positive rescaling leaves the sign of skewness unchanged.

If

$$
a<0,
$$

the distribution is reflected.

Right and left are exchanged.

For moment skewness,

$$
\gamma_1(aX+b)
=
\operatorname{sign}(a)\gamma_1(X),
$$

provided the relevant moments exist.

## Examples

If a right-skewed income variable is converted from pounds to pence, the skewness direction is unchanged.

If the same variable is multiplied by $-1$, the reflected variable becomes left-skewed.

## Nonlinear transformations

Transformations such as

$$
\log(X)
$$

or square roots can genuinely change distributional shape.

They are sometimes used to reduce positive skewness, but their appropriateness depends on the scientific meaning of the transformed scale.
$skewness150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  10,
  'Explain invariance of skewness to translation, its response to rescaling and the distinct effect of nonlinear transformations.',
  'University statistics and data-science learners.',
  'Linear transformations, standard deviation and basic skewness concepts.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'How skewness changes under linear transformations'
  );

-- ------------------------------------------------------------
-- 160 · Skewness, tails and sensitivity to extreme observations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Skewness, tails and sensitivity to extreme observations',
  $skewness160$
Moment-based skewness is sensitive to extreme observations because it involves cubed deviations.

A deviation of magnitude $2$ contributes a cubic magnitude of

$$
2^3=8,
$$

whereas a deviation of magnitude $10$ contributes

$$
10^3=1000.
$$

Therefore a small number of extreme observations can have a large effect on the numerical skewness coefficient.

## Tail versus error

A long tail may be a genuine property of the data-generating process.

Examples include variables such as:

- income;
- hospital length of stay;
- waiting times;
- biological concentrations.

A skewed distribution should therefore not automatically be treated as defective.

## Outliers and skewness are related but distinct

A dataset can be skewed without containing any obvious data errors.

Likewise, a single erroneous extreme value can create an appearance of strong skewness.

Analysts should distinguish:

- genuine distributional asymmetry;
- isolated influential observations;
- data-quality problems.

## Robust summaries

When skewness is substantial, the median and IQR often communicate location and spread more robustly than the mean and standard deviation.
$skewness160$,
  160,
  'draft',
  'introductory_undergraduate',
  3,
  9,
  'Explain the relationship between skewness, tails and extreme observations without conflating asymmetry with data error.',
  'Applied statistics and health-data learners.',
  'Skewness, outliers, mean, median and IQR.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Skewness, tails and sensitivity to extreme observations'
  );

-- ------------------------------------------------------------
-- 170 · Skewness, transformations and statistical modelling
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Skewness, transformations and statistical modelling',
  $skewness170$
Skewness matters because many statistical methods model a particular feature of a distribution.

It is incorrect to assume that every analysis requires raw data to be normally distributed.

For example, linear regression commonly places distributional assumptions on model errors rather than requiring the predictor variables themselves to be normal.

## Transformation

For strictly positive, right-skewed measurements, analysts sometimes consider

$$
Y=\log(X).
$$

A logarithmic transformation compresses large values more strongly than small values and can reduce right skewness.

Other possibilities include square-root or Box-Cox-type transformations.

## Scientific interpretation

A transformation should not be chosen merely to make a histogram look symmetric.

It changes the measurement scale and therefore changes the meaning of model coefficients and summaries.

## Alternative models

Sometimes the better solution is not transformation but a model designed for the observed distribution.

Examples may include:

- gamma models for positive continuous outcomes;
- log-normal models;
- count models for discrete outcomes;
- quantile-based methods.

The correct response to skewness therefore depends on the estimand, data type and scientific question.
$skewness170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  11,
  'Connect skewness to transformation and modelling choices while avoiding the misconception that all raw variables must be normal.',
  'Statistics, epidemiology and data-science learners.',
  'Skewness, regression concepts, transformations and probability distributions.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Skewness, transformations and statistical modelling'
  );

-- ------------------------------------------------------------
-- 180 · Reproducible skewness assessment in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible skewness assessment in R and Python',
  $skewness180$
Consider the observations

$$
2,\ 3,\ 4,\ 5,\ 16.
$$

A useful analysis combines numerical summaries with graphics.

## R

Base R can provide the core summaries:

```r
x <- c(2, 3, 4, 5, 16)

mean(x)
median(x)
summary(x)
hist(x)
boxplot(x)
```

Several R packages provide numerical skewness estimators.

Because estimator conventions differ, document the function and package used.

For example, after loading an appropriate package:

```r
# Example only: check the package definition used
skewness(x)
```

## Python

```python
import numpy as np
from scipy.stats import skew

x = np.array([2, 3, 4, 5, 16])

x.mean()
np.median(x)
skew(x, bias=False)
```

A histogram and boxplot can be produced using the analyst's plotting library of choice.

## Reproducibility warning

Different functions may use different finite-sample corrections.

When numerical skewness is a reported result, record:

- the software;
- the function;
- the estimator convention;
- missing-value handling.

The sign and qualitative shape may agree even when the exact numerical estimate differs slightly.
$skewness180$,
  180,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Connect skewness interpretation to reproducible graphical and numerical workflows in R and Python.',
  'Statistics and data-science learners using R or Python.',
  'Basic R or Python syntax, mean, median and graphical summaries.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Reproducible skewness assessment in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: skewness
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: skewness',
  $skewness190$
Skewness is often misinterpreted because direction, centre and tail behaviour are easily confused.

## Error 1: identifying the side with most observations

Right skewness refers to a longer right tail, not necessarily a concentration of observations on the right.

## Error 2: assuming positive skewness means positive values

A distribution can contain only negative values and still be right-skewed.

Skewness describes shape, not whether observations are numerically positive or negative.

## Error 3: assuming mean greater than median proves right skewness

The relationship is a useful heuristic for many unimodal distributions, not a universal definition.

## Error 4: assuming zero skewness means normality

Symmetric non-normal distributions can have zero skewness.

## Error 5: deleting a tail to make the distribution symmetric

A long tail may be scientifically meaningful.

## Mastery check 1

A distribution has a long upper tail toward large values.

Its shape is described as positively or right skewed.

## Mastery check 2

Reflecting a right-skewed variable using

$$
Y=-X
$$

reverses the direction and produces left skewness.

## Mastery check 3

Adding a constant,

$$
Y=X+100,
$$

changes location but not skewness.

## Mastery check 4

A numerical skewness coefficient should be interpreted together with plots, quantiles and scientific context.

A strong analysis distinguishes distributional asymmetry from isolated data errors and avoids treating normality as an automatic requirement.
$skewness190$,
  190,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Consolidate skewness interpretation by correcting common misconceptions about direction, sign, normality and data cleaning.',
  'Learners preparing for examinations or exploratory analysis.',
  'Skewness, mean, median, transformations and graphical summaries.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'skewness'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: skewness'
  );


-- ============================================================
-- OUTLIERS SCHOLARLY PACK
-- ============================================================

-- ------------------------------------------------------------
-- 100 · Outliers: definition, context and statistical meaning
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'definition',
  'Outliers: definition, context and statistical meaning',
  $outliers100$
An outlier is an observation that appears unusually far from the main pattern of a dataset.

There is no universal numerical definition that makes an observation an outlier in every context.

Whether a value is unusual depends on:

- the distribution of the variable;
- the sample size;
- the measurement process;
- the scientific setting;
- the statistical model.

## Possible origins

An extreme observation may represent:

- a data-entry error;
- a measurement failure;
- a genuine rare event;
- a different subgroup;
- a heavy-tailed distribution;
- a structural feature of the data.

## Outlier does not mean error

The terms should not be treated as synonyms.

A valid observation can be statistically extreme.

An erroneous observation can sometimes appear completely ordinary.

## Why outliers matter

Outliers can affect:

- the mean;
- standard deviation;
- correlation;
- regression coefficients;
- hypothesis tests;
- graphical scales.

But their influence depends on the method being used.

The appropriate response is therefore to investigate the observation and its influence rather than to remove it automatically.
$outliers100$,
  100,
  'draft',
  'foundation',
  2,
  9,
  'Establish a context-dependent definition of outliers and separate statistical extremeness from data error.',
  'Learners beginning exploratory data analysis.',
  'Ordered data, centre, spread and basic graphical summaries.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Outliers: definition, context and statistical meaning'
  );

-- ------------------------------------------------------------
-- 110 · Outlier detection is screening, not automatic diagnosis
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Outlier detection is screening, not automatic diagnosis',
  $outliers110$
Statistical rules can **flag** unusual observations, but they cannot by themselves determine why those observations are unusual.

A detection rule answers a question such as:

> Is this observation extreme relative to a chosen reference distribution or summary?

It does not automatically answer:

> Is this observation wrong?

## Screening workflow

A sensible workflow is:

1. flag potentially unusual values;
2. inspect the original record where possible;
3. check units and coding;
4. examine the measurement process;
5. compare with related variables;
6. assess statistical influence;
7. decide whether correction, exclusion, modelling or retention is appropriate.

## Domain knowledge

A value that looks extreme statistically may be completely plausible clinically, economically or scientifically.

Conversely, a value inside ordinary statistical limits may still be impossible because of a coding or unit error.

## Documentation

Any exclusion should have a defensible reason.

Good analysis records:

- the rule used to flag observations;
- the investigation performed;
- the decision made;
- sensitivity of results to that decision.

This makes the analysis reproducible and auditable.
$outliers110$,
  110,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Frame outlier detection as an investigative screening process rather than an automatic deletion rule.',
  'Applied statistics, health-data and data-science learners.',
  'Basic descriptive statistics, data quality and scientific context.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Outlier detection is screening, not automatic diagnosis'
  );

-- ------------------------------------------------------------
-- 120 · Detecting potential outliers with the 1.5 IQR rule
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Detecting potential outliers with the 1.5 IQR rule',
  $outliers120$
A common robust screening rule uses quartiles and the interquartile range.

Define

$$
\operatorname{IQR}
=
Q_3-Q_1.
$$

The lower fence is

$$
Q_1-1.5\operatorname{IQR},
$$

and the upper fence is

$$
Q_3+1.5\operatorname{IQR}.
$$

Observations outside these fences are commonly flagged as potential outliers.

## Example

Suppose

$$
Q_1=20
$$

and

$$
Q_3=32.
$$

Then

$$
\operatorname{IQR}=12.
$$

The lower fence is

$$
20-1.5(12)
=
2,
$$

and the upper fence is

$$
32+1.5(12)
=
50.
$$

A value of $56$ would therefore be flagged.

## Why use IQR-based fences?

Quartiles are resistant to extreme observations.

Therefore the screening thresholds are less distorted by the very observations being investigated than thresholds based directly on the mean and standard deviation.

## Limitation

In strongly skewed or heavy-tailed distributions, the rule can flag many legitimate observations.

The flag should trigger investigation, not automatic removal.
$outliers120$,
  120,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Teach Tukey-style IQR fences as a robust exploratory method for flagging potential outliers.',
  'Statistics and exploratory-data-analysis learners.',
  'Quartiles, IQR and arithmetic.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Detecting potential outliers with the 1.5 IQR rule'
  );

-- ------------------------------------------------------------
-- 130 · Z-scores and standard-deviation rules for unusual observations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'Z-scores and standard-deviation rules for unusual observations',
  $outliers130$
Another approach expresses observations in standard-deviation units.

For a population value,

$$
z
=
\frac{x-\mu}{\sigma}.
$$

For sample data, analysts often calculate

$$
z_i
=
\frac{x_i-\bar{x}}{s}.
$$

Observations with large absolute values of $z$ may be considered unusual relative to the mean and standard deviation.

Rules such as

$$
|z|>3
$$

are sometimes used as rough screening criteria.

## Important limitation

This approach is sensitive to the very extremes it is trying to detect.

An extreme observation can change both

$$
\bar{x}
$$

and

$$
s.
$$

As a result, its own standardised distance can be partly masked.

## Distributional assumptions

A three-standard-deviation rule is especially interpretable under a roughly normal reference model.

For strongly skewed or heavy-tailed data, such a threshold may be inappropriate.

## Comparison with IQR screening

IQR fences are more resistant because they are based on quartiles.

Z-score rules are more closely tied to mean-and-standard-deviation summaries.

Neither method automatically determines whether a value is erroneous.
$outliers130$,
  130,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Explain z-score-based outlier screening and its limitations relative to robust IQR-based methods.',
  'Introductory statistics and data-science learners.',
  'Mean, standard deviation, z-scores and normal-distribution concepts.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Z-scores and standard-deviation rules for unusual observations'
  );

-- ------------------------------------------------------------
-- 140 · How outliers influence means, spread, correlation and regression
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'How outliers influence means, spread, correlation and regression',
  $outliers140$
Outliers can influence statistical summaries in different ways.

## Mean

The arithmetic mean uses every observed value directly.

An extreme observation can therefore pull the mean toward itself.

## Standard deviation

Standard deviation is based on squared deviations.

Large deviations receive disproportionate weight, so an extreme value can substantially increase the estimated spread.

## Correlation

Pearson correlation depends on means, standard deviations and cross-products.

A single unusual observation can strengthen, weaken or even reverse an apparent correlation.

## Regression

In linear regression, observations can be unusual in several distinct senses.

A point may have:

- an unusual outcome value;
- an unusual predictor configuration;
- a large residual;
- high leverage;
- high influence on fitted coefficients.

These concepts are related but not identical.

## Scientific consequence

Removing an influential observation can materially change an estimated effect.

Therefore analysts should compare results, inspect diagnostics and explain why any exclusion is justified.

Sensitivity analysis is often more informative than silently deleting the observation.
$outliers140$,
  140,
  'draft',
  'intermediate_undergraduate',
  4,
  11,
  'Connect outliers to influence on major descriptive and modelling procedures, including correlation and regression.',
  'University statistics, epidemiology and data-science learners.',
  'Mean, standard deviation, correlation and introductory regression.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'How outliers influence means, spread, correlation and regression'
  );

-- ------------------------------------------------------------
-- 150 · Outliers, leverage, residuals and influence in regression
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'research_connection',
  'Outliers, leverage, residuals and influence in regression',
  $outliers150$
In regression analysis, the word **outlier** is often too vague.

Several distinct diagnostic concepts are useful.

## Large residual

An observation has a large residual when its observed outcome differs substantially from the fitted value.

If

$$
e_i=y_i-\hat{y}_i,
$$

then a large magnitude of $e_i$ indicates poor fit for that observation.

## High leverage

Leverage concerns unusual predictor values.

An observation far from the centre of the predictor space can have high leverage even if its residual is small.

## Influence

An observation is influential when including or excluding it materially changes the fitted model.

Influence depends on both its position and its residual behaviour.

## Why the distinction matters

A high-leverage observation is not automatically problematic.

If it follows the same regression relationship as the rest of the data, it may be informative.

Similarly, a large residual does not automatically imply strong influence.

## Diagnostics

Common regression diagnostics include:

- studentised residuals;
- leverage values;
- Cook's distance;
- case-deletion comparisons.

These diagnostics should be interpreted alongside subject-matter plausibility and data-quality checks.
$outliers150$,
  150,
  'draft',
  'intermediate_undergraduate',
  4,
  12,
  'Distinguish outcome outliers, leverage and influence in regression and connect them to principled diagnostic practice.',
  'Regression and applied-statistics learners.',
  'Linear regression, residuals and predictor variables.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Outliers, leverage, residuals and influence in regression'
  );

-- ------------------------------------------------------------
-- 160 · A principled data-quality workflow for extreme observations
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'explanation',
  'A principled data-quality workflow for extreme observations',
  $outliers160$
When an extreme value is discovered, the next step should be investigation.

## Step 1: verify transcription and coding

Check whether digits were transposed, decimal places shifted or category codes mis-entered.

## Step 2: verify units

A measurement recorded in centimetres when metres were expected can appear extreme while still being numerically valid in its original unit.

## Step 3: inspect source information

Where governance permits, compare with the original record, instrument output or data-collection form.

## Step 4: examine related variables

An extreme body weight accompanied by consistent clinical measures may be plausible.

An impossible combination of related fields may suggest a coding problem.

## Step 5: assess the analysis

Compare key estimates with and without the observation when appropriate.

This is a sensitivity analysis.

## Step 6: document the decision

If a value is corrected, excluded, winsorised, transformed or retained, record the reason.

## Never fabricate a replacement

If the correct value is unknown, it should not be guessed.

Missing-data methods or sensitivity analysis are preferable to inventing a plausible number.

Good outlier handling is therefore part statistical reasoning and part data provenance.
$outliers160$,
  160,
  'draft',
  'introductory_undergraduate',
  3,
  10,
  'Provide a reproducible, domain-aware workflow for investigating and documenting extreme observations.',
  'Applied researchers and data-science learners.',
  'Data quality, descriptive statistics and basic sensitivity analysis.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'A principled data-quality workflow for extreme observations'
  );

-- ------------------------------------------------------------
-- 170 · Robust statistics and sensitivity analysis for outlier-prone data
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'interpretation',
  'Robust statistics and sensitivity analysis for outlier-prone data',
  $outliers170$
When results are sensitive to extreme observations, analysts can consider robust summaries or models.

## Resistant descriptive summaries

The median is less sensitive to extremes than the mean.

The IQR is less sensitive to extremes than the standard deviation.

For skewed or contaminated data, reporting

$$
\text{median}
$$

and

$$
\operatorname{IQR}
$$

may provide a clearer description of the central distribution.

## Robust modelling

Depending on the problem, analysts may consider methods such as:

- robust regression;
- quantile regression;
- heavy-tailed error models;
- transformations;
- explicitly modelled subgroups.

## Sensitivity analysis

A transparent approach is to report whether conclusions change under reasonable alternative decisions.

For example:

1. analyse all valid observations;
2. repeat after excluding a clearly justified problematic record;
3. compare the key estimates.

If the scientific conclusion changes substantially, that sensitivity is itself an important result.

## Avoid automatic winsorisation

Replacing extreme values with arbitrary thresholds can reduce their influence, but it also changes the observed data.

Such decisions require explicit methodological justification.
$outliers170$,
  170,
  'draft',
  'intermediate_undergraduate',
  4,
  10,
  'Introduce robust summaries, robust modelling and sensitivity analysis as principled responses to outlier-prone data.',
  'Applied statistics, epidemiology and data-science learners.',
  'Median, IQR, regression and sensitivity analysis.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Robust statistics and sensitivity analysis for outlier-prone data'
  );

-- ------------------------------------------------------------
-- 180 · Reproducible outlier screening in R and Python
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'computational_example',
  'Reproducible outlier screening in R and Python',
  $outliers180$
Consider the observations

$$
4,\ 5,\ 5,\ 6,\ 7,\ 8,\ 30.
$$

The value $30$ is visibly separated from the main cluster.

## R: IQR fences

```r
x <- c(4, 5, 5, 6, 7, 8, 30)

q <- quantile(x, c(0.25, 0.75))
iqr_value <- IQR(x)

lower <- q[1] - 1.5 * iqr_value
upper <- q[2] + 1.5 * iqr_value

x[x < lower | x > upper]
```

R also provides:

```r
boxplot.stats(x)$out
```

for boxplot-style outlier identification.

## Python with NumPy

```python
import numpy as np

x = np.array([4, 5, 5, 6, 7, 8, 30])

q1 = np.quantile(x, 0.25)
q3 = np.quantile(x, 0.75)
iqr_value = q3 - q1

lower = q1 - 1.5 * iqr_value
upper = q3 + 1.5 * iqr_value

flagged = x[(x < lower) | (x > upper)]
flagged
```

## Z-scores

```python
z = (x - x.mean()) / x.std(ddof=1)
z
```

The z-scores and IQR rule need not flag exactly the same observations.

That difference reflects the methods' different reference summaries.

## Reproducibility

Record the screening rule and quartile convention used.

A computational flag should lead to investigation rather than automatic deletion.
$outliers180$,
  180,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Connect outlier-screening concepts to reproducible R and Python implementations and compare IQR and z-score approaches.',
  'Statistics and data-science learners using R or Python.',
  'Basic R or Python syntax, quartiles, IQR and standard deviation.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Reproducible outlier screening in R and Python'
  );

-- ------------------------------------------------------------
-- 190 · Common errors and mastery checks: outliers
-- ------------------------------------------------------------

insert into public.academic_content_blocks (
  concept_id, block_type, title, body, sort_order, lifecycle_status,
  academic_level, rigor_level, estimated_reading_minutes, learning_purpose,
  audience_note, prerequisites_note, source_note
)
select
  c.id,
  'misconception',
  'Common errors and mastery checks: outliers',
  $outliers190$
Outlier handling is a common source of avoidable analytical error.

## Error 1: assuming outlier means mistake

A statistically extreme value can be completely valid.

## Error 2: deleting every flagged value

Screening rules identify observations for investigation.

They do not provide automatic permission to remove data.

## Error 3: using only one detection rule

Different rules answer different questions.

IQR fences, z-scores and regression diagnostics need not agree.

## Error 4: ignoring the effect on analysis

An observation can be extreme but have little influence, or only moderately extreme but highly influential.

## Error 5: hiding exclusions

Any exclusion that affects the analytic dataset should be documented.

## Mastery check 1

If

$$
Q_1=10,\qquad Q_3=18,
$$

then

$$
\operatorname{IQR}=8.
$$

The upper 1.5 IQR fence is

$$
18+1.5(8)=30.
$$

A value of $34$ is flagged for investigation.

## Mastery check 2

A value beyond an IQR fence is not automatically an error.

It may be a valid extreme observation.

## Mastery check 3

In regression, high leverage refers to unusual predictor values, whereas a large residual refers to poor agreement between an observed and fitted outcome.

## Mastery check 4

If substantive conclusions change when one observation is removed, report that sensitivity rather than concealing it.

A strong outlier analysis combines statistical diagnostics, data provenance, scientific plausibility and transparent sensitivity analysis.
$outliers190$,
  190,
  'draft',
  'introductory_undergraduate',
  3,
  11,
  'Consolidate principled outlier handling by correcting common misconceptions about detection, deletion and influence.',
  'Learners preparing for examinations or applied analysis.',
  'IQR fences, z-scores, regression diagnostics and data quality.',
  'MAT Scholarly Academic Standard v0.1. Canonical synthesis prepared for human academic review before approval or publication.'
from public.academic_concepts c
where c.slug = 'outliers'
  and not exists (
    select 1
    from public.academic_content_blocks existing
    where existing.concept_id = c.id
      and existing.title = 'Common errors and mastery checks: outliers'
  );
