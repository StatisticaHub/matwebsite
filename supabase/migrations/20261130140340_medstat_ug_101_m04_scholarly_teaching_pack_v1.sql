-- MAT MEDSTAT-UG-101 M04 · Estimation & Confidence Intervals
-- 90 scholarly sections · 60 teaching-intelligence records · 9 custom visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 16 and 20;

  if v_count <> 5 then
    raise exception 'MEDSTAT M04 identity gate failed: expected lessons 16-20, found %.',v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (16,195,5,'Develop estimator theory from estimand to sampling distribution, then derive bias, variance, MSE and consistency with biomedical examples and simulation.','Distinguish estimands, estimators and estimates; evaluate bias, precision, MSE and consistency; and compare competing estimators mathematically and clinically.'),
  (17,200,5,'Derive z and t intervals from pivotal quantities, explain Student''s t distribution, degrees of freedom, assumptions, interval width and repeated-sampling interpretation.','Construct and interpret confidence intervals for means and mean differences, understand why t replaces z when variance is estimated, and diagnose common interpretation errors.'),
  (18,200,5,'Derive standard errors for proportions, teach the Wald interval as a first approximation, then contrast Wilson and exact methods with boundary and small-sample examples.','Construct and critique proportion intervals, understand why Wald intervals can fail, and interpret prevalence, risk and response-rate intervals in biomedical studies.'),
  (19,205,5,'Unify effect estimation on additive, relative and paired scales; derive SEs for independent differences, introduce log-scale ratio intervals and connect covariance to paired precision.','Construct and interpret intervals for mean differences, risk differences, relative effects and paired changes, with careful attention to null values and effect scales.'),
  (20,210,5,'Finish the module by making coverage operational through simulation, then develop bootstrap resampling, percentile/basic ideas, transformation effects and principled uncertainty interpretation.','Explain coverage, diagnose under/over-coverage, implement bootstrap intervals, compare interval methods and communicate uncertainty without binary significance thinking.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M04'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Estimation begins with the estimand',
  $med_m04_l16_s1_body$
Statistical analysis should begin by specifying **what population quantity is being estimated**.

An **estimand** is the target quantity, such as a population mean \(\mu\), a risk \(p\), a mean difference \(\mu_1-\mu_0\), or a risk ratio.

An **estimator** is a rule applied to random data, such as

\[
\bar X=\frac1n\sum_{i=1}^nX_i.
\]

An **estimate** is the realised numerical value after data are observed.

![Estimator, sampling distribution and target](/academic/medstat-ug-101/m04/estimator-sampling-distribution.svg)

This distinction is foundational because properties such as bias and variance belong to the estimator's sampling distribution, not to one observed number in isolation.
$med_m04_l16_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  $med_m04_l16_s2_body$
The learner should already understand parameters, statistics, sampling distributions and standard errors.

Ask them to classify each object:

\[
\mu,\qquad \bar X,\qquad \bar x,\qquad SE(\bar X).
\]

Then ask which of these are fixed under repeated sampling and which vary from sample to sample.

A correct answer should identify \(\mu\) as fixed but unknown under the classical sampling model, \(\bar X\) as random before observation, and \(\bar x\) as the realised estimate.
$med_m04_l16_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'estimand',
  'theory',
  'Estimands must match the scientific question',
  $med_m04_l16_s3_body$
Different questions imply different estimands.

Examples include:

- average systolic BP in a target population;
- 30-day mortality risk;
- average treatment effect;
- risk difference;
- risk ratio;
- odds ratio;
- median survival.

A mathematically correct estimator of the wrong estimand is scientifically wrong.

This is why modern analysis plans specify the treatment condition, target population, endpoint, summary measure and handling of intercurrent events before estimation.
$med_m04_l16_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'point-estimator',
  'theory',
  'Point estimators as functions of data',
  $med_m04_l16_s4_body$
A point estimator is a function

\[
\hat\theta=T(X_1,\ldots,X_n)
\]

used to estimate a parameter \(\theta\).

Examples include

\[
\hat\mu=\bar X,
\qquad
\hat p=\frac{X}{n},
\qquad
\widehat{\sigma^2}=S^2.
\]

The hat notation indicates estimation, but not quality. An estimator can be biased, unstable or inconsistent despite looking reasonable.
$med_m04_l16_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'bias',
  'theory',
  'Bias as systematic repeated-sampling error',
  $med_m04_l16_s5_body$
The bias of an estimator \(\hat\theta\) is

\[
\operatorname{Bias}(\hat\theta)
=
E[\hat\theta]-\theta.
\]

If

\[
E[\hat\theta]=\theta,
\]

the estimator is unbiased.

Bias is a repeated-sampling property. One observed estimate cannot reveal by itself whether the estimator is biased.

A single estimate can be numerically far from the truth even when the estimator is unbiased.
$med_m04_l16_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'mean-unbiased',
  'theory',
  'Deriving unbiasedness of the sample mean',
  $med_m04_l16_s6_body$
For iid observations with mean \(\mu\),

\[
\bar X=\frac1n\sum_{i=1}^nX_i.
\]

Using linearity,

\[
E[\bar X]
=
\frac1n\sum_{i=1}^nE[X_i]
=
\frac1n(n\mu)
=
\mu.
\]

Hence

\[
\operatorname{Bias}(\bar X)=0.
\]

This derivation depends on the assumed sampling process, not on the shape of the population distribution.
$med_m04_l16_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'variance-bias-example',
  'theory',
  'Why variance needs the n−1 correction',
  $med_m04_l16_s7_body$
The naive variance estimator

\[
\frac1n\sum_{i=1}^n(X_i-\bar X)^2
\]

is biased downward for \(\sigma^2\).

The corrected sample variance is

\[
S^2
=
\frac1{n-1}
\sum_{i=1}^n(X_i-\bar X)^2,
\]

and under iid sampling,

\[
E[S^2]=\sigma^2.
\]

The loss of one degree of freedom arises because the residuals around \(\bar X\) satisfy a linear constraint:

\[
\sum_i(X_i-\bar X)=0.
\]
$med_m04_l16_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'precision',
  'theory',
  'Precision is sampling-distribution spread',
  $med_m04_l16_s8_body$
Precision concerns how tightly an estimator varies across repeated samples.

A common measure is variance:

\[
\operatorname{Var}(\hat\theta).
\]

For the sample mean,

\[
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}.
\]

Thus increasing sample size improves precision even though it does not change the population variance \(\sigma^2\).

Precision and bias are distinct. An estimator can be unbiased but noisy, or slightly biased but very stable.
$med_m04_l16_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'mse',
  'theory',
  'Mean squared error and its decomposition',
  $med_m04_l16_s9_body$
Mean squared error measures squared distance from the target:

\[
MSE(\hat\theta)
=
E[(\hat\theta-\theta)^2].
\]

Write

\[
\hat\theta-\theta
=
(\hat\theta-E[\hat\theta])
+
(E[\hat\theta]-\theta).
\]

After expanding and taking expectations,

\[
\boxed{
MSE(\hat\theta)
=
\operatorname{Var}(\hat\theta)
+
\operatorname{Bias}(\hat\theta)^2
}
\]

because the centred estimator term has mean zero.

![Bias, variance and MSE trade-off](/academic/medstat-ug-101/m04/bias-variance-mse.svg)
$med_m04_l16_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'bias-variance',
  'theory',
  'Bias–variance trade-off',
  $med_m04_l16_s10_body$
Suppose estimator A is unbiased but highly variable, whereas estimator B has small bias and much smaller variance.

Estimator B can have lower MSE:

\[
MSE_B
<
MSE_A.
\]

Therefore unbiasedness alone does not define a good estimator.

This idea underlies shrinkage estimators, regularisation and many modern prediction methods, although inferential interpretation requires care when bias is deliberately introduced.
$med_m04_l16_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'consistency',
  'theory',
  'Consistency and large-sample behaviour',
  $med_m04_l16_s11_body$
An estimator \(\hat\theta_n\) is consistent for \(\theta\) if, under suitable conditions,

\[
\hat\theta_n
\xrightarrow{P}
\theta.
\]

Informally, the estimator becomes arbitrarily close to the target with high probability as sample size grows.

Consistency does not imply unbiasedness at every finite \(n\), and unbiasedness does not automatically imply consistency.

Large-sample behaviour and finite-sample behaviour are separate evaluation dimensions.
$med_m04_l16_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'efficiency',
  'theory',
  'Comparing efficiency',
  $med_m04_l16_s12_body$
Among unbiased estimators of the same target, one with smaller variance is more efficient.

A relative-efficiency comparison may use

\[
\frac{\operatorname{Var}(\hat\theta_2)}
{\operatorname{Var}(\hat\theta_1)}.
\]

Efficiency depends on the assumed model.

An estimator that is optimal under a Normal model may perform poorly under heavy tails or contamination, so robustness and model assumptions must be considered alongside variance.
$med_m04_l16_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'Worked comparison of two estimators',
  $med_m04_l16_s13_body$
Suppose

\[
E[\hat\theta_A]=\theta,
\qquad
\operatorname{Var}(\hat\theta_A)=9,
\]

while

\[
E[\hat\theta_B]=\theta+1,
\qquad
\operatorname{Var}(\hat\theta_B)=4.
\]

Then

\[
MSE_A=9
\]

and

\[
MSE_B=4+1^2=5.
\]

Estimator B is biased but has lower MSE.

Whether that trade-off is acceptable depends on the inferential goal, not only the arithmetic.
$med_m04_l16_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'simulation',
  'application',
  'Simulation-based estimator comparison',
  $med_m04_l16_s14_body$
Simulation can reveal repeated-sampling behaviour.

### R

```r
B <- 20000
n <- 25
mu <- 10

means <- replicate(B, mean(rnorm(n, mu, 4)))
mean(means) - mu
var(means)
```

### Python

```python
import numpy as np
rng = np.random.default_rng(16)

x = rng.normal(10, 4, size=(20000,25))
means = x.mean(axis=1)
means.mean() - 10, means.var(ddof=1)
```

The empirical bias and variance should approach their theoretical counterparts as simulation size increases.
$med_m04_l16_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'clinical-estimand',
  'application',
  'Clinical estimand versus observed-data summary',
  $med_m04_l16_s15_body$
A trial may seek the mean treatment effect in all randomised participants, but missing outcomes can make the observed complete-case mean difference estimate a different target.

Likewise, per-protocol and intention-to-treat analyses generally correspond to different scientific questions and assumptions.

Estimator quality cannot be separated from the estimand and missing-data strategy.

The first question is always: **what quantity would this estimator target if its assumptions were true?**
$med_m04_l16_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'Reading estimator claims in research',
  $med_m04_l16_s16_body$
When a paper says an estimate is “accurate” or “precise”, ask what property is actually meant.

Look for:

- point estimate;
- standard error;
- confidence interval;
- bias correction;
- weighting;
- model assumptions;
- target population.

Precision is not validity. A very narrow interval around a biased estimator can give false reassurance.
$med_m04_l16_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'Common estimation misconceptions',
  $med_m04_l16_s17_body$
Frequent errors include:

- confusing estimator with estimate;
- thinking unbiased means close to truth in every sample;
- calling low variance “low bias”;
- believing consistency guarantees good small-sample performance;
- choosing an estimator solely because it has smaller SE;
- ignoring the estimand when comparing methods;
- interpreting MSE as variance only.

Estimator evaluation is multidimensional.
$med_m04_l16_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  $med_m04_l16_s18_body$
The learner should be able to:

1. specify an estimand;
2. distinguish estimator and estimate;
3. derive bias of simple estimators;
4. explain precision through sampling variance;
5. derive

\[
MSE=\operatorname{Var}+\operatorname{Bias}^2;
\]

6. distinguish unbiasedness from consistency;
7. compare two estimators by MSE;
8. verify properties by simulation;
9. explain why a precise estimator can still be scientifically invalid.

This establishes the theoretical foundation for interval estimation.
$med_m04_l16_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16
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
  'From point estimate to interval estimate',
  $med_m04_l17_s1_body$
A point estimate gives one plausible value for a parameter. An interval estimate communicates sampling uncertainty around that estimate.

A typical two-sided confidence interval has the structure

\[
\text{estimate}
\pm
\text{critical value}\times\text{standard error}.
\]

![Anatomy of a confidence interval](/academic/medstat-ug-101/m04/confidence-interval-anatomy.svg)

The exact critical value and standard error depend on the sampling model and whether nuisance parameters such as \(\sigma\) are known.
$med_m04_l17_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  $med_m04_l17_s2_body$
The learner should understand sample means, standard errors and Normal standardisation.

Ask:

If

\[
\bar X\sim N\left(\mu,\frac{\sigma^2}{n}\right),
\]

what is the distribution of

\[
Z=
\frac{\bar X-\mu}{\sigma/\sqrt n}?
\]

Then ask why replacing \(\sigma\) with \(S\) changes the reference distribution for small samples under Normal sampling.
$med_m04_l17_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'z-pivot',
  'theory',
  'Known-variance z pivot',
  $med_m04_l17_s3_body$
If observations are Normal and \(\sigma\) is known,

\[
Z=
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1).
\]

Therefore,

\[
P\left(
-z_{\alpha/2}
\le
\frac{\bar X-\mu}{\sigma/\sqrt n}
\le
z_{\alpha/2}
\right)
=
1-\alpha.
\]

This probability statement is the starting point for deriving the confidence interval.
$med_m04_l17_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'z-derivation',
  'theory',
  'Deriving the z confidence interval',
  $med_m04_l17_s4_body$
Starting from

\[
-z_{\alpha/2}
\le
\frac{\bar X-\mu}{\sigma/\sqrt n}
\le
z_{\alpha/2},
\]

multiply by \(\sigma/\sqrt n\) and rearrange for \(\mu\):

\[
\bar X-z_{\alpha/2}\frac{\sigma}{\sqrt n}
\le
\mu
\le
\bar X+z_{\alpha/2}\frac{\sigma}{\sqrt n}.
\]

Thus

\[
\boxed{
\bar X
\pm
z_{\alpha/2}\frac{\sigma}{\sqrt n}
}
\]

is a \(100(1-\alpha)\%\) confidence interval under the model.
$med_m04_l17_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'unknown-sigma',
  'theory',
  'Why estimating σ changes the distribution',
  $med_m04_l17_s5_body$
In practice, population SD \(\sigma\) is rarely known.

Replacing \(\sigma\) by \(S\) introduces additional uncertainty:

\[
\frac{\bar X-\mu}{S/\sqrt n}.
\]

Under iid Normal sampling, this statistic follows Student's t distribution with \(n-1\) degrees of freedom:

\[
T\sim t_{n-1}.
\]

The heavier tails of t reflect uncertainty from estimating \(\sigma\).
$med_m04_l17_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  't-distribution',
  'theory',
  'Student''s t distribution and degrees of freedom',
  $med_m04_l17_s6_body$
The t distribution is symmetric around zero but heavier-tailed than \(N(0,1)\).

As degrees of freedom increase,

\[
t_\nu
\Rightarrow
N(0,1).
\]

For a one-sample mean, degrees of freedom are

\[
\nu=n-1.
\]

The critical value \(t_{\alpha/2,\nu}\) is therefore larger than the corresponding z critical value at small \(\nu\), producing a wider interval.
$med_m04_l17_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  't-interval',
  'theory',
  'One-sample t confidence interval',
  $med_m04_l17_s7_body$
For Normal data with unknown variance,

\[
\boxed{
\bar X
\pm
t_{\alpha/2,n-1}
\frac{S}{\sqrt n}
}
\]

is the classical exact confidence interval for \(\mu\).

The interval combines:

- centre: \(\bar X\);
- uncertainty scale: \(S/\sqrt n\);
- confidence multiplier: \(t_{\alpha/2,n-1}\).

![z versus t critical values](/academic/medstat-ug-101/m04/z-vs-t-interval.svg)
$med_m04_l17_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'width',
  'theory',
  'What determines interval width?',
  $med_m04_l17_s8_body$
For a symmetric mean interval,

\[
\text{width}
=
2\times
\text{critical value}
\times
SE.
\]

The interval becomes narrower when:

- \(n\) increases;
- variability decreases;
- confidence level decreases.

Because

\[
SE(\bar X)=\frac{S}{\sqrt n},
\]

quadrupling sample size approximately halves the uncertainty component, all else equal.
$med_m04_l17_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'confidence-level',
  'theory',
  '90%, 95% and 99% confidence',
  $med_m04_l17_s9_body$
Higher confidence requires a larger critical value.

Approximately,

\[
z_{0.05}=1.645,
\qquad
z_{0.025}=1.96,
\qquad
z_{0.005}=2.576.
\]

Therefore a 99% interval is wider than a 95% interval from the same data.

There is a trade-off between confidence level and precision: demanding greater long-run coverage produces wider intervals.
$med_m04_l17_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'Worked one-sample t interval',
  $med_m04_l17_s10_body$
Suppose

\[
n=25,\qquad
\bar x=128,\qquad
s=15.
\]

Then

\[
SE=\frac{15}{5}=3.
\]

For 95% confidence with \(24\) degrees of freedom,

\[
t_{0.025,24}\approx2.064.
\]

Hence

\[
128\pm2.064(3)
=
128\pm6.192.
\]

The interval is approximately

\[
(121.8,\ 134.2).
\]
$med_m04_l17_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'interpretation',
  'theory',
  'What 95% confidence actually means',
  $med_m04_l17_s11_body$
Before observing the data, the interval endpoints are random.

A 95% confidence procedure is constructed so that, under repeated sampling from the assumed model,

\[
95\%
\]

of intervals generated by that procedure contain the fixed parameter.

After one interval is observed, classical frequentist language does **not** interpret the fixed parameter as having 95% probability of lying inside that realised interval.

![Repeated-sampling coverage](/academic/medstat-ug-101/m04/coverage-repeated-sampling.svg)
$med_m04_l17_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'normality',
  'application',
  'How much Normality is required?',
  $med_m04_l17_s12_body$
For small samples, the exact t interval relies on Normal sampling.

For larger samples, the sampling distribution of the mean can be approximately Normal by the CLT even when raw observations are not perfectly Normal.

However, severe skewness, heavy tails or extreme outliers can damage small- and moderate-sample performance.

The relevant object is the behaviour of the mean estimator, not a ritualistic requirement that every raw histogram look Normal.
$med_m04_l17_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'paired',
  'application',
  'Mean change and paired data preview',
  $med_m04_l17_s13_body$
For paired measurements, define within-person differences

\[
D_i=Y_{i,\text{post}}-Y_{i,\text{pre}}.
\]

Then analyse the mean difference

\[
\bar D
\]

using the one-sample t interval:

\[
\bar D
\pm
t_{\alpha/2,n-1}\frac{S_D}{\sqrt n}.
\]

The pairing matters because within-person covariance changes the variance of the difference.
$med_m04_l17_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'R and Python mean intervals',
  $med_m04_l17_s14_body$
### R

```r
t.test(x, conf.level = 0.95)
```

### Python

```python
import numpy as np
from scipy.stats import t

n = len(x)
mean = np.mean(x)
se = np.std(x, ddof=1)/np.sqrt(n)
crit = t.ppf(.975, df=n-1)
(mean-crit*se, mean+crit*se)
```

Software output should be reconstructed at least once manually so the learner understands each component.
$med_m04_l17_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'Reading mean confidence intervals in papers',
  $med_m04_l17_s15_body$
When a paper reports a mean difference and 95% CI, inspect:

- the estimand;
- units;
- whether the interval is paired or independent-group;
- whether the interval is adjusted;
- the model used;
- whether the interval includes a clinically important threshold.

A CI that excludes zero may still correspond to a clinically trivial effect, while a CI including zero may still contain clinically important benefits and harms.
$med_m04_l17_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'clinical-vs-statistical',
  'application',
  'Clinical importance versus compatibility with zero',
  $med_m04_l17_s16_body$
Suppose a treatment reduces systolic BP by

\[
2.1\text{ mmHg}
\]

with 95% CI

\[
(0.4,\ 3.8).
\]

The interval excludes zero, but clinical relevance depends on whether reductions of this magnitude matter.

Conversely, an interval

\[
(-1,\ 8)
\]

contains zero but also includes effects that may be clinically important.

Interval interpretation should consider the full range of compatible effect sizes.
$med_m04_l17_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'Mean-CI misconceptions',
  $med_m04_l17_s17_body$
Common errors include:

- saying there is a 95% probability that \(\mu\) lies in the observed CI;
- interpreting 95% of observations as lying inside the CI;
- confusing CI width with population spread;
- using z instead of t automatically when \(\sigma\) is unknown;
- believing a CI excluding zero proves clinical importance;
- ignoring whether observations are paired.

Confidence intervals quantify estimator uncertainty, not individual variability.
$med_m04_l17_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  $med_m04_l17_s18_body$
The learner should:

1. derive the z interval from a pivot;
2. explain why Student's t appears when \(\sigma\) is estimated;
3. construct a t interval manually;
4. explain degrees of freedom;
5. identify factors controlling interval width;
6. interpret a 95% procedure correctly;
7. distinguish statistical from clinical importance;
8. recognise paired-data structure;
9. reproduce calculations in software.

Mastery requires both derivation and interpretation.
$med_m04_l17_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17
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
  'A proportion is an estimator with bounded support',
  $med_m04_l18_s1_body$
For a Binomial outcome,

\[
X\sim\operatorname{Bin}(n,p),
\qquad
\hat p=\frac{X}{n}.
\]

Because

\[
0\le p\le1,
\]

confidence intervals for proportions must respect a bounded parameter space.

This makes proportion estimation more subtle than simply copying the mean-interval formula.

![Comparing interval methods for a proportion](/academic/medstat-ug-101/m04/proportion-interval-comparison.svg)
$med_m04_l18_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  $med_m04_l18_s2_body$
The learner should derive

\[
E[\hat p]=p
\]

and

\[
\operatorname{Var}(\hat p)=\frac{p(1-p)}{n}.
\]

Ask why the true standard error depends on unknown \(p\), and what plug-in estimate would naturally replace it.

Then ask what could go wrong when \(\hat p\) is close to 0 or 1.
$med_m04_l18_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'se',
  'theory',
  'Standard error of a sample proportion',
  $med_m04_l18_s3_body$
For

\[
\hat p=\frac{X}{n},
\]

with

\[
X\sim\operatorname{Bin}(n,p),
\]

we have

\[
\operatorname{Var}(\hat p)
=
\frac{p(1-p)}{n}.
\]

Thus

\[
SE(\hat p)
=
\sqrt{\frac{p(1-p)}{n}}.
\]

Because \(p\) is unknown, the common plug-in estimate is

\[
\widehat{SE}(\hat p)
=
\sqrt{\frac{\hat p(1-\hat p)}{n}}.
\]
$med_m04_l18_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'wald',
  'theory',
  'The Wald interval',
  $med_m04_l18_s4_body$
Using a Normal approximation,

\[
\hat p
\approx
N\left(
p,\frac{p(1-p)}n
\right).
\]

The familiar Wald interval is

\[
\boxed{
\hat p
\pm
z_{\alpha/2}
\sqrt{\frac{\hat p(1-\hat p)}n}
}
\]

It is simple and historically common, but it can have poor coverage for small \(n\) or probabilities near 0 or 1.
$med_m04_l18_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'wald-failure',
  'theory',
  'Why the Wald interval can fail',
  $med_m04_l18_s5_body$
The Wald interval can produce endpoints outside \([0,1]\).

If

\[
\hat p=0,
\]

its estimated standard error becomes zero, yielding a degenerate interval even though uncertainty is obviously not zero.

Its actual coverage can be substantially below the nominal level.

Therefore “estimate ± 1.96 SE” is not universally reliable for bounded parameters.
$med_m04_l18_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'wilson',
  'theory',
  'Wilson score interval',
  $med_m04_l18_s6_body$
The Wilson interval is derived by inverting a score test rather than plugging \(\hat p\) directly into a symmetric Wald construction.

Its centre and width adjust toward the interior of \([0,1]\), especially for small samples.

A common form is

\[
\frac{
\hat p+\frac{z^2}{2n}
\pm
z\sqrt{
\frac{\hat p(1-\hat p)}n
+
\frac{z^2}{4n^2}
}
}{
1+\frac{z^2}{n}
}.
\]

It generally has much better coverage behaviour than the basic Wald interval.
$med_m04_l18_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'exact',
  'theory',
  'Clopper–Pearson exact interval',
  $med_m04_l18_s7_body$
The Clopper–Pearson interval inverts exact Binomial tail probabilities.

It guarantees at least nominal coverage under the Binomial model, but is often conservative, producing intervals wider than necessary.

“Exact” refers to the probability calculation, not to perfect inferential optimality.

Wilson intervals are often preferred for routine descriptive proportion estimation because they balance coverage and width well.
$med_m04_l18_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'zero-events',
  'theory',
  'Zero events do not imply zero risk',
  $med_m04_l18_s8_body$
If \(x=0\) events are observed, then

\[
\hat p=0,
\]

but the true risk need not be zero.

For a rough 95% upper bound with moderate \(n\), the “rule of three” gives

\[
p_{\text{upper}}\approx\frac{3}{n}.
\]

Thus zero events among 100 people is still compatible with risks of a few percent.

This is clinically important in safety monitoring.
$med_m04_l18_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'Worked prevalence interval',
  $med_m04_l18_s9_body$
Suppose 42 of 200 participants meet a disease definition:

\[
\hat p=\frac{42}{200}=0.21.
\]

The Wald SE is

\[
\sqrt{\frac{0.21(0.79)}{200}}
\approx0.0288.
\]

A Wald 95% interval is approximately

\[
0.21\pm1.96(0.0288)
=
(0.154,\ 0.266).
\]

For moderate \(n\) and a proportion away from the boundary, this may be close to a Wilson interval.
$med_m04_l18_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'rare-event',
  'worked_example',
  'Worked rare-event example',
  $med_m04_l18_s10_body$
Suppose 1 adverse event occurs among 20 patients:

\[
\hat p=0.05.
\]

A Wald interval can behave poorly because the Normal approximation is weak and the plug-in variance is unstable near the boundary.

Wilson or exact Binomial methods are preferable.

This is a useful reminder that sample size alone does not determine approximation quality; the expected number of events matters.
$med_m04_l18_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'sample-size',
  'theory',
  'Precision and sample size for a proportion',
  $med_m04_l18_s11_body$
Approximate margin of error is

\[
m
=
z_{\alpha/2}
\sqrt{\frac{p(1-p)}n}.
\]

Solving for \(n\),

\[
n
\approx
\frac{
z_{\alpha/2}^2p(1-p)
}{
m^2
}.
\]

If no planning value for \(p\) is available, \(p=0.5\) maximises \(p(1-p)\) and gives the most conservative variance assumption for a simple proportion.
$med_m04_l18_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'finite-population',
  'theory',
  'Finite-population correction',
  $med_m04_l18_s12_body$
When sampling a large fraction of a finite population without replacement, the usual independent-sampling SE can overstate uncertainty.

A finite-population correction is

\[
\sqrt{
\frac{N-n}{N-1}
}.
\]

Thus

\[
SE_{\text{FPC}}(\hat p)
=
SE(\hat p)
\sqrt{
\frac{N-n}{N-1}
}.
\]

In many biomedical cohort settings the conceptual target is superpopulation inference, so this correction is not automatically appropriate.
$med_m04_l18_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'stratified',
  'application',
  'Proportions across subgroups',
  $med_m04_l18_s13_body$
A proportion should be accompanied by the subgroup denominator.

For example:

- 12/40 (30%) in group A;
- 18/120 (15%) in group B.

The smaller group may have a larger proportion but much greater uncertainty.

Confidence intervals make denominator-driven precision visible in a way that percentages alone do not.
$med_m04_l18_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'R and Python proportion intervals',
  $med_m04_l18_s14_body$
### R

```r
prop.test(42, 200, correct = FALSE)
binom.test(42, 200)
```

### Python

```python
from statsmodels.stats.proportion import proportion_confint

proportion_confint(
    count=42,
    nobs=200,
    alpha=.05,
    method="wilson"
)
```

Always know which method the software is using; different functions may default to different intervals.
$med_m04_l18_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'Reading prevalence and risk intervals',
  $med_m04_l18_s15_body$
For a reported prevalence of 12% with 95% CI 7%–19%, the interval describes uncertainty in the population-level proportion under the study's sampling and modelling assumptions.

It does not mean that 95% of individuals have risks between 7% and 19%.

Also inspect sampling design, clustering and weighting, because simple Binomial intervals assume a simpler data-generating process than many surveys actually use.
$med_m04_l18_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'method-choice',
  'application',
  'Choosing an interval method',
  $med_m04_l18_s16_body$
A pragmatic hierarchy is:

- large \(n\), interior \(\hat p\): Wald may be approximately acceptable but is rarely necessary;
- routine single proportion: Wilson is often a stronger default;
- very small samples or extreme counts: exact methods may be useful;
- complex surveys: use design-based methods;
- clustered data: account for clustering.

Method choice should match both parameter geometry and sampling design.
$med_m04_l18_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'Proportion-CI misconceptions',
  $med_m04_l18_s17_body$
Common errors include:

- assuming Wald intervals are always valid;
- reporting negative lower limits for a risk without correction;
- believing zero observed events imply zero true risk;
- forgetting that \(\hat p\) uncertainty depends on \(n\);
- treating exact intervals as automatically shortest or best;
- ignoring survey weights or clustering;
- confusing individual risk prediction with population proportion estimation.

Boundaries matter.
$med_m04_l18_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  $med_m04_l18_s18_body$
The learner should:

1. derive the SE of \(\hat p\);
2. construct a Wald interval;
3. explain why it can fail;
4. describe Wilson logic;
5. interpret zero-event data cautiously;
6. compare interval widths at different denominators;
7. choose a reasonable method for small or extreme samples;
8. reproduce intervals in software;
9. interpret prevalence/risk intervals correctly.

Mastery includes knowing when not to use the simplest formula.
$med_m04_l18_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18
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
  'Effect measures live on different scales',
  $med_m04_l19_s1_body$
Medical comparisons can be expressed as differences or ratios.

Examples include:

\[
\mu_1-\mu_0,
\qquad
p_1-p_0,
\qquad
\frac{p_1}{p_0},
\qquad
\frac{\text{odds}_1}{\text{odds}_0}.
\]

Each scale has its own null value:

- differences: \(0\);
- ratios: \(1\).

![Difference and ratio effect scales](/academic/medstat-ug-101/m04/difference-ratio-scales.svg)

Interpretation must stay on the scale being estimated.
$med_m04_l19_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  $med_m04_l19_s2_body$
The learner should understand independent versus paired data and standard errors of single-group means/proportions.

Ask whether two treatment groups containing different patients are independent, and whether pre/post measures from the same patient are independent.

Then ask what the null value is for a mean difference versus a risk ratio.
$med_m04_l19_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'mean-diff',
  'theory',
  'Difference between independent means',
  $med_m04_l19_s3_body$
For independent sample means,

\[
\hat\Delta=\bar X_1-\bar X_0.
\]

If the groups are independent,

\[
\operatorname{Var}(\hat\Delta)
=
\operatorname{Var}(\bar X_1)
+
\operatorname{Var}(\bar X_0).
\]

Hence approximately,

\[
SE(\hat\Delta)
=
\sqrt{
\frac{s_1^2}{n_1}
+
\frac{s_0^2}{n_0}
}.
\]

A confidence interval is then built using an appropriate t reference distribution.
$med_m04_l19_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'welch',
  'theory',
  'Welch interval and unequal variances',
  $med_m04_l19_s4_body$
The Welch approach does not assume equal population variances.

The SE is

\[
\sqrt{
\frac{s_1^2}{n_1}
+
\frac{s_0^2}{n_0}
}.
\]

The reference t distribution uses Welch–Satterthwaite degrees of freedom:

\[
\nu
\approx
\frac{
\left(
s_1^2/n_1+s_0^2/n_0
\right)^2
}{
\frac{(s_1^2/n_1)^2}{n_1-1}
+
\frac{(s_0^2/n_0)^2}{n_0-1}
}.
\]

This is often a safer default than automatically assuming equal variances.
$med_m04_l19_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'risk-diff',
  'theory',
  'Risk difference and its standard error',
  $med_m04_l19_s5_body$
For two independent proportions,

\[
\widehat{RD}
=
\hat p_1-\hat p_0.
\]

An approximate SE is

\[
SE(\widehat{RD})
=
\sqrt{
\frac{\hat p_1(1-\hat p_1)}{n_1}
+
\frac{\hat p_0(1-\hat p_0)}{n_0}
}.
\]

A simple Wald-style interval is

\[
\widehat{RD}
\pm
z_{\alpha/2}SE(\widehat{RD}).
\]

Near boundaries or with sparse events, better methods may be preferable.
$med_m04_l19_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'ratio-log',
  'theory',
  'Why ratios are analysed on the log scale',
  $med_m04_l19_s6_body$
Ratio measures are positive and often right-skewed.

If

\[
RR=\frac{p_1}{p_0},
\]

then

\[
\log(RR)
=
\log(p_1)-\log(p_0).
\]

The log scale converts multiplication into addition and gives a natural null:

\[
RR=1
\quad\Longleftrightarrow\quad
\log(RR)=0.
\]

Intervals can be constructed on the log scale and exponentiated back, producing asymmetric intervals on the original ratio scale.
$med_m04_l19_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'rr-se',
  'theory',
  'Approximate standard error for log risk ratio',
  $med_m04_l19_s7_body$
For a 2×2 table with event counts \(a\) and \(c\) in groups with totals \(n_1\) and \(n_0\),

\[
\widehat{RR}
=
\frac{a/n_1}{c/n_0}.
\]

A common large-sample approximation is

\[
SE\{\log(\widehat{RR})\}
\approx
\sqrt{
\frac1a-\frac1{n_1}
+
\frac1c-\frac1{n_0}
}.
\]

Then construct

\[
\log(\widehat{RR})
\pm
z_{\alpha/2}SE
\]

and exponentiate the endpoints.
$med_m04_l19_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'or-se',
  'theory',
  'Odds-ratio interval on the log scale',
  $med_m04_l19_s8_body$
For a 2×2 table

\[
\widehat{OR}
=
\frac{ad}{bc}.
\]

A large-sample SE for the log odds ratio is

\[
SE\{\log(\widehat{OR})\}
=
\sqrt{
\frac1a+\frac1b+\frac1c+\frac1d
}.
\]

Thus

\[
\log(\widehat{OR})
\pm
z_{\alpha/2}SE
\]

is transformed back using the exponential function.

Sparse or zero cells require more careful methods.
$med_m04_l19_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'paired',
  'theory',
  'Paired effects use within-person differences',
  $med_m04_l19_s9_body$
For paired continuous outcomes,

\[
D_i=Y_{i1}-Y_{i0}.
\]

The target mean change is

\[
\mu_D=E[D].
\]

The estimator is

\[
\bar D
\]

with

\[
SE(\bar D)=\frac{S_D}{\sqrt n}.
\]

![Paired measurements collapse to within-person differences](/academic/medstat-ug-101/m04/paired-difference.svg)

The pairing is represented mathematically through the distribution of \(D_i\).
$med_m04_l19_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'covariance',
  'theory',
  'Why pairing can improve precision',
  $med_m04_l19_s10_body$
For paired measurements \(Y_1\) and \(Y_0\),

\[
\operatorname{Var}(Y_1-Y_0)
=
\operatorname{Var}(Y_1)
+
\operatorname{Var}(Y_0)
-
2\operatorname{Cov}(Y_1,Y_0).
\]

If within-person correlation is positive, covariance reduces the variance of the difference.

Ignoring pairing discards information and can produce an unnecessarily large SE or even an incorrect analysis.
$med_m04_l19_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'worked-mean',
  'worked_example',
  'Worked independent mean difference',
  $med_m04_l19_s11_body$
Suppose

\[
\bar x_1=72,\quad s_1=10,\quad n_1=50
\]

and

\[
\bar x_0=78,\quad s_0=12,\quad n_0=45.
\]

Then

\[
\widehat{\Delta}=72-78=-6.
\]

The Welch SE is

\[
\sqrt{\frac{10^2}{50}+\frac{12^2}{45}}
\approx2.28.
\]

A 95% interval is therefore centred at \(-6\) with a margin a little larger than \(1.96\times2.28\), depending on Welch degrees of freedom.
$med_m04_l19_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'worked-ratio',
  'worked_example',
  'Worked risk-ratio interval logic',
  $med_m04_l19_s12_body$
Suppose event risks are

\[
\hat p_1=0.10,
\qquad
\hat p_0=0.20.
\]

Then

\[
\widehat{RR}=0.5.
\]

An interval should not be formed as

\[
0.5\pm1.96SE(RR)
\]

without care because the ratio is bounded below by zero and typically asymmetric.

Instead, estimate uncertainty on

\[
\log(0.5),
\]

build a symmetric log-scale interval, then exponentiate.
$med_m04_l19_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'absolute-relative',
  'application',
  'Absolute and relative effects answer different questions',
  $med_m04_l19_s13_body$
If risk falls from 20% to 10%:

\[
RD=0.10-0.20=-0.10,
\]

while

\[
RR=0.10/0.20=0.50.
\]

The relative reduction is 50%, but the absolute reduction is 10 percentage points.

Clinical decision-making often needs both because baseline risk strongly influences the practical meaning of a relative effect.
$med_m04_l19_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'null-values',
  'application',
  'Null values and interval interpretation',
  $med_m04_l19_s14_body$
For additive effects:

\[
H_0:\Delta=0.
\]

For ratio effects:

\[
H_0:RR=1,
\qquad
H_0:OR=1.
\]

A confidence interval excluding its null value corresponds closely to a two-sided hypothesis test at the matching significance level under compatible methods.

But the interval contains more information because it shows effect magnitudes still compatible with the data.
$med_m04_l19_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'R and Python comparative intervals',
  $med_m04_l19_s15_body$
### R

```r
t.test(y ~ group, var.equal = FALSE)
t.test(post, pre, paired = TRUE)
```

For ratios and proportions, specialised packages are often preferable to hand-coded Wald methods.

### Python

```python
from scipy.stats import ttest_ind, ttest_rel

ttest_ind(y1, y0, equal_var=False)
ttest_rel(post, pre)
```

Inferential functions should be paired with explicit effect-size and CI calculations rather than reporting p-values alone.
$med_m04_l19_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'Reading comparative-effect intervals',
  $med_m04_l19_s16_body$
When a clinical paper reports a treatment effect, identify:

- additive or relative scale;
- adjusted or unadjusted estimate;
- paired or independent design;
- null value;
- clinically important thresholds;
- whether the model estimates conditional or marginal effects.

Do not compare numerical widths across fundamentally different scales without interpretation.
$med_m04_l19_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'Comparative-CI misconceptions',
  $med_m04_l19_s17_body$
Common errors include:

- forgetting ratio null value is 1;
- constructing symmetric original-scale intervals for strongly skewed ratio estimators;
- analysing paired data as independent;
- interpreting OR as RR when outcomes are common;
- assuming relative effects communicate absolute benefit;
- using pooled-variance t methods automatically;
- focusing only on whether the interval crosses the null.

Effect scale is part of the scientific meaning.
$med_m04_l19_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  $med_m04_l19_s18_body$
The learner should:

1. derive the SE of an independent mean difference;
2. explain Welch's approach;
3. construct an approximate risk-difference interval;
4. explain why RR/OR intervals use log scales;
5. identify null values for differences and ratios;
6. derive paired-difference variance using covariance;
7. interpret absolute and relative effects jointly;
8. reproduce calculations computationally;
9. critique an interval that is statistically significant but clinically trivial.

Mastery means keeping design, scale and interpretation aligned.
$med_m04_l19_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19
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
  'Confidence procedures are judged by repeated-sampling performance',
  $med_m04_l20_s1_body$
A confidence interval method is not evaluated by whether one observed interval contains the unknown truth—we generally do not know the truth.

Instead we ask how the procedure behaves over repeated samples.

If a nominal 95% method captures the true parameter in about 95% of repeated applications under the model, it has appropriate **coverage**.

![Coverage over repeated samples](/academic/medstat-ug-101/m04/coverage-repeated-sampling.svg)

Coverage connects interval theory to simulation and method validation.
$med_m04_l20_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  $med_m04_l20_s2_body$
The learner should understand estimator bias, standard error and classical confidence-interval interpretation.

Ask:

If 1,000 independent datasets are generated from the same population and a 95% CI is calculated for each, about how many should contain the true parameter under a well-calibrated method?

Then ask why a single observed interval cannot reveal its own long-run coverage.
$med_m04_l20_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'coverage',
  'theory',
  'Formal coverage probability',
  $med_m04_l20_s3_body$
Let

\[
[L(X),U(X)]
\]

be a random interval procedure.

Its coverage probability is

\[
P_\theta\left(
L(X)\le\theta\le U(X)
\right).
\]

A nominal 95% method aims for

\[
P_\theta(\theta\in CI)\approx0.95.
\]

Coverage can depend on \(\theta\), sample size and model assumptions, so “95%” does not guarantee exact 95% performance in every finite-sample setting.
$med_m04_l20_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'undercoverage',
  'theory',
  'Under-coverage and over-coverage',
  $med_m04_l20_s4_body$
A method under-covers when its actual coverage is below nominal.

For example, a nominal 95% interval with 88% actual coverage is too optimistic: intervals are too narrow or poorly centred.

Over-coverage means actual coverage exceeds nominal, often at the cost of wider intervals.

Good interval methods balance coverage accuracy with informativeness.
$med_m04_l20_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'coverage-simulation',
  'application',
  'Coverage simulation',
  $med_m04_l20_s5_body$
Coverage can be estimated by Monte Carlo simulation.

### R

```r
B <- 10000
covered <- logical(B)

for (b in 1:B) {
  x <- rnorm(20, 5, 2)
  ci <- t.test(x)$conf.int
  covered[b] <- ci[1] <= 5 && 5 <= ci[2]
}

mean(covered)
```

The result should be close to 0.95, up to Monte Carlo error.
$med_m04_l20_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'bootstrap-idea',
  'theory',
  'Bootstrap principle',
  $med_m04_l20_s6_body$
The nonparametric bootstrap treats the empirical distribution of the observed sample as an estimate of the population distribution.

From observed data

\[
x_1,\ldots,x_n,
\]

draw bootstrap samples of size \(n\) **with replacement**.

For each bootstrap sample, calculate the statistic

\[
\hat\theta^*.
\]

The empirical distribution of many \(\hat\theta^*\) values approximates the sampling distribution of \(\hat\theta\).

![Bootstrap resampling workflow](/academic/medstat-ug-101/m04/bootstrap-workflow.svg)
$med_m04_l20_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'bootstrap-algorithm',
  'theory',
  'Bootstrap algorithm step by step',
  $med_m04_l20_s7_body$
For \(B\) bootstrap replicates:

1. sample \(n\) observations with replacement from the original data;
2. compute \(\hat\theta_b^*\);
3. repeat for \(b=1,\ldots,B\);
4. use the empirical bootstrap distribution to estimate SE, bias or interval endpoints.

The bootstrap is not “creating more real patients”. It is approximating estimator uncertainty by resampling from the empirical distribution.
$med_m04_l20_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'bootstrap-se',
  'theory',
  'Bootstrap standard error',
  $med_m04_l20_s8_body$
If bootstrap estimates are

\[
\hat\theta_1^*,\ldots,\hat\theta_B^*,
\]

their standard deviation estimates the SE of \(\hat\theta\):

\[
\widehat{SE}_{boot}
=
\sqrt{
\frac1{B-1}
\sum_{b=1}^B
(\hat\theta_b^*-\bar{\theta}^*)^2
}.
\]

The number of bootstrap replicates controls Monte Carlo stability, not the original study's information content.
$med_m04_l20_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'percentile',
  'theory',
  'Percentile bootstrap interval',
  $med_m04_l20_s9_body$
A simple percentile interval uses empirical bootstrap quantiles.

For a 95% interval, take the

\[
2.5\text{th}
\]

and

\[
97.5\text{th}
\]

percentiles of the bootstrap estimates.

This method is intuitive and transformation-respecting in useful ways, but its coverage can be imperfect for biased or highly asymmetric estimators.
$med_m04_l20_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'basic',
  'theory',
  'Basic bootstrap interval',
  $med_m04_l20_s10_body$
If \(q_{0.025}^*\) and \(q_{0.975}^*\) are bootstrap quantiles, the basic interval reflects them around the observed estimate:

\[
\left(
2\hat\theta-q_{0.975}^*,
\;
2\hat\theta-q_{0.025}^*
\right).
\]

This differs from the percentile interval when the bootstrap distribution is asymmetric around \(\hat\theta\).

More advanced methods such as BCa attempt to adjust for bias and acceleration.
$med_m04_l20_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'bootstrap-limitations',
  'theory',
  'When bootstrap methods can struggle',
  $med_m04_l20_s11_body$
Bootstrap methods are powerful but not assumption-free.

Problems can arise with:

- extremely small samples;
- rare events;
- boundary parameters;
- strong dependence;
- clustered data resampled incorrectly;
- highly non-smooth statistics;
- heavy censoring;
- poor empirical representation of the population.

Resampling must respect the study design. For clustered data, clusters may need to be resampled rather than individual observations.
$med_m04_l20_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'worked-bootstrap',
  'worked_example',
  'Worked bootstrap median example',
  $med_m04_l20_s12_body$
Suppose hospital length of stay is strongly right-skewed, and the target is the population median.

An analytic SE may be less convenient than for a mean.

A bootstrap workflow can:

1. resample patients with replacement;
2. compute the median in each resample;
3. inspect the distribution of bootstrap medians;
4. report a percentile or more advanced bootstrap interval.

This illustrates how bootstrap methods support statistics whose analytic sampling distributions are difficult.
$med_m04_l20_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'transformation',
  'theory',
  'Intervals and transformations',
  $med_m04_l20_s13_body$
Suppose a parameter is positive and inference is performed for

\[
\phi=\log\theta.
\]

If a confidence interval for \(\phi\) is

\[
(L,U),
\]

then a corresponding interval for \(\theta\) is

\[
(e^L,e^U).
\]

This preserves ordering and respects positivity.

Transformation can therefore solve both modelling and interval-geometry problems, particularly for ratios.
$med_m04_l20_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'compatibility',
  'application',
  'Confidence intervals as compatibility ranges',
  $med_m04_l20_s14_body$
A useful interpretation is that an interval identifies parameter values reasonably compatible with the data under the assumed model and procedure.

Values near the centre are not automatically “more probable” in a frequentist CI, but the interval shows a range of effects not strongly contradicted by the data at the corresponding level.

This language avoids turning the interval into a binary significance badge.
$med_m04_l20_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'precision-vs-certainty',
  'application',
  'Narrow intervals are not automatically trustworthy',
  $med_m04_l20_s15_body$
A huge biased observational study can produce an extremely narrow interval around the wrong target.

Confidence intervals primarily represent random sampling uncertainty under a model.

They do not automatically incorporate:

- unmeasured confounding;
- selection bias;
- measurement error;
- model misspecification;
- missing-not-at-random mechanisms.

High precision is not the same as high validity.
$med_m04_l20_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'Reading uncertainty statements critically',
  $med_m04_l20_s16_body$
When reading a biomedical paper, ask:

- Is the interval method stated?
- Is the estimator adjusted?
- Does the interval account for clustering?
- Is the effect scale clinically interpretable?
- Are multiplicity or subgroup-selection issues relevant?
- Is the interval presented alongside a p-value or instead of one?
- Does the discussion acknowledge effects still compatible with the interval?

Good uncertainty reporting goes beyond “significant/non-significant”.
$med_m04_l20_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'Coverage and bootstrap misconceptions',
  $med_m04_l20_s17_body$
Common errors include:

- saying 95% of parameter values lie inside a frequentist CI;
- believing one observed CI has measurable 95% coverage by itself;
- thinking bootstrap resampling creates new information;
- resampling individuals when dependence requires cluster resampling;
- assuming bootstrap intervals are always superior;
- interpreting narrow intervals as proof of no bias;
- treating the CI only as a hypothesis-test surrogate.

Coverage is a property of the procedure.
$med_m04_l20_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  'M04 integrated mastery',
  $med_m04_l20_s18_body$
To complete M04, the learner should be able to:

1. specify estimand, estimator and estimate;
2. derive bias, variance and MSE relationships;
3. derive z/t mean intervals;
4. critique Wald proportion intervals;
5. construct intervals for differences and ratios;
6. exploit pairing correctly;
7. explain coverage through repeated sampling;
8. implement a bootstrap SE and interval;
9. distinguish precision from validity;
10. interpret intervals using clinically meaningful effect ranges rather than binary significance.

This is the transition from descriptive statistics to principled statistical inference.
$med_m04_l20_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20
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
  and m.module_key='M04'
  and l.lesson_number between 16 and 20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L16 · Teaching progression',
  $med_m04_l16_ti1_body$
Teach Point Estimation, Bias, Precision & Mean Squared Error as a sequence from estimand and sampling model to derivation, numerical calculation, clinical interpretation and assumption critique. Do not let the learner use a confidence-interval formula before naming the target parameter.
$med_m04_l16_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L16 · Explanation variants',
  $med_m04_l16_ti2_body$
Use at least four representations where possible: verbal biomedical interpretation, algebraic derivation, sampling-distribution geometry, and R/Python computation. Switch representation when the learner can calculate but cannot explain.
$med_m04_l16_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M04 · L16 · Misconception diagnostic',
  $med_m04_l16_ti3_body$
Diagnose whether the learner is confusing parameter uncertainty, individual variability, sampling variability, bias or clinical importance. Require them to identify exactly which uncertainty a reported interval represents.
$med_m04_l16_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L16 · Conceptual diagnostic',
  $med_m04_l16_ti4_body$
Give a medical scenario and ask the learner to specify the estimand, estimator, standard error and interval method before any arithmetic. If the method is inappropriate, they must explain why.
$med_m04_l16_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L16 · Mathematical derivation diagnostic',
  $med_m04_l16_ti5_body$
Require at least one full derivation relevant to Point Estimation, Bias, Precision & Mean Squared Error, with each algebraic step connected to the probability statement that justifies it. Formula recall without derivation is not sufficient at rigor level 5.
$med_m04_l16_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M04 · L16 · Intervention strategy',
  $med_m04_l16_ti6_body$
If the learner is stuck, reduce the task to a one-parameter example, reconstruct the sampling distribution, then rebuild the interval. For ratios, move to the log scale; for pairing, move to within-person differences.
$med_m04_l16_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M04 · L16 · Socratic sequence',
  $med_m04_l16_ti7_body$
Ask: What is fixed? What is random? What is the null value on this scale? What determines interval width? What assumption creates the stated reference distribution? Which bias is not represented by this interval?
$med_m04_l16_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L16 · Computation diagnostic',
  $med_m04_l16_ti8_body$
Use simulation or software to verify one theoretical SE, coverage rate or interval method. The learner must predict the result first and explain Monte Carlo discrepancy afterwards.
$med_m04_l16_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L16 · Visual teaching protocol',
  $med_m04_l16_ti9_body$
Use the linked M04 visual as a diagnostic map, then hide it and require the learner to recreate the logic, including the direction of transformations and the meaning of each endpoint.
$med_m04_l16_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L16 · Workshop protocol',
  $med_m04_l16_ti10_body$
Workshop protocol: estimand → estimator → sampling distribution → SE → critical value or resampling rule → interval → clinical interpretation → assumption stress test.
$med_m04_l16_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L16 · Research-paper interpretation protocol',
  $med_m04_l16_ti11_body$
Research-paper protocol: identify the effect scale, null value, confidence level, interval method if stated, adjustment set, precision, clinically important thresholds and sources of bias not represented by the CI.
$med_m04_l16_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M04 · L16 · Mastery criterion',
  $med_m04_l16_ti12_body$
Mastery requires independent derivation, correct computation, correct frequentist interpretation, clinically meaningful effect-scale reasoning, software verification and explicit recognition that narrow intervals do not remove systematic bias.
$med_m04_l16_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=16;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L17 · Teaching progression',
  $med_m04_l17_ti1_body$
Teach Confidence Intervals for Means as a sequence from estimand and sampling model to derivation, numerical calculation, clinical interpretation and assumption critique. Do not let the learner use a confidence-interval formula before naming the target parameter.
$med_m04_l17_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L17 · Explanation variants',
  $med_m04_l17_ti2_body$
Use at least four representations where possible: verbal biomedical interpretation, algebraic derivation, sampling-distribution geometry, and R/Python computation. Switch representation when the learner can calculate but cannot explain.
$med_m04_l17_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M04 · L17 · Misconception diagnostic',
  $med_m04_l17_ti3_body$
Diagnose whether the learner is confusing parameter uncertainty, individual variability, sampling variability, bias or clinical importance. Require them to identify exactly which uncertainty a reported interval represents.
$med_m04_l17_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L17 · Conceptual diagnostic',
  $med_m04_l17_ti4_body$
Give a medical scenario and ask the learner to specify the estimand, estimator, standard error and interval method before any arithmetic. If the method is inappropriate, they must explain why.
$med_m04_l17_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L17 · Mathematical derivation diagnostic',
  $med_m04_l17_ti5_body$
Require at least one full derivation relevant to Confidence Intervals for Means, with each algebraic step connected to the probability statement that justifies it. Formula recall without derivation is not sufficient at rigor level 5.
$med_m04_l17_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M04 · L17 · Intervention strategy',
  $med_m04_l17_ti6_body$
If the learner is stuck, reduce the task to a one-parameter example, reconstruct the sampling distribution, then rebuild the interval. For ratios, move to the log scale; for pairing, move to within-person differences.
$med_m04_l17_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M04 · L17 · Socratic sequence',
  $med_m04_l17_ti7_body$
Ask: What is fixed? What is random? What is the null value on this scale? What determines interval width? What assumption creates the stated reference distribution? Which bias is not represented by this interval?
$med_m04_l17_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L17 · Computation diagnostic',
  $med_m04_l17_ti8_body$
Use simulation or software to verify one theoretical SE, coverage rate or interval method. The learner must predict the result first and explain Monte Carlo discrepancy afterwards.
$med_m04_l17_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L17 · Visual teaching protocol',
  $med_m04_l17_ti9_body$
Use the linked M04 visual as a diagnostic map, then hide it and require the learner to recreate the logic, including the direction of transformations and the meaning of each endpoint.
$med_m04_l17_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L17 · Workshop protocol',
  $med_m04_l17_ti10_body$
Workshop protocol: estimand → estimator → sampling distribution → SE → critical value or resampling rule → interval → clinical interpretation → assumption stress test.
$med_m04_l17_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L17 · Research-paper interpretation protocol',
  $med_m04_l17_ti11_body$
Research-paper protocol: identify the effect scale, null value, confidence level, interval method if stated, adjustment set, precision, clinically important thresholds and sources of bias not represented by the CI.
$med_m04_l17_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M04 · L17 · Mastery criterion',
  $med_m04_l17_ti12_body$
Mastery requires independent derivation, correct computation, correct frequentist interpretation, clinically meaningful effect-scale reasoning, software verification and explicit recognition that narrow intervals do not remove systematic bias.
$med_m04_l17_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=17;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L18 · Teaching progression',
  $med_m04_l18_ti1_body$
Teach Confidence Intervals for Proportions as a sequence from estimand and sampling model to derivation, numerical calculation, clinical interpretation and assumption critique. Do not let the learner use a confidence-interval formula before naming the target parameter.
$med_m04_l18_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L18 · Explanation variants',
  $med_m04_l18_ti2_body$
Use at least four representations where possible: verbal biomedical interpretation, algebraic derivation, sampling-distribution geometry, and R/Python computation. Switch representation when the learner can calculate but cannot explain.
$med_m04_l18_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M04 · L18 · Misconception diagnostic',
  $med_m04_l18_ti3_body$
Diagnose whether the learner is confusing parameter uncertainty, individual variability, sampling variability, bias or clinical importance. Require them to identify exactly which uncertainty a reported interval represents.
$med_m04_l18_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L18 · Conceptual diagnostic',
  $med_m04_l18_ti4_body$
Give a medical scenario and ask the learner to specify the estimand, estimator, standard error and interval method before any arithmetic. If the method is inappropriate, they must explain why.
$med_m04_l18_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L18 · Mathematical derivation diagnostic',
  $med_m04_l18_ti5_body$
Require at least one full derivation relevant to Confidence Intervals for Proportions, with each algebraic step connected to the probability statement that justifies it. Formula recall without derivation is not sufficient at rigor level 5.
$med_m04_l18_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M04 · L18 · Intervention strategy',
  $med_m04_l18_ti6_body$
If the learner is stuck, reduce the task to a one-parameter example, reconstruct the sampling distribution, then rebuild the interval. For ratios, move to the log scale; for pairing, move to within-person differences.
$med_m04_l18_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M04 · L18 · Socratic sequence',
  $med_m04_l18_ti7_body$
Ask: What is fixed? What is random? What is the null value on this scale? What determines interval width? What assumption creates the stated reference distribution? Which bias is not represented by this interval?
$med_m04_l18_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L18 · Computation diagnostic',
  $med_m04_l18_ti8_body$
Use simulation or software to verify one theoretical SE, coverage rate or interval method. The learner must predict the result first and explain Monte Carlo discrepancy afterwards.
$med_m04_l18_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L18 · Visual teaching protocol',
  $med_m04_l18_ti9_body$
Use the linked M04 visual as a diagnostic map, then hide it and require the learner to recreate the logic, including the direction of transformations and the meaning of each endpoint.
$med_m04_l18_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L18 · Workshop protocol',
  $med_m04_l18_ti10_body$
Workshop protocol: estimand → estimator → sampling distribution → SE → critical value or resampling rule → interval → clinical interpretation → assumption stress test.
$med_m04_l18_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L18 · Research-paper interpretation protocol',
  $med_m04_l18_ti11_body$
Research-paper protocol: identify the effect scale, null value, confidence level, interval method if stated, adjustment set, precision, clinically important thresholds and sources of bias not represented by the CI.
$med_m04_l18_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M04 · L18 · Mastery criterion',
  $med_m04_l18_ti12_body$
Mastery requires independent derivation, correct computation, correct frequentist interpretation, clinically meaningful effect-scale reasoning, software verification and explicit recognition that narrow intervals do not remove systematic bias.
$med_m04_l18_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=18;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L19 · Teaching progression',
  $med_m04_l19_ti1_body$
Teach Confidence Intervals for Differences, Ratios & Paired Effects as a sequence from estimand and sampling model to derivation, numerical calculation, clinical interpretation and assumption critique. Do not let the learner use a confidence-interval formula before naming the target parameter.
$med_m04_l19_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L19 · Explanation variants',
  $med_m04_l19_ti2_body$
Use at least four representations where possible: verbal biomedical interpretation, algebraic derivation, sampling-distribution geometry, and R/Python computation. Switch representation when the learner can calculate but cannot explain.
$med_m04_l19_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M04 · L19 · Misconception diagnostic',
  $med_m04_l19_ti3_body$
Diagnose whether the learner is confusing parameter uncertainty, individual variability, sampling variability, bias or clinical importance. Require them to identify exactly which uncertainty a reported interval represents.
$med_m04_l19_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L19 · Conceptual diagnostic',
  $med_m04_l19_ti4_body$
Give a medical scenario and ask the learner to specify the estimand, estimator, standard error and interval method before any arithmetic. If the method is inappropriate, they must explain why.
$med_m04_l19_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L19 · Mathematical derivation diagnostic',
  $med_m04_l19_ti5_body$
Require at least one full derivation relevant to Confidence Intervals for Differences, Ratios & Paired Effects, with each algebraic step connected to the probability statement that justifies it. Formula recall without derivation is not sufficient at rigor level 5.
$med_m04_l19_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M04 · L19 · Intervention strategy',
  $med_m04_l19_ti6_body$
If the learner is stuck, reduce the task to a one-parameter example, reconstruct the sampling distribution, then rebuild the interval. For ratios, move to the log scale; for pairing, move to within-person differences.
$med_m04_l19_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M04 · L19 · Socratic sequence',
  $med_m04_l19_ti7_body$
Ask: What is fixed? What is random? What is the null value on this scale? What determines interval width? What assumption creates the stated reference distribution? Which bias is not represented by this interval?
$med_m04_l19_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L19 · Computation diagnostic',
  $med_m04_l19_ti8_body$
Use simulation or software to verify one theoretical SE, coverage rate or interval method. The learner must predict the result first and explain Monte Carlo discrepancy afterwards.
$med_m04_l19_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L19 · Visual teaching protocol',
  $med_m04_l19_ti9_body$
Use the linked M04 visual as a diagnostic map, then hide it and require the learner to recreate the logic, including the direction of transformations and the meaning of each endpoint.
$med_m04_l19_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L19 · Workshop protocol',
  $med_m04_l19_ti10_body$
Workshop protocol: estimand → estimator → sampling distribution → SE → critical value or resampling rule → interval → clinical interpretation → assumption stress test.
$med_m04_l19_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L19 · Research-paper interpretation protocol',
  $med_m04_l19_ti11_body$
Research-paper protocol: identify the effect scale, null value, confidence level, interval method if stated, adjustment set, precision, clinically important thresholds and sources of bias not represented by the CI.
$med_m04_l19_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M04 · L19 · Mastery criterion',
  $med_m04_l19_ti12_body$
Mastery requires independent derivation, correct computation, correct frequentist interpretation, clinically meaningful effect-scale reasoning, software verification and explicit recognition that narrow intervals do not remove systematic bias.
$med_m04_l19_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=19;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L20 · Teaching progression',
  $med_m04_l20_ti1_body$
Teach Coverage, Bootstrap Intervals & Interpretation of Uncertainty as a sequence from estimand and sampling model to derivation, numerical calculation, clinical interpretation and assumption critique. Do not let the learner use a confidence-interval formula before naming the target parameter.
$med_m04_l20_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L20 · Explanation variants',
  $med_m04_l20_ti2_body$
Use at least four representations where possible: verbal biomedical interpretation, algebraic derivation, sampling-distribution geometry, and R/Python computation. Switch representation when the learner can calculate but cannot explain.
$med_m04_l20_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M04 · L20 · Misconception diagnostic',
  $med_m04_l20_ti3_body$
Diagnose whether the learner is confusing parameter uncertainty, individual variability, sampling variability, bias or clinical importance. Require them to identify exactly which uncertainty a reported interval represents.
$med_m04_l20_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L20 · Conceptual diagnostic',
  $med_m04_l20_ti4_body$
Give a medical scenario and ask the learner to specify the estimand, estimator, standard error and interval method before any arithmetic. If the method is inappropriate, they must explain why.
$med_m04_l20_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L20 · Mathematical derivation diagnostic',
  $med_m04_l20_ti5_body$
Require at least one full derivation relevant to Coverage, Bootstrap Intervals & Interpretation of Uncertainty, with each algebraic step connected to the probability statement that justifies it. Formula recall without derivation is not sufficient at rigor level 5.
$med_m04_l20_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M04 · L20 · Intervention strategy',
  $med_m04_l20_ti6_body$
If the learner is stuck, reduce the task to a one-parameter example, reconstruct the sampling distribution, then rebuild the interval. For ratios, move to the log scale; for pairing, move to within-person differences.
$med_m04_l20_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M04 · L20 · Socratic sequence',
  $med_m04_l20_ti7_body$
Ask: What is fixed? What is random? What is the null value on this scale? What determines interval width? What assumption creates the stated reference distribution? Which bias is not represented by this interval?
$med_m04_l20_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M04 · L20 · Computation diagnostic',
  $med_m04_l20_ti8_body$
Use simulation or software to verify one theoretical SE, coverage rate or interval method. The learner must predict the result first and explain Monte Carlo discrepancy afterwards.
$med_m04_l20_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L20 · Visual teaching protocol',
  $med_m04_l20_ti9_body$
Use the linked M04 visual as a diagnostic map, then hide it and require the learner to recreate the logic, including the direction of transformations and the meaning of each endpoint.
$med_m04_l20_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M04 · L20 · Workshop protocol',
  $med_m04_l20_ti10_body$
Workshop protocol: estimand → estimator → sampling distribution → SE → critical value or resampling rule → interval → clinical interpretation → assumption stress test.
$med_m04_l20_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M04 · L20 · Research-paper interpretation protocol',
  $med_m04_l20_ti11_body$
Research-paper protocol: identify the effect scale, null value, confidence level, interval method if stated, adjustment set, precision, clinically important thresholds and sources of bias not represented by the CI.
$med_m04_l20_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M04 · L20 · Mastery criterion',
  $med_m04_l20_ti12_body$
Mastery requires independent derivation, correct computation, correct frequentist interpretation, clinically meaningful effect-scale reasoning, software verification and explicit recognition that narrow intervals do not remove systematic bias.
$med_m04_l20_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M04'
  and l.lesson_number=20;


do $verify$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
  v_min_sections integer;
  v_max_sections integer;
  v_min_ti integer;
  v_max_ti integer;
  v_bad_sections integer;
  v_bad_ti integer;
begin
  select count(*) into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 16 and 20;

  if v_lessons <> 5 then
    raise exception 'MEDSTAT M04 expected 5 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 16 and 20;

  if v_sections <> 90 then
    raise exception 'MEDSTAT M04 expected 90 sections, found %.',v_sections;
  end if;

  select min(n),max(n)
  into v_min_sections,v_max_sections
  from (
    select l.id,count(s.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M04'
      and l.lesson_number between 16 and 20
    group by l.id
  ) x;

  if v_min_sections <> 18 or v_max_sections <> 18 then
    raise exception 'MEDSTAT M04 expected exactly 18 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 16 and 20;

  if v_ti <> 60 then
    raise exception 'MEDSTAT M04 expected 60 teaching-intelligence records, found %.',v_ti;
  end if;

  select min(n),max(n)
  into v_min_ti,v_max_ti
  from (
    select l.id,count(ti.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M04'
      and l.lesson_number between 16 and 20
    group by l.id
  ) x;

  if v_min_ti <> 12 or v_max_ti <> 12 then
    raise exception 'MEDSTAT M04 expected exactly 12 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 16 and 20
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M04'
    and l.lesson_number between 16 and 20
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M04 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
