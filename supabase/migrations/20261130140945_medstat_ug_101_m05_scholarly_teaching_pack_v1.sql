-- MAT MEDSTAT-UG-101 M05 · Hypothesis Testing & Comparing Groups
-- 120 scholarly sections · 84 teaching-intelligence records · 10 custom visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M05'
    and l.lesson_number between 21 and 26;

  if v_count <> 6 then
    raise exception 'MEDSTAT M05 identity gate failed: expected lessons 21-26, found %.',v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (21,220,5,'Build hypothesis testing from sampling distributions and compatibility rather than decision slogans; derive p-values, one/two-sided tests, CI duality and interpretation limits.','Formulate hypotheses correctly, derive and interpret test statistics and p-values, connect tests to confidence intervals and avoid binary significance reasoning.'),
  (22,230,5,'Derive one-sample, pooled and Welch t methods from sampling distributions; emphasise variance assumptions, degrees of freedom, CI/test equivalence and robustness.','Derive and apply one- and two-sample t procedures, choose Welch versus pooled methods, interpret mean differences and diagnose assumption violations.'),
  (23,235,5,'Develop paired inference through covariance and within-subject contrasts, then distinguish simple paired designs from repeated-measures structures requiring richer models.','Analyse paired outcomes correctly, derive variance reduction from covariance, understand repeated-measures dependence and recognise when paired t tests are insufficient.'),
  (24,240,5,'Develop categorical testing from multinomial/count structure, expected counts and Pearson residuals; derive chi-square logic and contrast asymptotic testing with Fisher exact inference.','Construct and interpret contingency-table tests, calculate expected counts, understand chi-square approximations and Fisher exact logic, and report effect sizes with tests.'),
  (25,235,5,'Teach rank methods as inference on order/distributional structure rather than ''tests for non-normal data''; develop sign, Wilcoxon signed-rank and Mann–Whitney logic with assumptions and effect interpretation.','Understand rank-based tests, choose them appropriately, interpret what they test and avoid equating them automatically with median tests.'),
  (26,250,5,'Integrate error rates, power, sample-size planning, multiplicity, sequential analysis and confirmatory testing into a coherent strategy for biomedical studies.','Derive and interpret Type I/II errors and power, understand sample-size drivers, control multiplicity and design a defensible testing strategy.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M05'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Hypothesis testing as model-based compatibility',
  $med_m05_l21_s1_body$
A statistical hypothesis test asks how compatible observed data are with a specified null model.

A null hypothesis commonly takes the form

\[
H_0:\theta=\theta_0,
\]

while the alternative describes values considered incompatible with the null, such as

\[
H_1:\theta\ne\theta_0.
\]

The core workflow is:

\[
\text{scientific question}
\rightarrow
\text{estimand}
\rightarrow
H_0/H_1
\rightarrow
\text{test statistic}
\rightarrow
\text{reference distribution}
\rightarrow
p\text{-value}
\rightarrow
\text{effect-size interpretation}.
\]

![Hypothesis-testing workflow](/academic/medstat-ug-101/m05/hypothesis-test-workflow.svg)

A test is therefore not merely “compare p with 0.05”; it is a probabilistic assessment under explicit assumptions.
$med_m05_l21_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  $med_m05_l21_s2_body$
The learner should understand estimators, standard errors, sampling distributions and confidence intervals.

Ask them to explain the difference between:

\[
\theta,\qquad \hat\theta,\qquad SE(\hat\theta),
\]

and then to state what quantity is assumed true when calculating a null reference distribution.

If they cannot identify the estimand and null value, they are not ready to interpret a p-value.
$med_m05_l21_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'null-alt',
  'theory',
  'Null and alternative hypotheses',
  $med_m05_l21_s3_body$
The null hypothesis specifies a model or parameter value used to generate the reference distribution of a test statistic.

For a mean,

\[
H_0:\mu=\mu_0.
\]

A two-sided alternative is

\[
H_1:\mu\ne\mu_0.
\]

A directional alternative might be

\[
H_1:\mu>\mu_0.
\]

Hypotheses should be specified before looking at the observed direction of the data. Choosing a one-sided alternative after seeing the result invalidates the intended error rate.
$med_m05_l21_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'test-statistic',
  'theory',
  'Test statistics standardise discrepancy',
  $med_m05_l21_s4_body$
A test statistic measures how far the data depart from the null relative to expected sampling variability.

A common structure is

\[
T=
\frac{
\text{estimate}-\text{null value}
}{
SE(\text{estimate under the model})
}.
\]

For a known-variance Normal mean,

\[
Z=
\frac{\bar X-\mu_0}{\sigma/\sqrt n}.
\]

Large absolute values indicate the estimate is many standard errors from the null value.
$med_m05_l21_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'reference',
  'theory',
  'Reference distributions',
  $med_m05_l21_s5_body$
To interpret a test statistic we need its distribution under \(H_0\).

Examples include:

- standard Normal \(Z\);
- Student's \(t\);
- chi-square;
- \(F\);
- exact hypergeometric;
- permutation distributions.

The p-value is meaningful only relative to this null reference distribution.

A test statistic without a reference distribution is merely a standardised descriptive number.
$med_m05_l21_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'pvalue',
  'theory',
  'Formal p-value definition',
  $med_m05_l21_s6_body$
A p-value is the probability, **assuming the null model is true**, of obtaining a test statistic at least as incompatible with the null as the observed value, according to the chosen test.

For an upper-tail z test,

\[
p=P_{H_0}(Z\ge z_{\text{obs}}).
\]

For a symmetric two-sided z test,

\[
p=
2P_{H_0}(Z\ge |z_{\text{obs}}|).
\]

![p-value as tail area under the null](/academic/medstat-ug-101/m05/pvalue-tail-area.svg)

The conditioning phrase “assuming \(H_0\)” is essential.
$med_m05_l21_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'not-prob-null',
  'theory',
  'What a p-value is not',
  $med_m05_l21_s7_body$
A p-value is **not**

\[
P(H_0\mid \text{data}).
\]

Frequentist p-values do not assign probability to a fixed hypothesis.

A p-value of 0.03 does not mean there is a 3% probability that \(H_0\) is true, nor a 97% probability that the alternative is true.

It also does not measure effect size or clinical importance.
$med_m05_l21_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'one-two-sided',
  'theory',
  'One-sided versus two-sided testing',
  $med_m05_l21_s8_body$
For a two-sided test,

\[
H_1:\theta\ne\theta_0,
\]

extreme evidence in either direction counts against \(H_0\).

For a one-sided test,

\[
H_1:\theta>\theta_0,
\]

only one direction contributes to the rejection region.

![One-sided and two-sided rejection regions](/academic/medstat-ug-101/m05/one-vs-two-sided.svg)

One-sided testing is defensible only when effects in the opposite direction would truly not trigger the same inferential conclusion and the direction was prespecified.
$med_m05_l21_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'alpha',
  'theory',
  'Significance level and rejection regions',
  $med_m05_l21_s9_body$
The significance level \(\alpha\) controls the probability of rejecting the null when it is true, under the test's assumptions.

For a two-sided z test with

\[
\alpha=0.05,
\]

the rejection region is approximately

\[
|Z|>1.96.
\]

This decision rule is calibrated before the data are observed.

The observed p-value indicates the smallest significance level at which the observed result would be rejected under that testing procedure.
$med_m05_l21_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'ci-duality',
  'theory',
  'Confidence interval and test duality',
  $med_m05_l21_s10_body$
For many standard procedures, a two-sided test of

\[
H_0:\theta=\theta_0
\]

at level \(\alpha\) rejects exactly when the corresponding \(100(1-\alpha)\%\) confidence interval excludes \(\theta_0\).

For example:

\[
p<0.05
\]

for a two-sided 5% test often corresponds to a 95% CI excluding the null value.

![Confidence interval–test duality](/academic/medstat-ug-101/m05/ci-test-duality.svg)

The CI is usually more informative because it displays effect magnitudes compatible with the data.
$med_m05_l21_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'Worked z-test example',
  $med_m05_l21_s11_body$
Suppose

\[
\bar x=104,\qquad
\mu_0=100,\qquad
\sigma=12,\qquad
n=36.
\]

Then

\[
SE=\frac{12}{6}=2,
\]

and

\[
z=
\frac{104-100}{2}=2.
\]

The two-sided p-value is approximately

\[
2P(Z\ge2)\approx0.0455.
\]

This describes evidence against \(H_0:\mu=100\), not the probability that the null is false.
$med_m05_l21_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'effect-size',
  'application',
  'Effect size belongs beside the p-value',
  $med_m05_l21_s12_body$
A small p-value can arise from a tiny effect measured very precisely.

A large p-value can arise from an important effect measured imprecisely.

Therefore report:

- estimate;
- confidence interval;
- p-value when useful;
- clinically meaningful thresholds.

The effect estimate answers “how large?”, the interval answers “how uncertain?”, and the p-value addresses “how incompatible with this null model?”.
$med_m05_l21_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'application',
  'Why sample size changes p-values',
  $med_m05_l21_s13_body$
For many tests,

\[
T=
\frac{\text{effect estimate}}{SE}.
\]

As \(n\) increases,

\[
SE\propto \frac1{\sqrt n},
\]

so the same effect size can produce a larger test statistic and smaller p-value.

This is not a defect of mathematics; it reflects increased precision.

But it means statistical significance cannot be interpreted as magnitude or importance.
$med_m05_l21_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'assumptions',
  'application',
  'Assumptions sit underneath every test',
  $med_m05_l21_s14_body$
A valid reference distribution may require assumptions about:

- independence;
- outcome distribution;
- variance structure;
- random sampling or randomisation;
- absence of severe model misspecification;
- correct handling of clustering.

A p-value is conditional on these assumptions.

If the reference distribution is wrong, the nominal Type I error rate may not be preserved.
$med_m05_l21_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'permutation',
  'theory',
  'Randomisation and permutation perspective',
  $med_m05_l21_s15_body$
Under exchangeability or a randomisation design, a null distribution can sometimes be generated by rearranging labels.

A permutation test compares the observed statistic with statistics produced under allowable permutations.

This provides an alternative route to inference that does not rely on the same parametric distributional assumptions as a t test.

However, permutation validity depends on the exchangeability structure and design.
$med_m05_l21_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'multiple-looks',
  'application',
  'Repeated looks at the data change error rates',
  $med_m05_l21_s16_body$
If analysts repeatedly test accumulating data and stop when

\[
p<0.05,
\]

the overall probability of a false positive exceeds 5% unless sequential methods are used.

The same issue arises from testing many outcomes, subgroups or model variants.

A nominal p-value is calibrated for the prespecified procedure, not an unreported search process.
$med_m05_l21_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'Reading p-values in biomedical papers',
  $med_m05_l21_s17_body$
When a paper presents a p-value, ask:

1. What is the estimand?
2. What is the null hypothesis?
3. Is the test one- or two-sided?
4. What assumptions justify the reference distribution?
5. Is this a primary, secondary or exploratory analysis?
6. How many comparisons were performed?
7. What does the corresponding CI show?

The p-value should never be interpreted without the effect estimate and design context.
$med_m05_l21_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'Common p-value misconceptions',
  $med_m05_l21_s18_body$
Frequent errors include:

- \(p=0.03\) means the null has 3% probability;
- \(p>0.05\) proves no effect;
- \(p<0.05\) proves clinical importance;
- smaller p always means larger effect;
- a non-significant result means groups are equivalent;
- choosing one-sided testing after seeing the direction is legitimate;
- 0.049 and 0.051 represent fundamentally different evidence.

These errors arise from treating a continuous evidence measure as a binary truth machine.
$med_m05_l21_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  'application',
  'Compatibility rather than proof',
  $med_m05_l21_s19_body$
A p-value can be viewed as a measure of how surprising the chosen test statistic would be under the null model.

Very small values indicate tension between the observed data and that model.

But tension can arise from:

- a true effect;
- violated assumptions;
- data errors;
- unmodelled dependence;
- selection processes.

Statistical testing identifies incompatibility; scientific reasoning identifies plausible explanations.
$med_m05_l21_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  $med_m05_l21_s20_body$
The learner should:

1. formulate null and alternative hypotheses from an estimand;
2. derive a standardised test statistic;
3. identify its null reference distribution;
4. calculate one- and two-sided p-values;
5. explain the meaning of \(\alpha\);
6. demonstrate CI–test duality;
7. distinguish evidence from effect magnitude;
8. identify assumptions;
9. explain why repeated testing inflates error;
10. critique binary significance language.

Mastery requires interpreting the entire inferential procedure, not just computing \(p\).
$med_m05_l21_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21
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
  't methods are mean-estimation procedures',
  $med_m05_l22_s1_body$
The t family extends mean inference when population variances are unknown.

The generic structure is

\[
t=
\frac{
\text{estimated mean effect}-\text{null value}
}{
\text{estimated standard error}
}.
\]

The central inferential target is a population mean or mean difference.

![t-method decision map](/academic/medstat-ug-101/m05/t-test-decision-map.svg)

Choice among one-sample, paired, pooled two-sample and Welch procedures depends on design and variance assumptions.
$med_m05_l22_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  $med_m05_l22_s2_body$
The learner should know the sampling distribution of \(\bar X\), standard error, Student's t distribution and CI construction.

Ask:

- Is a treatment group compared with a fixed clinical target or another sampled group?
- Are groups independent?
- Are measurements paired?
- Is equal variance scientifically defensible?

Correct test selection begins with design, not software menus.
$med_m05_l22_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'one-sample',
  'theory',
  'One-sample t statistic',
  $med_m05_l22_s3_body$
For iid Normal observations with unknown variance,

\[
T=
\frac{\bar X-\mu_0}{S/\sqrt n}
\sim t_{n-1}
\]

under

\[
H_0:\mu=\mu_0.
\]

The numerator measures discrepancy from the null.

The denominator estimates the sampling SD of \(\bar X\).

Degrees of freedom are \(n-1\) because \(S^2\) is computed after estimating \(\bar X\).
$med_m05_l22_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'derivation-link',
  'theory',
  'Why the t pivot works',
  $med_m05_l22_s4_body$
For Normal data,

\[
Z=
\frac{\bar X-\mu}{\sigma/\sqrt n}
\sim N(0,1)
\]

and

\[
\frac{(n-1)S^2}{\sigma^2}
\sim \chi^2_{n-1}.
\]

Moreover, \(\bar X\) and \(S^2\) are independent.

Combining these results yields

\[
\frac{Z}
{\sqrt{U/(n-1)}}
\sim t_{n-1},
\]

where \(U\sim\chi^2_{n-1}\).

This is the mathematical origin of Student's t distribution.
$med_m05_l22_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'one-sample-worked',
  'worked_example',
  'Worked one-sample t test',
  $med_m05_l22_s5_body$
Suppose

\[
n=16,\quad
\bar x=52,\quad
s=8,\quad
H_0:\mu=48.
\]

Then

\[
SE=\frac8{4}=2,
\]

and

\[
t=\frac{52-48}{2}=2.
\]

With \(15\) degrees of freedom, the two-sided p-value is slightly above the Normal approximation because t has heavier tails.

The corresponding CI should be reported with the mean difference from 48.
$med_m05_l22_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'two-sample-target',
  'theory',
  'Independent two-sample estimand',
  $med_m05_l22_s6_body$
For two independent populations, the mean-difference estimand is

\[
\Delta=\mu_1-\mu_0.
\]

The estimator is

\[
\hat\Delta=\bar X_1-\bar X_0.
\]

Under independence,

\[
\operatorname{Var}(\hat\Delta)
=
\frac{\sigma_1^2}{n_1}
+
\frac{\sigma_0^2}{n_0}.
\]

The inferential question is therefore determined by how we estimate this variance.
$med_m05_l22_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'Welch two-sample t statistic',
  $med_m05_l22_s7_body$
Welch's test uses

\[
SE_W
=
\sqrt{
\frac{s_1^2}{n_1}
+
\frac{s_0^2}{n_0}
}.
\]

Then

\[
t_W
=
\frac{
(\bar X_1-\bar X_0)-\Delta_0
}{
SE_W
}.
\]

Welch–Satterthwaite degrees of freedom approximate the reference distribution.

Welch's method does not require equal population variances and is commonly a strong default for independent means.
$med_m05_l22_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'welch-df',
  'theory',
  'Welch–Satterthwaite degrees of freedom',
  $med_m05_l22_s8_body$
The approximate degrees of freedom are

\[
\nu=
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

The value need not be an integer.

The approximation reflects uncertainty from estimating two variances separately.

Software typically handles the calculation automatically, but learners should understand why the degrees of freedom differ from \(n_1+n_0-2\).
$med_m05_l22_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'pooled',
  'theory',
  'Pooled-variance t method',
  $med_m05_l22_s9_body$
If the two populations genuinely share a common variance,

\[
\sigma_1^2=\sigma_0^2=\sigma^2,
\]

we can estimate it by

\[
s_p^2
=
\frac{
(n_1-1)s_1^2+(n_0-1)s_0^2
}{
n_1+n_0-2
}.
\]

Then

\[
SE_p=
s_p\sqrt{\frac1{n_1}+\frac1{n_0}}.
\]

The reference distribution has

\[
n_1+n_0-2
\]

degrees of freedom.
$med_m05_l22_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'welch-vs-pooled',
  'application',
  'Welch versus pooled: practical choice',
  $med_m05_l22_s10_body$
The equal-variance assumption should not be made solely because a preliminary variance test is non-significant.

Such pretesting creates an unstable two-stage procedure.

Welch's method performs well even when variances are similar and protects against unequal variances, especially with unequal sample sizes.

Therefore many modern workflows use Welch by default unless a common-variance model is substantively justified.
$med_m05_l22_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'ci-duality',
  'theory',
  'Two-sample t CI and test duality',
  $med_m05_l22_s11_body$
A Welch 95% CI for

\[
\Delta=\mu_1-\mu_0
\]

has the form

\[
\hat\Delta
\pm
t_{0.025,\nu}SE_W.
\]

The two-sided 5% test of

\[
H_0:\Delta=0
\]

rejects if this interval excludes zero.

The interval communicates both direction and magnitude, whereas the p-value alone does not.
$med_m05_l22_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'effect-size',
  'application',
  'Mean difference and standardised effect sizes',
  $med_m05_l22_s12_body$
The raw mean difference preserves clinical units:

\[
\Delta=\mu_1-\mu_0.
\]

A standardised effect such as Cohen's \(d\) divides a mean difference by an SD estimate.

Standardisation can aid comparison across scales, but it removes the natural clinical unit.

Whenever possible, report interpretable original-scale effects alongside any standardised measure.
$med_m05_l22_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'Normality assumptions and robustness',
  $med_m05_l22_s13_body$
Exact small-sample t theory assumes Normal populations.

However, t methods can be reasonably robust to moderate non-Normality when sample sizes are not tiny and extreme observations are absent.

Heavy skewness, strong outliers or mixtures can make means and SEs unstable.

Graphical diagnostics and scientific knowledge should inform whether the mean is an appropriate estimand.
$med_m05_l22_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'application',
  'Outliers can dominate mean-based inference',
  $med_m05_l22_s14_body$
Because both \(\bar X\) and \(S\) are sensitive to extreme observations, one unusual value can alter:

- estimated effect;
- standard error;
- t statistic;
- p-value;
- CI.

Do not delete values merely to achieve significance.

Investigate data quality, biological plausibility and prespecified exclusion rules.
$med_m05_l22_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'unequal-n',
  'application',
  'Unequal group sizes and heteroscedasticity',
  $med_m05_l22_s15_body$
Unequal sample sizes are not inherently problematic.

But unequal variances combined with unequal group sizes can make pooled methods particularly unreliable.

Welch's method explicitly accounts for group-specific variances and is therefore better aligned with this situation.

The smallest group often contributes disproportionate uncertainty when its variance is large.
$med_m05_l22_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'R and Python t methods',
  $med_m05_l22_s16_body$
### R

```r
t.test(x, mu = 50)
t.test(y ~ group)                # Welch by default
t.test(y ~ group, var.equal=TRUE)
```

### Python

```python
from scipy.stats import ttest_1samp, ttest_ind

ttest_1samp(x, popmean=50)
ttest_ind(y1, y0, equal_var=False)
```

Always calculate or extract the corresponding effect estimate and CI.
$med_m05_l22_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'worked-two',
  'worked_example',
  'Worked Welch mean comparison',
  $med_m05_l22_s17_body$
Suppose

\[
\bar x_1=68,\quad s_1=9,\quad n_1=30,
\]

and

\[
\bar x_0=74,\quad s_0=15,\quad n_0=20.
\]

Then

\[
\hat\Delta=-6.
\]

The Welch SE is

\[
\sqrt{
\frac{81}{30}+\frac{225}{20}
}
\approx3.74.
\]

Thus

\[
t\approx -1.60.
\]

The interval is more informative than simply declaring the result significant or non-significant.
$med_m05_l22_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'Reading t-test results critically',
  $med_m05_l22_s18_body$
When a paper reports a t test, determine:

- exact estimand;
- independent or paired design;
- Welch or pooled variance;
- group sample sizes;
- presence of strong skew/outliers;
- effect estimate and CI;
- whether multiple outcomes were tested.

A sentence such as “groups did not differ, p=0.18” is incomplete without an estimate and uncertainty interval.
$med_m05_l22_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'Common t-method mistakes',
  $med_m05_l22_s19_body$
Frequent errors include:

- using an independent t test for paired data;
- choosing pooled variance automatically;
- interpreting non-significance as equality;
- thinking t tests require raw data to be perfectly Normal;
- reporting only p-values;
- removing outliers because they change significance;
- confusing SD with SE;
- assuming equal sample size implies equal variance.

Design and estimand determine the method.
$med_m05_l22_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  $med_m05_l22_s20_body$
The learner should:

1. derive the one-sample t statistic;
2. explain the Normal/chi-square construction behind t;
3. derive Welch SE;
4. compute Welch degrees of freedom;
5. derive pooled variance;
6. justify Welch versus pooled;
7. connect test and CI;
8. assess robustness to non-Normality;
9. calculate t methods in software;
10. interpret effect magnitude clinically.

Mastery means choosing the correct t procedure from the design.
$med_m05_l22_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22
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
  'Paired data contain dependence by design',
  $med_m05_l23_s1_body$
Paired observations arise when two measurements belong to the same statistical unit.

Examples include:

- baseline and follow-up in the same patient;
- left and right eye;
- matched case and control;
- before/after laboratory measurements.

The key feature is dependence.

![Paired and repeated-measures structure](/academic/medstat-ug-101/m05/paired-repeated-structure.svg)

Ignoring this dependence wastes information and can produce invalid standard errors.
$med_m05_l23_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  $med_m05_l23_s2_body$
Ask the learner whether the following are independent:

- blood pressure before and after treatment in the same patient;
- blood pressure from two unrelated patients;
- outcomes from siblings;
- repeated measurements from one ICU stay.

Then ask what quantity a paired analysis should reduce each pair to.

The intended answer is a within-unit contrast such as a difference.
$med_m05_l23_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'difference',
  'theory',
  'The paired difference variable',
  $med_m05_l23_s3_body$
Define

\[
D_i=Y_{i2}-Y_{i1}.
\]

The paired mean-effect estimand is

\[
\mu_D=E[D].
\]

The estimator is

\[
\bar D=\frac1n\sum_iD_i.
\]

Once differences are formed, a paired t test becomes a one-sample t test on \(D_1,\ldots,D_n\).
$med_m05_l23_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'Variance of a paired difference',
  $med_m05_l23_s4_body$
For two measurements \(Y_1\) and \(Y_2\),

\[
\operatorname{Var}(Y_2-Y_1)
=
\operatorname{Var}(Y_2)
+
\operatorname{Var}(Y_1)
-
2\operatorname{Cov}(Y_1,Y_2).
\]

If the covariance is positive, the variance of the difference can be substantially smaller than the sum of the marginal variances.

![How covariance changes paired precision](/academic/medstat-ug-101/m05/paired-covariance.svg)
$med_m05_l23_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'correlation',
  'theory',
  'Correlation and efficiency of pairing',
  $med_m05_l23_s5_body$
If

\[
\operatorname{Var}(Y_1)=\operatorname{Var}(Y_2)=\sigma^2
\]

and correlation is \(\rho\), then

\[
\operatorname{Var}(D)
=
2\sigma^2(1-\rho).
\]

As \(\rho\) increases, variance of the within-person difference decreases.

This is why paired designs can be efficient: each participant acts partly as their own control.
$med_m05_l23_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'paired-t',
  'theory',
  'Paired t statistic',
  $med_m05_l23_s6_body$
For \(n\) paired differences,

\[
T=
\frac{
\bar D-\mu_{D,0}
}{
S_D/\sqrt n
}
\sim t_{n-1}
\]

under the classical Normal-difference model.

The relevant distributional assumption concerns the **differences**, not necessarily the two raw measurement distributions separately.
$med_m05_l23_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'Worked paired example',
  $med_m05_l23_s7_body$
Suppose 12 patients have a mean change

\[
\bar d=-4.5
\]

mmHg with SD of differences

\[
s_D=6.
\]

Then

\[
SE=\frac6{\sqrt{12}}\approx1.73.
\]

Testing

\[
H_0:\mu_D=0
\]

gives

\[
t\approx -2.60.
\]

The effect estimate remains \(-4.5\) mmHg; the test statistic simply standardises it.
$med_m05_l23_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'independent-error',
  'application',
  'What happens if paired data are analysed as independent?',
  $med_m05_l23_s8_body$
An independent-groups analysis discards the covariance term.

When within-pair correlation is positive, this often inflates the estimated SE and reduces efficiency.

But depending on the structure, ignoring dependence can also produce anticonservative inference.

The correct analysis must reflect the actual sampling unit and dependency structure.
$med_m05_l23_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'change-score',
  'theory',
  'Change scores versus follow-up adjustment',
  $med_m05_l23_s9_body$
A paired t test on change scores estimates mean within-person change.

In randomised trials, an ANCOVA model adjusting follow-up for baseline often provides greater precision than comparing raw change scores, especially when baseline and follow-up are correlated.

These methods target related but not identical parameterisations.

The paired t test is therefore foundational, not universally optimal.
$med_m05_l23_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'matched',
  'application',
  'Matched-pair designs',
  $med_m05_l23_s10_body$
Matching creates pairs based on covariates such as age, sex or disease severity.

The analysis should preserve the matching structure.

For continuous outcomes, paired differences may be appropriate.

For binary matched outcomes, methods such as McNemar's test—not an ordinary independent chi-square test—are designed around discordant pairs.
$med_m05_l23_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'more-than-two',
  'theory',
  'More than two measurements per subject',
  $med_m05_l23_s11_body$
With three or more repeated measurements,

\[
Y_{i1},Y_{i2},Y_{i3},\ldots,
\]

there are multiple within-person correlations.

A single paired t test no longer captures the covariance structure.

Repeated-measures ANOVA, mixed-effects models or marginal models may be required depending on the estimand and assumptions.
$med_m05_l23_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'sphericity',
  'theory',
  'Sphericity in repeated-measures ANOVA',
  $med_m05_l23_s12_body$
Classical repeated-measures ANOVA can rely on a sphericity assumption concerning equality of variances of pairwise differences.

Violations can inflate Type I error if ignored.

Corrections such as Greenhouse–Geisser modify degrees of freedom.

Modern mixed models often provide more flexible covariance modelling and missing-data handling.
$med_m05_l23_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'mixed-model-preview',
  'application',
  'Mixed-model perspective',
  $med_m05_l23_s13_body$
A simple random-intercept model might be

\[
Y_{ij}
=
\beta_0+\beta_1 t_{ij}+b_i+\varepsilon_{ij},
\]

where

\[
b_i
\]

captures subject-specific deviation.

This induces within-person correlation.

Although full mixed-model theory belongs later, this structure shows why repeated observations cannot be treated as independent rows.
$med_m05_l23_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'missing-pairs',
  'application',
  'Missing data in paired studies',
  $med_m05_l23_s14_body$
A complete paired t test requires both measurements for each included pair.

If follow-up is missing, complete-pair analysis can change the target population and introduce bias when missingness is informative.

Do not simply delete incomplete pairs without describing missingness.

More advanced longitudinal models can use partially observed trajectories under explicit assumptions.
$med_m05_l23_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'plotting',
  'application',
  'Visualising paired data',
  $med_m05_l23_s15_body$
Useful displays include:

- paired line plots;
- difference plots;
- Bland–Altman plots for agreement;
- distribution of within-person change.

A simple before/after boxplot can hide the pairing.

Showing individual trajectories makes the dependency structure visible.
$med_m05_l23_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'agreement',
  'application',
  'Difference testing is not agreement analysis',
  $med_m05_l23_s16_body$
A non-significant paired t test does not establish that two measurement methods agree.

Agreement concerns the distribution of pairwise differences, often including bias and limits of agreement.

Two methods can have mean difference near zero while disagreeing substantially for individual patients.

Testing equality of means and assessing agreement are different problems.
$med_m05_l23_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'R and Python paired methods',
  $med_m05_l23_s17_body$
### R

```r
t.test(post, pre, paired = TRUE)
d <- post - pre
t.test(d, mu = 0)
```

### Python

```python
from scipy.stats import ttest_rel
ttest_rel(post, pre)
```

Always inspect the distribution of differences and report the mean difference with CI.
$med_m05_l23_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'Reading repeated-measures analyses',
  $med_m05_l23_s18_body$
When reviewing a longitudinal analysis, ask:

- what is the unit of analysis?
- how many measurements per subject?
- how is within-subject correlation handled?
- are missing follow-up data present?
- is time treated categorically or continuously?
- is the reported effect a change, follow-up contrast or trajectory difference?

Repeated-measures methods encode scientific questions through covariance and time structure.
$med_m05_l23_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'Paired-data misconceptions',
  $med_m05_l23_s19_body$
Common errors include:

- treating paired observations as independent;
- checking Normality separately in pre and post values instead of differences;
- assuming a paired t test handles more than two time points;
- concluding agreement from non-significant mean difference;
- ignoring incomplete pairs;
- confusing matching in design with adjustment in analysis;
- assuming positive correlation always removes all variability.

Pairing changes the variance structure, not the meaning of the outcome.
$med_m05_l23_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  $med_m05_l23_s20_body$
The learner should:

1. identify paired versus independent designs;
2. derive \(\operatorname{Var}(Y_2-Y_1)\);
3. explain the role of covariance;
4. construct a paired t statistic and CI;
5. visualise within-person change;
6. distinguish paired testing from agreement;
7. recognise limitations with more than two time points;
8. explain sphericity conceptually;
9. recognise missing-pair issues;
10. identify when mixed models are needed.

Mastery means respecting dependence in both mathematics and interpretation.
$med_m05_l23_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23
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
  'Categorical comparison starts with a contingency table',
  $med_m05_l24_s1_body$
When both exposure/group and outcome are categorical, their joint distribution is summarised by a contingency table.

For a 2×2 table,

\[
\begin{array}{c|cc}
&Y=1&Y=0\\ \hline
G=1&a&b\\
G=0&c&d
\end{array}
\]

the inferential question may concern independence, homogeneity or equality of proportions.

![Observed and expected counts](/academic/medstat-ug-101/m05/chi-square-observed-expected.svg)
$med_m05_l24_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  $med_m05_l24_s2_body$
The learner should calculate:

- row totals;
- column totals;
- grand total;
- row percentages;
- expected counts under independence.

Ask whether a 2×2 table comparing treatment and event can support both an effect-size estimate and a significance test.

The correct answer is yes: tests should not replace risk differences, risk ratios or odds ratios.
$med_m05_l24_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'independence',
  'theory',
  'Null hypothesis of independence',
  $med_m05_l24_s3_body$
For categorical variables \(A\) and \(B\), independence means

\[
P(A=i,B=j)
=
P(A=i)P(B=j).
\]

The chi-square test compares observed cell counts with counts expected under this independence structure.

The null is not “all cells are equal”.

Expected counts depend on the observed margins.
$med_m05_l24_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'expected',
  'theory',
  'Deriving expected counts',
  $med_m05_l24_s4_body$
For cell \((i,j)\),

\[
E_{ij}
=
\frac{
(\text{row }i\text{ total})
(\text{column }j\text{ total})
}{
n
}.
\]

This follows because under independence,

\[
P(A=i,B=j)
=
P(A=i)P(B=j).
\]

Multiplying estimated marginal probabilities by \(n\) yields the expected count.
$med_m05_l24_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'pearson',
  'theory',
  'Pearson chi-square statistic',
  $med_m05_l24_s5_body$
Pearson's statistic is

\[
X^2
=
\sum_{i,j}
\frac{
(O_{ij}-E_{ij})^2
}{
E_{ij}
}.
\]

Each cell contributes a squared discrepancy scaled by its expected count.

Large values indicate observed counts depart substantially from the independence model.
$med_m05_l24_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'df',
  'theory',
  'Degrees of freedom in an r×c table',
  $med_m05_l24_s6_body$
For an \(r\times c\) contingency table,

\[
df=(r-1)(c-1).
\]

The reason is that once row totals and column totals are fixed, only

\[
(r-1)(c-1)
\]

cell counts can vary freely.

For a 2×2 table,

\[
df=1.
\]
$med_m05_l24_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'asymptotic',
  'theory',
  'Why chi-square is an approximation',
  $med_m05_l24_s7_body$
The chi-square reference distribution is an asymptotic approximation.

It works well when expected counts are not too sparse.

When expected counts are very small, the discrete distribution of possible tables may differ materially from the continuous chi-square approximation.

This motivates exact methods such as Fisher's exact test.
$med_m05_l24_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'residuals',
  'theory',
  'Cell residuals identify where association occurs',
  $med_m05_l24_s8_body$
After a global chi-square test, cell residuals help diagnose which cells drive the departure.

A Pearson residual is

\[
r_{ij}
=
\frac{O_{ij}-E_{ij}}{\sqrt{E_{ij}}}.
\]

Large positive residuals indicate more observations than expected under independence; large negative residuals indicate fewer.

Residuals are exploratory and should be interpreted with multiplicity in mind.
$med_m05_l24_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'Worked 2×2 chi-square calculation',
  $med_m05_l24_s9_body$
Suppose:

\[
\begin{array}{c|cc|c}
&Event&No\ event&Total\\\hline
Treatment&20&80&100\\
Control&35&65&100\\\hline
Total&55&145&200
\end{array}
\]

The expected event count in each group under equal proportions is

\[
E=\frac{100\times55}{200}=27.5.
\]

The four cell contributions are summed as

\[
\frac{(O-E)^2}{E}.
\]

The test assesses whether the observed difference is too large for the null independence model.
$med_m05_l24_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'fisher',
  'theory',
  'Fisher''s exact test',
  $med_m05_l24_s10_body$
For a 2×2 table with fixed margins, Fisher's exact test uses the hypergeometric distribution.

Conditional on the margins, the probability of a particular table is determined by the count in one cell.

The test sums probabilities of tables at least as incompatible with the null as the observed table, according to the chosen exact-test definition.

This avoids relying on a large-sample chi-square approximation.
$med_m05_l24_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'hypergeom',
  'theory',
  'Hypergeometric foundation of Fisher''s test',
  $med_m05_l24_s11_body$
If margins are fixed, the probability of observing \(a\) in the top-left cell is

\[
P(A=a)
=
\frac{
\binom{m_1}{a}
\binom{m_2}{n_1-a}
}{
\binom{N}{n_1}
},
\]

with notation determined by the fixed row and column totals.

This exact discrete distribution is the engine behind Fisher's test.
$med_m05_l24_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'when-fisher',
  'application',
  'When to use Fisher rather than chi-square',
  $med_m05_l24_s12_body$
Fisher's exact test is particularly useful when:

- sample size is small;
- expected counts are sparse;
- one or more cells are near zero.

For larger tables, exact methods can become computationally intensive.

The choice should reflect table sparsity and design rather than a rigid sample-size cutoff.
$med_m05_l24_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'effect-size',
  'application',
  'Tests do not replace categorical effect sizes',
  $med_m05_l24_s13_body$
For a 2×2 table, useful effect measures include:

\[
RD=p_1-p_0,
\]

\[
RR=\frac{p_1}{p_0},
\]

and

\[
OR=\frac{p_1/(1-p_1)}{p_0/(1-p_0)}.
\]

A chi-square or Fisher p-value says nothing about the magnitude of these effects.

Report effect estimates and intervals alongside tests.
$med_m05_l24_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'yates',
  'theory',
  'Continuity correction in 2×2 chi-square testing',
  $med_m05_l24_s14_body$
Yates' continuity correction reduces the discrepancy term in a 2×2 chi-square test to compensate for approximating a discrete distribution with a continuous one.

It often makes the test more conservative.

Modern practice frequently prefers uncorrected chi-square when large-sample conditions hold or Fisher exact methods when counts are sparse.

Software defaults should therefore be checked.
$med_m05_l24_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'mcnemar',
  'application',
  'Paired binary data require McNemar''s test',
  $med_m05_l24_s15_body$
For paired binary outcomes, ordinary chi-square independence testing is inappropriate because the observations are dependent.

McNemar's test focuses on discordant pairs.

If \(b\) subjects change from 0 to 1 and \(c\) change from 1 to 0, the null concerns symmetry between these discordant counts.

This connects categorical testing to the paired-data principles from Lesson 23.
$med_m05_l24_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'multicategory',
  'application',
  'Larger contingency tables',
  $med_m05_l24_s16_body$
An \(r\times c\) chi-square test assesses global association across all categories.

A significant global result does not identify which specific categories differ.

Post-hoc cell comparisons or contrasts require additional analysis and multiplicity control.

Ordered categories may also justify trend tests that use the ordering rather than treating categories as purely nominal.
$med_m05_l24_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'R and Python categorical tests',
  $med_m05_l24_s17_body$
### R

```r
tab <- table(group, outcome)
chisq.test(tab, correct = FALSE)
fisher.test(tab)
```

### Python

```python
from scipy.stats import chi2_contingency, fisher_exact

chi2_contingency(tab, correction=False)
fisher_exact(tab)
```

Always inspect observed and expected counts before interpreting the result.
$med_m05_l24_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'Reading categorical comparisons in papers',
  $med_m05_l24_s18_body$
Check whether the paper reports:

- raw counts and denominators;
- effect size;
- CI;
- chi-square or Fisher test;
- handling of sparse cells;
- whether data are paired;
- multiplicity across outcomes or categories.

A table with percentages but no denominators can hide the reliability of the comparison.
$med_m05_l24_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'Categorical-testing misconceptions',
  $med_m05_l24_s19_body$
Common errors include:

- thinking chi-square tests differences in means;
- interpreting expected counts as predicted future observations;
- using ordinary chi-square for paired binary data;
- assuming Fisher's test is only for tiny total \(n\);
- reporting p-values without effect sizes;
- treating a global multi-category p-value as identifying specific cells;
- forgetting that sparse expected counts weaken asymptotic approximations.

The table structure determines the valid test.
$med_m05_l24_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  $med_m05_l24_s20_body$
The learner should:

1. derive expected counts under independence;
2. calculate Pearson's \(X^2\);
3. derive degrees of freedom;
4. inspect residuals;
5. explain asymptotic limitations;
6. describe Fisher's hypergeometric logic;
7. select chi-square versus Fisher;
8. recognise paired binary data and McNemar;
9. report categorical effect sizes;
10. interpret larger contingency tables cautiously.

Mastery means integrating count structure, effect estimation and testing.
$med_m05_l24_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24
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
  'Rank methods use order rather than raw magnitude',
  $med_m05_l25_s1_body$
Rank-based methods replace raw observations by their relative ordering.

This reduces sensitivity to extreme magnitudes and can be useful when parametric mean models are inappropriate.

But “non-parametric” does not mean “assumption-free”.

![Rank-based method selection](/academic/medstat-ug-101/m05/rank-methods-map.svg)

The scientific interpretation depends on the exact method and distributional assumptions.
$med_m05_l25_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  $med_m05_l25_s2_body$
Ask the learner to rank

\[
2,\ 4,\ 4,\ 9,\ 15.
\]

The tied values receive average ranks.

Then ask which information is lost after replacing raw observations with ranks.

The answer should note that exact numerical distances are discarded while order is preserved.
$med_m05_l25_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'why-ranks',
  'theory',
  'Why rank transformations change robustness',
  $med_m05_l25_s3_body$
A value of 1000 is much farther from 10 than 20 is, but if both are the largest observation they may receive similar rank influence.

This limits the impact of extreme magnitude.

Rank methods can therefore be more robust to heavy tails and outliers.

However, they target different aspects of distributions than ordinary mean tests.
$med_m05_l25_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'sign-test',
  'theory',
  'The sign test',
  $med_m05_l25_s4_body$
For paired differences \(D_i\), the sign test uses only whether

\[
D_i>0
\]

or

\[
D_i<0.
\]

Under a null of median difference zero and continuous differences,

\[
P(D_i>0)=0.5.
\]

The number of positive signs follows a Binomial distribution under the null.

The sign test is robust but discards magnitude information.
$med_m05_l25_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'wilcoxon-signed',
  'theory',
  'Wilcoxon signed-rank test',
  $med_m05_l25_s5_body$
The signed-rank test uses both:

- sign of each nonzero difference;
- rank of its absolute magnitude.

Steps:

1. compute \(D_i\);
2. discard zero differences according to the chosen convention;
3. rank \(|D_i|\);
4. attach signs;
5. sum signed or positive ranks.

Its usual interpretation relies on symmetry of the difference distribution.
$med_m05_l25_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'signed-rank-null',
  'theory',
  'What signed-rank inference targets',
  $med_m05_l25_s6_body$
Under a symmetric location-shift model, the signed-rank test can be interpreted as testing whether the distribution of paired differences is centred at zero.

It is often described as a test of median difference zero, but that shorthand requires conditions.

Without symmetry, interpretation is more complex.

This is why rank tests should not be taught as automatic median tests.
$med_m05_l25_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'mann-whitney',
  'theory',
  'Mann–Whitney / Wilcoxon rank-sum test',
  $med_m05_l25_s7_body$
For two independent groups, pool observations and assign ranks.

The rank-sum statistic compares how large ranks tend to be in one group relative to the other.

The Mann–Whitney statistic can also be expressed through pairwise comparisons.

One interpretation involves

\[
P(X_1>X_0)
+
\frac12P(X_1=X_0).
\]
$med_m05_l25_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'probability-superiority',
  'theory',
  'Probability-of-superiority interpretation',
  $med_m05_l25_s8_body$
For continuous outcomes without ties,

\[
P(X_1>X_0)
\]

is the probability that a randomly selected observation from group 1 exceeds one from group 0.

The Mann–Whitney statistic is closely connected to this quantity.

This interpretation can be more informative than saying the method “tests medians”.
$med_m05_l25_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'location-shift',
  'theory',
  'When Mann–Whitney becomes a location-shift test',
  $med_m05_l25_s9_body$
If the two distributions have the same shape and differ only by a location shift, rank-sum inference can be interpreted as evidence about that location difference.

If shapes differ, a significant test can reflect:

- location;
- spread;
- skewness;
- other distributional differences.

Therefore the observed distributions should be visualised.
$med_m05_l25_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'ties',
  'theory',
  'Ties and discrete data',
  $med_m05_l25_s10_body$
Rank procedures require conventions for tied observations.

Ties affect the null distribution and variance calculations.

Modern software applies tie corrections, but many textbook formulas assume no ties.

For heavily discrete outcomes with many ties, a method designed for the outcome scale may be preferable.
$med_m05_l25_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'worked-paired',
  'worked_example',
  'Worked signed-rank logic',
  $med_m05_l25_s11_body$
Suppose paired differences are

\[
-1,\ 2,\ 3,\ -4,\ 6.
\]

Absolute differences are

\[
1,2,3,4,6,
\]

with ranks \(1,2,3,4,5\).

Attaching signs gives signed ranks

\[
-1,\ 2,\ 3,\ -4,\ 5.
\]

The positive-rank sum is

\[
2+3+5=10.
\]

The reference distribution is generated under the null symmetry/sign structure.
$med_m05_l25_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'worked-independent',
  'worked_example',
  'Worked rank-sum logic',
  $med_m05_l25_s12_body$
Suppose group A values are

\[
2,3,7
\]

and group B values are

\[
1,5,8.
\]

Pooling gives ranks:

\[
1(B),2(A),3(A),5(B),7(A),8(B)
\]

corresponding to rank positions 1 through 6.

The sum of ranks for A quantifies whether A observations tend to lie higher in the pooled ordering.
$med_m05_l25_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'Efficiency relative to t methods',
  $med_m05_l25_s13_body$
Under exact Normality, t methods are highly efficient for mean differences.

Rank methods may sacrifice some efficiency under that ideal model.

Under heavy tails or outliers, rank methods can outperform mean-based procedures because they are less sensitive to extreme magnitude.

Method choice should therefore reflect the estimand and plausible distribution.
$med_m05_l25_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'median-myth',
  'application',
  'Why rank tests are not automatically median tests',
  $med_m05_l25_s14_body$
A common shortcut is:

> non-Normal data → Mann–Whitney → compare medians.

This can be wrong.

Mann–Whitney compares rank/distributional ordering. A pure median interpretation requires additional assumptions, such as similarly shaped distributions.

If medians are the actual estimand, directly estimate and interval the median difference or another robust target where appropriate.
$med_m05_l25_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'transformation-vs-rank',
  'application',
  'Transformation or rank method?',
  $med_m05_l25_s15_body$
For positive right-skewed data, options include:

- log transformation followed by mean-based modelling;
- rank-based inference;
- a distribution-specific model;
- robust estimators.

These target different quantities.

Choosing a rank test solely because a Normality test is significant can disconnect the analysis from the scientific estimand.
$med_m05_l25_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'R and Python rank methods',
  $med_m05_l25_s16_body$
### R

```r
wilcox.test(post, pre, paired = TRUE)
wilcox.test(y ~ group)
binom.test(sum(d > 0), sum(d != 0), .5)
```

### Python

```python
from scipy.stats import wilcoxon, mannwhitneyu, binomtest

wilcoxon(post, pre)
mannwhitneyu(y1, y0, alternative="two-sided")
```

Check software conventions for zero differences, ties and exact versus asymptotic p-values.
$med_m05_l25_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'effect-size',
  'application',
  'Effect sizes for rank methods',
  $med_m05_l25_s17_body$
Possible summaries include:

- Hodges–Lehmann location-shift estimator under suitable assumptions;
- rank-biserial correlation;
- probability of superiority;
- median and IQR descriptions.

A rank-test p-value alone is insufficient.

The effect measure should match the scientific question.
$med_m05_l25_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'Reading non-parametric analyses',
  $med_m05_l25_s18_body$
When a paper says “non-parametric tests were used because data were non-Normal”, ask:

- What estimand is implied?
- Was shape inspected or only a Normality-test p-value?
- Are groups independent or paired?
- Are there many ties?
- Is the method being interpreted as a median comparison without justification?
- Is an effect estimate reported?

“Non-parametric” should not be a substitute for statistical reasoning.
$med_m05_l25_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'Rank-method misconceptions',
  $med_m05_l25_s19_body$
Common errors include:

- believing non-parametric means assumption-free;
- equating Mann–Whitney with a median test automatically;
- ignoring ties;
- using signed-rank when paired differences are strongly asymmetric;
- choosing a rank test solely because Shapiro–Wilk is significant;
- reporting only p-values;
- assuming ranks preserve original-scale effect magnitude.

Rank methods change the inferential target and information used.
$med_m05_l25_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  $med_m05_l25_s20_body$
The learner should:

1. explain what ranks preserve and discard;
2. derive sign-test Binomial logic;
3. construct signed ranks;
4. describe Mann–Whitney pairwise interpretation;
5. distinguish location-shift from general distributional alternatives;
6. explain assumptions involving symmetry and shape;
7. handle ties conceptually;
8. compare rank and t methods;
9. report effect sizes;
10. reject the myth that rank tests are automatic median tests.

Mastery means choosing rank methods for a scientific reason.
$med_m05_l25_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25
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
  'Testing strategy must be planned before results exist',
  $med_m05_l26_s1_body$
A statistical testing strategy determines:

- which hypotheses are primary;
- how Type I error is controlled;
- desired power;
- clinically meaningful effect size;
- sample size;
- multiplicity handling;
- stopping rules;
- interpretation hierarchy.

Without this plan, a collection of p-values can become an uncontrolled search for significance.

![Type I error, Type II error and power](/academic/medstat-ug-101/m05/power-error-curves.svg)
$med_m05_l26_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  $med_m05_l26_s2_body$
Ask the learner to define:

\[
\alpha,\qquad \beta,\qquad 1-\beta.
\]

Then present a trial where the null is false but the study fails to reject it.

Which error occurred?

The intended answer is a Type II error, with probability \(\beta\) at that particular alternative.
$med_m05_l26_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'type1',
  'theory',
  'Type I error',
  $med_m05_l26_s3_body$
A Type I error occurs when we reject \(H_0\) even though the null model is true.

The test is designed so that

\[
P(\text{reject }H_0\mid H_0\text{ true})=\alpha.
\]

Typical values include

\[
\alpha=0.05.
\]

This is a long-run operating characteristic of the testing procedure.
$med_m05_l26_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'type2',
  'theory',
  'Type II error',
  $med_m05_l26_s4_body$
A Type II error occurs when the test fails to reject \(H_0\) even though a specified alternative is true.

Its probability is

\[
\beta(\theta)
=
P_\theta(\text{fail to reject }H_0).
\]

Unlike \(\alpha\), \(\beta\) depends on the true alternative parameter value.

There is therefore no single universal Type II error probability without specifying an effect.
$med_m05_l26_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'power',
  'theory',
  'Power function',
  $med_m05_l26_s5_body$
Power is

\[
1-\beta(\theta)
=
P_\theta(\text{reject }H_0).
\]

It varies across possible true effects.

At the null boundary, rejection probability equals approximately \(\alpha\).

As the true effect moves farther from the null, power generally increases.

A power curve shows this relationship across alternatives.
$med_m05_l26_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'drivers',
  'theory',
  'What determines power?',
  $med_m05_l26_s6_body$
Power increases with:

- larger true effect;
- larger sample size;
- lower variability;
- higher \(\alpha\);
- more efficient design;
- stronger within-pair correlation in paired designs.

Power decreases when effects are small, noise is large or multiplicity requires stricter thresholds.

These relationships follow from the non-null distribution of the test statistic.
$med_m05_l26_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'sample-size-mean',
  'theory',
  'Approximate sample-size formula for a mean',
  $med_m05_l26_s7_body$
For a simple two-sided z-based one-sample mean test targeting difference \(\delta\),

\[
n
\approx
\left(
\frac{
(z_{1-\alpha/2}+z_{1-\beta})\sigma
}{
\delta
}
\right)^2.
\]

This reveals the key scaling:

\[
n\propto \sigma^2,
\qquad
n\propto \frac1{\delta^2}.
\]

Halving the detectable effect approximately quadruples required sample size.
$med_m05_l26_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'clinical-effect',
  'application',
  'Power should be based on a meaningful effect',
  $med_m05_l26_s8_body$
Power calculations should not ask merely:

> What effect can we detect?

They should ask:

> What effect is scientifically or clinically important enough that the study should reliably detect it?

This minimum important difference may come from prior evidence, patient relevance, policy thresholds or clinical judgement.

Powering for an implausibly large effect can create an underpowered study for realistic effects.
$med_m05_l26_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'observed-power',
  'misconception',
  'Why post-hoc observed power is usually unhelpful',
  $med_m05_l26_s9_body$
After a study is complete, “observed power” calculated by plugging the observed effect into the power formula is largely a transformation of the p-value.

A non-significant result will mechanically produce low observed power.

The confidence interval already communicates the range of effects compatible with the data.

Post-hoc power should not replace interval-based uncertainty interpretation.
$med_m05_l26_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'multiple-tests',
  'theory',
  'Multiplicity and family-wise error',
  $med_m05_l26_s10_body$
If \(m\) independent null hypotheses are each tested at level \(\alpha\), the probability of at least one false positive is

\[
1-(1-\alpha)^m.
\]

For

\[
m=20,\qquad \alpha=0.05,
\]

this is about

\[
1-0.95^{20}\approx0.642.
\]

Thus many unadjusted tests can produce false discoveries even when every null is true.
$med_m05_l26_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'bonferroni',
  'theory',
  'Bonferroni control',
  $med_m05_l26_s11_body$
Bonferroni controls family-wise error by testing each hypothesis at

\[
\frac{\alpha}{m}.
\]

Equivalently, multiply each raw p-value by \(m\) and cap at 1.

The method is simple and valid under arbitrary dependence, but can be conservative.

It is most appropriate when strong control of any false positive is important.
$med_m05_l26_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'holm',
  'theory',
  'Holm step-down procedure',
  $med_m05_l26_s12_body$
Holm's method orders p-values

\[
p_{(1)}\le\cdots\le p_{(m)}
\]

and compares them sequentially with

\[
\frac{\alpha}{m},
\frac{\alpha}{m-1},
\ldots.
\]

It controls family-wise error and is uniformly at least as powerful as simple Bonferroni.

Sequential procedures exploit the ordering of evidence.
$med_m05_l26_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'fdr',
  'theory',
  'False discovery rate',
  $med_m05_l26_s13_body$
False discovery rate controls the expected proportion of false discoveries among rejected hypotheses.

The Benjamini–Hochberg procedure is widely used when many hypotheses are tested, such as genomics.

FDR control answers a different question from FWER control.

Confirmatory clinical trials often prioritise FWER, while exploratory high-dimensional science may prioritise FDR.
$med_m05_l26_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'bh',
  'theory',
  'Benjamini–Hochberg logic',
  $med_m05_l26_s14_body$
Order p-values:

\[
p_{(1)}\le\cdots\le p_{(m)}.
\]

Find the largest \(k\) satisfying

\[
p_{(k)}
\le
\frac{k}{m}q,
\]

where \(q\) is the target FDR level.

Reject hypotheses up to \(k\).

The threshold becomes less stringent for larger ranks, reflecting a different error-control objective than Bonferroni.
$med_m05_l26_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'hierarchy',
  'application',
  'Primary, secondary and exploratory hypotheses',
  $med_m05_l26_s15_body$
A study should distinguish:

- primary hypotheses;
- key secondary hypotheses;
- exploratory analyses.

Primary hypotheses typically receive strongest Type I error protection.

Hierarchical testing can preserve error control by testing secondary outcomes only after earlier hypotheses succeed.

This structure should be prespecified rather than invented after seeing results.
$med_m05_l26_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'subgroups',
  'application',
  'Subgroup testing and interaction',
  $med_m05_l26_s16_body$
Testing treatment effects separately within many subgroups can generate false positives and misleading narratives.

A better inferential question is often whether treatment effects differ between subgroups, assessed through an interaction test.

A significant effect in one subgroup and non-significant effect in another does **not** prove the subgroups differ.

Difference in significance is not significance of difference.
$med_m05_l26_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'interim',
  'theory',
  'Interim analyses and alpha spending',
  $med_m05_l26_s17_body$
Repeated interim analyses inflate Type I error if each uses the full nominal \(\alpha\).

Group-sequential methods allocate error across looks using boundaries such as O'Brien–Fleming or Pocock-style approaches.

The principle is that the entire stopping rule must be incorporated into the null operating characteristics.

Stopping early for apparent benefit without adjustment invalidates ordinary p-values.
$med_m05_l26_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'power-vs-precision',
  'application',
  'Power planning versus precision planning',
  $med_m05_l26_s18_body$
Some studies are better designed around desired confidence-interval width than around hypothesis-test power.

Precision planning asks for an \(n\) that makes the margin of error sufficiently small.

This can be more natural for prevalence estimation, feasibility studies and descriptive objectives.

Power and precision are related but not identical design goals.
$med_m05_l26_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'Reading multiplicity and power statements',
  $med_m05_l26_s19_body$
When reviewing a study, ask:

- what effect size powered the study?
- what variance/event-rate assumptions were used?
- which hypothesis was primary?
- how many outcomes/subgroups were tested?
- was multiplicity controlled?
- were interim looks planned?
- were analyses changed after seeing data?

Statistical validity depends on the full testing strategy, not individual p-values in isolation.
$med_m05_l26_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  'M05 integrated mastery',
  $med_m05_l26_s20_body$
To complete M05, the learner should be able to:

1. define Type I and Type II errors;
2. derive power conceptually from non-null test-statistic distributions;
3. identify factors controlling power;
4. use a sample-size formula and explain its scaling;
5. reject post-hoc observed-power reasoning;
6. calculate multiplicity inflation;
7. compare Bonferroni, Holm and FDR control;
8. distinguish subgroup effects from interaction;
9. explain interim-analysis error inflation;
10. design a coherent confirmatory testing hierarchy;
11. connect tests to CIs and effect sizes;
12. interpret statistical evidence without binary significance thinking.

Mastery means understanding the operating characteristics of the entire inferential strategy.
$med_m05_l26_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26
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
  and m.module_key='M05'
  and l.lesson_number between 21 and 26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L21 · Teaching progression',
  $med_m05_l21_ti1_body$
Teach Statistical Hypotheses, Test Statistics & P-values from scientific question and estimand through null model, sampling distribution, calculation, effect-size interpretation and assumption critique. Never begin with a software button or p-value threshold.
$med_m05_l21_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L21 · Intuitive explanation',
  $med_m05_l21_ti2_body$
Give an intuitive biomedical explanation using repeated samples, counterfactual null worlds or reordered labels before introducing formal notation. The learner should be able to explain the method without symbols first.
$med_m05_l21_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L21 · Formal mathematical explanation',
  $med_m05_l21_ti3_body$
Then require the full formal statement: parameter, hypotheses, test statistic, null reference distribution, rejection region or p-value, and relationship to the corresponding confidence interval where applicable.
$med_m05_l21_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M05 · L21 · Misconception diagnostic',
  $med_m05_l21_ti4_body$
Diagnose confusion among evidence, effect size, clinical importance, Type I error, Type II error, confidence level and probability that a hypothesis is true. Require the learner to state which quantity each number actually represents.
$med_m05_l21_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L21 · Conceptual diagnostic',
  $med_m05_l21_ti5_body$
Present a design vignette and ask the learner to select the method before seeing outcomes. They must identify independence, pairing, outcome scale, estimand and multiplicity structure.
$med_m05_l21_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L21 · Derivation diagnostic',
  $med_m05_l21_ti6_body$
Require at least one derivation central to Statistical Hypotheses, Test Statistics & P-values. The learner must justify every variance term, degree of freedom or reference-distribution choice rather than memorising the final statistic.
$med_m05_l21_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L21 · Interpretation diagnostic',
  $med_m05_l21_ti7_body$
Give a published-style result and ask for a precise interpretation of the estimate, CI and p-value. The learner must also state at least one clinically important effect still compatible with the interval.
$med_m05_l21_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M05 · L21 · Intervention strategy',
  $med_m05_l21_ti8_body$
If the learner is stuck, return to a tiny artificial dataset and reconstruct the statistic manually. Restore the full biomedical setting only after the null model and denominator/variance structure are clear.
$med_m05_l21_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M05 · L21 · Socratic sequence',
  $med_m05_l21_ti9_body$
Ask sequentially: What is the target? What would the data look like under H0? What is random? What statistic measures departure? What is its reference distribution? What assumption is doing the most work?
$med_m05_l21_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L21 · Computation diagnostic',
  $med_m05_l21_ti10_body$
Require an R/Python calculation plus a hand calculation or simulation check. The learner must predict the direction and approximate magnitude before running software.
$med_m05_l21_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L21 · Visual teaching protocol',
  $med_m05_l21_ti11_body$
Use the linked M05 visual as a map of the inferential geometry. Hide the visual and ask the learner to reproduce null values, tails, covariance paths, expected counts or power relationships from memory.
$med_m05_l21_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L21 · Workshop protocol',
  $med_m05_l21_ti12_body$
Workshop protocol: study design → estimand → hypotheses → effect estimate → SE/reference distribution → p-value/CI → assumptions → clinical interpretation → alternative method → reporting sentence.
$med_m05_l21_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L21 · Research-paper critique protocol',
  $med_m05_l21_ti13_body$
Research-paper critique: identify whether the method matches the design, whether p-values are accompanied by effects and intervals, whether multiplicity was addressed, whether subgroup claims use interactions, and whether language overstates evidence.
$med_m05_l21_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M05 · L21 · Mastery criterion',
  $med_m05_l21_ti14_body$
Mastery requires correct method selection, mathematical derivation, computation, effect-size interpretation, CI/test linkage, assumption critique, multiplicity awareness and rejection of binary significance thinking.
$med_m05_l21_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=21;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L22 · Teaching progression',
  $med_m05_l22_ti1_body$
Teach One-Sample & Two-Sample t Methods from scientific question and estimand through null model, sampling distribution, calculation, effect-size interpretation and assumption critique. Never begin with a software button or p-value threshold.
$med_m05_l22_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L22 · Intuitive explanation',
  $med_m05_l22_ti2_body$
Give an intuitive biomedical explanation using repeated samples, counterfactual null worlds or reordered labels before introducing formal notation. The learner should be able to explain the method without symbols first.
$med_m05_l22_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L22 · Formal mathematical explanation',
  $med_m05_l22_ti3_body$
Then require the full formal statement: parameter, hypotheses, test statistic, null reference distribution, rejection region or p-value, and relationship to the corresponding confidence interval where applicable.
$med_m05_l22_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M05 · L22 · Misconception diagnostic',
  $med_m05_l22_ti4_body$
Diagnose confusion among evidence, effect size, clinical importance, Type I error, Type II error, confidence level and probability that a hypothesis is true. Require the learner to state which quantity each number actually represents.
$med_m05_l22_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L22 · Conceptual diagnostic',
  $med_m05_l22_ti5_body$
Present a design vignette and ask the learner to select the method before seeing outcomes. They must identify independence, pairing, outcome scale, estimand and multiplicity structure.
$med_m05_l22_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L22 · Derivation diagnostic',
  $med_m05_l22_ti6_body$
Require at least one derivation central to One-Sample & Two-Sample t Methods. The learner must justify every variance term, degree of freedom or reference-distribution choice rather than memorising the final statistic.
$med_m05_l22_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L22 · Interpretation diagnostic',
  $med_m05_l22_ti7_body$
Give a published-style result and ask for a precise interpretation of the estimate, CI and p-value. The learner must also state at least one clinically important effect still compatible with the interval.
$med_m05_l22_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M05 · L22 · Intervention strategy',
  $med_m05_l22_ti8_body$
If the learner is stuck, return to a tiny artificial dataset and reconstruct the statistic manually. Restore the full biomedical setting only after the null model and denominator/variance structure are clear.
$med_m05_l22_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M05 · L22 · Socratic sequence',
  $med_m05_l22_ti9_body$
Ask sequentially: What is the target? What would the data look like under H0? What is random? What statistic measures departure? What is its reference distribution? What assumption is doing the most work?
$med_m05_l22_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L22 · Computation diagnostic',
  $med_m05_l22_ti10_body$
Require an R/Python calculation plus a hand calculation or simulation check. The learner must predict the direction and approximate magnitude before running software.
$med_m05_l22_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L22 · Visual teaching protocol',
  $med_m05_l22_ti11_body$
Use the linked M05 visual as a map of the inferential geometry. Hide the visual and ask the learner to reproduce null values, tails, covariance paths, expected counts or power relationships from memory.
$med_m05_l22_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L22 · Workshop protocol',
  $med_m05_l22_ti12_body$
Workshop protocol: study design → estimand → hypotheses → effect estimate → SE/reference distribution → p-value/CI → assumptions → clinical interpretation → alternative method → reporting sentence.
$med_m05_l22_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L22 · Research-paper critique protocol',
  $med_m05_l22_ti13_body$
Research-paper critique: identify whether the method matches the design, whether p-values are accompanied by effects and intervals, whether multiplicity was addressed, whether subgroup claims use interactions, and whether language overstates evidence.
$med_m05_l22_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M05 · L22 · Mastery criterion',
  $med_m05_l22_ti14_body$
Mastery requires correct method selection, mathematical derivation, computation, effect-size interpretation, CI/test linkage, assumption critique, multiplicity awareness and rejection of binary significance thinking.
$med_m05_l22_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=22;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L23 · Teaching progression',
  $med_m05_l23_ti1_body$
Teach Paired Data & Repeated Measurements from scientific question and estimand through null model, sampling distribution, calculation, effect-size interpretation and assumption critique. Never begin with a software button or p-value threshold.
$med_m05_l23_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L23 · Intuitive explanation',
  $med_m05_l23_ti2_body$
Give an intuitive biomedical explanation using repeated samples, counterfactual null worlds or reordered labels before introducing formal notation. The learner should be able to explain the method without symbols first.
$med_m05_l23_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L23 · Formal mathematical explanation',
  $med_m05_l23_ti3_body$
Then require the full formal statement: parameter, hypotheses, test statistic, null reference distribution, rejection region or p-value, and relationship to the corresponding confidence interval where applicable.
$med_m05_l23_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M05 · L23 · Misconception diagnostic',
  $med_m05_l23_ti4_body$
Diagnose confusion among evidence, effect size, clinical importance, Type I error, Type II error, confidence level and probability that a hypothesis is true. Require the learner to state which quantity each number actually represents.
$med_m05_l23_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L23 · Conceptual diagnostic',
  $med_m05_l23_ti5_body$
Present a design vignette and ask the learner to select the method before seeing outcomes. They must identify independence, pairing, outcome scale, estimand and multiplicity structure.
$med_m05_l23_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L23 · Derivation diagnostic',
  $med_m05_l23_ti6_body$
Require at least one derivation central to Paired Data & Repeated Measurements. The learner must justify every variance term, degree of freedom or reference-distribution choice rather than memorising the final statistic.
$med_m05_l23_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L23 · Interpretation diagnostic',
  $med_m05_l23_ti7_body$
Give a published-style result and ask for a precise interpretation of the estimate, CI and p-value. The learner must also state at least one clinically important effect still compatible with the interval.
$med_m05_l23_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M05 · L23 · Intervention strategy',
  $med_m05_l23_ti8_body$
If the learner is stuck, return to a tiny artificial dataset and reconstruct the statistic manually. Restore the full biomedical setting only after the null model and denominator/variance structure are clear.
$med_m05_l23_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M05 · L23 · Socratic sequence',
  $med_m05_l23_ti9_body$
Ask sequentially: What is the target? What would the data look like under H0? What is random? What statistic measures departure? What is its reference distribution? What assumption is doing the most work?
$med_m05_l23_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L23 · Computation diagnostic',
  $med_m05_l23_ti10_body$
Require an R/Python calculation plus a hand calculation or simulation check. The learner must predict the direction and approximate magnitude before running software.
$med_m05_l23_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L23 · Visual teaching protocol',
  $med_m05_l23_ti11_body$
Use the linked M05 visual as a map of the inferential geometry. Hide the visual and ask the learner to reproduce null values, tails, covariance paths, expected counts or power relationships from memory.
$med_m05_l23_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L23 · Workshop protocol',
  $med_m05_l23_ti12_body$
Workshop protocol: study design → estimand → hypotheses → effect estimate → SE/reference distribution → p-value/CI → assumptions → clinical interpretation → alternative method → reporting sentence.
$med_m05_l23_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L23 · Research-paper critique protocol',
  $med_m05_l23_ti13_body$
Research-paper critique: identify whether the method matches the design, whether p-values are accompanied by effects and intervals, whether multiplicity was addressed, whether subgroup claims use interactions, and whether language overstates evidence.
$med_m05_l23_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M05 · L23 · Mastery criterion',
  $med_m05_l23_ti14_body$
Mastery requires correct method selection, mathematical derivation, computation, effect-size interpretation, CI/test linkage, assumption critique, multiplicity awareness and rejection of binary significance thinking.
$med_m05_l23_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=23;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L24 · Teaching progression',
  $med_m05_l24_ti1_body$
Teach Categorical Comparisons: Chi-Square & Fisher’s Exact Tests from scientific question and estimand through null model, sampling distribution, calculation, effect-size interpretation and assumption critique. Never begin with a software button or p-value threshold.
$med_m05_l24_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L24 · Intuitive explanation',
  $med_m05_l24_ti2_body$
Give an intuitive biomedical explanation using repeated samples, counterfactual null worlds or reordered labels before introducing formal notation. The learner should be able to explain the method without symbols first.
$med_m05_l24_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L24 · Formal mathematical explanation',
  $med_m05_l24_ti3_body$
Then require the full formal statement: parameter, hypotheses, test statistic, null reference distribution, rejection region or p-value, and relationship to the corresponding confidence interval where applicable.
$med_m05_l24_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M05 · L24 · Misconception diagnostic',
  $med_m05_l24_ti4_body$
Diagnose confusion among evidence, effect size, clinical importance, Type I error, Type II error, confidence level and probability that a hypothesis is true. Require the learner to state which quantity each number actually represents.
$med_m05_l24_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L24 · Conceptual diagnostic',
  $med_m05_l24_ti5_body$
Present a design vignette and ask the learner to select the method before seeing outcomes. They must identify independence, pairing, outcome scale, estimand and multiplicity structure.
$med_m05_l24_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L24 · Derivation diagnostic',
  $med_m05_l24_ti6_body$
Require at least one derivation central to Categorical Comparisons: Chi-Square & Fisher’s Exact Tests. The learner must justify every variance term, degree of freedom or reference-distribution choice rather than memorising the final statistic.
$med_m05_l24_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L24 · Interpretation diagnostic',
  $med_m05_l24_ti7_body$
Give a published-style result and ask for a precise interpretation of the estimate, CI and p-value. The learner must also state at least one clinically important effect still compatible with the interval.
$med_m05_l24_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M05 · L24 · Intervention strategy',
  $med_m05_l24_ti8_body$
If the learner is stuck, return to a tiny artificial dataset and reconstruct the statistic manually. Restore the full biomedical setting only after the null model and denominator/variance structure are clear.
$med_m05_l24_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M05 · L24 · Socratic sequence',
  $med_m05_l24_ti9_body$
Ask sequentially: What is the target? What would the data look like under H0? What is random? What statistic measures departure? What is its reference distribution? What assumption is doing the most work?
$med_m05_l24_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L24 · Computation diagnostic',
  $med_m05_l24_ti10_body$
Require an R/Python calculation plus a hand calculation or simulation check. The learner must predict the direction and approximate magnitude before running software.
$med_m05_l24_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L24 · Visual teaching protocol',
  $med_m05_l24_ti11_body$
Use the linked M05 visual as a map of the inferential geometry. Hide the visual and ask the learner to reproduce null values, tails, covariance paths, expected counts or power relationships from memory.
$med_m05_l24_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L24 · Workshop protocol',
  $med_m05_l24_ti12_body$
Workshop protocol: study design → estimand → hypotheses → effect estimate → SE/reference distribution → p-value/CI → assumptions → clinical interpretation → alternative method → reporting sentence.
$med_m05_l24_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L24 · Research-paper critique protocol',
  $med_m05_l24_ti13_body$
Research-paper critique: identify whether the method matches the design, whether p-values are accompanied by effects and intervals, whether multiplicity was addressed, whether subgroup claims use interactions, and whether language overstates evidence.
$med_m05_l24_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M05 · L24 · Mastery criterion',
  $med_m05_l24_ti14_body$
Mastery requires correct method selection, mathematical derivation, computation, effect-size interpretation, CI/test linkage, assumption critique, multiplicity awareness and rejection of binary significance thinking.
$med_m05_l24_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=24;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L25 · Teaching progression',
  $med_m05_l25_ti1_body$
Teach Non-Parametric Rank-Based Methods from scientific question and estimand through null model, sampling distribution, calculation, effect-size interpretation and assumption critique. Never begin with a software button or p-value threshold.
$med_m05_l25_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L25 · Intuitive explanation',
  $med_m05_l25_ti2_body$
Give an intuitive biomedical explanation using repeated samples, counterfactual null worlds or reordered labels before introducing formal notation. The learner should be able to explain the method without symbols first.
$med_m05_l25_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L25 · Formal mathematical explanation',
  $med_m05_l25_ti3_body$
Then require the full formal statement: parameter, hypotheses, test statistic, null reference distribution, rejection region or p-value, and relationship to the corresponding confidence interval where applicable.
$med_m05_l25_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M05 · L25 · Misconception diagnostic',
  $med_m05_l25_ti4_body$
Diagnose confusion among evidence, effect size, clinical importance, Type I error, Type II error, confidence level and probability that a hypothesis is true. Require the learner to state which quantity each number actually represents.
$med_m05_l25_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L25 · Conceptual diagnostic',
  $med_m05_l25_ti5_body$
Present a design vignette and ask the learner to select the method before seeing outcomes. They must identify independence, pairing, outcome scale, estimand and multiplicity structure.
$med_m05_l25_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L25 · Derivation diagnostic',
  $med_m05_l25_ti6_body$
Require at least one derivation central to Non-Parametric Rank-Based Methods. The learner must justify every variance term, degree of freedom or reference-distribution choice rather than memorising the final statistic.
$med_m05_l25_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L25 · Interpretation diagnostic',
  $med_m05_l25_ti7_body$
Give a published-style result and ask for a precise interpretation of the estimate, CI and p-value. The learner must also state at least one clinically important effect still compatible with the interval.
$med_m05_l25_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M05 · L25 · Intervention strategy',
  $med_m05_l25_ti8_body$
If the learner is stuck, return to a tiny artificial dataset and reconstruct the statistic manually. Restore the full biomedical setting only after the null model and denominator/variance structure are clear.
$med_m05_l25_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M05 · L25 · Socratic sequence',
  $med_m05_l25_ti9_body$
Ask sequentially: What is the target? What would the data look like under H0? What is random? What statistic measures departure? What is its reference distribution? What assumption is doing the most work?
$med_m05_l25_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L25 · Computation diagnostic',
  $med_m05_l25_ti10_body$
Require an R/Python calculation plus a hand calculation or simulation check. The learner must predict the direction and approximate magnitude before running software.
$med_m05_l25_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L25 · Visual teaching protocol',
  $med_m05_l25_ti11_body$
Use the linked M05 visual as a map of the inferential geometry. Hide the visual and ask the learner to reproduce null values, tails, covariance paths, expected counts or power relationships from memory.
$med_m05_l25_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L25 · Workshop protocol',
  $med_m05_l25_ti12_body$
Workshop protocol: study design → estimand → hypotheses → effect estimate → SE/reference distribution → p-value/CI → assumptions → clinical interpretation → alternative method → reporting sentence.
$med_m05_l25_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L25 · Research-paper critique protocol',
  $med_m05_l25_ti13_body$
Research-paper critique: identify whether the method matches the design, whether p-values are accompanied by effects and intervals, whether multiplicity was addressed, whether subgroup claims use interactions, and whether language overstates evidence.
$med_m05_l25_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M05 · L25 · Mastery criterion',
  $med_m05_l25_ti14_body$
Mastery requires correct method selection, mathematical derivation, computation, effect-size interpretation, CI/test linkage, assumption critique, multiplicity awareness and rejection of binary significance thinking.
$med_m05_l25_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=25;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L26 · Teaching progression',
  $med_m05_l26_ti1_body$
Teach Type I/II Error, Power, Multiplicity & Testing Strategy from scientific question and estimand through null model, sampling distribution, calculation, effect-size interpretation and assumption critique. Never begin with a software button or p-value threshold.
$med_m05_l26_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L26 · Intuitive explanation',
  $med_m05_l26_ti2_body$
Give an intuitive biomedical explanation using repeated samples, counterfactual null worlds or reordered labels before introducing formal notation. The learner should be able to explain the method without symbols first.
$med_m05_l26_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L26 · Formal mathematical explanation',
  $med_m05_l26_ti3_body$
Then require the full formal statement: parameter, hypotheses, test statistic, null reference distribution, rejection region or p-value, and relationship to the corresponding confidence interval where applicable.
$med_m05_l26_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M05 · L26 · Misconception diagnostic',
  $med_m05_l26_ti4_body$
Diagnose confusion among evidence, effect size, clinical importance, Type I error, Type II error, confidence level and probability that a hypothesis is true. Require the learner to state which quantity each number actually represents.
$med_m05_l26_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L26 · Conceptual diagnostic',
  $med_m05_l26_ti5_body$
Present a design vignette and ask the learner to select the method before seeing outcomes. They must identify independence, pairing, outcome scale, estimand and multiplicity structure.
$med_m05_l26_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L26 · Derivation diagnostic',
  $med_m05_l26_ti6_body$
Require at least one derivation central to Type I/II Error, Power, Multiplicity & Testing Strategy. The learner must justify every variance term, degree of freedom or reference-distribution choice rather than memorising the final statistic.
$med_m05_l26_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L26 · Interpretation diagnostic',
  $med_m05_l26_ti7_body$
Give a published-style result and ask for a precise interpretation of the estimate, CI and p-value. The learner must also state at least one clinically important effect still compatible with the interval.
$med_m05_l26_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M05 · L26 · Intervention strategy',
  $med_m05_l26_ti8_body$
If the learner is stuck, return to a tiny artificial dataset and reconstruct the statistic manually. Restore the full biomedical setting only after the null model and denominator/variance structure are clear.
$med_m05_l26_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M05 · L26 · Socratic sequence',
  $med_m05_l26_ti9_body$
Ask sequentially: What is the target? What would the data look like under H0? What is random? What statistic measures departure? What is its reference distribution? What assumption is doing the most work?
$med_m05_l26_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M05 · L26 · Computation diagnostic',
  $med_m05_l26_ti10_body$
Require an R/Python calculation plus a hand calculation or simulation check. The learner must predict the direction and approximate magnitude before running software.
$med_m05_l26_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L26 · Visual teaching protocol',
  $med_m05_l26_ti11_body$
Use the linked M05 visual as a map of the inferential geometry. Hide the visual and ask the learner to reproduce null values, tails, covariance paths, expected counts or power relationships from memory.
$med_m05_l26_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M05 · L26 · Workshop protocol',
  $med_m05_l26_ti12_body$
Workshop protocol: study design → estimand → hypotheses → effect estimate → SE/reference distribution → p-value/CI → assumptions → clinical interpretation → alternative method → reporting sentence.
$med_m05_l26_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M05 · L26 · Research-paper critique protocol',
  $med_m05_l26_ti13_body$
Research-paper critique: identify whether the method matches the design, whether p-values are accompanied by effects and intervals, whether multiplicity was addressed, whether subgroup claims use interactions, and whether language overstates evidence.
$med_m05_l26_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M05 · L26 · Mastery criterion',
  $med_m05_l26_ti14_body$
Mastery requires correct method selection, mathematical derivation, computation, effect-size interpretation, CI/test linkage, assumption critique, multiplicity awareness and rejection of binary significance thinking.
$med_m05_l26_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M05'
  and l.lesson_number=26;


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
    and m.module_key='M05'
    and l.lesson_number between 21 and 26;

  if v_lessons <> 6 then
    raise exception 'MEDSTAT M05 expected 6 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M05'
    and l.lesson_number between 21 and 26;

  if v_sections <> 120 then
    raise exception 'MEDSTAT M05 expected 120 sections, found %.',v_sections;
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
      and m.module_key='M05'
      and l.lesson_number between 21 and 26
    group by l.id
  ) x;

  if v_min_sections <> 20 or v_max_sections <> 20 then
    raise exception 'MEDSTAT M05 expected exactly 20 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M05'
    and l.lesson_number between 21 and 26;

  if v_ti <> 84 then
    raise exception 'MEDSTAT M05 expected 84 teaching-intelligence records, found %.',v_ti;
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
      and m.module_key='M05'
      and l.lesson_number between 21 and 26
    group by l.id
  ) x;

  if v_min_ti <> 14 or v_max_ti <> 14 then
    raise exception 'MEDSTAT M05 expected exactly 14 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M05'
    and l.lesson_number between 21 and 26
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M05'
    and l.lesson_number between 21 and 26
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M05 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
