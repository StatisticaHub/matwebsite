-- MAT MEDSTAT-UG-101 M06 · Clinical Effect Measures & Diagnostic Accuracy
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
    and m.module_key='M06'
    and l.lesson_number between 27 and 32;

  if v_count <> 6 then
    raise exception 'MEDSTAT M06 identity gate failed: expected lessons 27-32, found %.', v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (27,235,5,'Build measures of disease frequency from population-at-risk concepts, person-time, cumulative incidence, incidence rates and odds, with denominator discipline throughout.','Distinguish prevalence, cumulative incidence, incidence rate and odds; calculate each correctly; identify appropriate denominators; and interpret time and population-at-risk assumptions.'),
  (28,245,5,'Develop comparative effect measures from 2×2 tables, derive additive and multiplicative scales, show null values and confidence interval logic, and emphasise baseline-risk dependence.','Calculate and interpret RD, RR, OR and rate ratios, distinguish additive and relative effects, and choose effect scales appropriate to clinical questions.'),
  (29,225,5,'Translate absolute risk differences into NNT/NNH while emphasising time horizon, uncertainty, nonlinearity and baseline-risk dependence.','Calculate and interpret NNT and NNH responsibly, understand their relationship to risk difference, and avoid misleading reciprocal transformations.'),
  (30,245,5,'Develop diagnostic accuracy from the 2×2 classification table, derive sensitivity, specificity, predictive values and prevalence dependence, with threshold and spectrum effects.','Calculate and interpret sensitivity, specificity, PPV and NPV, understand prevalence dependence and distinguish diagnostic accuracy from predictive utility.'),
  (31,245,5,'Connect diagnostic testing to odds-form Bayes theorem using positive and negative likelihood ratios, derive post-test odds and interpret evidence across prevalence levels.','Calculate LR+, LR− and post-test probability, understand why likelihood ratios are more transportable than predictive values, and use sequential updating carefully.'),
  (32,255,5,'Develop ROC geometry, AUC interpretation, threshold trade-offs, discrimination versus calibration, Youden index limitations and decision-focused threshold selection.','Construct and interpret ROC curves and AUC, distinguish discrimination from calibration, choose thresholds based on consequences and critically evaluate diagnostic models.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M06'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Why denominators define epidemiological meaning',
  $med_m06_l27_s1_body$
Medical statistics often starts with a numerator such as the number of cases, deaths, relapses or adverse events. But the scientific meaning is determined by the denominator.

A count of 40 infections means little until we know whether it arose among 100 patients followed for one month or 100,000 people followed for a year.

The key measures in this lesson are:

$$
\text{prevalence},\qquad
\text{risk},\qquad
\text{incidence rate},\qquad
\text{odds}.
$$

![Frequency measures and denominators](/academic/medstat-ug-101/m06/frequency-measures-map.svg)

The first skill is therefore denominator discipline: identify who was at risk, over what period, and whether time is represented by persons or person-time.
$med_m06_l27_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l27_s2_body$
A learner should already be comfortable with proportions, probabilities and conditional events.

Ask them to distinguish the following:

- 30 existing cases among 300 people today;
- 30 new cases among 300 disease-free people over one year;
- 30 new cases during 1,200 person-years.

The three numerators are equal, but the estimands are different.
$med_m06_l27_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Point prevalence',
  $med_m06_l27_s3_body$
Point prevalence measures the proportion of a population with a condition at a specified time:

$$
P
=
\frac{\text{existing cases at time }t}
{\text{population observed at time }t}.
$$

Prevalence is a state measure, not a direct measure of disease occurrence.

It depends jointly on incidence and duration. A chronic condition can have high prevalence even if the rate of new cases is modest.
$med_m06_l27_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'period-prevalence',
  'theory',
  'Period prevalence',
  $med_m06_l27_s4_body$
Period prevalence considers whether disease was present at any time during a defined period.

Its numerator may include:

- cases already present at the start;
- new cases developing during the period.

Because the risk set and timing structure differ from point prevalence, the exact operational definition must be reported.

“Prevalence” without a time reference can be ambiguous.
$med_m06_l27_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'risk',
  'theory',
  'Cumulative incidence or risk',
  $med_m06_l27_s5_body$
For a closed cohort initially free of the event,

$$
\text{Risk}
=
\frac{\text{new events during follow-up}}
{\text{individuals at risk at baseline}}.
$$

Risk is a probability and therefore lies between 0 and 1.

It must be attached to a time horizon, such as 30-day mortality risk or 5-year recurrence risk.
$med_m06_l27_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'risk-time',
  'theory',
  'Risk requires a time horizon',
  $med_m06_l27_s6_body$
A statement such as

> the risk is 10%

is incomplete unless the follow-up horizon is understood.

For example,

$$
P(\text{death by 30 days})
$$

and

$$
P(\text{death by 5 years})
$$

are different estimands.

Longer follow-up usually creates greater opportunity for events, so risks cannot be compared fairly across unequal time horizons without care.
$med_m06_l27_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rate',
  'theory',
  'Incidence rate and person-time',
  $med_m06_l27_s7_body$
When follow-up varies between individuals, incidence rate uses person-time:

$$
IR
=
\frac{\text{number of new events}}
{\text{total person-time at risk}}.
$$

Units must be stated, for example:

$$
2.4\text{ events per 100 person-years}.
$$

Unlike risk, a rate is not a probability and is not restricted to values below 1.
$med_m06_l27_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'person-time',
  'theory',
  'Constructing person-time',
  $med_m06_l27_s8_body$
If participant $i$ contributes follow-up $t_i$, then total person-time is

$$
T=\sum_{i=1}^{n} t_i.
$$

A participant may stop contributing person-time at:

- event occurrence;
- loss to follow-up;
- death;
- study end;
- another prespecified censoring time.

Correct person-time depends on the event process and risk-set definition.
$med_m06_l27_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rate-risk',
  'theory',
  'Relationship between rates and risks',
  $med_m06_l27_s9_body$
Under a constant hazard rate $\lambda$,

$$
S(t)=e^{-\lambda t},
$$

so cumulative risk by time $t$ is

$$
R(t)=1-e^{-\lambda t}.
$$

For small $\lambda t$,

$$
R(t)\approx \lambda t.
$$

This approximation explains why rates multiplied by time can resemble risks when events are rare, but the quantities are not generally interchangeable.
$med_m06_l27_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'odds',
  'theory',
  'Odds as a transformation of probability',
  $med_m06_l27_s10_body$
For probability $p$,

$$
\text{odds}
=
\frac{p}{1-p}.
$$

Conversely,

$$
p
=
\frac{\text{odds}}{1+\text{odds}}.
$$

If $p=0.20$, the odds are

$$
\frac{0.20}{0.80}=0.25.
$$

Odds are central to case-control studies and logistic regression, but they are often less intuitive than risks.
$med_m06_l27_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'risk-odds-contrast',
  'theory',
  'Risk and odds diverge as events become common',
  $med_m06_l27_s11_body$
When events are rare, odds and risk are numerically similar.

If

$$
p=0.01,
$$

then odds are approximately $0.0101$.

But if

$$
p=0.50,
$$

the odds are

$$
1.
$$

Thus an odds ratio can exaggerate the appearance of a relative effect when interpreted incorrectly as a risk ratio for common outcomes.
$med_m06_l27_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-prevalence',
  'worked_example',
  'Worked prevalence example',
  $med_m06_l27_s12_body$
Suppose 84 of 1,200 clinic attendees currently have chronic kidney disease.

Point prevalence is

$$
\frac{84}{1200}=0.07.
$$

So the estimated prevalence is

$$
7\%.
$$

This is a snapshot of disease burden among the observed clinic population and should not automatically be interpreted as incidence.
$med_m06_l27_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-rate',
  'worked_example',
  'Worked person-time example',
  $med_m06_l27_s13_body$
Suppose 12 infections occur during:

$$
500\text{ person-months}.
$$

The incidence rate is

$$
\frac{12}{500}
=
0.024
$$

per person-month, or

$$
2.4
$$

per 100 person-months.

Rescaling changes the numerical presentation but not the underlying rate.
$med_m06_l27_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'open-closed',
  'application',
  'Closed versus dynamic populations',
  $med_m06_l27_s14_body$
Risk is most naturally defined in a closed cohort with a clear baseline risk set.

Rates can be especially useful in dynamic populations where individuals enter and leave observation at different times.

Examples include:

- hospital surveillance;
- occupational cohorts;
- registry follow-up;
- recurrent-event monitoring.

Choice of measure should follow the structure of observation.
$med_m06_l27_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'recurrent',
  'application',
  'Recurrent events require extra care',
  $med_m06_l27_s15_body$
If participants can experience multiple events, the incidence-rate numerator may exceed the number of individuals.

For example, one patient may experience three hospital admissions.

A recurrent-event rate therefore targets event occurrence rather than first-event probability.

Dependence between repeated events within a patient must be considered in inference.
$med_m06_l27_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'standardisation-preview',
  'application',
  'Crude frequency measures can be confounded by population structure',
  $med_m06_l27_s16_body$
Two populations can have different crude mortality rates simply because one population is older.

Age-standardisation can help compare rates under a common population structure.

This lesson focuses on raw measures, but the key warning is:

$$
\text{difference in crude rates}
\neq
\text{causal effect}.
$$

Population composition matters.
$med_m06_l27_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python calculations',
  $med_m06_l27_s17_body$
### R

```r
risk <- events / n_at_risk
rate <- events / person_time
odds <- risk / (1 - risk)
```

### Python

```python
risk = events / n_at_risk
rate = events / person_time
odds = risk / (1 - risk)
```

Software should preserve units explicitly, especially for rates.
$med_m06_l27_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading frequency measures in papers',
  $med_m06_l27_s18_body$
When a paper reports a percentage or rate, ask:

- existing or incident cases?
- what was the denominator?
- what was the follow-up period?
- were all participants initially at risk?
- was person-time used?
- were recurrent events allowed?
- was the population closed or dynamic?

The measure is only interpretable when numerator, denominator and time scale are clear.
$med_m06_l27_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common frequency-measure mistakes',
  $med_m06_l27_s19_body$
Frequent errors include:

- calling prevalence “risk”;
- reporting a rate without units;
- interpreting odds as probability;
- comparing risks with different follow-up horizons;
- ignoring person-time;
- treating recurrent-event counts as first-event risks;
- assuming a crude rate difference is causal.

The denominator is part of the estimand.
$med_m06_l27_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l27_s20_body$
The learner should:

1. calculate point prevalence;
2. calculate cumulative incidence;
3. calculate incidence rate;
4. construct person-time;
5. convert risk to odds and back;
6. explain rate–risk differences;
7. identify time-horizon dependence;
8. recognise recurrent-event complications;
9. read denominators critically;
10. distinguish burden, occurrence and probability.

Mastery means being able to choose the correct frequency measure from the study design.
$med_m06_l27_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Comparative effect measures answer different questions',
  $med_m06_l28_s1_body$
For two groups, let

$$
p_1=P(Y=1\mid G=1)
$$

and

$$
p_0=P(Y=1\mid G=0).
$$

Common comparative measures are:

$$
RD=p_1-p_0,
$$

$$
RR=\frac{p_1}{p_0},
$$

and

$$
OR=
\frac{p_1/(1-p_1)}
{p_0/(1-p_0)}.
$$

![Absolute and relative effect measures](/academic/medstat-ug-101/m06/effect-measures-scales.svg)

These measures can describe the same data but communicate different clinical information.
$med_m06_l28_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l28_s2_body$
Suppose treatment risk is 10% and control risk is 20%.

Ask the learner to calculate:

- risk difference;
- risk ratio;
- odds in each group;
- odds ratio.

Then ask which measure preserves the original percentage-point scale.
$med_m06_l28_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'two-by-two',
  'theory',
  'The 2×2 table',
  $med_m06_l28_s3_body$
For a binary outcome:

$$
\begin{array}{c|cc}
&Y=1&Y=0\\\hline
G=1&a&b\\
G=0&c&d
\end{array}
$$

group risks are

$$
\hat p_1=\frac{a}{a+b},
$$

and

$$
\hat p_0=\frac{c}{c+d}.
$$

Every comparative measure begins with correct group-specific denominators.
$med_m06_l28_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rd',
  'theory',
  'Risk difference',
  $med_m06_l28_s4_body$
The risk difference is

$$
RD=p_1-p_0.
$$

Its null value is

$$
0.
$$

If

$$
p_1=0.10,\qquad p_0=0.20,
$$

then

$$
RD=-0.10.
$$

This corresponds to 10 fewer events per 100 treated individuals over the stated time horizon.
$med_m06_l28_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rr',
  'theory',
  'Risk ratio',
  $med_m06_l28_s5_body$
The risk ratio is

$$
RR=\frac{p_1}{p_0}.
$$

Its null value is

$$
1.
$$

With risks 0.10 and 0.20,

$$
RR=0.50.
$$

The treatment-group risk is therefore half the control-group risk over the defined follow-up.
$med_m06_l28_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rrr',
  'theory',
  'Relative risk reduction',
  $med_m06_l28_s6_body$
For beneficial treatments where $RR<1$, relative risk reduction is often written as

$$
RRR=1-RR.
$$

If

$$
RR=0.50,
$$

then

$$
RRR=0.50,
$$

or 50%.

Relative reductions can sound large even when absolute baseline risk is small, so they should be accompanied by absolute effects.
$med_m06_l28_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'or',
  'theory',
  'Odds ratio',
  $med_m06_l28_s7_body$
The odds ratio is

$$
OR=
\frac{p_1/(1-p_1)}
{p_0/(1-p_0)}.
$$

From a 2×2 table,

$$
OR=\frac{ad}{bc}.
$$

Its null value is 1.

Odds ratios arise naturally from logistic regression and case-control sampling, but should not be casually described as risk ratios.
$med_m06_l28_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rare-outcome',
  'theory',
  'Rare-outcome approximation',
  $med_m06_l28_s8_body$
When both risks are small,

$$
1-p_1\approx1,
\qquad
1-p_0\approx1.
$$

Then

$$
OR
\approx
\frac{p_1}{p_0}
=
RR.
$$

As outcomes become common, the numerical difference between OR and RR grows.
$med_m06_l28_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rate-ratio',
  'theory',
  'Rate ratio',
  $med_m06_l28_s9_body$
If event counts are observed over person-time,

$$
IR_1=\frac{E_1}{T_1},
\qquad
IR_0=\frac{E_0}{T_0}.
$$

The incidence-rate ratio is

$$
IRR=
\frac{IR_1}{IR_0}.
$$

Its null value is 1.

Rate ratios compare event intensity per unit person-time rather than cumulative probabilities.
$med_m06_l28_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'log-scale',
  'theory',
  'Why ratio inference uses logarithms',
  $med_m06_l28_s10_body$
Ratios are positive and usually asymmetric.

Taking logs gives

$$
\log(RR)
=
\log(p_1)-\log(p_0),
$$

with null value

$$
\log(1)=0.
$$

Confidence intervals are often constructed on the log scale and exponentiated back:

$$
CI_{RR}
=
\left(
e^L,
e^U
\right).
$$
$med_m06_l28_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked comparative-effect example',
  $med_m06_l28_s11_body$
Suppose:

$$
p_1=0.08,\qquad p_0=0.12.
$$

Then

$$
RD=0.08-0.12=-0.04,
$$

and

$$
RR=\frac{0.08}{0.12}\approx0.667.
$$

The odds ratio is

$$
OR=
\frac{0.08/0.92}{0.12/0.88}
\approx0.638.
$$

All three summarise the same comparison differently.
$med_m06_l28_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'baseline-risk',
  'application',
  'Relative effects can hide baseline risk',
  $med_m06_l28_s12_body$
Suppose the same

$$
RR=0.50
$$

applies in two populations.

If baseline risk is 20%:

$$
RD=10\%-20\%=-10\%.
$$

If baseline risk is 2%:

$$
RD=1\%-2\%=-1\%.
$$

The relative effect is identical, but absolute clinical benefit differs by a factor of ten.
$med_m06_l28_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'direction',
  'application',
  'Orientation of effect measures matters',
  $med_m06_l28_s13_body$
If treatment is placed in the numerator,

$$
RR=\frac{p_T}{p_C}.
$$

Reversing the comparison gives

$$
RR^{-1}.
$$

Likewise, the sign of a risk difference reverses.

Always state the reference group and outcome orientation before interpreting the number.
$med_m06_l28_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'harm-benefit',
  'application',
  'Benefit and harm outcomes can reverse intuitive direction',
  $med_m06_l28_s14_body$
For an undesirable event, $RR<1$ may indicate benefit.

For a desirable outcome such as recovery, $RR>1$ may indicate benefit.

Therefore the magnitude alone does not define clinical direction.

Interpretation requires knowing exactly what event was coded as $Y=1$.
$med_m06_l28_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'case-control',
  'application',
  'Why odds ratios dominate case-control studies',
  $med_m06_l28_s15_body$
In traditional case-control studies, investigators sample based on outcome status.

The sampled proportion of cases therefore does not directly estimate population risk.

Under appropriate sampling assumptions, however, the exposure odds ratio estimates the corresponding disease odds ratio and can approximate the risk ratio for rare outcomes.

This is a design-based reason for OR use, not merely mathematical convention.
$med_m06_l28_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'adjusted',
  'application',
  'Adjusted and crude effects',
  $med_m06_l28_s16_body$
A crude effect compares observed groups without covariate adjustment.

An adjusted effect may come from:

- regression;
- standardisation;
- stratification;
- weighting.

Adjusted ORs, RRs and RDs can differ because confounding or non-collapsibility affects the comparison.

The estimand and adjustment strategy should be stated.
$med_m06_l28_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python effect calculations',
  $med_m06_l28_s17_body$
### R

```r
p1 <- a / (a + b)
p0 <- c / (c + d)

rd <- p1 - p0
rr <- p1 / p0
or <- (a*d) / (b*c)
```

### Python

```python
p1 = a / (a + b)
p0 = c / (c + d)

rd = p1 - p0
rr = p1 / p0
odds_ratio = (a*d) / (b*c)
```
$med_m06_l28_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading effect measures critically',
  $med_m06_l28_s18_body$
For every reported effect, identify:

- numerator group;
- reference group;
- event definition;
- follow-up horizon;
- crude or adjusted;
- additive or relative scale;
- confidence interval;
- baseline risk.

A relative effect without absolute risk can be clinically incomplete.
$med_m06_l28_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common comparative-effect mistakes',
  $med_m06_l28_s19_body$
Frequent errors include:

- interpreting OR as RR;
- calling a 50% relative reduction a 50-percentage-point reduction;
- forgetting ratio null value is 1;
- reversing comparison direction;
- ignoring outcome coding;
- comparing rate ratios with risk ratios as if identical;
- reporting relative effects without baseline risk.

Effect scale is part of the clinical message.
$med_m06_l28_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l28_s20_body$
The learner should:

1. construct risks from a 2×2 table;
2. calculate RD, RR and OR;
3. calculate rate ratios;
4. identify null values;
5. explain log-scale ratio inference;
6. explain rare-outcome OR approximation;
7. distinguish absolute and relative effects;
8. interpret effect direction correctly;
9. explain why case-control studies use ORs;
10. report baseline risk alongside relative effects.

Mastery means moving fluently between multiple clinically relevant effect scales.
$med_m06_l28_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'From risk difference to patient-level interpretation',
  $med_m06_l29_s1_body$
Absolute effects can often be translated into a clinically intuitive reciprocal measure.

If treatment reduces risk by an absolute amount

$$
ARR=p_C-p_T,
$$

then

$$
NNT=\frac{1}{ARR}.
$$

![Absolute risk difference and NNT](/academic/medstat-ug-101/m06/nnt-risk-difference.svg)

NNT is appealing because it answers a practical question, but it is easy to misuse.
$med_m06_l29_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l29_s2_body$
Suppose control risk is 20% and treatment risk is 10%.

Ask for:

$$
ARR,
$$

$$
RR,
$$

and

$$
NNT.
$$

Then change the control risk to 2% while keeping $RR=0.5$ and ask what happens to NNT.
$med_m06_l29_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'arr',
  'theory',
  'Absolute risk reduction',
  $med_m06_l29_s3_body$
For a beneficial prevention outcome,

$$
ARR=p_C-p_T.
$$

If

$$
p_C=0.20,\qquad p_T=0.10,
$$

then

$$
ARR=0.10.
$$

This is an absolute reduction of 10 percentage points.
$med_m06_l29_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nnt',
  'theory',
  'Number needed to treat',
  $med_m06_l29_s4_body$
When $ARR>0$,

$$
NNT=\frac{1}{ARR}.
$$

For

$$
ARR=0.10,
$$

we obtain

$$
NNT=10.
$$

Over the specified follow-up, treating 10 similar patients would on average prevent one additional event compared with control, under the assumptions of the comparison.
$med_m06_l29_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nnh',
  'theory',
  'Number needed to harm',
  $med_m06_l29_s5_body$
For an adverse outcome where treatment increases risk,

$$
ARI=p_T-p_C.
$$

Then

$$
NNH=\frac{1}{ARI}.
$$

For an adverse-event increase from 2% to 5%,

$$
ARI=0.03,
$$

so

$$
NNH\approx33.3.
$$

The time horizon must be stated.
$med_m06_l29_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'time',
  'theory',
  'NNT is time-dependent',
  $med_m06_l29_s6_body$
An NNT without follow-up duration is incomplete.

For example:

$$
NNT_{30d}
$$

and

$$
NNT_{5y}
$$

may differ substantially because cumulative risk changes with time.

Always report NNT with the same follow-up horizon used to define the underlying risk difference.
$med_m06_l29_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nonlinear',
  'theory',
  'The reciprocal transformation is nonlinear',
  $med_m06_l29_s7_body$
Because

$$
NNT=\frac1{ARR},
$$

small changes in $ARR$ near zero cause very large changes in NNT.

For example:

$$
ARR=0.10\Rightarrow NNT=10,
$$

while

$$
ARR=0.01\Rightarrow NNT=100.
$$

This nonlinearity complicates confidence intervals and interpretation.
$med_m06_l29_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ci',
  'theory',
  'Confidence intervals for NNT',
  $med_m06_l29_s8_body$
A common approach is to derive NNT from a confidence interval for the risk difference.

If

$$
CI_{ARR}=(L,U)
$$

with both limits positive, then reciprocal endpoints reverse order:

$$
CI_{NNT}
=
\left(
\frac1U,\frac1L
\right).
$$

If the risk-difference CI crosses zero, the reciprocal transformation becomes discontinuous and requires careful reporting.
$med_m06_l29_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cross-zero',
  'theory',
  'When the risk-difference interval crosses zero',
  $med_m06_l29_s9_body$
Suppose

$$
CI_{RD}=(-0.03,0.05).
$$

The data remain compatible with both benefit and harm.

Reciprocal NNT/NNH representations become awkward because values approach infinity around zero.

In such cases, reporting the risk difference and CI is often clearer than forcing a single NNT interval.
$med_m06_l29_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked treatment-benefit example',
  $med_m06_l29_s10_body$
Suppose recurrence risk is:

$$
18\%
$$

under control and

$$
12\%
$$

under treatment.

Then

$$
ARR=0.18-0.12=0.06,
$$

so

$$
NNT=\frac1{0.06}\approx16.7.
$$

A practical report might round upward to about 17 patients, while retaining the exact ARR and CI.
$med_m06_l29_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'baseline',
  'application',
  'NNT depends strongly on baseline risk',
  $med_m06_l29_s11_body$
If the relative effect remains constant, NNT can differ dramatically across baseline-risk groups.

With

$$
RR=0.75,
$$

a baseline risk of 40% gives treated risk 30%:

$$
ARR=0.10,\quad NNT=10.
$$

A baseline risk of 4% gives treated risk 3%:

$$
ARR=0.01,\quad NNT=100.
$$
$med_m06_l29_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'heterogeneity',
  'application',
  'NNT may vary across patient subgroups',
  $med_m06_l29_s12_body$
Because baseline risk varies, subgroup-specific NNTs may differ even if the relative effect is constant.

Risk prediction can therefore support personalised absolute-effect estimates.

However, subgroup analyses must be statistically credible and should not be created by uncontrolled data dredging.
$med_m06_l29_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'competing',
  'application',
  'Competing risks can alter absolute effects',
  $med_m06_l29_s13_body$
When competing events prevent the event of interest, simple cumulative risks can be misleading.

For example, death can preclude later recurrence.

Absolute-effect estimates should use a risk definition compatible with the competing-risk structure.

This becomes particularly important in long-term clinical follow-up.
$med_m06_l29_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'survival',
  'application',
  'NNT from time-to-event analyses',
  $med_m06_l29_s14_body$
For survival outcomes, absolute risk differences may be evaluated at a fixed time $t$:

$$
RD(t)=R_T(t)-R_C(t).
$$

Then a time-specific reciprocal can be formed.

This is different from simply taking the reciprocal of a hazard ratio, which is generally invalid.
$med_m06_l29_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'utility',
  'application',
  'NNT does not encode severity or utility',
  $med_m06_l29_s15_body$
Preventing one mild symptom and preventing one death may have the same NNT numerically but very different clinical value.

NNT should therefore be interpreted alongside:

- outcome severity;
- adverse effects;
- costs;
- patient preferences;
- competing outcomes.

It is an effect-frequency translation, not a complete decision model.
$med_m06_l29_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rounding',
  'application',
  'Rounding NNT responsibly',
  $med_m06_l29_s16_body$
Because NNT represents a number of patients, clinicians often report whole numbers.

Conventionally, for benefit, rounding upward can avoid overstating benefit.

But rounding conventions should not hide uncertainty.

The underlying absolute risk difference and CI remain the primary statistical quantities.
$med_m06_l29_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python NNT calculations',
  $med_m06_l29_s17_body$
### R

```r
arr <- p_control - p_treat
nnt <- 1 / arr
```

### Python

```python
arr = p_control - p_treat
nnt = 1 / arr
```

For uncertainty, calculate a CI for the risk difference first, then transform carefully.
$med_m06_l29_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading NNT/NNH claims critically',
  $med_m06_l29_s18_body$
Ask:

- which outcome?
- which follow-up time?
- which baseline risk?
- how was the risk difference estimated?
- does the CI cross zero?
- was NNT derived from adjusted risks?
- are harms also reported?

A single NNT without these details can be misleading.
$med_m06_l29_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common NNT/NNH mistakes',
  $med_m06_l29_s19_body$
Frequent errors include:

- calculating NNT from RR instead of ARR;
- omitting time horizon;
- interpreting NNT as the number who will definitely benefit;
- taking the reciprocal of a hazard ratio;
- ignoring intervals crossing zero;
- comparing NNTs across populations with different baseline risks;
- ignoring outcome severity.

NNT is useful only when its underlying absolute effect is well defined.
$med_m06_l29_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l29_s20_body$
The learner should:

1. calculate ARR and ARI;
2. derive NNT and NNH;
3. explain time dependence;
4. transform simple CIs correctly;
5. explain discontinuity around zero;
6. relate NNT to baseline risk;
7. distinguish NNT from HR reciprocity;
8. interpret subgroup variation;
9. recognise competing-risk issues;
10. communicate NNT with outcome severity and uncertainty.

Mastery means treating NNT as a transformed absolute effect, not a standalone truth.
$med_m06_l29_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Diagnostic accuracy begins with a reference standard',
  $med_m06_l30_s1_body$
A diagnostic test is evaluated against a target condition defined by a reference standard.

The basic table is:

$$
\begin{array}{c|cc}
& D+ & D-\\\hline
T+ & TP & FP\\
T- & FN & TN
\end{array}
$$

![Diagnostic 2×2 table](/academic/medstat-ug-101/m06/diagnostic-two-by-two.svg)

From this table we derive sensitivity, specificity and predictive values.
$med_m06_l30_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l30_s2_body$
Ask the learner to identify the denominator for:

- sensitivity;
- specificity;
- PPV;
- NPV.

The key distinction is whether conditioning is on disease status or test result.
$med_m06_l30_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sensitivity',
  'theory',
  'Sensitivity',
  $med_m06_l30_s3_body$
Sensitivity is

$$
Se=P(T+\mid D+)
=
\frac{TP}{TP+FN}.
$$

It measures the probability that the test is positive among individuals who truly have the condition.

High sensitivity reduces false negatives, but does not by itself guarantee a high PPV.
$med_m06_l30_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'specificity',
  'theory',
  'Specificity',
  $med_m06_l30_s4_body$
Specificity is

$$
Sp=P(T-\mid D-)
=
\frac{TN}{TN+FP}.
$$

It measures the probability that the test is negative among individuals without the condition.

High specificity reduces false positives.
$med_m06_l30_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'fpr-fnr',
  'theory',
  'False-positive and false-negative rates',
  $med_m06_l30_s5_body$
The false-negative rate is

$$
FNR=1-Se.
$$

The false-positive rate is

$$
FPR=1-Sp.
$$

These complement sensitivity and specificity within disease-defined strata.
$med_m06_l30_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ppv',
  'theory',
  'Positive predictive value',
  $med_m06_l30_s6_body$
Positive predictive value is

$$
PPV=P(D+\mid T+)
=
\frac{TP}{TP+FP}.
$$

It answers:

> Among people with a positive test, how many truly have the condition?

Unlike sensitivity, PPV depends strongly on disease prevalence.
$med_m06_l30_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'npv',
  'theory',
  'Negative predictive value',
  $med_m06_l30_s7_body$
Negative predictive value is

$$
NPV=P(D-\mid T-)
=
\frac{TN}{TN+FN}.
$$

It answers:

> Among people with a negative test, how many truly do not have the condition?

NPV also depends on prevalence.
$med_m06_l30_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bayes-ppv',
  'theory',
  'Deriving PPV from Bayes'' theorem',
  $med_m06_l30_s8_body$
Let prevalence be

$$
\pi=P(D+).
$$

Then

$$
PPV
=
\frac{
Se\pi
}{
Se\pi+(1-Sp)(1-\pi)
}.
$$

This equation makes prevalence dependence explicit.

![Prevalence changes predictive value](/academic/medstat-ug-101/m06/prevalence-predictive-value.svg)
$med_m06_l30_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bayes-npv',
  'theory',
  'Deriving NPV from Bayes'' theorem',
  $med_m06_l30_s9_body$
Similarly,

$$
NPV
=
\frac{
Sp(1-\pi)
}{
(1-Se)\pi+Sp(1-\pi)
}.
$$

As prevalence decreases, NPV often increases because most tested individuals are disease-free.

Predictive values are therefore population-specific.
$med_m06_l30_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked diagnostic example',
  $med_m06_l30_s10_body$
Suppose among 1,000 people:

- 100 have disease;
- sensitivity is 90%;
- specificity is 90%.

Then:

$$
TP=90,\qquad FN=10,
$$

and among 900 disease-free people:

$$
TN=810,\qquad FP=90.
$$

Therefore

$$
PPV=\frac{90}{180}=0.50.
$$

Even a 90% sensitive and 90% specific test has only 50% PPV at 10% prevalence.
$med_m06_l30_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'low-prevalence',
  'application',
  'Low prevalence and false positives',
  $med_m06_l30_s11_body$
When disease is rare, the disease-free group can be much larger than the diseased group.

Even a small false-positive rate can then produce many false positives.

This is the base-rate effect.

Screening programmes must therefore consider not only sensitivity/specificity but downstream consequences of false-positive results.
$med_m06_l30_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'threshold',
  'theory',
  'Changing the positivity threshold',
  $med_m06_l30_s12_body$
For a continuous marker, lowering the positivity threshold usually:

- increases sensitivity;
- decreases specificity.

Raising the threshold usually:

- decreases sensitivity;
- increases specificity.

This trade-off motivates ROC analysis.

![Threshold trade-off](/academic/medstat-ug-101/m06/threshold-tradeoff.svg)
$med_m06_l30_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'spectrum',
  'application',
  'Spectrum effects',
  $med_m06_l30_s13_body$
Sensitivity and specificity may vary across patient populations.

A test evaluated in severe cases and healthy controls can look more accurate than when used in clinically ambiguous patients.

Disease severity, comorbidity, age and referral patterns can change test performance.

Diagnostic accuracy is not always transportable across populations.
$med_m06_l30_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'verification',
  'application',
  'Verification bias',
  $med_m06_l30_s14_body$
If only test-positive patients receive the definitive reference standard, disease status may remain unknown for many test-negative patients.

This can bias estimates of sensitivity and specificity.

All or a representative sample of participants should ideally receive the reference standard independently of the index test.
$med_m06_l30_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'incorporation',
  'application',
  'Incorporation bias',
  $med_m06_l30_s15_body$
If the index test contributes to defining the reference standard, agreement can be artificially inflated.

For example, evaluating a biomarker against a diagnosis partly based on that biomarker creates circularity.

The reference standard should be conceptually independent of the test under evaluation where possible.
$med_m06_l30_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Accuracy is not the same as agreement',
  $med_m06_l30_s16_body$
Sensitivity and specificity require a disease/reference classification.

Agreement statistics such as Cohen's kappa address concordance between raters or classifications.

A highly agreeing test can still be inaccurate if the reference itself is poor.

Accuracy and agreement answer different questions.
$med_m06_l30_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python diagnostic calculations',
  $med_m06_l30_s17_body$
### R

```r
sensitivity <- tp / (tp + fn)
specificity <- tn / (tn + fp)
ppv <- tp / (tp + fp)
npv <- tn / (tn + fn)
```

### Python

```python
sensitivity = tp / (tp + fn)
specificity = tn / (tn + fp)
ppv = tp / (tp + fp)
npv = tn / (tn + fn)
```
$med_m06_l30_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading diagnostic studies critically',
  $med_m06_l30_s18_body$
Ask:

- what is the reference standard?
- was it applied to all participants?
- was blinding used?
- what was disease prevalence?
- what threshold defined positivity?
- were confidence intervals reported?
- does the study population resemble intended use?

Diagnostic accuracy is inseparable from study design.
$med_m06_l30_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common diagnostic-accuracy mistakes',
  $med_m06_l30_s19_body$
Frequent errors include:

- confusing sensitivity with PPV;
- saying specificity is the probability of no disease after a negative test;
- assuming predictive values are prevalence-invariant;
- ignoring threshold choice;
- extrapolating hospital accuracy to screening populations;
- ignoring verification bias;
- treating a poor reference standard as truth.

Always identify the conditioning event.
$med_m06_l30_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l30_s20_body$
The learner should:

1. reconstruct the diagnostic 2×2 table;
2. calculate sensitivity and specificity;
3. calculate PPV and NPV;
4. derive PPV using Bayes;
5. explain prevalence dependence;
6. describe threshold trade-offs;
7. identify spectrum effects;
8. recognise verification/incorporation bias;
9. distinguish accuracy from agreement;
10. critically appraise diagnostic-study design.

Mastery means conditioning on the correct denominator every time.
$med_m06_l30_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Likelihood ratios quantify evidence provided by a test',
  $med_m06_l31_s1_body$
Sensitivity and specificity describe test behaviour conditional on disease status.

Likelihood ratios combine them into measures of how much a test result changes the odds of disease.

For a positive result:

$$
LR^+
=
\frac{P(T+\mid D+)}
{P(T+\mid D-)}
=
\frac{Se}{1-Sp}.
$$

For a negative result:

$$
LR^-
=
\frac{1-Se}{Sp}.
$$

![Likelihood-ratio Bayes update](/academic/medstat-ug-101/m06/likelihood-ratio-update.svg)
$med_m06_l31_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l31_s2_body$
The learner should convert probability to odds:

$$
O=\frac{p}{1-p},
$$

and odds back to probability:

$$
p=\frac{O}{1+O}.
$$

They should also know sensitivity and specificity.
$med_m06_l31_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'lrplus',
  'theory',
  'Positive likelihood ratio',
  $med_m06_l31_s3_body$
The positive likelihood ratio is

$$
LR^+
=
\frac{Se}{1-Sp}.
$$

It compares how likely a positive test is among diseased versus non-diseased individuals.

Values much greater than 1 provide stronger evidence toward disease.
$med_m06_l31_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'lrminus',
  'theory',
  'Negative likelihood ratio',
  $med_m06_l31_s4_body$
The negative likelihood ratio is

$$
LR^-
=
\frac{1-Se}{Sp}.
$$

Values close to 0 provide strong evidence against disease.

A value near 1 means the negative result changes little.
$med_m06_l31_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'neutral',
  'theory',
  'Why LR = 1 is neutral evidence',
  $med_m06_l31_s5_body$
If

$$
LR=1,
$$

then the result is equally likely under disease and non-disease states.

Multiplying prior odds by 1 leaves them unchanged.

Thus:

$$
LR=1
$$

represents no diagnostic information.
$med_m06_l31_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'odds-bayes',
  'theory',
  'Bayes theorem in odds form',
  $med_m06_l31_s6_body$
Bayes updating can be written elegantly as

$$
\text{post-test odds}
=
\text{pre-test odds}
\times
LR.
$$

Then convert back:

$$
p_{\text{post}}
=
\frac{
O_{\text{post}}
}{
1+O_{\text{post}}
}.
$$

This separates prior disease probability from test evidence.
$med_m06_l31_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-positive',
  'worked_example',
  'Worked positive-test update',
  $med_m06_l31_s7_body$
Suppose pre-test probability is 20%.

Then prior odds are

$$
\frac{0.20}{0.80}=0.25.
$$

Suppose

$$
LR^+=6.
$$

Post-test odds are

$$
0.25\times6=1.5.
$$

Therefore post-test probability is

$$
\frac{1.5}{2.5}=0.60.
$$
$med_m06_l31_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-negative',
  'worked_example',
  'Worked negative-test update',
  $med_m06_l31_s8_body$
With the same 20% pre-test probability, prior odds are 0.25.

If

$$
LR^-=0.20,
$$

then post-test odds are

$$
0.25\times0.20=0.05.
$$

Thus post-test probability is

$$
\frac{0.05}{1.05}
\approx0.0476.
$$

The negative test lowers disease probability from 20% to about 4.8%.
$med_m06_l31_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'pretest',
  'application',
  'Pre-test probability is not optional',
  $med_m06_l31_s9_body$
A test result has different implications in different clinical settings.

The same $LR^+$ applied to:

- a 1% screening prevalence;
- a 20% primary-care suspicion;
- an 80% specialist-clinic suspicion

produces very different post-test probabilities.

Clinical context enters the calculation through pre-test probability.
$med_m06_l31_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'transport',
  'theory',
  'Likelihood ratios versus predictive values',
  $med_m06_l31_s10_body$
Predictive values depend directly on prevalence.

Likelihood ratios are functions of sensitivity and specificity and can sometimes transport more readily across populations.

However, if sensitivity or specificity changes because of spectrum effects, likelihood ratios change too.

They are not universally population-invariant.
$med_m06_l31_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sequential',
  'theory',
  'Sequential testing',
  $med_m06_l31_s11_body$
If two test results are conditionally independent given disease status, sequential updating can be written as

$$
O_{\text{post}}
=
O_{\text{pre}}
\times LR_1
\times LR_2.
$$

But this multiplication is invalid if the test results are strongly dependent and conditional independence is not plausible.
$med_m06_l31_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'continuous',
  'theory',
  'Continuous likelihood ratios',
  $med_m06_l31_s12_body$
Dichotomising a continuous biomarker discards information.

Instead, ranges or exact values can have different likelihood ratios.

A very abnormal test value may provide much stronger evidence than a barely positive value.

Threshold-based LR calculations are therefore simplifications.
$med_m06_l31_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'fagan',
  'application',
  'Fagan nomogram as a graphical Bayes tool',
  $med_m06_l31_s13_body$
A Fagan nomogram represents the relationship:

$$
\text{pre-test probability}
\rightarrow
\text{likelihood ratio}
\rightarrow
\text{post-test probability}.
$$

It is a visual implementation of odds-form Bayes theorem.

The mathematical relationship remains exact even when software replaces the paper nomogram.
$med_m06_l31_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'decision-threshold',
  'application',
  'Post-test probability should connect to action',
  $med_m06_l31_s14_body$
A diagnostic probability is useful when it informs a decision.

Possible thresholds include:

- below a value: rule out;
- above a value: treat or investigate;
- intermediate range: obtain another test.

These thresholds depend on consequences, not only statistical accuracy.
$med_m06_l31_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rule-in-out',
  'application',
  'Rule-in and rule-out heuristics',
  $med_m06_l31_s15_body$
High $LR^+$ values can support ruling in disease.

Very low $LR^-$ values can support ruling out disease.

But simplistic mnemonic thresholds should not replace direct probability calculations and clinical consequences.

The same LR can have different decision implications at different pre-test probabilities.
$med_m06_l31_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'uncertainty',
  'application',
  'Likelihood ratios also have uncertainty',
  $med_m06_l31_s16_body$
Sensitivity and specificity are estimated from finite samples, so $LR^+$ and $LR^-$ have sampling uncertainty.

Confidence intervals for LRs are often calculated on the log scale.

A diagnostic update should not be presented as more precise than the underlying data support.
$med_m06_l31_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python Bayes updating',
  $med_m06_l31_s17_body$
### R

```r
pre_odds <- p_pre / (1 - p_pre)
post_odds <- pre_odds * lr
p_post <- post_odds / (1 + post_odds)
```

### Python

```python
pre_odds = p_pre / (1 - p_pre)
post_odds = pre_odds * lr
p_post = post_odds / (1 + post_odds)
```
$med_m06_l31_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading likelihood-ratio claims',
  $med_m06_l31_s18_body$
Ask:

- what disease spectrum produced the LR?
- what threshold defined the test result?
- what pre-test probability is relevant?
- are multiple tests conditionally independent?
- are LR confidence intervals reported?
- what decision follows from the post-test probability?

Evidence updating must remain connected to the clinical setting.
$med_m06_l31_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common likelihood-ratio mistakes',
  $med_m06_l31_s19_body$
Frequent errors include:

- treating LR as probability;
- adding LRs instead of multiplying odds;
- forgetting to convert probability to odds;
- assuming LRs never vary across populations;
- multiplying dependent test LRs;
- ignoring uncertainty;
- reporting post-test probability without specifying the prior.

Likelihood ratios modify odds, not probabilities directly.
$med_m06_l31_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l31_s20_body$
The learner should:

1. derive $LR^+$ and $LR^-$;
2. explain neutral $LR=1$;
3. convert probability to odds;
4. perform odds-form Bayes updating;
5. convert back to probability;
6. compare PPV with LR interpretation;
7. update sequential tests carefully;
8. recognise spectrum effects;
9. include uncertainty;
10. connect post-test probability to decisions.

Mastery means treating diagnostic testing as formal evidence updating.
$med_m06_l31_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Continuous scores require threshold decisions',
  $med_m06_l32_s1_body$
Many tests produce a continuous score rather than an inherent positive/negative result.

A threshold $c$ converts the score into:

$$
T+ \iff X\ge c.
$$

Changing $c$ changes sensitivity and specificity.

ROC analysis summarises this trade-off across thresholds.

![ROC curve geometry](/academic/medstat-ug-101/m06/roc-curve-geometry.svg)
$med_m06_l32_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m06_l32_s2_body$
The learner should know:

$$
TPR=Se
$$

and

$$
FPR=1-Sp.
$$

Ask what happens to both when a positivity threshold is lowered.
$med_m06_l32_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'roc',
  'theory',
  'Constructing the ROC curve',
  $med_m06_l32_s3_body$
For each threshold $c$, calculate:

$$
TPR(c)=Se(c),
$$

and

$$
FPR(c)=1-Sp(c).
$$

Plot

$$
TPR(c)
$$

against

$$
FPR(c).
$$

The ROC curve therefore traces discrimination performance over all candidate thresholds.
$med_m06_l32_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'diagonal',
  'theory',
  'The no-discrimination line',
  $med_m06_l32_s4_body$
A classifier with no discriminative information has ROC behaviour near the diagonal:

$$
TPR=FPR.
$$

A perfect classifier reaches the upper-left corner:

$$
(FPR,TPR)=(0,1).
$$

Curves closer to the upper-left generally indicate stronger discrimination.
$med_m06_l32_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'auc',
  'theory',
  'Area under the ROC curve',
  $med_m06_l32_s5_body$
The AUC is

$$
AUC=\int_0^1 TPR(u)\,du,
$$

where $u$ denotes false-positive rate.

AUC values range from 0 to 1.

A value of 0.5 corresponds to random discrimination under usual orientation.
$med_m06_l32_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'probability-auc',
  'theory',
  'Probability interpretation of AUC',
  $med_m06_l32_s6_body$
For continuous scores under suitable conditions,

$$
AUC
=
P(X_D>X_{\bar D}),
$$

the probability that a randomly selected diseased individual has a higher score than a randomly selected non-diseased individual.

This links AUC to rank-based discrimination.
$med_m06_l32_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'auc-not-threshold',
  'theory',
  'AUC is threshold-free but decisions are not',
  $med_m06_l32_s7_body$
AUC averages discrimination across thresholds.

Clinical deployment uses a specific threshold or decision policy.

Two models with similar AUCs can behave differently in the clinically relevant threshold region.

Therefore AUC should not replace threshold-specific sensitivity, specificity and predictive values.
$med_m06_l32_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'youden',
  'theory',
  'Youden index',
  $med_m06_l32_s8_body$
Youden's index is

$$
J=Se+Sp-1.
$$

The threshold maximising $J$ maximises vertical distance from the no-discrimination line.

This gives equal importance to sensitivity and specificity.

That assumption may be inappropriate when false negatives and false positives have different consequences.
$med_m06_l32_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'threshold-cost',
  'theory',
  'Threshold choice is a decision problem',
  $med_m06_l32_s9_body$
Suppose false negatives are very costly.

Then a lower threshold may be justified to increase sensitivity, accepting more false positives.

If false positives trigger invasive procedures, specificity may deserve greater weight.

Optimal thresholds depend on:

- disease prevalence;
- consequences;
- treatment benefit;
- test costs;
- patient preferences.

Accuracy alone does not determine the decision.
$med_m06_l32_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked threshold comparison',
  $med_m06_l32_s10_body$
Suppose threshold A gives:

$$
Se=0.95,\qquad Sp=0.60.
$$

Threshold B gives:

$$
Se=0.80,\qquad Sp=0.90.
$$

Then:

$$
J_A=0.55,
$$

and

$$
J_B=0.70.
$$

Youden's criterion prefers B, but screening policy might still prefer A if missing disease is particularly harmful.
$med_m06_l32_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'calibration',
  'theory',
  'Discrimination is not calibration',
  $med_m06_l32_s11_body$
A model can rank patients correctly yet systematically overpredict or underpredict absolute risk.

Discrimination asks:

> Can the model separate higher-risk from lower-risk individuals?

Calibration asks:

> Do predicted probabilities agree with observed frequencies?

AUC assesses discrimination, not calibration.
$med_m06_l32_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'calibration-plot',
  'application',
  'Calibration plots',
  $med_m06_l32_s12_body$
A calibration plot compares predicted risk with observed risk across ranges of prediction.

Ideal calibration lies near:

$$
y=x.
$$

A model can have high AUC but poor calibration after transport to a new population.

Both dimensions should be evaluated for risk-prediction models.
$med_m06_l32_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'ROC curves are less prevalence-sensitive than predictive values',
  $med_m06_l32_s13_body$
Sensitivity and specificity condition on disease status, so ROC curves are not directly determined by prevalence.

However, deployment consequences are prevalence-sensitive because PPV and NPV change.

A model with unchanged ROC performance can produce very different clinical workloads in populations with different prevalence.
$med_m06_l32_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'comparison',
  'application',
  'Comparing ROC curves',
  $med_m06_l32_s14_body$
Differences between AUC estimates are subject to sampling uncertainty.

Methods such as DeLong's approach can compare correlated ROC curves when predictions are made on the same individuals.

A small numerical AUC difference should not be overinterpreted without uncertainty.
$med_m06_l32_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'optimism',
  'application',
  'Threshold selection and optimism',
  $med_m06_l32_s15_body$
Selecting a threshold and evaluating it on the same dataset can overstate performance.

Internal validation methods include:

- cross-validation;
- bootstrap validation;
- held-out validation.

External validation is needed to assess transportability to new settings.
$med_m06_l32_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'decision-curve',
  'application',
  'Decision-curve perspective',
  $med_m06_l32_s16_body$
Decision-curve analysis evaluates net benefit across decision thresholds.

It asks whether using a model improves decisions relative to strategies such as:

- treat all;
- treat none.

This goes beyond discrimination by incorporating consequences of false-positive and true-positive decisions.
$med_m06_l32_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python ROC analysis',
  $med_m06_l32_s17_body$
### R

```r
library(pROC)
roc_obj <- roc(disease, score)
auc(roc_obj)
```

### Python

```python
from sklearn.metrics import roc_curve, roc_auc_score

fpr, tpr, thresholds = roc_curve(disease, score)
auc = roc_auc_score(disease, score)
```

Threshold selection should follow the clinical objective, not merely maximise a software default.
$med_m06_l32_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading ROC studies critically',
  $med_m06_l32_s18_body$
Ask:

- was the model developed and evaluated on the same data?
- is AUC accompanied by CI?
- are calibration results shown?
- which threshold is proposed?
- what are sensitivity, specificity, PPV and NPV there?
- was threshold selection prespecified?
- is there external validation?

AUC alone is not a complete diagnostic-performance report.
$med_m06_l32_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common ROC/AUC mistakes',
  $med_m06_l32_s19_body$
Frequent errors include:

- interpreting AUC as accuracy at one threshold;
- assuming high AUC means good calibration;
- choosing a threshold solely by Youden index;
- ignoring prevalence when interpreting deployment;
- selecting and evaluating thresholds on the same data;
- assuming tiny AUC differences are clinically meaningful;
- treating discrimination as decision usefulness.

ROC analysis summarises ranking, not the whole clinical decision problem.
$med_m06_l32_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'M06 integrated mastery',
  $med_m06_l32_s20_body$
To complete M06, the learner should:

1. distinguish prevalence, risk, rate and odds;
2. calculate RD, RR, OR and rate ratios;
3. derive NNT/NNH from absolute effects;
4. calculate sensitivity, specificity, PPV and NPV;
5. derive predictive values through Bayes;
6. calculate likelihood ratios and post-test probabilities;
7. construct ROC logic across thresholds;
8. interpret AUC probabilistically;
9. distinguish discrimination from calibration;
10. choose thresholds based on consequences;
11. recognise diagnostic-study biases;
12. communicate absolute and relative clinical effects together.

Mastery means connecting measurement, inference and clinical decision-making.
$med_m06_l32_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32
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
  and m.module_key='M06'
  and l.lesson_number between 27 and 32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L27 · Teaching progression',
  $med_m06_l27_ti1_body$
Teach Frequency, Risk, Rate & Odds in Health Research from clinical question and denominator structure through mathematical definition, worked calculation, interpretation and assumption critique. Require the learner to name the conditioning population before using any formula.
$med_m06_l27_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L27 · Intuitive explanation',
  $med_m06_l27_ti2_body$
Begin with an intuitive clinical story using natural frequencies, person-time or a 2×2 table. Only then introduce symbolic notation so the learner sees what each denominator represents.
$med_m06_l27_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L27 · Formal mathematical explanation',
  $med_m06_l27_ti3_body$
Require the formal mathematical definition of every major measure in Frequency, Risk, Rate & Odds in Health Research, including parameter range, null value where applicable, transformation scale and relationship to neighbouring measures.
$med_m06_l27_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M06 · L27 · Misconception diagnostic',
  $med_m06_l27_ti4_body$
Diagnose confusion among risk, rate, odds, relative effect, absolute effect, sensitivity, specificity, predictive value and likelihood ratio. Require the learner to identify exactly which event appears after the conditioning bar.
$med_m06_l27_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L27 · Conceptual diagnostic',
  $med_m06_l27_ti5_body$
Present a biomedical vignette and require selection of the correct effect or diagnostic measure before any arithmetic. The learner must justify why competing measures answer different questions.
$med_m06_l27_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L27 · Derivation diagnostic',
  $med_m06_l27_ti6_body$
Require derivation of at least one central result in Frequency, Risk, Rate & Odds in Health Research from probability rules, a 2×2 table, Bayes theorem or log transformation.
$med_m06_l27_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L27 · Clinical interpretation diagnostic',
  $med_m06_l27_ti7_body$
Give a published-style estimate and ask for a clinically precise interpretation including time horizon, reference group, outcome orientation, baseline risk or prevalence where relevant.
$med_m06_l27_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M06 · L27 · Intervention strategy',
  $med_m06_l27_ti8_body$
If the learner is stuck, reconstruct the problem with 100 or 1,000 hypothetical patients. Natural frequencies should be used to repair denominator and conditioning errors.
$med_m06_l27_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M06 · L27 · Socratic sequence',
  $med_m06_l27_ti9_body$
Ask sequentially: What is the population? What is the event? What is conditioned on? Is time represented? What is the null value? What changes if baseline risk or prevalence changes?
$med_m06_l27_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L27 · Computation diagnostic',
  $med_m06_l27_ti10_body$
Use R or Python to reproduce at least one calculation. The learner must first predict whether the result should increase, decrease or remain invariant when prevalence, threshold or baseline risk changes.
$med_m06_l27_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L27 · Visual teaching protocol',
  $med_m06_l27_ti11_body$
Use the linked M06 visual to map the measure. Then hide it and require reconstruction of numerator, denominator, arrows and transformations without assistance.
$med_m06_l27_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L27 · Workshop protocol',
  $med_m06_l27_ti12_body$
Workshop protocol: design → raw counts → denominators → estimand → formula → computation → CI/uncertainty → clinical interpretation → assumption/bias stress test.
$med_m06_l27_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L27 · Research-paper critique protocol',
  $med_m06_l27_ti13_body$
Research-paper critique: identify effect scale, reference group, follow-up, prevalence, threshold, reference standard, uncertainty, transportability and whether statistical claims exceed the design.
$med_m06_l27_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M06 · L27 · Mastery criterion',
  $med_m06_l27_ti14_body$
Mastery requires correct denominator selection, derivation, computation, translation into clinical language, recognition of prevalence/baseline-risk dependence, uncertainty interpretation and explicit discussion of design bias.
$med_m06_l27_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=27;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L28 · Teaching progression',
  $med_m06_l28_ti1_body$
Teach Risk Difference, Risk Ratio, Odds Ratio & Rate Ratio from clinical question and denominator structure through mathematical definition, worked calculation, interpretation and assumption critique. Require the learner to name the conditioning population before using any formula.
$med_m06_l28_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L28 · Intuitive explanation',
  $med_m06_l28_ti2_body$
Begin with an intuitive clinical story using natural frequencies, person-time or a 2×2 table. Only then introduce symbolic notation so the learner sees what each denominator represents.
$med_m06_l28_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L28 · Formal mathematical explanation',
  $med_m06_l28_ti3_body$
Require the formal mathematical definition of every major measure in Risk Difference, Risk Ratio, Odds Ratio & Rate Ratio, including parameter range, null value where applicable, transformation scale and relationship to neighbouring measures.
$med_m06_l28_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M06 · L28 · Misconception diagnostic',
  $med_m06_l28_ti4_body$
Diagnose confusion among risk, rate, odds, relative effect, absolute effect, sensitivity, specificity, predictive value and likelihood ratio. Require the learner to identify exactly which event appears after the conditioning bar.
$med_m06_l28_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L28 · Conceptual diagnostic',
  $med_m06_l28_ti5_body$
Present a biomedical vignette and require selection of the correct effect or diagnostic measure before any arithmetic. The learner must justify why competing measures answer different questions.
$med_m06_l28_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L28 · Derivation diagnostic',
  $med_m06_l28_ti6_body$
Require derivation of at least one central result in Risk Difference, Risk Ratio, Odds Ratio & Rate Ratio from probability rules, a 2×2 table, Bayes theorem or log transformation.
$med_m06_l28_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L28 · Clinical interpretation diagnostic',
  $med_m06_l28_ti7_body$
Give a published-style estimate and ask for a clinically precise interpretation including time horizon, reference group, outcome orientation, baseline risk or prevalence where relevant.
$med_m06_l28_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M06 · L28 · Intervention strategy',
  $med_m06_l28_ti8_body$
If the learner is stuck, reconstruct the problem with 100 or 1,000 hypothetical patients. Natural frequencies should be used to repair denominator and conditioning errors.
$med_m06_l28_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M06 · L28 · Socratic sequence',
  $med_m06_l28_ti9_body$
Ask sequentially: What is the population? What is the event? What is conditioned on? Is time represented? What is the null value? What changes if baseline risk or prevalence changes?
$med_m06_l28_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L28 · Computation diagnostic',
  $med_m06_l28_ti10_body$
Use R or Python to reproduce at least one calculation. The learner must first predict whether the result should increase, decrease or remain invariant when prevalence, threshold or baseline risk changes.
$med_m06_l28_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L28 · Visual teaching protocol',
  $med_m06_l28_ti11_body$
Use the linked M06 visual to map the measure. Then hide it and require reconstruction of numerator, denominator, arrows and transformations without assistance.
$med_m06_l28_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L28 · Workshop protocol',
  $med_m06_l28_ti12_body$
Workshop protocol: design → raw counts → denominators → estimand → formula → computation → CI/uncertainty → clinical interpretation → assumption/bias stress test.
$med_m06_l28_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L28 · Research-paper critique protocol',
  $med_m06_l28_ti13_body$
Research-paper critique: identify effect scale, reference group, follow-up, prevalence, threshold, reference standard, uncertainty, transportability and whether statistical claims exceed the design.
$med_m06_l28_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M06 · L28 · Mastery criterion',
  $med_m06_l28_ti14_body$
Mastery requires correct denominator selection, derivation, computation, translation into clinical language, recognition of prevalence/baseline-risk dependence, uncertainty interpretation and explicit discussion of design bias.
$med_m06_l28_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=28;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L29 · Teaching progression',
  $med_m06_l29_ti1_body$
Teach NNT, NNH & Clinically Interpretable Absolute Effects from clinical question and denominator structure through mathematical definition, worked calculation, interpretation and assumption critique. Require the learner to name the conditioning population before using any formula.
$med_m06_l29_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L29 · Intuitive explanation',
  $med_m06_l29_ti2_body$
Begin with an intuitive clinical story using natural frequencies, person-time or a 2×2 table. Only then introduce symbolic notation so the learner sees what each denominator represents.
$med_m06_l29_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L29 · Formal mathematical explanation',
  $med_m06_l29_ti3_body$
Require the formal mathematical definition of every major measure in NNT, NNH & Clinically Interpretable Absolute Effects, including parameter range, null value where applicable, transformation scale and relationship to neighbouring measures.
$med_m06_l29_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M06 · L29 · Misconception diagnostic',
  $med_m06_l29_ti4_body$
Diagnose confusion among risk, rate, odds, relative effect, absolute effect, sensitivity, specificity, predictive value and likelihood ratio. Require the learner to identify exactly which event appears after the conditioning bar.
$med_m06_l29_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L29 · Conceptual diagnostic',
  $med_m06_l29_ti5_body$
Present a biomedical vignette and require selection of the correct effect or diagnostic measure before any arithmetic. The learner must justify why competing measures answer different questions.
$med_m06_l29_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L29 · Derivation diagnostic',
  $med_m06_l29_ti6_body$
Require derivation of at least one central result in NNT, NNH & Clinically Interpretable Absolute Effects from probability rules, a 2×2 table, Bayes theorem or log transformation.
$med_m06_l29_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L29 · Clinical interpretation diagnostic',
  $med_m06_l29_ti7_body$
Give a published-style estimate and ask for a clinically precise interpretation including time horizon, reference group, outcome orientation, baseline risk or prevalence where relevant.
$med_m06_l29_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M06 · L29 · Intervention strategy',
  $med_m06_l29_ti8_body$
If the learner is stuck, reconstruct the problem with 100 or 1,000 hypothetical patients. Natural frequencies should be used to repair denominator and conditioning errors.
$med_m06_l29_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M06 · L29 · Socratic sequence',
  $med_m06_l29_ti9_body$
Ask sequentially: What is the population? What is the event? What is conditioned on? Is time represented? What is the null value? What changes if baseline risk or prevalence changes?
$med_m06_l29_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L29 · Computation diagnostic',
  $med_m06_l29_ti10_body$
Use R or Python to reproduce at least one calculation. The learner must first predict whether the result should increase, decrease or remain invariant when prevalence, threshold or baseline risk changes.
$med_m06_l29_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L29 · Visual teaching protocol',
  $med_m06_l29_ti11_body$
Use the linked M06 visual to map the measure. Then hide it and require reconstruction of numerator, denominator, arrows and transformations without assistance.
$med_m06_l29_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L29 · Workshop protocol',
  $med_m06_l29_ti12_body$
Workshop protocol: design → raw counts → denominators → estimand → formula → computation → CI/uncertainty → clinical interpretation → assumption/bias stress test.
$med_m06_l29_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L29 · Research-paper critique protocol',
  $med_m06_l29_ti13_body$
Research-paper critique: identify effect scale, reference group, follow-up, prevalence, threshold, reference standard, uncertainty, transportability and whether statistical claims exceed the design.
$med_m06_l29_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M06 · L29 · Mastery criterion',
  $med_m06_l29_ti14_body$
Mastery requires correct denominator selection, derivation, computation, translation into clinical language, recognition of prevalence/baseline-risk dependence, uncertainty interpretation and explicit discussion of design bias.
$med_m06_l29_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=29;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L30 · Teaching progression',
  $med_m06_l30_ti1_body$
Teach Sensitivity, Specificity & Predictive Values from clinical question and denominator structure through mathematical definition, worked calculation, interpretation and assumption critique. Require the learner to name the conditioning population before using any formula.
$med_m06_l30_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L30 · Intuitive explanation',
  $med_m06_l30_ti2_body$
Begin with an intuitive clinical story using natural frequencies, person-time or a 2×2 table. Only then introduce symbolic notation so the learner sees what each denominator represents.
$med_m06_l30_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L30 · Formal mathematical explanation',
  $med_m06_l30_ti3_body$
Require the formal mathematical definition of every major measure in Sensitivity, Specificity & Predictive Values, including parameter range, null value where applicable, transformation scale and relationship to neighbouring measures.
$med_m06_l30_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M06 · L30 · Misconception diagnostic',
  $med_m06_l30_ti4_body$
Diagnose confusion among risk, rate, odds, relative effect, absolute effect, sensitivity, specificity, predictive value and likelihood ratio. Require the learner to identify exactly which event appears after the conditioning bar.
$med_m06_l30_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L30 · Conceptual diagnostic',
  $med_m06_l30_ti5_body$
Present a biomedical vignette and require selection of the correct effect or diagnostic measure before any arithmetic. The learner must justify why competing measures answer different questions.
$med_m06_l30_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L30 · Derivation diagnostic',
  $med_m06_l30_ti6_body$
Require derivation of at least one central result in Sensitivity, Specificity & Predictive Values from probability rules, a 2×2 table, Bayes theorem or log transformation.
$med_m06_l30_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L30 · Clinical interpretation diagnostic',
  $med_m06_l30_ti7_body$
Give a published-style estimate and ask for a clinically precise interpretation including time horizon, reference group, outcome orientation, baseline risk or prevalence where relevant.
$med_m06_l30_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M06 · L30 · Intervention strategy',
  $med_m06_l30_ti8_body$
If the learner is stuck, reconstruct the problem with 100 or 1,000 hypothetical patients. Natural frequencies should be used to repair denominator and conditioning errors.
$med_m06_l30_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M06 · L30 · Socratic sequence',
  $med_m06_l30_ti9_body$
Ask sequentially: What is the population? What is the event? What is conditioned on? Is time represented? What is the null value? What changes if baseline risk or prevalence changes?
$med_m06_l30_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L30 · Computation diagnostic',
  $med_m06_l30_ti10_body$
Use R or Python to reproduce at least one calculation. The learner must first predict whether the result should increase, decrease or remain invariant when prevalence, threshold or baseline risk changes.
$med_m06_l30_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L30 · Visual teaching protocol',
  $med_m06_l30_ti11_body$
Use the linked M06 visual to map the measure. Then hide it and require reconstruction of numerator, denominator, arrows and transformations without assistance.
$med_m06_l30_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L30 · Workshop protocol',
  $med_m06_l30_ti12_body$
Workshop protocol: design → raw counts → denominators → estimand → formula → computation → CI/uncertainty → clinical interpretation → assumption/bias stress test.
$med_m06_l30_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L30 · Research-paper critique protocol',
  $med_m06_l30_ti13_body$
Research-paper critique: identify effect scale, reference group, follow-up, prevalence, threshold, reference standard, uncertainty, transportability and whether statistical claims exceed the design.
$med_m06_l30_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M06 · L30 · Mastery criterion',
  $med_m06_l30_ti14_body$
Mastery requires correct denominator selection, derivation, computation, translation into clinical language, recognition of prevalence/baseline-risk dependence, uncertainty interpretation and explicit discussion of design bias.
$med_m06_l30_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=30;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L31 · Teaching progression',
  $med_m06_l31_ti1_body$
Teach Likelihood Ratios, Bayes Updating & Post-Test Probability from clinical question and denominator structure through mathematical definition, worked calculation, interpretation and assumption critique. Require the learner to name the conditioning population before using any formula.
$med_m06_l31_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L31 · Intuitive explanation',
  $med_m06_l31_ti2_body$
Begin with an intuitive clinical story using natural frequencies, person-time or a 2×2 table. Only then introduce symbolic notation so the learner sees what each denominator represents.
$med_m06_l31_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L31 · Formal mathematical explanation',
  $med_m06_l31_ti3_body$
Require the formal mathematical definition of every major measure in Likelihood Ratios, Bayes Updating & Post-Test Probability, including parameter range, null value where applicable, transformation scale and relationship to neighbouring measures.
$med_m06_l31_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M06 · L31 · Misconception diagnostic',
  $med_m06_l31_ti4_body$
Diagnose confusion among risk, rate, odds, relative effect, absolute effect, sensitivity, specificity, predictive value and likelihood ratio. Require the learner to identify exactly which event appears after the conditioning bar.
$med_m06_l31_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L31 · Conceptual diagnostic',
  $med_m06_l31_ti5_body$
Present a biomedical vignette and require selection of the correct effect or diagnostic measure before any arithmetic. The learner must justify why competing measures answer different questions.
$med_m06_l31_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L31 · Derivation diagnostic',
  $med_m06_l31_ti6_body$
Require derivation of at least one central result in Likelihood Ratios, Bayes Updating & Post-Test Probability from probability rules, a 2×2 table, Bayes theorem or log transformation.
$med_m06_l31_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L31 · Clinical interpretation diagnostic',
  $med_m06_l31_ti7_body$
Give a published-style estimate and ask for a clinically precise interpretation including time horizon, reference group, outcome orientation, baseline risk or prevalence where relevant.
$med_m06_l31_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M06 · L31 · Intervention strategy',
  $med_m06_l31_ti8_body$
If the learner is stuck, reconstruct the problem with 100 or 1,000 hypothetical patients. Natural frequencies should be used to repair denominator and conditioning errors.
$med_m06_l31_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M06 · L31 · Socratic sequence',
  $med_m06_l31_ti9_body$
Ask sequentially: What is the population? What is the event? What is conditioned on? Is time represented? What is the null value? What changes if baseline risk or prevalence changes?
$med_m06_l31_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L31 · Computation diagnostic',
  $med_m06_l31_ti10_body$
Use R or Python to reproduce at least one calculation. The learner must first predict whether the result should increase, decrease or remain invariant when prevalence, threshold or baseline risk changes.
$med_m06_l31_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L31 · Visual teaching protocol',
  $med_m06_l31_ti11_body$
Use the linked M06 visual to map the measure. Then hide it and require reconstruction of numerator, denominator, arrows and transformations without assistance.
$med_m06_l31_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L31 · Workshop protocol',
  $med_m06_l31_ti12_body$
Workshop protocol: design → raw counts → denominators → estimand → formula → computation → CI/uncertainty → clinical interpretation → assumption/bias stress test.
$med_m06_l31_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L31 · Research-paper critique protocol',
  $med_m06_l31_ti13_body$
Research-paper critique: identify effect scale, reference group, follow-up, prevalence, threshold, reference standard, uncertainty, transportability and whether statistical claims exceed the design.
$med_m06_l31_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M06 · L31 · Mastery criterion',
  $med_m06_l31_ti14_body$
Mastery requires correct denominator selection, derivation, computation, translation into clinical language, recognition of prevalence/baseline-risk dependence, uncertainty interpretation and explicit discussion of design bias.
$med_m06_l31_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=31;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L32 · Teaching progression',
  $med_m06_l32_ti1_body$
Teach ROC Curves, AUC, Thresholds & Diagnostic Decision-Making from clinical question and denominator structure through mathematical definition, worked calculation, interpretation and assumption critique. Require the learner to name the conditioning population before using any formula.
$med_m06_l32_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L32 · Intuitive explanation',
  $med_m06_l32_ti2_body$
Begin with an intuitive clinical story using natural frequencies, person-time or a 2×2 table. Only then introduce symbolic notation so the learner sees what each denominator represents.
$med_m06_l32_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L32 · Formal mathematical explanation',
  $med_m06_l32_ti3_body$
Require the formal mathematical definition of every major measure in ROC Curves, AUC, Thresholds & Diagnostic Decision-Making, including parameter range, null value where applicable, transformation scale and relationship to neighbouring measures.
$med_m06_l32_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M06 · L32 · Misconception diagnostic',
  $med_m06_l32_ti4_body$
Diagnose confusion among risk, rate, odds, relative effect, absolute effect, sensitivity, specificity, predictive value and likelihood ratio. Require the learner to identify exactly which event appears after the conditioning bar.
$med_m06_l32_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L32 · Conceptual diagnostic',
  $med_m06_l32_ti5_body$
Present a biomedical vignette and require selection of the correct effect or diagnostic measure before any arithmetic. The learner must justify why competing measures answer different questions.
$med_m06_l32_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L32 · Derivation diagnostic',
  $med_m06_l32_ti6_body$
Require derivation of at least one central result in ROC Curves, AUC, Thresholds & Diagnostic Decision-Making from probability rules, a 2×2 table, Bayes theorem or log transformation.
$med_m06_l32_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L32 · Clinical interpretation diagnostic',
  $med_m06_l32_ti7_body$
Give a published-style estimate and ask for a clinically precise interpretation including time horizon, reference group, outcome orientation, baseline risk or prevalence where relevant.
$med_m06_l32_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M06 · L32 · Intervention strategy',
  $med_m06_l32_ti8_body$
If the learner is stuck, reconstruct the problem with 100 or 1,000 hypothetical patients. Natural frequencies should be used to repair denominator and conditioning errors.
$med_m06_l32_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M06 · L32 · Socratic sequence',
  $med_m06_l32_ti9_body$
Ask sequentially: What is the population? What is the event? What is conditioned on? Is time represented? What is the null value? What changes if baseline risk or prevalence changes?
$med_m06_l32_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M06 · L32 · Computation diagnostic',
  $med_m06_l32_ti10_body$
Use R or Python to reproduce at least one calculation. The learner must first predict whether the result should increase, decrease or remain invariant when prevalence, threshold or baseline risk changes.
$med_m06_l32_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L32 · Visual teaching protocol',
  $med_m06_l32_ti11_body$
Use the linked M06 visual to map the measure. Then hide it and require reconstruction of numerator, denominator, arrows and transformations without assistance.
$med_m06_l32_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M06 · L32 · Workshop protocol',
  $med_m06_l32_ti12_body$
Workshop protocol: design → raw counts → denominators → estimand → formula → computation → CI/uncertainty → clinical interpretation → assumption/bias stress test.
$med_m06_l32_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M06 · L32 · Research-paper critique protocol',
  $med_m06_l32_ti13_body$
Research-paper critique: identify effect scale, reference group, follow-up, prevalence, threshold, reference standard, uncertainty, transportability and whether statistical claims exceed the design.
$med_m06_l32_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M06 · L32 · Mastery criterion',
  $med_m06_l32_ti14_body$
Mastery requires correct denominator selection, derivation, computation, translation into clinical language, recognition of prevalence/baseline-risk dependence, uncertainty interpretation and explicit discussion of design bias.
$med_m06_l32_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M06'
  and l.lesson_number=32;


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
    and m.module_key='M06'
    and l.lesson_number between 27 and 32;

  if v_lessons <> 6 then
    raise exception 'MEDSTAT M06 expected 6 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M06'
    and l.lesson_number between 27 and 32;

  if v_sections <> 120 then
    raise exception 'MEDSTAT M06 expected 120 sections, found %.',v_sections;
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
      and m.module_key='M06'
      and l.lesson_number between 27 and 32
    group by l.id
  ) x;

  if v_min_sections <> 20 or v_max_sections <> 20 then
    raise exception 'MEDSTAT M06 expected exactly 20 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M06'
    and l.lesson_number between 27 and 32;

  if v_ti <> 84 then
    raise exception 'MEDSTAT M06 expected 84 teaching-intelligence records, found %.',v_ti;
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
      and m.module_key='M06'
      and l.lesson_number between 27 and 32
    group by l.id
  ) x;

  if v_min_ti <> 14 or v_max_ti <> 14 then
    raise exception 'MEDSTAT M06 expected exactly 14 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M06'
    and l.lesson_number between 27 and 32
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M06'
    and l.lesson_number between 27 and 32
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M06 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
