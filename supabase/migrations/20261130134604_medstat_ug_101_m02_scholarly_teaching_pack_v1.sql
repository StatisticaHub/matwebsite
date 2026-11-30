-- MAT MEDSTAT-UG-101 M02 · Describing & Visualising Health Data
-- 80 scholarly sections · 50 teaching-intelligence records · 5 visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M02'
    and l.lesson_number between 6 and 10;

  if v_count <> 5 then
    raise exception 'MEDSTAT M02 identity gate failed: expected lessons 6-10, found %.', v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (6,150,4,'Build denominator discipline before introducing percentages; use 2×2 and multi-category tables to connect description, comparison and later inference.','Summarise categorical health data correctly, preserve denominators and missingness, and interpret row/column percentages without reversing conditioning.'),
  (7,155,5,'Develop location as a property of a distribution; derive the sample mean, explain quantiles formally, and connect robustness to biomedical skewness and contamination.','Calculate and interpret means, medians and quantiles, understand weighted means and robustness, and select location summaries that fit the data-generating context.'),
  (8,160,5,'Derive variance carefully, distinguish population/sample formulas, and connect spread measures to clinical heterogeneity, robustness and scale.','Calculate and interpret variance, SD, range, IQR, MAD and coefficient of variation, and understand how spread complements location.'),
  (9,165,5,'Teach distribution shape as a modelling diagnostic, not a normality ritual; separate skewness, tail behaviour, transformation purpose and data-quality investigation.','Describe shape, diagnose skewness and unusual observations, understand transformation logic, and avoid automatic outlier deletion or automatic Normal assumptions.'),
  (10,175,5,'Integrate all M02 skills into a reproducible biomedical EDA workflow and teach graphical integrity, table design, missingness visibility and clinically meaningful narration.','Design clear tables and figures, perform structured EDA, detect data-quality issues, compare groups responsibly and write an evidence-based descriptive narrative.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M02'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Why categorical summaries matter',
  $m02_l6_s1_body$
Medical data often begin as counts: number vaccinated, number admitted, number with hypertension, number responding to treatment, number experiencing an adverse event. The first statistical task is therefore not a hypothesis test but a faithful description of **how many** and **out of how many**.

For a category count \(x\) observed among \(n\) eligible individuals, the sample proportion is

\[
\hat p=\frac{x}{n},
\]

and the percentage is \(100\hat p\%\).

The denominator is part of the result. “30% had diabetes” is incomplete unless the analysis population and handling of missing diabetes status are clear.

![Denominator-first workflow](/academic/medstat-ug-101/m02/categorical-denominator-map.svg)

This lesson develops frequency tables, proportions, prevalence-style summaries, contingency tables, conditional percentages, risk tables and reporting conventions that later support chi-square tests, risk ratios, odds ratios and logistic regression.
$m02_l6_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m02_l6_s2_body$
Before proceeding, the learner should be able to distinguish a **categorical variable** from a continuous measurement and identify the observational unit.

Consider 500 clinic attendees. Smoking status is recorded as never, former, current, or missing. Ask:

1. What is the observational unit?
2. What is the variable?
3. Is the variable nominal or ordinal?
4. What denominator should be used for “current smokers”?
5. Should missing smoking status silently disappear?

The goal is not merely vocabulary. Every percentage is conditional on a denominator. If the denominator changes across rows or columns, the interpretation changes with it.
$m02_l6_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'counts',
  'theory',
  'Absolute frequency and relative frequency',
  $m02_l6_s3_body$
For mutually exclusive categories \(C_1,\ldots,C_k\), let \(n_j\) be the number of observations in category \(C_j\). If all \(n\) observations are classified,

\[
\sum_{j=1}^k n_j=n.
\]

The relative frequency is

\[
f_j=\frac{n_j}{n},
\qquad
\sum_{j=1}^k f_j=1.
\]

In medical reporting, absolute and relative frequencies should usually be shown together. A percentage without a count can hide small denominators; a count without a percentage can obscure group-size differences.

A useful table therefore reports \(n_j\), \(f_j\), and often the explicit denominator. For example, “12/40 (30%)” is more informative than “30%”.
$m02_l6_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'denominators',
  'theory',
  'Denominators, eligibility and missing data',
  $m02_l6_s4_body$
The denominator should correspond to the population for which the statement is scientifically intended.

If 200 participants were recruited but 18 have missing smoking status, at least three denominators are possible:

- 200 recruited participants;
- 182 participants with observed smoking status;
- a subgroup denominator, such as 95 women with observed smoking status.

These answer different questions.

Complete-case percentages may be useful descriptively, but they should be labelled. A transparent table can report a separate “missing” category or show \(n/N\) so readers can reconstruct missingness.

A denominator error is not a cosmetic mistake. It changes the estimand being described.
$m02_l6_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'contingency',
  'theory',
  'Contingency tables and joint distributions',
  $m02_l6_s5_body$
For two categorical variables \(A\) and \(B\), a contingency table records joint counts \(n_{ij}\).

For a 2×2 table,

| | Outcome + | Outcome − | Total |
|---|---:|---:|---:|
| Exposed | \(a\) | \(b\) | \(a+b\) |
| Unexposed | \(c\) | \(d\) | \(c+d\) |

The grand total is

\[
n=a+b+c+d.
\]

This table contains three related descriptions:

- the joint distribution of exposure and outcome;
- the marginal distribution of exposure;
- the marginal distribution of outcome.

Later modules will extract risks, risk differences, risk ratios, odds ratios and test statistics from this same structure.
$m02_l6_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'conditional',
  'theory',
  'Row percentages, column percentages and conditioning',
  $m02_l6_s6_body$
Row percentages answer questions conditional on the row variable; column percentages condition on the column variable.

For the exposed group, outcome prevalence is

\[
P(Y=1\mid E=1)\approx\frac{a}{a+b}.
\]

By contrast, the proportion of outcome-positive participants who were exposed is

\[
P(E=1\mid Y=1)\approx\frac{a}{a+c}.
\]

These are generally not equal.

A common interpretation error is to read one conditional probability as the other. The safest habit is to verbalise the denominator: “among exposed participants…” or “among participants with the outcome…”.
$m02_l6_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked clinical example: adverse events by treatment',
  $m02_l6_s7_body$
Suppose a trial records:

| | Adverse event | No event | Total |
|---|---:|---:|---:|
| Treatment | 18 | 102 | 120 |
| Control | 30 | 90 | 120 |

The treatment-group event proportion is

\[
\hat p_T=\frac{18}{120}=0.15.
\]

The control-group event proportion is

\[
\hat p_C=\frac{30}{120}=0.25.
\]

The absolute descriptive difference is

\[
0.15-0.25=-0.10.
\]

At this stage, this is a descriptive sample contrast. We have not yet quantified sampling uncertainty or made a population-level inferential claim. Those steps come later.
$m02_l6_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prevalence',
  'application',
  'Prevalence-style reporting',
  $m02_l6_s8_body$
For cross-sectional health data, a common descriptive quantity is the proportion with a condition at a specified time or period.

If 84 of 600 surveyed adults meet a hypertension definition,

\[
\hat p=\frac{84}{600}=0.14.
\]

A concise descriptive sentence is:

> Hypertension was observed in 84 of 600 participants (14.0%).

This is stronger than writing “hypertension prevalence was 14%” without defining the target population, measurement rule or sampling frame.

In observational research, the word **prevalence** should be tied to a population and time frame; the arithmetic alone does not guarantee representativeness.
$m02_l6_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'stratification',
  'application',
  'Stratified frequency tables',
  $m02_l6_s9_body$
Overall percentages can hide clinically important subgroup structure.

Suppose vaccination uptake is 70% overall but differs strongly by age band. A stratified table can reveal whether the overall figure is driven by the composition of the sample.

Stratification is descriptive; it does not automatically solve confounding. Nevertheless, it is an essential exploratory step because it asks whether the distribution changes across clinically meaningful groups.

Useful stratifiers include sex, age group, study centre, treatment arm, disease stage and calendar period, provided subgroup sizes remain interpretable.
$m02_l6_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'visualisation',
  'application',
  'Visualising categorical data',
  $m02_l6_s10_body$
Bar charts are usually preferable to pie charts when the goal is accurate comparison.

Good categorical graphics should:

- start from clearly defined denominators;
- label counts or percentages;
- avoid decorative 3D effects;
- order categories meaningfully;
- distinguish missing categories from true zero counts.

Stacked bars are useful for composition but can make non-baseline segments difficult to compare. Side-by-side bars can improve comparison across groups.

The graphic should answer a defined question, not simply reproduce every category in the dataset.
$m02_l6_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python workflows',
  $m02_l6_s11_body$
### R

```r
table(df$treatment, useNA = "ifany")
prop.table(table(df$treatment))
prop.table(table(df$treatment, df$outcome), margin = 1)
```

### Python

```python
import pandas as pd

df["treatment"].value_counts(dropna=False)
df["treatment"].value_counts(normalize=True, dropna=False)

pd.crosstab(
    df["treatment"],
    df["outcome"],
    normalize="index"
)
```

Software can calculate percentages instantly, but it cannot decide whether the denominator is scientifically correct. Always inspect how missing values are handled.
$m02_l6_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'paper-reading',
  'application',
  'Reading categorical results in biomedical papers',
  $m02_l6_s12_body$
When reading a baseline table or outcomes table, ask:

1. Are values shown as \(n\) (%)?
2. Is the denominator stable across variables?
3. Are missing values reported?
4. Are percentages row-based or column-based?
5. Are categories mutually exclusive?
6. Are very small cells being over-interpreted?

Baseline tables are descriptive summaries of the study sample. A statistically significant p-value in a baseline table does not automatically indicate an important imbalance, and many trial-reporting frameworks discourage routine significance testing of randomised baseline differences.
$m02_l6_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misconception',
  'misconception',
  'Common categorical-data mistakes',
  $m02_l6_s13_body$
Frequent errors include:

- reporting percentages without denominators;
- using 200 as the denominator when only 180 values were observed, without explanation;
- mixing row and column percentages;
- treating missing as equivalent to “No”;
- treating ordinal categories as if equal numerical spacing were guaranteed;
- assuming an overall percentage represents every subgroup;
- interpreting a descriptive sample proportion as if it were a known population probability.

A strong analysis makes each conditioning set explicit.
$m02_l6_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'clinical-interpretation',
  'application',
  'Statistical description versus clinical interpretation',
  $m02_l6_s14_body$
Two percentages can differ numerically but have very different clinical implications depending on the outcome.

A 2-percentage-point difference in mortality may be clinically serious; a 2-percentage-point difference in a transient mild symptom may not be.

Descriptive statistics therefore require domain context. The statistician should report the numerical contrast accurately and avoid implying clinical importance solely from its magnitude or eventual statistical significance.

Clinical interpretation asks: **what outcome, over what time, in which population, and relative to what baseline risk?**
$m02_l6_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'synthesis',
  'worked_example',
  'Integrated 2×2 synthesis',
  $m02_l6_s15_body$
For a 2×2 table, the learner should be able to move among:

- raw counts;
- row percentages;
- column percentages;
- marginal totals;
- conditional probabilities;
- clinically interpretable statements.

If \(a=24,b=76,c=36,d=64\), then the event proportions are 24% and 36% in equal-sized groups.

The descriptive difference is \(-12\) percentage points.

Do not yet attach a p-value or confidence interval unless the inferential method and assumptions have been introduced. Description and inference are connected but distinct stages.
$m02_l6_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery challenge',
  $m02_l6_s16_body$
Mastery requires the learner to build and interpret a categorical summary from raw clinical counts without denominator errors.

Given a dataset with treatment, sex, smoking status, outcome and missing values, the learner should:

1. produce frequency tables;
2. report missingness;
3. construct at least one contingency table;
4. calculate row and column percentages;
5. explain why the two conditionings differ;
6. write a publication-style descriptive sentence;
7. identify one potentially misleading presentation choice.

The objective is denominator-aware reasoning, not merely calling `table()` or `crosstab()`.
$m02_l6_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Location is not one number',
  $m02_l7_s1_body$
Medical datasets require a summary of where values are concentrated, but no single measure of location is universally best.

The arithmetic mean,

\[
\bar x=\frac{1}{n}\sum_{i=1}^n x_i,
\]

uses every observed value. The median is a 0.5 quantile and depends on order rather than magnitude. Quantiles describe positions throughout the distribution.

![Mean and median under skewness](/academic/medstat-ug-101/m02/mean-median-skew.svg)

The central question is not “mean or median?” in isolation. It is: **which aspect of the distribution is scientifically meaningful, and how sensitive should the summary be to extreme observations?**
$m02_l7_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m02_l7_s2_body$
The learner should be comfortable ordering numerical observations and computing simple averages.

For the values

\[
2,\ 3,\ 3,\ 4,\ 18,
\]

ask for the mean and median, then ask which is more representative of the cluster near 2–4.

The mean is \(6\), while the median is \(3\). The difference is not an error; it reflects the fact that the mean reacts strongly to the extreme value 18.

This simple example introduces robustness and skewness before formal definitions.
$m02_l7_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mean',
  'theory',
  'Arithmetic mean and balance-point interpretation',
  $m02_l7_s3_body$
The sample mean is

\[
\bar x=\frac{1}{n}\sum_{i=1}^n x_i.
\]

It can be viewed as the value that makes signed deviations sum to zero:

\[
\sum_{i=1}^n (x_i-\bar x)=0.
\]

This identity explains the mean as a balance point.

The mean is also the minimiser of squared deviations:

\[
\bar x=\arg\min_a \sum_{i=1}^n (x_i-a)^2.
\]

That optimisation property later connects descriptive statistics to least squares and regression.
$m02_l7_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'median',
  'theory',
  'Median and order-statistic reasoning',
  $m02_l7_s4_body$
After sorting

\[
x_{(1)}\le \cdots \le x_{(n)},
\]

the sample median is the middle order statistic when \(n\) is odd and usually the average of the two central order statistics when \(n\) is even.

The median minimises absolute deviation:

\[
\tilde x \in \arg\min_a \sum_{i=1}^n |x_i-a|.
\]

This is one reason the median is more robust to extreme values than the mean.

In skewed biomedical variables such as length of stay or some biomarker concentrations, the median can better represent a typical observation.
$m02_l7_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'quantiles',
  'theory',
  'Quantiles, percentiles and distribution position',
  $m02_l7_s5_body$
For a distribution function \(F\), a \(p\)-quantile \(q_p\) is a value satisfying, conceptually,

\[
F(q_p)\ge p.
\]

The 25th, 50th and 75th percentiles are \(Q_1\), median and \(Q_3\).

Sample quantiles require conventions for interpolation because finite samples do not always contain an observation exactly at the desired percentile. Different software packages may use slightly different definitions.

Therefore, very small numerical discrepancies between software quantiles can reflect conventions rather than mistakes.
$m02_l7_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'weighted',
  'theory',
  'Weighted means and unequal contribution',
  $m02_l7_s6_body$
A weighted mean is

\[
\bar x_w=\frac{\sum_i w_i x_i}{\sum_i w_i},
\qquad w_i\ge0.
\]

Weights may represent frequency, sampling design, precision or another scientifically justified contribution.

Weights are not arbitrary importance scores. Their interpretation must be tied to the design or estimator.

For grouped frequency data with value \(x_j\) occurring \(f_j\) times,

\[
\bar x=\frac{\sum_j f_j x_j}{\sum_j f_j}.
\]

This recovers the ordinary sample mean without expanding every repeated value.
$m02_l7_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'robustness',
  'theory',
  'Robustness and influence of extreme observations',
  $m02_l7_s7_body$
A location estimator is robust when a small amount of contamination cannot move it dramatically.

The mean has unbounded sensitivity to an arbitrarily extreme observation. The median has much stronger resistance.

This does not mean “always use the median when there is an outlier”. Extreme values may be genuine and scientifically important. Robustness is about the behaviour of the estimator, while data-quality assessment is about whether the observation is credible.

A strong analysis separates these two questions.
$m02_l7_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked example: hospital length of stay',
  $m02_l7_s8_body$
Suppose length of stay in days is

\[
1,\ 2,\ 2,\ 3,\ 3,\ 4,\ 18.
\]

The mean is

\[
\bar x=\frac{33}{7}\approx4.71,
\]

while the median is \(3\).

The 18-day stay strongly increases the mean but leaves the median unchanged.

Neither summary is automatically “correct”. If total bed-days are relevant to resource planning, the mean may matter. If the question is the typical patient experience, median and IQR may be more informative.
$m02_l7_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'trimmed',
  'application',
  'Trimmed means and compromise estimators',
  $m02_l7_s9_body$
A trimmed mean removes a fixed proportion of observations from each tail before averaging.

For a symmetric trimming proportion \(\alpha\), the most extreme \(\alpha\) fraction in each tail is omitted.

Trimmed means sit conceptually between mean and median: they retain magnitude information while reducing sensitivity to extremes.

They can be useful in teaching robustness, although biomedical reporting conventions more commonly emphasise mean/SD or median/IQR. The summary should match the scientific goal and prespecified analysis plan.
$m02_l7_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'group-comparison',
  'application',
  'Comparing location across clinical groups',
  $m02_l7_s10_body$
When comparing treatment groups descriptively, report each group's location before computing a contrast.

For example:

- Treatment A: median 5 days;
- Treatment B: median 7 days.

The descriptive median difference is not necessarily the parameter estimated by a standard rank test. Likewise, a t-test targets a mean difference under its modelling framework.

Descriptive summaries and inferential estimands should therefore be aligned rather than mixed casually.
$m02_l7_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python calculation',
  $m02_l7_s11_body$
### R

```r
mean(x, na.rm = TRUE)
median(x, na.rm = TRUE)
quantile(x, probs = c(.25, .5, .75), na.rm = TRUE)
weighted.mean(x, w, na.rm = TRUE)
```

### Python

```python
import numpy as np

np.nanmean(x)
np.nanmedian(x)
np.nanquantile(x, [0.25, 0.50, 0.75])
np.average(x, weights=w)
```

Always document missing-value handling. `na.rm = TRUE` or `nan*` functions change the effective denominator.
$m02_l7_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'paper-reading',
  'application',
  'Reading location summaries in papers',
  $m02_l7_s12_body$
When a paper reports mean ± SD, ask whether the distribution is plausibly summarised by a symmetric location/spread pair.

When it reports median [IQR], ask whether this choice reflects skewness, outliers or reporting convention.

Also inspect units. A mean serum concentration of 2.8 is uninterpretable without units and assay context.

A good reader asks not only “what statistic is reported?” but “what feature of the underlying distribution does this statistic represent?”
$m02_l7_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misconception',
  'misconception',
  'Common location misconceptions',
  $m02_l7_s13_body$
Frequent mistakes include:

- saying the median is always “more accurate” than the mean;
- believing the mean must be an observed value;
- interpreting a percentile as a percentage of the variable;
- comparing group medians while running a mean-based inferential model;
- forgetting that missing-value removal changes the analysed sample;
- averaging percentages whose denominators differ without appropriate weighting.

Robustness is not a licence to ignore data provenance.
$m02_l7_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'clinical-interpretation',
  'application',
  'Clinical meaning and scale',
  $m02_l7_s14_body$
Location is scale-dependent.

A mean difference of 5 mmHg in systolic blood pressure may be interpretable directly. A mean difference of 0.3 on a transformed biomarker scale may require back-transformation.

Likewise, an average change may conceal heterogeneous responses. A treatment can improve the mean while a clinically important subgroup worsens.

Descriptive location is therefore a starting point for interpretation, not a complete clinical story.
$m02_l7_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'synthesis',
  'worked_example',
  'Mean–median–quantile synthesis',
  $m02_l7_s15_body$
For

\[
1,\ 2,\ 2,\ 3,\ 4,\ 5,\ 25,
\]

the mean is \(6\), the median is \(3\), and the upper quantiles reveal the long right tail.

Ask the learner to explain all three summaries in words:

- the mean reflects total magnitude divided across observations;
- the median identifies the central ordered observation;
- upper quantiles describe the tail position.

This explanation is more valuable than simply producing numbers.
$m02_l7_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery challenge',
  $m02_l7_s16_body$
Given a skewed biomarker dataset with one extreme observation, the learner should:

1. calculate mean, median and quartiles;
2. describe how the extreme value affects each;
3. justify whether mean/SD or median/IQR is more informative;
4. identify whether the extreme value requires data-quality investigation;
5. explain what a 90th percentile means;
6. reproduce summaries in R or Python;
7. write a clinically interpretable sentence.

Mastery means choosing and defending a location summary, not memorising a rule.
$m02_l7_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Why spread is scientifically essential',
  $m02_l8_s1_body$
Two patient groups can have the same mean and very different clinical variability.

Spread describes how observations differ from one another and from a central value. In biomedical research it can reflect biological heterogeneity, measurement error, disease severity variation or treatment-response diversity.

![Comparing distributions with equal centres but different spread](/academic/medstat-ug-101/m02/spread-comparison.svg)

This lesson develops variance, standard deviation, range, interquartile range, median absolute deviation and relative spread measures, with emphasis on units and interpretation.
$m02_l8_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m02_l8_s2_body$
Consider two datasets:

\[
A=(4,5,5,5,6),
\qquad
B=(1,3,5,7,9).
\]

Both have mean \(5\), but dataset B is more dispersed.

Ask the learner to explain why a measure of centre alone cannot distinguish them.

Then ask what kind of mathematical quantity could measure distance from the centre while avoiding cancellation of positive and negative deviations.
$m02_l8_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'variance',
  'theory',
  'Variance from squared deviations',
  $m02_l8_s3_body$
For observations \(x_1,\ldots,x_n\), the sample variance is

\[
s^2=\frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar x)^2.
\]

Squaring prevents positive and negative deviations from cancelling and gives greater weight to large departures.

The population variance is commonly written

\[
\sigma^2=E[(X-\mu)^2].
\]

Variance is measured in squared units, which is mathematically convenient but less directly interpretable clinically.
$m02_l8_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nminus1',
  'theory',
  'Why sample variance uses \(n-1\)',
  $m02_l8_s4_body$
Once \(\bar x\) is estimated from the same sample,

\[
\sum_{i=1}^{n}(x_i-\bar x)=0.
\]

Only \(n-1\) deviations are free to vary independently. Dividing by \(n-1\) also makes the conventional sample variance unbiased for population variance under independent sampling:

\[
E[s^2]=\sigma^2.
\]

This is not a magical correction factor; it reflects estimation of the mean and repeated-sampling properties.
$m02_l8_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sd',
  'theory',
  'Standard deviation and return to original units',
  $m02_l8_s5_body$
The standard deviation is

\[
s=\sqrt{s^2}.
\]

If blood pressure is measured in mmHg, variance is in \((\text{mmHg})^2\), while standard deviation returns to mmHg.

SD is therefore easier to interpret alongside the mean.

However, SD is not “the average distance from the mean”. It is the square root of the average squared-deviation structure, with the sample version using \(n-1\).
$m02_l8_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'computational-identity',
  'theory',
  'Computational identity for variance',
  $m02_l8_s6_body$
Expanding squared deviations gives

\[
\sum_{i=1}^n (x_i-\bar x)^2
=
\sum_{i=1}^n x_i^2-n\bar x^2.
\]

Hence

\[
s^2=
\frac{\sum x_i^2-n\bar x^2}{n-1}.
\]

This identity is useful analytically, though naive computer implementations can suffer numerical cancellation for very large values with tiny relative spread. Modern statistical software uses more stable algorithms.
$m02_l8_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'iqr',
  'theory',
  'Interquartile range',
  $m02_l8_s7_body$
The interquartile range is

\[
IQR=Q_3-Q_1.
\]

It measures the width of the central 50% of the observations.

Because it depends on quantiles rather than squared distances, it is more robust to extreme observations than SD.

Median and IQR therefore form a natural descriptive pair for skewed or heavy-tailed data, while mean and SD often pair naturally for approximately symmetric distributions.
$m02_l8_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mad',
  'theory',
  'Median absolute deviation',
  $m02_l8_s8_body$
The median absolute deviation is based on

\[
\operatorname{MAD}
=
\operatorname{median}\left(|x_i-\tilde x|\right).
\]

It is a robust measure of spread centred on the median.

For comparison with SD under a Normal model, software may multiply raw MAD by a consistency constant.

MAD is especially useful for robust diagnostics because a few extreme values do not dominate it in the way they can dominate variance.
$m02_l8_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked example: same mean, different variability',
  $m02_l8_s9_body$
For

\[
A=(4,5,5,5,6)
\]

and

\[
B=(1,3,5,7,9),
\]

both means equal 5.

For A, the sum of squared deviations is \(2\), so

\[
s_A^2=\frac{2}{4}=0.5,
\qquad
s_A\approx0.707.
\]

For B, the squared deviations sum to \(40\), so

\[
s_B^2=10,
\qquad
s_B\approx3.162.
\]

The centre is identical, but the second group is far more heterogeneous.
$m02_l8_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cv',
  'application',
  'Coefficient of variation and relative spread',
  $m02_l8_s10_body$
The coefficient of variation is

\[
CV=\frac{s}{\bar x},
\]

often expressed as a percentage.

It is dimensionless and can compare relative variability across measurements with different scales.

However, CV is meaningful only when the measurement scale has a meaningful zero and the mean is positive and not close to zero. It is generally inappropriate for arbitrary interval scales such as Celsius temperature.

A ratio statistic inherits the assumptions of its denominator.
$m02_l8_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'normal-rule',
  'application',
  'SD under approximately Normal distributions',
  $m02_l8_s11_body$
For a Normal distribution, approximately:

\[
68\%
\]

of observations lie within \(\mu\pm\sigma\),

\[
95\%
\]

within \(\mu\pm2\sigma\), and about

\[
99.7\%
\]

within \(\mu\pm3\sigma\).

This is a distribution-specific rule of thumb, not the definition of SD.

Applying it to strongly skewed biomedical data can be misleading.
$m02_l8_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python spread calculations',
  $m02_l8_s12_body$
### R

```r
var(x, na.rm = TRUE)
sd(x, na.rm = TRUE)
IQR(x, na.rm = TRUE)
mad(x, na.rm = TRUE)
range(x, na.rm = TRUE)
```

### Python

```python
import numpy as np

np.nanvar(x, ddof=1)
np.nanstd(x, ddof=1)
np.nanquantile(x, .75) - np.nanquantile(x, .25)
```

Note the `ddof=1` requirement for the conventional sample variance/SD in NumPy.
$m02_l8_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'paper-reading',
  'application',
  'Reading variability in biomedical studies',
  $m02_l8_s13_body$
When a paper reports mean (SD), distinguish SD from standard error.

SD describes variability among observed individuals. Standard error describes uncertainty in an estimator.

Confusing them can dramatically understate clinical heterogeneity.

Also check whether variability is reported separately by treatment group, because pooling groups with different means can create a spread measure that mixes within-group and between-group variation.
$m02_l8_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misconception',
  'misconception',
  'Common spread misconceptions',
  $m02_l8_s14_body$
Common errors include:

- confusing variance with SD;
- using \(n\) instead of \(n-1\) without understanding the target;
- claiming SD is the average absolute distance from the mean;
- using mean ± SD as if it were always a confidence interval;
- using CV when the mean is near zero;
- interpreting IQR as containing 75% of observations;
- assuming a larger SD automatically implies poorer data quality.

Spread can represent real biological variability.
$m02_l8_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'clinical',
  'application',
  'Clinical heterogeneity and dispersion',
  $m02_l8_s15_body$
A treatment may have the same average effect in two populations but much greater response variability in one.

This matters clinically because an average benefit can coexist with substantial individual heterogeneity.

Descriptive spread does not by itself identify effect modification or personalised treatment effects, but it can motivate further modelling.

The statistician should resist reducing a distribution to a single centre when dispersion carries clinical meaning.
$m02_l8_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery synthesis',
  $m02_l8_s16_body$
Given two biomarker groups, the learner should calculate and interpret:

- variance;
- standard deviation;
- range;
- IQR;
- MAD;
- coefficient of variation when appropriate.

They should explain why SD and IQR respond differently to an extreme observation, identify units for each statistic, distinguish SD from SE, and choose an appropriate centre/spread pair for symmetric versus skewed data.

Mastery means connecting mathematical spread to biomedical heterogeneity.
$m02_l8_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Shape determines what summaries hide',
  $m02_l9_s1_body$
A dataset can have a sensible mean and SD yet still contain asymmetry, heavy tails, multiple modes or structural bounds that matter scientifically.

Distributional shape influences descriptive summaries, model choice, transformations and later inferential methods.

![Skewness and transformation map](/academic/medstat-ug-101/m02/skew-transform-map.svg)

This lesson treats shape as a property of the data-generating process rather than a box to tick before running a test.
$m02_l9_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite diagnostic',
  $m02_l9_s2_body$
The learner should already understand mean, median, quantiles, SD and IQR.

Ask them to compare a symmetric distribution with a right-skewed distribution having the same median.

Which statistic is more likely to shift strongly under a long right tail: mean or median?

Why might a log transformation reduce right skewness for strictly positive measurements?

These questions connect M02 location/spread summaries to distribution geometry.
$m02_l9_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'shape',
  'theory',
  'Symmetry, skewness, tails and modality',
  $m02_l9_s3_body$
Important aspects of shape include:

- symmetry versus skewness;
- light versus heavy tails;
- unimodality versus multimodality;
- truncation or censoring;
- point masses such as excess zeros;
- bounded versus unbounded support.

A histogram may reveal these structures, but its appearance depends on bin width. Density plots smooth the data and introduce bandwidth choices.

Shape assessment should therefore combine graphics, scientific knowledge and numerical summaries.
$m02_l9_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'skewness',
  'theory',
  'Skewness and centre displacement',
  $m02_l9_s4_body$
Right-skewed data have a long upper tail; left-skewed data have a long lower tail.

In many right-skewed distributions,

\[
\text{mean}>\text{median},
\]

although this is a heuristic rather than a universal theorem for all conceivable distributions.

Skewness matters because tail observations influence means and SDs strongly.

Examples include hospital costs, length of stay, some biomarker concentrations and waiting times.
$m02_l9_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'outliers',
  'theory',
  'What is an outlier?',
  $m02_l9_s5_body$
An outlier is not defined solely by being inconvenient.

An unusual value can arise from:

1. data-entry error;
2. measurement error;
3. unit mismatch;
4. protocol deviation;
5. genuine extreme biology;
6. a different subpopulation;
7. an inappropriate model.

The appropriate response depends on the cause.

Deleting an observation because it weakens statistical significance is scientifically unacceptable. Investigation should precede exclusion, and exclusion rules should be reproducible.
$m02_l9_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'iqr-rule',
  'theory',
  'The 1.5×IQR rule as a flag, not a verdict',
  $m02_l9_s6_body$
A common boxplot rule flags observations outside

\[
Q_1-1.5IQR
\]

or

\[
Q_3+1.5IQR.
\]

This is a descriptive convention, not a proof that the value is erroneous.

For naturally skewed or heavy-tailed distributions, many legitimate observations may be flagged.

Use the rule to prompt inspection, not automatic deletion.
$m02_l9_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'transform',
  'theory',
  'Why transform data?',
  $m02_l9_s7_body$
Transformations can change scale to improve interpretability, stabilise variance, reduce skewness or align a model with a plausible error structure.

For positive \(x\), the log transformation is

\[
z=\log(x).
\]

Differences on the log scale correspond to ratios on the original scale because

\[
\log(x_1)-\log(x_2)
=
\log\left(\frac{x_1}{x_2}\right).
\]

Transformation therefore changes both geometry and interpretation.
$m02_l9_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'log',
  'theory',
  'Log transformation and multiplicative biology',
  $m02_l9_s8_body$
Right-skewed positive variables often arise from multiplicative rather than additive processes.

If

\[
\log(X)\sim N(\mu,\sigma^2),
\]

then \(X\) is lognormally distributed.

The median of \(X\) is \(e^\mu\), whereas the mean is

\[
E[X]=e^{\mu+\sigma^2/2}.
\]

This shows why back-transforming a mean on the log scale does not generally recover the arithmetic mean on the original scale.
$m02_l9_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'other-transforms',
  'theory',
  'Square-root, reciprocal and Box–Cox ideas',
  $m02_l9_s9_body$
Square-root transformations are often considered for nonnegative counts; reciprocal transformations can strongly alter interpretation and order spacing.

The Box–Cox family for positive \(x\) is

\[
T_\lambda(x)=
\begin{cases}
\frac{x^\lambda-1}{\lambda}, & \lambda\ne0,\\
\log x, & \lambda=0.
\end{cases}
\]

The goal is not to hunt for a transformation that makes a p-value small. Transformations should be justified by model behaviour and interpretation.
$m02_l9_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Worked example: skewed biomarker values',
  $m02_l9_s10_body$
Suppose a biomarker has values

\[
1.2,\ 1.5,\ 1.7,\ 1.8,\ 2.0,\ 2.1,\ 8.6.
\]

The large upper value creates right skewness.

Before transforming or excluding 8.6:

1. verify units;
2. inspect source records;
3. check assay range;
4. determine whether 8.6 is biologically plausible.

If valid, a log-scale analysis may be appropriate depending on the scientific model.

The key sequence is **validate → understand mechanism → model**, not **spot extreme → delete**.
$m02_l9_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'graphics',
  'application',
  'Histograms, density plots, boxplots and Q–Q plots',
  $m02_l9_s11_body$
Each graphic answers a different question.

- Histogram: frequency structure and modality.
- Density plot: smoothed distribution shape.
- Boxplot: centre, IQR and flagged extremes.
- Q–Q plot: comparison with a reference distribution, often Normal.

A Q–Q plot is not a binary pass/fail normality test. Systematic curvature can reveal skewness or heavy tails; isolated tail departures may reflect a few unusual observations.
$m02_l9_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'software',
  'application',
  'R and Python diagnostics',
  $m02_l9_s12_body$
### R

```r
hist(x)
boxplot(x)
qqnorm(x); qqline(x)

x_log <- log(x)
```

### Python

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy import stats

plt.hist(x)
stats.probplot(x, dist="norm", plot=plt)
x_log = np.log(x)
```

Graphical inspection should be accompanied by the scientific scale and data provenance.
$m02_l9_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'normality-tests',
  'application',
  'Why not rely only on normality tests?',
  $m02_l9_s13_body$
Formal tests such as Shapiro–Wilk assess a null hypothesis about distributional form.

With large samples, tiny irrelevant deviations can produce small p-values. With small samples, substantial deviations may be difficult to detect.

Therefore, a normality-test p-value should not be the sole basis for choosing a method.

More important questions include whether the inferential procedure is robust, whether residuals rather than raw outcomes are the relevant object, and whether the model captures the data-generating structure.
$m02_l9_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'paper-reading',
  'application',
  'Reading transformed analyses',
  $m02_l9_s14_body$
When a paper reports a log-transformed outcome, determine:

- what was transformed;
- why;
- whether model coefficients are reported on the log scale;
- whether results were exponentiated;
- whether exponentiated effects represent ratios or geometric means;
- whether zeros or negative values were present.

Back-transformation is part of interpretation, not a cosmetic reporting step.
$m02_l9_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misconception',
  'misconception',
  'Common shape and outlier mistakes',
  $m02_l9_s15_body$
Frequent errors include:

- calling every extreme point an error;
- deleting outliers without prespecified reasoning;
- assuming symmetry implies Normality;
- treating a non-significant normality test as proof of Normality;
- transforming only to improve significance;
- forgetting that log transformation requires positive values;
- reporting back-transformed effects incorrectly;
- judging histograms without considering bin width.

Shape diagnostics should inform modelling, not replace it.
$m02_l9_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Mastery challenge',
  $m02_l9_s16_body$
Given a right-skewed clinical variable with one extreme observation, the learner should:

1. describe shape using graphics and summaries;
2. distinguish skewness from simple high variance;
3. investigate whether the extreme value is plausible;
4. explain what a log transformation changes;
5. interpret a log-scale difference;
6. identify limitations of a formal normality test;
7. recommend a descriptive reporting strategy.

Mastery is demonstrated by a defensible workflow rather than automatic transformation or deletion.
$m02_l9_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'EDA is structured scientific interrogation',
  $m02_l10_s1_body$
Exploratory data analysis (EDA) is not an unplanned search for interesting p-values.

Its purpose is to understand the dataset before formal modelling: structure, missingness, distributions, group differences, implausible values, unusual patterns and potential design problems.

![Biomedical EDA workflow](/academic/medstat-ug-101/m02/biomedical-eda-workflow.svg)

A rigorous EDA leaves an audit trail: what was checked, what was found, what decisions followed, and which questions remain unresolved.
$m02_l10_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prerequisite',
  'prerequisite_check',
  'Prerequisite synthesis',
  $m02_l10_s2_body$
Before this lesson, the learner should be able to:

- classify variable types;
- calculate frequencies and proportions;
- compute mean, median and quantiles;
- compute SD and IQR;
- recognise skewness and unusual observations.

The diagnostic task is to receive a small mixed clinical dataset and state which descriptive summary and graphic would be appropriate for each variable before seeing any software output.
$m02_l10_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'workflow',
  'theory',
  'A reproducible EDA sequence',
  $m02_l10_s3_body$
A defensible sequence is:

1. verify rows, columns and observational unit;
2. inspect variable names, labels and units;
3. quantify missingness;
4. summarise categorical variables;
5. summarise continuous variables;
6. inspect distributions graphically;
7. inspect clinically meaningful groupings;
8. check impossible or inconsistent combinations;
9. document decisions;
10. only then progress to formal modelling.

This sequence prevents premature testing and hidden data-cleaning decisions.
$m02_l10_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'table1',
  'theory',
  'Designing a biomedical Table 1',
  $m02_l10_s4_body$
A typical descriptive table may include:

- \(n\) (%) for categorical variables;
- mean (SD) for approximately symmetric continuous variables;
- median [IQR] for skewed variables;
- explicit missing counts;
- units in labels.

Table 1 should describe the analysis population clearly.

In randomised trials, routine significance tests for baseline characteristics are often unnecessary because randomisation—not a p-value—defines the allocation mechanism.
$m02_l10_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'graphics-principles',
  'theory',
  'Principles of graphical integrity',
  $m02_l10_s5_body$
A statistical graphic should make comparison easier, not more dramatic.

Avoid:

- truncated axes that exaggerate small differences without clear justification;
- 3D bars;
- area encodings for quantities better compared by position;
- decorative gradients;
- overlapping labels;
- hidden denominators.

Prefer direct labels, interpretable scales, units, uncertainty displays where relevant, and captions that state what the viewer should understand.
$m02_l10_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'continuous-plots',
  'theory',
  'Continuous-data graphics',
  $m02_l10_s6_body$
Useful displays include:

- histogram;
- density plot;
- boxplot;
- violin plot;
- dot/strip plot;
- empirical cumulative distribution;
- scatterplot for two continuous variables.

For small samples, showing individual observations can be more informative than a smooth distribution alone.

A boxplot compresses the distribution strongly; it should not be treated as a complete representation of shape.
$m02_l10_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'categorical-plots',
  'theory',
  'Categorical-data graphics',
  $m02_l10_s7_body$
For categorical outcomes, use bars or dot plots with clearly defined denominators.

When comparing groups, a point estimate with confidence interval can often communicate more than adjacent bars once inferential quantities are available.

For purely descriptive work, a labelled proportion plot can show group sizes and proportions without unnecessary visual clutter.

Never allow colour alone to carry essential meaning when labels or shapes can reinforce it.
$m02_l10_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'missingness',
  'application',
  'Visualising and reporting missingness',
  $m02_l10_s8_body$
Missingness should appear in EDA.

Useful summaries include:

- count missing per variable;
- percentage missing;
- missingness by group;
- patterns of variables missing together.

A missingness heatmap or pattern table can reveal whether missingness clusters by centre, time period or participant subgroup.

EDA cannot prove MCAR, MAR or MNAR, but it can expose structures that require later modelling and sensitivity analysis.
$m02_l10_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'grouping',
  'application',
  'Groupwise EDA without overclaiming',
  $m02_l10_s9_body$
Groupwise plots can reveal clinically relevant differences but also invite over-interpretation.

If ten subgroups are examined, some apparent differences will arise by chance.

EDA should therefore distinguish **patterns worth investigating** from **confirmatory evidence**.

Document which subgroup questions were prespecified and which emerged during exploration.
$m02_l10_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked',
  'worked_example',
  'Integrated case: blood pressure study',
  $m02_l10_s10_body$
Suppose a dataset contains 240 adults with:

- treatment group;
- age;
- sex;
- baseline systolic BP;
- week-12 systolic BP;
- smoking status;
- adverse-event indicator.

An initial EDA should:

1. verify one row per participant;
2. check BP units and impossible values;
3. summarise baseline characteristics;
4. inspect week-12 BP and change scores;
5. compare missing follow-up by treatment;
6. inspect adverse-event counts;
7. identify influential observations;
8. record any cleaning decisions before modelling.
$m02_l10_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'code-r',
  'application',
  'Reproducible EDA in R',
  $m02_l10_s11_body$
```r
library(dplyr)
library(ggplot2)

df %>%
  summarise(
    n = n(),
    mean_age = mean(age, na.rm = TRUE),
    sd_age = sd(age, na.rm = TRUE),
    missing_week12 = sum(is.na(sbp_week12))
  )

ggplot(df, aes(x = sbp_week12)) +
  geom_histogram(bins = 25)

ggplot(df, aes(x = treatment, y = sbp_week12)) +
  geom_boxplot()
```

Code should be scripted rather than performed only through manual GUI steps so that EDA is reproducible.
$m02_l10_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'code-python',
  'application',
  'Reproducible EDA in Python',
  $m02_l10_s12_body$
```python
import pandas as pd
import matplotlib.pyplot as plt

df.describe(include="all")
df.isna().mean().sort_values(ascending=False)

df["sbp_week12"].hist(bins=25)
plt.show()

df.boxplot(column="sbp_week12", by="treatment")
plt.show()
```

The code is only one layer. Variable definitions, units, inclusion rules and interpretation must be documented outside the software output.
$m02_l10_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'paper-reading',
  'application',
  'Critiquing biomedical tables and figures',
  $m02_l10_s13_body$
When reading a paper, inspect whether figures and tables allow the underlying sample size and uncertainty to be understood.

Ask:

- Are denominators stated?
- Are units visible?
- Is missingness hidden?
- Are means used for extremely skewed data?
- Are individual points shown when sample sizes are small?
- Are subgroup plots prespecified or exploratory?
- Does the caption define error bars?

Good visual literacy is part of statistical literacy.
$m02_l10_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misleading',
  'misconception',
  'How graphics mislead',
  $m02_l10_s14_body$
A graph can be numerically correct and still misleading.

Examples include:

- y-axis truncation that magnifies trivial differences;
- unequal category widths;
- dual axes that imply a relationship;
- cherry-picked time windows;
- smoothing that hides raw variability;
- omission of missing participants;
- plotting percentages when denominators differ dramatically.

Graphical integrity requires the display to preserve the scale and uncertainty relevant to the scientific question.
$m02_l10_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'narrative',
  'application',
  'Writing the descriptive results narrative',
  $m02_l10_s15_body$
A strong EDA narrative prioritises findings rather than reciting every cell.

Example structure:

> The analysis included 240 participants, 121 assigned to treatment and 119 to control. Baseline systolic BP was similarly distributed across groups. Week-12 BP was right-skewed because of several high values. Follow-up BP was missing for 8% of participants, with slightly more missingness in the control group. Adverse events occurred in 14% and 19% of the treatment and control groups, respectively.

This is descriptive language. Causal or inferential claims require later analysis.
$m02_l10_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mastery',
  'mastery_check',
  'Integrated M02 mastery project',
  $m02_l10_s16_body$
To complete M02, the learner should perform a reproducible EDA of a synthetic biomedical dataset and produce:

1. a data-quality summary;
2. missingness summary;
3. categorical frequency table;
4. continuous summary table;
5. at least four appropriate graphics;
6. justification for mean/SD versus median/IQR choices;
7. investigation of at least one unusual observation;
8. a concise descriptive results narrative;
9. a list of questions that require formal inferential analysis.

The standard is an auditable scientific workflow, not a collection of attractive plots.
$m02_l10_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


delete from public.academic_teaching_intelligence ti
using public.academic_lessons l,
      public.academic_course_modules m,
      public.academic_courses c
where ti.lesson_id=l.id
  and l.module_id=m.id
  and m.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number between 6 and 10
  and ti.title like 'M02 · L%';


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L06 · Teaching progression',
  $m02_l6_ti1_body$
Sequence the lesson from concrete biomedical examples into formal statistical structure, then return to interpretation. For Frequencies, Proportions & Contingency Tables, require the learner to state the scientific denominator, target quantity or graphical purpose before calculating.
$m02_l6_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L06 · Explanation variants',
  $m02_l6_ti2_body$
Offer at least three explanation modes: intuitive clinical language, formal statistical notation, and a graphical/software representation. Switch modes if the learner can calculate but cannot interpret.
$m02_l6_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M02 · L06 · Misconception diagnostic',
  $m02_l6_ti3_body$
Diagnose the dominant misconception specific to Frequencies, Proportions & Contingency Tables: ask the learner to explain what would make a numerically correct summary scientifically misleading.
$m02_l6_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L06 · Conceptual diagnostic',
  $m02_l6_ti4_body$
Give a short dataset or table and require the learner to choose the summary, perform the calculation, and write one publication-style interpretation sentence.
$m02_l6_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M02 · L06 · Intervention strategy',
  $m02_l6_ti5_body$
If the learner is stuck, remove software first. Reconstruct the quantity from units, denominator, ordering, deviations or distribution shape before returning to code.
$m02_l6_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M02 · L06 · Socratic sequence',
  $m02_l6_ti6_body$
Ask: What is the observational unit? What quantity are we summarising? What information is lost by this summary? What alternative summary would expose that loss?
$m02_l6_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L06 · Computation / interpretation diagnostic',
  $m02_l6_ti7_body$
Require an R/Python check and then ask whether the software default matches the intended denominator, missing-value rule, degrees of freedom or quantile convention.
$m02_l6_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L06 · Visual teaching protocol',
  $m02_l6_ti8_body$
Use the M02 visual linked to this lesson as a diagnostic map, then ask the learner to reproduce the logic without looking at the figure.
$m02_l6_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L06 · Workshop protocol',
  $m02_l6_ti9_body$
Workshop protocol: raw biomedical data → data-quality check → descriptive calculation → graphic → interpretation → critique → alternative representation.
$m02_l6_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M02 · L06 · Mastery criterion',
  $m02_l6_ti10_body$
Mastery requires independent selection, calculation, interpretation and critique. The learner should justify why the chosen summary or display answers the biomedical question better than plausible alternatives.
$m02_l6_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  4,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=6;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L07 · Teaching progression',
  $m02_l7_ti1_body$
Sequence the lesson from concrete biomedical examples into formal statistical structure, then return to interpretation. For Mean, Median, Quantiles & Robust Location, require the learner to state the scientific denominator, target quantity or graphical purpose before calculating.
$m02_l7_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L07 · Explanation variants',
  $m02_l7_ti2_body$
Offer at least three explanation modes: intuitive clinical language, formal statistical notation, and a graphical/software representation. Switch modes if the learner can calculate but cannot interpret.
$m02_l7_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M02 · L07 · Misconception diagnostic',
  $m02_l7_ti3_body$
Diagnose the dominant misconception specific to Mean, Median, Quantiles & Robust Location: ask the learner to explain what would make a numerically correct summary scientifically misleading.
$m02_l7_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L07 · Conceptual diagnostic',
  $m02_l7_ti4_body$
Give a short dataset or table and require the learner to choose the summary, perform the calculation, and write one publication-style interpretation sentence.
$m02_l7_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M02 · L07 · Intervention strategy',
  $m02_l7_ti5_body$
If the learner is stuck, remove software first. Reconstruct the quantity from units, denominator, ordering, deviations or distribution shape before returning to code.
$m02_l7_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M02 · L07 · Socratic sequence',
  $m02_l7_ti6_body$
Ask: What is the observational unit? What quantity are we summarising? What information is lost by this summary? What alternative summary would expose that loss?
$m02_l7_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L07 · Computation / interpretation diagnostic',
  $m02_l7_ti7_body$
Require an R/Python check and then ask whether the software default matches the intended denominator, missing-value rule, degrees of freedom or quantile convention.
$m02_l7_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L07 · Visual teaching protocol',
  $m02_l7_ti8_body$
Use the M02 visual linked to this lesson as a diagnostic map, then ask the learner to reproduce the logic without looking at the figure.
$m02_l7_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L07 · Workshop protocol',
  $m02_l7_ti9_body$
Workshop protocol: raw biomedical data → data-quality check → descriptive calculation → graphic → interpretation → critique → alternative representation.
$m02_l7_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M02 · L07 · Mastery criterion',
  $m02_l7_ti10_body$
Mastery requires independent selection, calculation, interpretation and critique. The learner should justify why the chosen summary or display answers the biomedical question better than plausible alternatives.
$m02_l7_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=7;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L08 · Teaching progression',
  $m02_l8_ti1_body$
Sequence the lesson from concrete biomedical examples into formal statistical structure, then return to interpretation. For Variance, Standard Deviation, IQR & Distributional Spread, require the learner to state the scientific denominator, target quantity or graphical purpose before calculating.
$m02_l8_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L08 · Explanation variants',
  $m02_l8_ti2_body$
Offer at least three explanation modes: intuitive clinical language, formal statistical notation, and a graphical/software representation. Switch modes if the learner can calculate but cannot interpret.
$m02_l8_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M02 · L08 · Misconception diagnostic',
  $m02_l8_ti3_body$
Diagnose the dominant misconception specific to Variance, Standard Deviation, IQR & Distributional Spread: ask the learner to explain what would make a numerically correct summary scientifically misleading.
$m02_l8_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L08 · Conceptual diagnostic',
  $m02_l8_ti4_body$
Give a short dataset or table and require the learner to choose the summary, perform the calculation, and write one publication-style interpretation sentence.
$m02_l8_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M02 · L08 · Intervention strategy',
  $m02_l8_ti5_body$
If the learner is stuck, remove software first. Reconstruct the quantity from units, denominator, ordering, deviations or distribution shape before returning to code.
$m02_l8_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M02 · L08 · Socratic sequence',
  $m02_l8_ti6_body$
Ask: What is the observational unit? What quantity are we summarising? What information is lost by this summary? What alternative summary would expose that loss?
$m02_l8_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L08 · Computation / interpretation diagnostic',
  $m02_l8_ti7_body$
Require an R/Python check and then ask whether the software default matches the intended denominator, missing-value rule, degrees of freedom or quantile convention.
$m02_l8_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L08 · Visual teaching protocol',
  $m02_l8_ti8_body$
Use the M02 visual linked to this lesson as a diagnostic map, then ask the learner to reproduce the logic without looking at the figure.
$m02_l8_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L08 · Workshop protocol',
  $m02_l8_ti9_body$
Workshop protocol: raw biomedical data → data-quality check → descriptive calculation → graphic → interpretation → critique → alternative representation.
$m02_l8_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M02 · L08 · Mastery criterion',
  $m02_l8_ti10_body$
Mastery requires independent selection, calculation, interpretation and critique. The learner should justify why the chosen summary or display answers the biomedical question better than plausible alternatives.
$m02_l8_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=8;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L09 · Teaching progression',
  $m02_l9_ti1_body$
Sequence the lesson from concrete biomedical examples into formal statistical structure, then return to interpretation. For Distribution Shape, Skewness, Transformations & Outliers, require the learner to state the scientific denominator, target quantity or graphical purpose before calculating.
$m02_l9_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L09 · Explanation variants',
  $m02_l9_ti2_body$
Offer at least three explanation modes: intuitive clinical language, formal statistical notation, and a graphical/software representation. Switch modes if the learner can calculate but cannot interpret.
$m02_l9_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M02 · L09 · Misconception diagnostic',
  $m02_l9_ti3_body$
Diagnose the dominant misconception specific to Distribution Shape, Skewness, Transformations & Outliers: ask the learner to explain what would make a numerically correct summary scientifically misleading.
$m02_l9_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L09 · Conceptual diagnostic',
  $m02_l9_ti4_body$
Give a short dataset or table and require the learner to choose the summary, perform the calculation, and write one publication-style interpretation sentence.
$m02_l9_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M02 · L09 · Intervention strategy',
  $m02_l9_ti5_body$
If the learner is stuck, remove software first. Reconstruct the quantity from units, denominator, ordering, deviations or distribution shape before returning to code.
$m02_l9_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M02 · L09 · Socratic sequence',
  $m02_l9_ti6_body$
Ask: What is the observational unit? What quantity are we summarising? What information is lost by this summary? What alternative summary would expose that loss?
$m02_l9_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L09 · Computation / interpretation diagnostic',
  $m02_l9_ti7_body$
Require an R/Python check and then ask whether the software default matches the intended denominator, missing-value rule, degrees of freedom or quantile convention.
$m02_l9_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L09 · Visual teaching protocol',
  $m02_l9_ti8_body$
Use the M02 visual linked to this lesson as a diagnostic map, then ask the learner to reproduce the logic without looking at the figure.
$m02_l9_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L09 · Workshop protocol',
  $m02_l9_ti9_body$
Workshop protocol: raw biomedical data → data-quality check → descriptive calculation → graphic → interpretation → critique → alternative representation.
$m02_l9_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M02 · L09 · Mastery criterion',
  $m02_l9_ti10_body$
Mastery requires independent selection, calculation, interpretation and critique. The learner should justify why the chosen summary or display answers the biomedical question better than plausible alternatives.
$m02_l9_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=9;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L10 · Teaching progression',
  $m02_l10_ti1_body$
Sequence the lesson from concrete biomedical examples into formal statistical structure, then return to interpretation. For Biomedical Tables, Graphs & Exploratory Data Analysis, require the learner to state the scientific denominator, target quantity or graphical purpose before calculating.
$m02_l10_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L10 · Explanation variants',
  $m02_l10_ti2_body$
Offer at least three explanation modes: intuitive clinical language, formal statistical notation, and a graphical/software representation. Switch modes if the learner can calculate but cannot interpret.
$m02_l10_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M02 · L10 · Misconception diagnostic',
  $m02_l10_ti3_body$
Diagnose the dominant misconception specific to Biomedical Tables, Graphs & Exploratory Data Analysis: ask the learner to explain what would make a numerically correct summary scientifically misleading.
$m02_l10_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L10 · Conceptual diagnostic',
  $m02_l10_ti4_body$
Give a short dataset or table and require the learner to choose the summary, perform the calculation, and write one publication-style interpretation sentence.
$m02_l10_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M02 · L10 · Intervention strategy',
  $m02_l10_ti5_body$
If the learner is stuck, remove software first. Reconstruct the quantity from units, denominator, ordering, deviations or distribution shape before returning to code.
$m02_l10_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M02 · L10 · Socratic sequence',
  $m02_l10_ti6_body$
Ask: What is the observational unit? What quantity are we summarising? What information is lost by this summary? What alternative summary would expose that loss?
$m02_l10_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M02 · L10 · Computation / interpretation diagnostic',
  $m02_l10_ti7_body$
Require an R/Python check and then ask whether the software default matches the intended denominator, missing-value rule, degrees of freedom or quantile convention.
$m02_l10_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M02 · L10 · Visual teaching protocol',
  $m02_l10_ti8_body$
Use the M02 visual linked to this lesson as a diagnostic map, then ask the learner to reproduce the logic without looking at the figure.
$m02_l10_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M02 · L10 · Workshop protocol',
  $m02_l10_ti9_body$
Workshop protocol: raw biomedical data → data-quality check → descriptive calculation → graphic → interpretation → critique → alternative representation.
$m02_l10_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M02 · L10 · Mastery criterion',
  $m02_l10_ti10_body$
Mastery requires independent selection, calculation, interpretation and critique. The learner should justify why the chosen summary or display answers the biomedical question better than plausible alternatives.
$m02_l10_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M02'
  and l.lesson_number=10;


do $verify$
declare
  v_lessons integer; v_sections integer; v_ti integer;
  v_min_sections integer; v_max_sections integer;
  v_min_ti integer; v_max_ti integer;
  v_non_draft_sections integer; v_non_draft_ti integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M02'
    and l.lesson_number between 6 and 10;

  if v_lessons <> 5 then
    raise exception 'MEDSTAT M02 expected 5 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M02'
    and l.lesson_number between 6 and 10;

  if v_sections <> 80 then
    raise exception 'MEDSTAT M02 expected 80 sections, found %.',v_sections;
  end if;

  select min(n),max(n) into v_min_sections,v_max_sections
  from (
    select l.id,count(s.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M02'
      and l.lesson_number between 6 and 10
    group by l.id
  ) x;

  if v_min_sections <> 16 or v_max_sections <> 16 then
    raise exception 'MEDSTAT M02 expected exactly 16 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M02'
    and l.lesson_number between 6 and 10
    and ti.title like 'M02 · L%';

  if v_ti <> 50 then
    raise exception 'MEDSTAT M02 expected 50 teaching-intelligence records, found %.',v_ti;
  end if;

  select min(n),max(n) into v_min_ti,v_max_ti
  from (
    select l.id,count(ti.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_teaching_intelligence ti
      on ti.lesson_id=l.id and ti.title like 'M02 · L%'
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M02'
      and l.lesson_number between 6 and 10
    group by l.id
  ) x;

  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'MEDSTAT M02 expected exactly 10 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_non_draft_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M02'
    and l.lesson_number between 6 and 10
    and s.lifecycle_status<>'draft';

  select count(*) into v_non_draft_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M02'
    and l.lesson_number between 6 and 10
    and ti.title like 'M02 · L%'
    and ti.lifecycle_status<>'draft';

  if v_non_draft_sections<>0 or v_non_draft_ti<>0 then
    raise exception 'MEDSTAT M02 lifecycle gate failed: sections %, TI % outside draft.',
      v_non_draft_sections,v_non_draft_ti;
  end if;
end;
$verify$;

commit;
