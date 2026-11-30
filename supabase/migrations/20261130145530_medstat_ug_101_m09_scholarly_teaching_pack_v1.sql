-- MAT MEDSTAT-UG-101 M09 · corrected production-aligned scholarly pack
-- Production lesson titles verified before first production deployment
-- 130 scholarly sections · 100 teaching-intelligence records · 14 visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09'
    and l.lesson_number between 44 and 48;

  if v_count <> 5 then
    raise exception 'MEDSTAT M09 identity gate failed: expected lessons 44-48, found %.',v_count;
  end if;
end;
$identity$;


with u(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (44,350,5,'Teach missingness as a data-generating process: quantify patterns, distinguish MCAR/MAR/MNAR, understand complete-case assumptions, construct multiple-imputation workflows, diagnose imputation quality and run principled sensitivity analyses.','Diagnose missing-data structure, justify a primary strategy, implement or critique complete-case and multiple-imputation analyses, and assess robustness to MNAR departures.'),
  (45,360,5,'Teach sample-size planning from estimand and clinically meaningful effect through variability, event rates, alpha, power, precision, attrition, cluster design effects and simulation.','Calculate and critique sample-size, power and precision requirements for means, proportions, clustered and survival studies and understand sensitivity to planning assumptions.'),
  (46,360,5,'Teach prespecified statistical analysis planning, primary and secondary estimands, subgroup interactions, multiplicity control, protocol deviations and transparent reporting.','Write and critique a statistical analysis plan, distinguish confirmatory from exploratory analyses, handle subgroup claims and multiplicity, and document deviations transparently.'),
  (47,360,5,'Teach reproducible medical statistics from immutable raw data through scripted cleaning, validation, modelling, programmatic outputs, software environments, version control and effect-size-first reporting.','Build a reproducible R/Python workflow and communicate results with traceable code, correct effect scales, uncertainty, diagnostics and limitations.'),
  (48,420,5,'Run a complete synthetic medical-statistics case study from data audit and estimand through descriptive analysis, regression, diagnostics, missing data, survival analysis, sensitivity analyses, reproducibility and critical appraisal.','Integrate the full course into one defensible analysis and critique the validity, robustness and reporting of medical-statistical evidence.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from u
join public.academic_course_modules m on m.module_key='M09'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Why missing data are a statistical problem',
  $med_m09_l44_s1$
### Core principle
Missing values alter both information and the population represented by the analysis. The central question is why values are missing and whether the missingness process is related to observed or unobserved data.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **why missing data are a statistical problem** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s1$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'notation',
  'theory',
  'Missingness indicators',
  $med_m09_l44_s2$
### Core principle
Introduce an indicator R for whether a value is observed. Missing-data mechanisms are statements about how the distribution of R depends on observed and unobserved variables.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
Let

$$
R_i=
\begin{cases}
1,&\text{value observed}\\
0,&\text{value missing}.
\end{cases}
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **missingness indicators** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s2$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'patterns',
  'application',
  'Describe missingness patterns',
  $med_m09_l44_s3$
### Core principle
Tabulate missing counts and percentages by variable, treatment, site, outcome status and follow-up time. Joint missingness patterns can reveal structure that a single percentage hides.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **describe missingness patterns** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s3$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'visualise',
  'application',
  'Visualise missingness',
  $med_m09_l44_s4$
### Core principle
Use missingness matrices, pattern plots and observed-covariate comparisons to reveal where missingness concentrates.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **visualise missingness** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s4$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mcar',
  'theory',
  'Missing completely at random',
  $med_m09_l44_s5$
### Core principle
MCAR means missingness does not depend on observed or unobserved analysis values. It is strong and should be justified from the data-collection process.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
Conceptually,

$$
P(R\mid Y_{\mathrm{obs}},Y_{\mathrm{mis}},X)=P(R).
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **missing completely at random** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s5$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mar',
  'theory',
  'Missing at random',
  $med_m09_l44_s6$
### Core principle
MAR permits missingness to depend on observed variables but not on the missing value after conditioning on observed information.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
Under MAR,

$$
P(R\mid Y_{\mathrm{obs}},Y_{\mathrm{mis}},X)
=
P(R\mid Y_{\mathrm{obs}},X).
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **missing at random** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s6$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mnar',
  'theory',
  'Missing not at random',
  $med_m09_l44_s7$
### Core principle
MNAR permits missingness to depend on the unobserved value itself even after conditioning on observed information.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **missing not at random** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s7$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mechanism-method',
  'theory',
  'Mechanism is not method',
  $med_m09_l44_s8$
### Core principle
MCAR, MAR and MNAR describe assumptions about missingness; complete-case analysis, likelihood methods, imputation and weighting are analysis strategies.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **mechanism is not method** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s8$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'complete-case',
  'application',
  'Complete-case analysis',
  $med_m09_l44_s9$
### Core principle
Complete-case analysis restricts to records with all required variables. It can lose precision and change the analysed population.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **complete-case analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s9$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cc-validity',
  'theory',
  'When complete-case analysis can be valid',
  $med_m09_l44_s10$
### Core principle
Validity of complete-case analysis depends on the estimand, model and relation between inclusion, outcome and covariates; it is not governed by one universal slogan.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **when complete-case analysis can be valid** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s10$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'available-case',
  'application',
  'Available-case descriptive summaries',
  $med_m09_l44_s11$
### Core principle
Different summaries may legitimately use different denominators, but those denominators must be visible.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **available-case descriptive summaries** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s11$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'single-imputation',
  'theory',
  'Why single mean imputation fails',
  $med_m09_l44_s12$
### Core principle
Single deterministic imputation suppresses missing-data uncertainty and can distort variance, covariance and regression relationships.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **why single mean imputation fails** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s12$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mi-core',
  'theory',
  'Multiple imputation concept',
  $med_m09_l44_s13$
### Core principle
Multiple imputation generates several plausible completed datasets, analyses each one and combines results to propagate uncertainty due to missing values.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For $m$ imputations,

$$
\bar Q=\frac{1}{m}\sum_{k=1}^{m}Q_k.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **multiple imputation concept** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s13$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rubin',
  'theory',
  'Pooling multiple-imputation estimates',
  $med_m09_l44_s14$
### Core principle
Rubin-style pooling combines average within-imputation variance with between-imputation variability.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
With within-imputation variance $\bar U$ and between-imputation variance $B$,

$$
T=\bar U+\left(1+\frac{1}{m}\right)B.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **pooling multiple-imputation estimates** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s14$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'imputation-model',
  'application',
  'Build an imputation model',
  $med_m09_l44_s15$
### Core principle
Include analysis variables, predictors of missingness, predictors of missing values and useful auxiliary variables.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **build an imputation model** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s15$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'outcome-in-imputation',
  'application',
  'Include outcomes when imputing covariates',
  $med_m09_l44_s16$
### Core principle
The outcome often contains information about missing covariates and generally belongs in the imputation model when appropriate.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **include outcomes when imputing covariates** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s16$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'types',
  'application',
  'Respect variable types',
  $med_m09_l44_s17$
### Core principle
Binary, ordinal, nominal and continuous variables need compatible imputation models and clinically plausible support.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **respect variable types** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s17$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'interactions',
  'application',
  'Preserve nonlinearities and interactions',
  $med_m09_l44_s18$
### Core principle
The imputation strategy should be compatible with important nonlinear or interaction structure in the analysis model.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **preserve nonlinearities and interactions** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s18$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'number-imputations',
  'application',
  'Choose number of imputations',
  $med_m09_l44_s19$
### Core principle
Use enough imputations that Monte Carlo error from the imputation procedure is negligible relative to inferential uncertainty.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **choose number of imputations** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s19$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'diagnostics',
  'application',
  'Diagnose imputation quality',
  $med_m09_l44_s20$
### Core principle
Compare observed and imputed distributions, inspect convergence or trace behaviour where relevant, and check clinical plausibility.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **diagnose imputation quality** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s20$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'weighting',
  'application',
  'Inverse-probability weighting for missingness',
  $med_m09_l44_s21$
### Core principle
Weight observed cases by the inverse estimated probability of being observed to represent the target population under model assumptions.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
If $\pi_i=P(R_i=1\mid X_i)$,

$$
w_i=\frac{1}{\pi_i}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **inverse-probability weighting for missingness** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s21$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'likelihood',
  'theory',
  'Likelihood-based incomplete-data analysis',
  $med_m09_l44_s22$
### Core principle
Some longitudinal and likelihood-based models can use partially observed records directly under explicit model and MAR-type assumptions.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **likelihood-based incomplete-data analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s22$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mnar-sensitivity',
  'application',
  'MNAR sensitivity analysis',
  $med_m09_l44_s23$
### Core principle
Because MNAR assumptions are not identified from observed data alone, vary plausible departure parameters and examine tipping points.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **mnar sensitivity analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s23$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'pattern-mixture',
  'theory',
  'Pattern-mixture sensitivity models',
  $med_m09_l44_s24$
### Core principle
Pattern-mixture approaches model outcomes by missingness pattern and impose interpretable assumptions linking observed and unobserved components.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **pattern-mixture sensitivity models** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s24$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'reporting',
  'application',
  'Report missing data transparently',
  $med_m09_l44_s25$
### Core principle
Report amount, pattern, assumed mechanism, primary method, model variables, diagnostics and sensitivity analyses.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **report missing data transparently** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s25$,
  250,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Lesson 44 mastery',
  $med_m09_l44_s26$
### Core principle
Move from missingness description to mechanism, primary method, diagnostics and an explicit MNAR sensitivity analysis.

### Medical-statistics context
In Missing Data Mechanisms & Practical Strategies, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **lesson 44 mastery** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l44_s26$,
  260,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Sample size is an information problem',
  $med_m09_l45_s1$
### Core principle
Sample-size planning begins with the primary estimand, clinically meaningful effect or precision target, and the design that will generate information.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **sample size is an information problem** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s1$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ingredients',
  'theory',
  'Ingredients of a sample-size calculation',
  $med_m09_l45_s2$
### Core principle
Identify target effect or precision, variance or event-rate assumptions, significance level, desired power, allocation and analysis structure.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **ingredients of a sample-size calculation** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s2$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Type I error in planning',
  $med_m09_l45_s3$
### Core principle
The significance level controls the long-run false-rejection probability under the null and affects the critical value used in planning.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **type i error in planning** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s3$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Type II error and power',
  $med_m09_l45_s4$
### Core principle
Power is the probability that the planned procedure rejects the null at a specified alternative effect.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **type ii error and power** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s4$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Clinically meaningful effect',
  $med_m09_l45_s5$
### Core principle
The target effect should be scientifically meaningful rather than selected because it produces a convenient sample size.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **clinically meaningful effect** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s5$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mean-precision',
  'derivation',
  'Precision planning for one mean',
  $med_m09_l45_s6$
### Core principle
For a mean, desired confidence-interval half-width links standard deviation, critical value and sample size.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For approximate 95% precision,

$$
E=z_{0.975}\frac{\sigma}{\sqrt n},
\qquad
n\approx\left(\frac{z_{0.975}\sigma}{E}\right)^2.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **precision planning for one mean** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s6$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'two-means',
  'derivation',
  'Two independent means',
  $med_m09_l45_s7$
### Core principle
For equal-sized groups, required sample size increases with variance and decreases approximately with the square of the target mean difference.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For equal group sizes,

$$
n\approx
\frac{2\sigma^2(z_{1-\alpha/2}+z_{1-\beta})^2}{\Delta^2}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **two independent means** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s7$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Paired designs and within-person correlation',
  $med_m09_l45_s8$
### Core principle
Paired designs use the variability of within-person differences and can be more efficient when repeated measurements are strongly correlated.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For paired differences $D$,

$$
SE(\bar D)=\frac{s_D}{\sqrt n}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **paired designs and within-person correlation** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s8$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'one-proportion',
  'derivation',
  'Precision for one proportion',
  $med_m09_l45_s9$
### Core principle
Planning precision for a proportion depends on p(1-p) and is most variable near p=0.5.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
Approximate precision planning uses

$$
n\approx
\frac{z_{0.975}^2p(1-p)}{E^2}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **precision for one proportion** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s9$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'two-proportions',
  'derivation',
  'Comparing two proportions',
  $med_m09_l45_s10$
### Core principle
Power depends on baseline risk and the effect scale; the same absolute difference can imply different relative effects.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **comparing two proportions** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s10$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'noninferiority',
  'theory',
  'Non-inferiority planning',
  $med_m09_l45_s11$
### Core principle
A non-inferiority margin must represent the largest clinically acceptable loss and should be justified before outcome data are inspected.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **non-inferiority planning** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s11$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'equivalence',
  'theory',
  'Equivalence planning',
  $med_m09_l45_s12$
### Core principle
Equivalence requires evidence that the effect lies within both sides of a prespecified clinically acceptable interval.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **equivalence planning** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s12$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'attrition',
  'application',
  'Inflate for attrition',
  $med_m09_l45_s13$
### Core principle
Recruitment targets should account for expected loss of analysable information while recognising that inflation does not remove attrition bias.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
If required analysable size is $n_a$ and retention is $r$,

$$
n_{\mathrm{recruit}}\approx\frac{n_a}{r}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **inflate for attrition** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s13$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cluster',
  'derivation',
  'Cluster-randomised design effect',
  $med_m09_l45_s14$
### Core principle
Intracluster correlation reduces effective information because participants within the same cluster are correlated.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For equal cluster size $m$ and ICC $\rho$,

$$
DE=1+(m-1)\rho.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **cluster-randomised design effect** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s14$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'unequal-clusters',
  'theory',
  'Unequal cluster sizes',
  $med_m09_l45_s15$
### Core principle
Variation in cluster size can further reduce efficiency and may require specialised planning beyond a simple design-effect formula.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **unequal cluster sizes** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s15$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'crossover',
  'theory',
  'Crossover and repeated-measures designs',
  $med_m09_l45_s16$
### Core principle
Within-person designs can improve efficiency but require plausible assumptions about carryover, period effects and measurement stability.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **crossover and repeated-measures designs** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s16$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'survival-events',
  'theory',
  'Survival power is event driven',
  $med_m09_l45_s17$
### Core principle
For many proportional-hazards comparisons, the number of observed events drives power more directly than total recruitment.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
Under a proportional-hazards approximation,

$$
D\propto
\frac{(z_{1-\alpha/2}+z_{1-\beta})^2}
{(\log HR)^2}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **survival power is event driven** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s17$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'followup',
  'application',
  'Follow-up duration and event yield',
  $med_m09_l45_s18$
### Core principle
Longer follow-up may generate more events but can also increase attrition and change the scientific horizon of the estimand.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **follow-up duration and event yield** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s18$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multiple-outcomes',
  'application',
  'Multiplicity and sample size',
  $med_m09_l45_s19$
### Core principle
Error-control strategies for co-primary or multiple primary hypotheses can increase the required sample size.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **multiplicity and sample size** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s19$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Power for interactions',
  $med_m09_l45_s20$
### Core principle
Interaction and subgroup-effect tests generally require considerably more information than an overall main-effect test.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **power for interactions** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s20$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'precision-v-power',
  'theory',
  'Precision versus power planning',
  $med_m09_l45_s21$
### Core principle
Estimation-focused studies may plan directly for confidence-interval width rather than probability of rejecting a null.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **precision versus power planning** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s21$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'uncertain-inputs',
  'application',
  'Sensitivity to planning assumptions',
  $med_m09_l45_s22$
### Core principle
Repeat calculations across plausible standard deviations, event rates, effect sizes and attrition scenarios rather than trusting one point assumption.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **sensitivity to planning assumptions** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s22$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Simulation-based power',
  $med_m09_l45_s23$
### Core principle
When analytic formulas are inadequate, simulate data under the intended design and analysis and estimate the proportion of successful studies.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
With $B$ simulated studies,

$$
\widehat{\mathrm{Power}}
=
\frac{1}{B}\sum_{b=1}^{B}
I(\text{success in study }b).
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **simulation-based power** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s23$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'pilot',
  'application',
  'Use pilot studies carefully',
  $med_m09_l45_s24$
### Core principle
Pilot studies are often more reliable for feasibility and rough variability than for precise estimation of the eventual treatment effect.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **use pilot studies carefully** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s24$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'posthoc',
  'theory',
  'Why observed post-hoc power is weak evidence',
  $med_m09_l45_s25$
### Core principle
After the study, the estimate and confidence interval directly describe magnitude and precision; observed power adds little independent information.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **why observed post-hoc power is weak evidence** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s25$,
  250,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Lesson 45 mastery',
  $med_m09_l45_s26$
### Core principle
Derive or critique a sample-size plan, identify its sensitive assumptions, and distinguish statistical power, precision and clinical importance.

### Medical-statistics context
In Sample Size, Power & Precision Planning, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **lesson 45 mastery** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l45_s26$,
  260,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Why prespecification matters',
  $med_m09_l46_s1$
### Core principle
Prespecification reduces outcome-driven analytic flexibility by defining important choices before primary results are known.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **why prespecification matters** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s1$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sap',
  'theory',
  'Purpose of a Statistical Analysis Plan',
  $med_m09_l46_s2$
### Core principle
A SAP operationalises objectives, estimands, analysis populations, derived variables, models, missing-data methods, multiplicity and sensitivity analyses.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **purpose of a statistical analysis plan** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s2$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'From question to estimand',
  $med_m09_l46_s3$
### Core principle
State the target population, outcome, contrast, time horizon and effect scale before selecting the estimator.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For a binary outcome,

$$
RD=P(Y^1=1)-P(Y^0=1),
\qquad
RR=\frac{P(Y^1=1)}{P(Y^0=1)}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **from question to estimand** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s3$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'populations',
  'application',
  'Define analysis populations',
  $med_m09_l46_s4$
### Core principle
Specify intention-to-treat, per-protocol, safety or other populations and how deviations affect inclusion.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **define analysis populations** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s4$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'derived',
  'application',
  'Define derived variables',
  $med_m09_l46_s5$
### Core principle
Prespecify endpoint algorithms, changes from baseline, date windows and composite-event definitions.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **define derived variables** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s5$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'primary-secondary',
  'theory',
  'Primary, secondary and exploratory analyses',
  $med_m09_l46_s6$
### Core principle
Separate confirmatory primary analyses from prespecified secondary and explicitly exploratory work.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **primary, secondary and exploratory analyses** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s6$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'model',
  'application',
  'Prespecify the primary model',
  $med_m09_l46_s7$
### Core principle
State model family, link, coding, reference categories, covariates, functional forms and interaction terms.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **prespecify the primary model** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s7$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'covariates',
  'application',
  'Covariate-adjustment strategy',
  $med_m09_l46_s8$
### Core principle
Choose adjustment variables from design, prognostic value and causal reasoning rather than automated p-value screening.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **covariate-adjustment strategy** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s8$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nonlinearity',
  'application',
  'Prespecify functional forms',
  $med_m09_l46_s9$
### Core principle
Avoid arbitrary categorisation of continuous predictors; define transformations or spline strategies where scientifically plausible.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **prespecify functional forms** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s9$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'subgroup',
  'theory',
  'What subgroup analysis asks',
  $med_m09_l46_s10$
### Core principle
Subgroup analysis asks whether an effect differs across levels of another variable, not merely whether one subgroup is significant.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **what subgroup analysis asks** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s10$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'interaction',
  'theory',
  'Test interaction directly',
  $med_m09_l46_s11$
### Core principle
Assess heterogeneity through an interaction term on a declared effect scale.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
A model-scale interaction may be written

$$
g(E[Y])
=
\beta_0+\beta_AA+\beta_ZZ+\beta_{AZ}AZ.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **test interaction directly** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s11$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'prespecified-subgroups',
  'application',
  'Prespecify subgroup variables',
  $med_m09_l46_s12$
### Core principle
Limit confirmatory subgroup analyses to clinically motivated modifiers selected before outcome inspection.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **prespecify subgroup variables** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s12$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'continuous-modifier',
  'application',
  'Keep continuous modifiers continuous',
  $med_m09_l46_s13$
### Core principle
Model age, baseline risk and similar modifiers continuously or flexibly rather than creating arbitrary cut points.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **keep continuous modifiers continuous** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s13$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'scale',
  'theory',
  'Interaction depends on effect scale',
  $med_m09_l46_s14$
### Core principle
Effect modification can differ between additive and multiplicative scales, so the analysis must state the scale of interaction.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **interaction depends on effect scale** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s14$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multiplicity',
  'theory',
  'Why multiplicity matters',
  $med_m09_l46_s15$
### Core principle
Testing many hypotheses increases opportunities for false positive findings.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For $m$ independent tests,

$$
P(\text{at least one false rejection})
=
1-(1-\alpha)^m.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **why multiplicity matters** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s15$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m09_l46_s16$
### Core principle
Bonferroni tests each member of a family at alpha divided by the number of hypotheses.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
Bonferroni uses

$$
\alpha^\ast=\frac{\alpha}{m}.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **bonferroni control** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s16$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Holm step-down control',
  $med_m09_l46_s17$
### Core principle
Holm orders p-values and applies sequential familywise-error thresholds, usually with more power than simple Bonferroni.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For ordered p-values,

$$
p_{(i)}
\le
\frac{\alpha}{m-i+1}
$$

is checked sequentially.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **holm step-down control** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s17$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m09_l46_s18$
### Core principle
FDR methods control a different error criterion from familywise error and are often suited to large exploratory families.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **false discovery rate** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s18$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'co-primary',
  'application',
  'Co-primary endpoints',
  $med_m09_l46_s19$
### Core principle
Specify whether all, any or a hierarchy of primary endpoints must meet success criteria.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **co-primary endpoints** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s19$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Hierarchical testing',
  $med_m09_l46_s20$
### Core principle
A prespecified hierarchy can protect alpha by testing later hypotheses only after earlier criteria are satisfied.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **hierarchical testing** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s20$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'Interim analyses',
  $med_m09_l46_s21$
### Core principle
Repeated looks at accumulating data require group-sequential or alpha-spending approaches if confirmatory Type I error is to be preserved.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **interim analyses** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s21$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'deviations',
  'application',
  'Document analysis deviations',
  $med_m09_l46_s22$
### Core principle
Record what changed from the SAP, why it changed, when the decision occurred and whether results were already known.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **document analysis deviations** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s22$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'Prespecified sensitivity analyses',
  $med_m09_l46_s23$
### Core principle
Challenge important assumptions such as missingness, outcome definition, functional form or proportional hazards.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **prespecified sensitivity analyses** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s23$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'transparency',
  'application',
  'Research transparency and audit trail',
  $med_m09_l46_s24$
### Core principle
Connect protocol, SAP, code, data dictionary and report so decisions are reconstructable.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **research transparency and audit trail** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s24$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'reporting',
  'application',
  'Report exploratory analyses honestly',
  $med_m09_l46_s25$
### Core principle
Label post-hoc work clearly and avoid selectively elevating favourable secondary or subgroup findings.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **report exploratory analyses honestly** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s25$,
  250,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Lesson 46 mastery',
  $med_m09_l46_s26$
### Core principle
Write a concise SAP and critically evaluate subgroup, multiplicity and transparency claims without relying on significance labels.

### Medical-statistics context
In Analysis Plans, Subgroups, Multiplicity & Research Transparency, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **lesson 46 mastery** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l46_s26$,
  260,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reproducibility is statistical quality assurance',
  $med_m09_l47_s1$
### Core principle
Every important estimate should be traceable from source data through code, model object and final report.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **reproducibility is statistical quality assurance** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s1$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'raw',
  'application',
  'Preserve immutable raw data',
  $med_m09_l47_s2$
### Core principle
Treat source extracts as read-only and create derived analysis datasets exclusively through scripted transformations.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **preserve immutable raw data** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s2$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'dictionary',
  'application',
  'Data dictionaries and metadata',
  $med_m09_l47_s3$
### Core principle
Document variable meanings, units, coding, time points, missing-value conventions and derivations.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **data dictionaries and metadata** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s3$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'structure',
  'application',
  'Project structure',
  $med_m09_l47_s4$
### Core principle
Separate raw data, derived data, code, analyses, tables, figures and documentation.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **project structure** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s4$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'paths',
  'application',
  'Portable file paths',
  $med_m09_l47_s5$
### Core principle
Use project-relative paths instead of analyst-specific absolute directories.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **portable file paths** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s5$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'validation',
  'application',
  'Automated data validation',
  $med_m09_l47_s6$
### Core principle
Check identifiers, duplicates, ranges, impossible combinations, types and expected dimensions before modelling.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **automated data validation** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s6$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'assertions',
  'application',
  'Assertions and tests',
  $med_m09_l47_s7$
### Core principle
Encode critical data expectations as tests so failures are visible rather than silently propagated.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **assertions and tests** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s7$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'dates',
  'application',
  'Dates and follow-up',
  $med_m09_l47_s8$
### Core principle
Parse dates explicitly and verify temporal ordering before deriving follow-up or censoring times.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **dates and follow-up** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s8$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'randomness',
  'application',
  'Control stochastic procedures',
  $med_m09_l47_s9$
### Core principle
Set and document random seeds for bootstrap, simulation and imputation while also recording software versions.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **control stochastic procedures** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s9$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'environment',
  'application',
  'Capture software environments',
  $med_m09_l47_s10$
### Core principle
Use lockfiles or environment specifications so dependency changes do not silently alter results.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **capture software environments** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s10$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'version-control',
  'application',
  'Version control',
  $med_m09_l47_s11$
### Core principle
Use version control to document analytical changes and support review, collaboration and rollback.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **version control** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s11$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'review',
  'application',
  'Statistical code review',
  $med_m09_l47_s12$
### Core principle
Review filtering, denominators, outcome/event coding, model formulas and derivations rather than only coding style.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **statistical code review** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s12$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'functions',
  'application',
  'Reusable functions',
  $med_m09_l47_s13$
### Core principle
Encapsulate repeated transformations or summaries when this improves consistency and testability.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **reusable functions** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s13$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'pipeline',
  'application',
  'Separate pipeline stages',
  $med_m09_l47_s14$
### Core principle
Keep import, cleaning, derivation, descriptive analysis, modelling and reporting distinct but connected.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **separate pipeline stages** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s14$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'r',
  'application',
  'Reproducible R workflow',
  $med_m09_l47_s15$
### Core principle
Use scripted import, transformation, model fitting and Quarto or R Markdown reporting in one controlled project.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **reproducible r workflow** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s15$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'python',
  'application',
  'Reproducible Python workflow',
  $med_m09_l47_s16$
### Core principle
Use pandas, statistical libraries and environment files in an equivalent staged Python workflow.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **reproducible python workflow** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s16$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'tables',
  'application',
  'Programmatic tables',
  $med_m09_l47_s17$
### Core principle
Generate descriptive and model tables directly from validated datasets and fitted model objects.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **programmatic tables** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s17$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'figures',
  'application',
  'Programmatic figures',
  $med_m09_l47_s18$
### Core principle
Create analytical figures from code with clinically meaningful units, uncertainty and sample support.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **programmatic figures** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s18$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'effect-first',
  'application',
  'Effect-size-first reporting',
  $med_m09_l47_s19$
### Core principle
Lead with effect magnitude, confidence interval, units and clinical interpretation rather than significance labels.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
A complete result is reported as

$$
\hat\theta\;(95\%\ CI:L,U).
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **effect-size-first reporting** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s19$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'Expose denominators',
  $med_m09_l47_s20$
### Core principle
Every percentage, table and model should make clear which participants contributed.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **expose denominators** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s20$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'diagnostics',
  'application',
  'Report consequential diagnostics',
  $med_m09_l47_s21$
### Core principle
Document diagnostics that materially affect interpretation or model specification.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **report consequential diagnostics** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s21$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'missing',
  'application',
  'Report missing-data methods',
  $med_m09_l47_s22$
### Core principle
Describe missingness, assumptions, imputation or weighting models and sensitivity analyses.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **report missing-data methods** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s22$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Clinical versus statistical importance',
  $med_m09_l47_s23$
### Core principle
Interpret estimates relative to meaningful thresholds, baseline risk, harms and patient consequences.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **clinical versus statistical importance** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s23$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'clean-room',
  'application',
  'Clean-room rerun',
  $med_m09_l47_s24$
### Core principle
Rebuild the analysis from documented inputs in a clean environment and verify all outputs regenerate.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **clean-room rerun** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s24$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'privacy',
  'application',
  'Reproducibility with confidential data',
  $med_m09_l47_s25$
### Core principle
Maintain governance and privacy while using de-identified or synthetic examples for public reproducibility.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **reproducibility with confidential data** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s25$,
  250,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Lesson 47 mastery',
  $med_m09_l47_s26$
### Core principle
Hand the project to another analyst who can regenerate every important result without undocumented intervention.

### Medical-statistics context
In Reproducible Medical Statistical Analysis & Reporting, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **lesson 47 mastery** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l47_s26$,
  260,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Integrated case-study purpose',
  $med_m09_l48_s1$
### Core principle
Synthesize the course around a realistic synthetic cohort with continuous, binary and time-to-event outcomes, confounding, missingness and censoring.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **integrated case-study purpose** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s1$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'brief',
  'case_study',
  'Read the clinical brief',
  $med_m09_l48_s2$
### Core principle
Identify the primary question, target population, exposure or treatment, comparator, outcome, time horizon and effect scale.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **read the clinical brief** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s2$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'case_study',
  'Define the primary estimand',
  $med_m09_l48_s3$
### Core principle
Write the target population quantity explicitly before choosing a statistical model.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
For example,

$$
RD_{30}
=
P(Y_{30}^{1}=1)-P(Y_{30}^{0}=1).
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **define the primary estimand** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s3$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'roles',
  'case_study',
  'Map variable roles',
  $med_m09_l48_s4$
### Core principle
Identify outcomes, treatments, confounders, mediators, colliders, effect modifiers, predictors and identifiers.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **map variable roles** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s4$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'flow',
  'case_study',
  'Reconstruct participant flow',
  $med_m09_l48_s5$
### Core principle
Document source population, eligibility, exclusions, missing outcomes and analysis-specific sample sizes.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **reconstruct participant flow** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s5$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'audit',
  'case_study',
  'Audit IDs, units and ranges',
  $med_m09_l48_s6$
### Core principle
Check duplicates, impossible values, coding, units and temporal order before analysis.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **audit ids, units and ranges** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s6$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'missing',
  'case_study',
  'Map missingness',
  $med_m09_l48_s7$
### Core principle
Describe missingness by variable, treatment, outcome, site and follow-up and state plausible mechanisms.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **map missingness** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s7$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'descriptive',
  'case_study',
  'Descriptive analysis',
  $med_m09_l48_s8$
### Core principle
Create baseline summaries, outcome distributions and visualisations with explicit denominators and clinically meaningful units.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **descriptive analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s8$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'case_study',
  'Continuous-outcome analysis',
  $med_m09_l48_s9$
### Core principle
Fit and interpret an adjusted continuous-outcome model on the original clinical scale.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
An adjusted continuous model can be written

$$
E[Y\mid A,L]
=
\beta_0+\beta_AA+\beta_L^\top L.
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **continuous-outcome analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s9$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'binary',
  'case_study',
  'Binary-outcome analysis',
  $med_m09_l48_s10$
### Core principle
Fit an appropriate binary model and report clinically interpretable absolute as well as relative summaries where feasible.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **binary-outcome analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s10$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'standardise',
  'case_study',
  'Standardised risks and differences',
  $med_m09_l48_s11$
### Core principle
Translate adjusted model predictions into marginal risks or risk differences when appropriate.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **standardised risks and differences** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s11$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'interaction',
  'case_study',
  'Effect modification',
  $med_m09_l48_s12$
### Core principle
Evaluate one prespecified interaction and report conditional effects across clinically relevant values.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **effect modification** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s12$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nonlinearity',
  'case_study',
  'Nonlinear predictors',
  $med_m09_l48_s13$
### Core principle
Assess whether continuous predictors require flexible functional forms rather than arbitrary categorisation.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **nonlinear predictors** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s13$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'diagnostics',
  'case_study',
  'Regression diagnostics',
  $med_m09_l48_s14$
### Core principle
Inspect residual structure, influence and model fit and document any justified revision.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **regression diagnostics** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s14$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'km',
  'case_study',
  'Kaplan–Meier analysis',
  $med_m09_l48_s15$
### Core principle
Plot survival curves with confidence intervals and numbers at risk before adjusted survival modelling.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **kaplan–meier analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s15$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cox',
  'case_study',
  'Cox regression',
  $med_m09_l48_s16$
### Core principle
Fit an adjusted Cox model when proportional hazards is a scientifically useful approximation.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Mathematical anchor
A Cox model has

$$
h(t\mid A,L)
=
h_0(t)\exp(\beta_AA+\beta_L^\top L).
$$

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **cox regression** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s16$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ph',
  'case_study',
  'Assess proportional hazards',
  $med_m09_l48_s17$
### Core principle
Use residuals, time interactions and curve shape to assess whether one hazard ratio is adequate.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **assess proportional hazards** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s17$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rmst',
  'case_study',
  'Restricted mean survival time',
  $med_m09_l48_s18$
### Core principle
Use RMST as an interpretable alternative or complement when proportional hazards is doubtful.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **restricted mean survival time** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s18$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'case_study',
  'Competing risks',
  $med_m09_l48_s19$
### Core principle
Distinguish cause-specific hazards from cumulative incidence when another event precludes the event of interest.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **competing risks** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s19$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mi',
  'case_study',
  'Multiple-imputation analysis',
  $med_m09_l48_s20$
### Core principle
Implement the prespecified MAR strategy and compare observed and imputed distributions.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **multiple-imputation analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s20$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mnar',
  'case_study',
  'MNAR sensitivity',
  $med_m09_l48_s21$
### Core principle
Vary plausible missing-not-at-random departures and identify whether the scientific conclusion changes.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **mnar sensitivity** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s21$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'triangulate',
  'case_study',
  'Triangulate results',
  $med_m09_l48_s22$
### Core principle
Compare primary and reasonable sensitivity analyses without selecting only the most favourable result.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **triangulate results** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s22$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'crit-design',
  'critical_appraisal',
  'Critical appraisal of design',
  $med_m09_l48_s23$
### Core principle
Assess eligibility, exposure assignment, time zero, comparator, outcome measurement and follow-up before interpreting model output.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **critical appraisal of design** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s23$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'crit-analysis',
  'critical_appraisal',
  'Critical appraisal of analysis',
  $med_m09_l48_s24$
### Core principle
Check effect scale, model family, adjustment, missingness, multiplicity, diagnostics and sensitivity analysis.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **critical appraisal of analysis** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s24$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'crit-report',
  'critical_appraisal',
  'Recognise spin and overclaiming',
  $med_m09_l48_s25$
### Core principle
Identify selective subgroup emphasis, unsupported causal language, trend language and claims stronger than the uncertainty allows.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **recognise spin and overclaiming** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s25$,
  250,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Lesson 48 mastery',
  $med_m09_l48_s26$
### Core principle
Defend an end-to-end analysis and critically appraise medical evidence using design validity, effect size, uncertainty, assumptions, robustness and reproducibility.

### Medical-statistics context
In Integrated Medical Statistics Case Study & Critical Appraisal, this idea should be connected to a realistic clinical or epidemiological question before software is used.

### Applied reasoning
State the target quantity or decision explicitly, identify the information contributed by each observation, and explain how the method's assumptions affect interpretation.

### Interpretation safeguard
Do not reduce the result to a significance label. Report the relevant effect, uncertainty, assumptions and clinical consequences.

### Mastery prompt
Explain **lesson 48 mastery** to another analyst, identify one way it could fail in practice, and describe one diagnostic or sensitivity analysis that would reveal the problem.
$med_m09_l48_s26$,
  260,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48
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
  and m.module_key='M09'
  and l.lesson_number between 44 and 48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L44 · Teaching progression',
  $med_m09_l44_ti1$
Teach Missing Data Mechanisms & Practical Strategies as a coherent workflow anchored in a realistic medical problem before notation or software.
$med_m09_l44_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L44 · Intuitive explanation',
  $med_m09_l44_ti2$
Give an intuitive explanation of Missing Data Mechanisms & Practical Strategies using a small synthetic patient example and plain-language consequences.
$med_m09_l44_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L44 · Formal mathematical explanation',
  $med_m09_l44_ti3$
Require at least one formal statistical or mathematical statement central to Missing Data Mechanisms & Practical Strategies; software output must be justified from first principles.
$med_m09_l44_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M09 · L44 · Misconception diagnostic',
  $med_m09_l44_ti4$
Diagnose a common misconception in Missing Data Mechanisms & Practical Strategies and require the learner to correct both the reasoning and the interpretation.
$med_m09_l44_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L44 · Concept diagnostic',
  $med_m09_l44_ti5$
Ask the learner to define the central concept of Missing Data Mechanisms & Practical Strategies without jargon and provide one correct clinical example.
$med_m09_l44_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L44 · Assumption diagnostic',
  $med_m09_l44_ti6$
Ask which assumptions in Missing Data Mechanisms & Practical Strategies are empirically checkable and which require scientific judgement or sensitivity analysis.
$med_m09_l44_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L44 · Calculation diagnostic',
  $med_m09_l44_ti7$
Give a short numerical problem from Missing Data Mechanisms & Practical Strategies and require the expected sign and rough magnitude before calculation.
$med_m09_l44_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L44 · Interpretation diagnostic',
  $med_m09_l44_ti8$
Provide a result from Missing Data Mechanisms & Practical Strategies and require interpretation with units, population, effect scale and uncertainty.
$med_m09_l44_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L44 · Design diagnostic',
  $med_m09_l44_ti9$
Present a flawed design relevant to Missing Data Mechanisms & Practical Strategies and ask how design choices threaten validity before modelling begins.
$med_m09_l44_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L44 · Software-output diagnostic',
  $med_m09_l44_ti10$
Show realistic R or Python output for Missing Data Mechanisms & Practical Strategies and ask which quantities answer the estimand and which are diagnostics.
$med_m09_l44_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M09 · L44 · Intervention strategy',
  $med_m09_l44_ti11$
If the learner is stuck, reduce Missing Data Mechanisms & Practical Strategies to a small toy dataset, solve it by hand, then rebuild the full medical example.
$med_m09_l44_ti11$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M09 · L44 · Socratic sequence',
  $med_m09_l44_ti12$
Use Socratic prompts for Missing Data Mechanisms & Practical Strategies: What is the estimand? What information is missing? Which assumption matters most? What alternative explanation remains?
$med_m09_l44_ti12$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L44 · Worked-example protocol',
  $med_m09_l44_ti13$
Worked-example protocol for Missing Data Mechanisms & Practical Strategies: define target, write formula/model, calculate, check assumptions, and interpret clinically.
$med_m09_l44_ti13$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L44 · Clinical-case protocol',
  $med_m09_l44_ti14$
Clinical-case protocol for Missing Data Mechanisms & Practical Strategies: require the learner to choose and defend the method before seeing a p-value.
$med_m09_l44_ti14$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L44 · Visual teaching protocol',
  $med_m09_l44_ti15$
Use the linked M09 visual for Missing Data Mechanisms & Practical Strategies, then hide it and require the learner to reconstruct the logic from memory.
$med_m09_l44_ti15$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L44 · R/Python verification protocol',
  $med_m09_l44_ti16$
R/Python protocol for Missing Data Mechanisms & Practical Strategies: predict the expected result first, run the code second, and reconcile discrepancies explicitly.
$med_m09_l44_ti16$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L44 · Critical-appraisal protocol',
  $med_m09_l44_ti17$
Critical-appraisal protocol for Missing Data Mechanisms & Practical Strategies: inspect whether question, design, method, uncertainty and conclusion align.
$med_m09_l44_ti17$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L44 · Sensitivity-analysis protocol',
  $med_m09_l44_ti18$
Sensitivity protocol for Missing Data Mechanisms & Practical Strategies: identify the most fragile assumption, vary it deliberately, and report whether the substantive conclusion changes.
$med_m09_l44_ti18$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L44 · Tutor mastery protocol',
  $med_m09_l44_ti19$
Tutor mastery for Missing Data Mechanisms & Practical Strategies: teach one advanced point accurately to a novice while preserving the distinction between statistical and clinical interpretation.
$med_m09_l44_ti19$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  190
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M09 · L44 · Mastery criterion',
  $med_m09_l44_ti20$
Mastery of Missing Data Mechanisms & Practical Strategies requires independent method selection, correct statistical formulation, software verification, assumption checking and calibrated interpretation.
$med_m09_l44_ti20$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  200
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=44;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L45 · Teaching progression',
  $med_m09_l45_ti1$
Teach Sample Size, Power & Precision Planning as a coherent workflow anchored in a realistic medical problem before notation or software.
$med_m09_l45_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L45 · Intuitive explanation',
  $med_m09_l45_ti2$
Give an intuitive explanation of Sample Size, Power & Precision Planning using a small synthetic patient example and plain-language consequences.
$med_m09_l45_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L45 · Formal mathematical explanation',
  $med_m09_l45_ti3$
Require at least one formal statistical or mathematical statement central to Sample Size, Power & Precision Planning; software output must be justified from first principles.
$med_m09_l45_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M09 · L45 · Misconception diagnostic',
  $med_m09_l45_ti4$
Diagnose a common misconception in Sample Size, Power & Precision Planning and require the learner to correct both the reasoning and the interpretation.
$med_m09_l45_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L45 · Concept diagnostic',
  $med_m09_l45_ti5$
Ask the learner to define the central concept of Sample Size, Power & Precision Planning without jargon and provide one correct clinical example.
$med_m09_l45_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L45 · Assumption diagnostic',
  $med_m09_l45_ti6$
Ask which assumptions in Sample Size, Power & Precision Planning are empirically checkable and which require scientific judgement or sensitivity analysis.
$med_m09_l45_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L45 · Calculation diagnostic',
  $med_m09_l45_ti7$
Give a short numerical problem from Sample Size, Power & Precision Planning and require the expected sign and rough magnitude before calculation.
$med_m09_l45_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L45 · Interpretation diagnostic',
  $med_m09_l45_ti8$
Provide a result from Sample Size, Power & Precision Planning and require interpretation with units, population, effect scale and uncertainty.
$med_m09_l45_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L45 · Design diagnostic',
  $med_m09_l45_ti9$
Present a flawed design relevant to Sample Size, Power & Precision Planning and ask how design choices threaten validity before modelling begins.
$med_m09_l45_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L45 · Software-output diagnostic',
  $med_m09_l45_ti10$
Show realistic R or Python output for Sample Size, Power & Precision Planning and ask which quantities answer the estimand and which are diagnostics.
$med_m09_l45_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M09 · L45 · Intervention strategy',
  $med_m09_l45_ti11$
If the learner is stuck, reduce Sample Size, Power & Precision Planning to a small toy dataset, solve it by hand, then rebuild the full medical example.
$med_m09_l45_ti11$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M09 · L45 · Socratic sequence',
  $med_m09_l45_ti12$
Use Socratic prompts for Sample Size, Power & Precision Planning: What is the estimand? What information is missing? Which assumption matters most? What alternative explanation remains?
$med_m09_l45_ti12$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L45 · Worked-example protocol',
  $med_m09_l45_ti13$
Worked-example protocol for Sample Size, Power & Precision Planning: define target, write formula/model, calculate, check assumptions, and interpret clinically.
$med_m09_l45_ti13$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L45 · Clinical-case protocol',
  $med_m09_l45_ti14$
Clinical-case protocol for Sample Size, Power & Precision Planning: require the learner to choose and defend the method before seeing a p-value.
$med_m09_l45_ti14$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L45 · Visual teaching protocol',
  $med_m09_l45_ti15$
Use the linked M09 visual for Sample Size, Power & Precision Planning, then hide it and require the learner to reconstruct the logic from memory.
$med_m09_l45_ti15$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L45 · R/Python verification protocol',
  $med_m09_l45_ti16$
R/Python protocol for Sample Size, Power & Precision Planning: predict the expected result first, run the code second, and reconcile discrepancies explicitly.
$med_m09_l45_ti16$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L45 · Critical-appraisal protocol',
  $med_m09_l45_ti17$
Critical-appraisal protocol for Sample Size, Power & Precision Planning: inspect whether question, design, method, uncertainty and conclusion align.
$med_m09_l45_ti17$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L45 · Sensitivity-analysis protocol',
  $med_m09_l45_ti18$
Sensitivity protocol for Sample Size, Power & Precision Planning: identify the most fragile assumption, vary it deliberately, and report whether the substantive conclusion changes.
$med_m09_l45_ti18$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L45 · Tutor mastery protocol',
  $med_m09_l45_ti19$
Tutor mastery for Sample Size, Power & Precision Planning: teach one advanced point accurately to a novice while preserving the distinction between statistical and clinical interpretation.
$med_m09_l45_ti19$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  190
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M09 · L45 · Mastery criterion',
  $med_m09_l45_ti20$
Mastery of Sample Size, Power & Precision Planning requires independent method selection, correct statistical formulation, software verification, assumption checking and calibrated interpretation.
$med_m09_l45_ti20$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  200
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=45;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L46 · Teaching progression',
  $med_m09_l46_ti1$
Teach Analysis Plans, Subgroups, Multiplicity & Research Transparency as a coherent workflow anchored in a realistic medical problem before notation or software.
$med_m09_l46_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L46 · Intuitive explanation',
  $med_m09_l46_ti2$
Give an intuitive explanation of Analysis Plans, Subgroups, Multiplicity & Research Transparency using a small synthetic patient example and plain-language consequences.
$med_m09_l46_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L46 · Formal mathematical explanation',
  $med_m09_l46_ti3$
Require at least one formal statistical or mathematical statement central to Analysis Plans, Subgroups, Multiplicity & Research Transparency; software output must be justified from first principles.
$med_m09_l46_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M09 · L46 · Misconception diagnostic',
  $med_m09_l46_ti4$
Diagnose a common misconception in Analysis Plans, Subgroups, Multiplicity & Research Transparency and require the learner to correct both the reasoning and the interpretation.
$med_m09_l46_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L46 · Concept diagnostic',
  $med_m09_l46_ti5$
Ask the learner to define the central concept of Analysis Plans, Subgroups, Multiplicity & Research Transparency without jargon and provide one correct clinical example.
$med_m09_l46_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L46 · Assumption diagnostic',
  $med_m09_l46_ti6$
Ask which assumptions in Analysis Plans, Subgroups, Multiplicity & Research Transparency are empirically checkable and which require scientific judgement or sensitivity analysis.
$med_m09_l46_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L46 · Calculation diagnostic',
  $med_m09_l46_ti7$
Give a short numerical problem from Analysis Plans, Subgroups, Multiplicity & Research Transparency and require the expected sign and rough magnitude before calculation.
$med_m09_l46_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L46 · Interpretation diagnostic',
  $med_m09_l46_ti8$
Provide a result from Analysis Plans, Subgroups, Multiplicity & Research Transparency and require interpretation with units, population, effect scale and uncertainty.
$med_m09_l46_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L46 · Design diagnostic',
  $med_m09_l46_ti9$
Present a flawed design relevant to Analysis Plans, Subgroups, Multiplicity & Research Transparency and ask how design choices threaten validity before modelling begins.
$med_m09_l46_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L46 · Software-output diagnostic',
  $med_m09_l46_ti10$
Show realistic R or Python output for Analysis Plans, Subgroups, Multiplicity & Research Transparency and ask which quantities answer the estimand and which are diagnostics.
$med_m09_l46_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M09 · L46 · Intervention strategy',
  $med_m09_l46_ti11$
If the learner is stuck, reduce Analysis Plans, Subgroups, Multiplicity & Research Transparency to a small toy dataset, solve it by hand, then rebuild the full medical example.
$med_m09_l46_ti11$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M09 · L46 · Socratic sequence',
  $med_m09_l46_ti12$
Use Socratic prompts for Analysis Plans, Subgroups, Multiplicity & Research Transparency: What is the estimand? What information is missing? Which assumption matters most? What alternative explanation remains?
$med_m09_l46_ti12$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L46 · Worked-example protocol',
  $med_m09_l46_ti13$
Worked-example protocol for Analysis Plans, Subgroups, Multiplicity & Research Transparency: define target, write formula/model, calculate, check assumptions, and interpret clinically.
$med_m09_l46_ti13$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L46 · Clinical-case protocol',
  $med_m09_l46_ti14$
Clinical-case protocol for Analysis Plans, Subgroups, Multiplicity & Research Transparency: require the learner to choose and defend the method before seeing a p-value.
$med_m09_l46_ti14$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L46 · Visual teaching protocol',
  $med_m09_l46_ti15$
Use the linked M09 visual for Analysis Plans, Subgroups, Multiplicity & Research Transparency, then hide it and require the learner to reconstruct the logic from memory.
$med_m09_l46_ti15$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L46 · R/Python verification protocol',
  $med_m09_l46_ti16$
R/Python protocol for Analysis Plans, Subgroups, Multiplicity & Research Transparency: predict the expected result first, run the code second, and reconcile discrepancies explicitly.
$med_m09_l46_ti16$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L46 · Critical-appraisal protocol',
  $med_m09_l46_ti17$
Critical-appraisal protocol for Analysis Plans, Subgroups, Multiplicity & Research Transparency: inspect whether question, design, method, uncertainty and conclusion align.
$med_m09_l46_ti17$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L46 · Sensitivity-analysis protocol',
  $med_m09_l46_ti18$
Sensitivity protocol for Analysis Plans, Subgroups, Multiplicity & Research Transparency: identify the most fragile assumption, vary it deliberately, and report whether the substantive conclusion changes.
$med_m09_l46_ti18$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L46 · Tutor mastery protocol',
  $med_m09_l46_ti19$
Tutor mastery for Analysis Plans, Subgroups, Multiplicity & Research Transparency: teach one advanced point accurately to a novice while preserving the distinction between statistical and clinical interpretation.
$med_m09_l46_ti19$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  190
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M09 · L46 · Mastery criterion',
  $med_m09_l46_ti20$
Mastery of Analysis Plans, Subgroups, Multiplicity & Research Transparency requires independent method selection, correct statistical formulation, software verification, assumption checking and calibrated interpretation.
$med_m09_l46_ti20$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  200
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=46;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L47 · Teaching progression',
  $med_m09_l47_ti1$
Teach Reproducible Medical Statistical Analysis & Reporting as a coherent workflow anchored in a realistic medical problem before notation or software.
$med_m09_l47_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L47 · Intuitive explanation',
  $med_m09_l47_ti2$
Give an intuitive explanation of Reproducible Medical Statistical Analysis & Reporting using a small synthetic patient example and plain-language consequences.
$med_m09_l47_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L47 · Formal mathematical explanation',
  $med_m09_l47_ti3$
Require at least one formal statistical or mathematical statement central to Reproducible Medical Statistical Analysis & Reporting; software output must be justified from first principles.
$med_m09_l47_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M09 · L47 · Misconception diagnostic',
  $med_m09_l47_ti4$
Diagnose a common misconception in Reproducible Medical Statistical Analysis & Reporting and require the learner to correct both the reasoning and the interpretation.
$med_m09_l47_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L47 · Concept diagnostic',
  $med_m09_l47_ti5$
Ask the learner to define the central concept of Reproducible Medical Statistical Analysis & Reporting without jargon and provide one correct clinical example.
$med_m09_l47_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L47 · Assumption diagnostic',
  $med_m09_l47_ti6$
Ask which assumptions in Reproducible Medical Statistical Analysis & Reporting are empirically checkable and which require scientific judgement or sensitivity analysis.
$med_m09_l47_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L47 · Calculation diagnostic',
  $med_m09_l47_ti7$
Give a short numerical problem from Reproducible Medical Statistical Analysis & Reporting and require the expected sign and rough magnitude before calculation.
$med_m09_l47_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L47 · Interpretation diagnostic',
  $med_m09_l47_ti8$
Provide a result from Reproducible Medical Statistical Analysis & Reporting and require interpretation with units, population, effect scale and uncertainty.
$med_m09_l47_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L47 · Design diagnostic',
  $med_m09_l47_ti9$
Present a flawed design relevant to Reproducible Medical Statistical Analysis & Reporting and ask how design choices threaten validity before modelling begins.
$med_m09_l47_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L47 · Software-output diagnostic',
  $med_m09_l47_ti10$
Show realistic R or Python output for Reproducible Medical Statistical Analysis & Reporting and ask which quantities answer the estimand and which are diagnostics.
$med_m09_l47_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M09 · L47 · Intervention strategy',
  $med_m09_l47_ti11$
If the learner is stuck, reduce Reproducible Medical Statistical Analysis & Reporting to a small toy dataset, solve it by hand, then rebuild the full medical example.
$med_m09_l47_ti11$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M09 · L47 · Socratic sequence',
  $med_m09_l47_ti12$
Use Socratic prompts for Reproducible Medical Statistical Analysis & Reporting: What is the estimand? What information is missing? Which assumption matters most? What alternative explanation remains?
$med_m09_l47_ti12$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L47 · Worked-example protocol',
  $med_m09_l47_ti13$
Worked-example protocol for Reproducible Medical Statistical Analysis & Reporting: define target, write formula/model, calculate, check assumptions, and interpret clinically.
$med_m09_l47_ti13$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L47 · Clinical-case protocol',
  $med_m09_l47_ti14$
Clinical-case protocol for Reproducible Medical Statistical Analysis & Reporting: require the learner to choose and defend the method before seeing a p-value.
$med_m09_l47_ti14$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L47 · Visual teaching protocol',
  $med_m09_l47_ti15$
Use the linked M09 visual for Reproducible Medical Statistical Analysis & Reporting, then hide it and require the learner to reconstruct the logic from memory.
$med_m09_l47_ti15$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L47 · R/Python verification protocol',
  $med_m09_l47_ti16$
R/Python protocol for Reproducible Medical Statistical Analysis & Reporting: predict the expected result first, run the code second, and reconcile discrepancies explicitly.
$med_m09_l47_ti16$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L47 · Critical-appraisal protocol',
  $med_m09_l47_ti17$
Critical-appraisal protocol for Reproducible Medical Statistical Analysis & Reporting: inspect whether question, design, method, uncertainty and conclusion align.
$med_m09_l47_ti17$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L47 · Sensitivity-analysis protocol',
  $med_m09_l47_ti18$
Sensitivity protocol for Reproducible Medical Statistical Analysis & Reporting: identify the most fragile assumption, vary it deliberately, and report whether the substantive conclusion changes.
$med_m09_l47_ti18$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L47 · Tutor mastery protocol',
  $med_m09_l47_ti19$
Tutor mastery for Reproducible Medical Statistical Analysis & Reporting: teach one advanced point accurately to a novice while preserving the distinction between statistical and clinical interpretation.
$med_m09_l47_ti19$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  190
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M09 · L47 · Mastery criterion',
  $med_m09_l47_ti20$
Mastery of Reproducible Medical Statistical Analysis & Reporting requires independent method selection, correct statistical formulation, software verification, assumption checking and calibrated interpretation.
$med_m09_l47_ti20$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  200
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=47;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L48 · Teaching progression',
  $med_m09_l48_ti1$
Teach Integrated Medical Statistics Case Study & Critical Appraisal as a coherent workflow anchored in a realistic medical problem before notation or software.
$med_m09_l48_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L48 · Intuitive explanation',
  $med_m09_l48_ti2$
Give an intuitive explanation of Integrated Medical Statistics Case Study & Critical Appraisal using a small synthetic patient example and plain-language consequences.
$med_m09_l48_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L48 · Formal mathematical explanation',
  $med_m09_l48_ti3$
Require at least one formal statistical or mathematical statement central to Integrated Medical Statistics Case Study & Critical Appraisal; software output must be justified from first principles.
$med_m09_l48_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M09 · L48 · Misconception diagnostic',
  $med_m09_l48_ti4$
Diagnose a common misconception in Integrated Medical Statistics Case Study & Critical Appraisal and require the learner to correct both the reasoning and the interpretation.
$med_m09_l48_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L48 · Concept diagnostic',
  $med_m09_l48_ti5$
Ask the learner to define the central concept of Integrated Medical Statistics Case Study & Critical Appraisal without jargon and provide one correct clinical example.
$med_m09_l48_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L48 · Assumption diagnostic',
  $med_m09_l48_ti6$
Ask which assumptions in Integrated Medical Statistics Case Study & Critical Appraisal are empirically checkable and which require scientific judgement or sensitivity analysis.
$med_m09_l48_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L48 · Calculation diagnostic',
  $med_m09_l48_ti7$
Give a short numerical problem from Integrated Medical Statistics Case Study & Critical Appraisal and require the expected sign and rough magnitude before calculation.
$med_m09_l48_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L48 · Interpretation diagnostic',
  $med_m09_l48_ti8$
Provide a result from Integrated Medical Statistics Case Study & Critical Appraisal and require interpretation with units, population, effect scale and uncertainty.
$med_m09_l48_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L48 · Design diagnostic',
  $med_m09_l48_ti9$
Present a flawed design relevant to Integrated Medical Statistics Case Study & Critical Appraisal and ask how design choices threaten validity before modelling begins.
$med_m09_l48_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M09 · L48 · Software-output diagnostic',
  $med_m09_l48_ti10$
Show realistic R or Python output for Integrated Medical Statistics Case Study & Critical Appraisal and ask which quantities answer the estimand and which are diagnostics.
$med_m09_l48_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M09 · L48 · Intervention strategy',
  $med_m09_l48_ti11$
If the learner is stuck, reduce Integrated Medical Statistics Case Study & Critical Appraisal to a small toy dataset, solve it by hand, then rebuild the full medical example.
$med_m09_l48_ti11$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M09 · L48 · Socratic sequence',
  $med_m09_l48_ti12$
Use Socratic prompts for Integrated Medical Statistics Case Study & Critical Appraisal: What is the estimand? What information is missing? Which assumption matters most? What alternative explanation remains?
$med_m09_l48_ti12$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L48 · Worked-example protocol',
  $med_m09_l48_ti13$
Worked-example protocol for Integrated Medical Statistics Case Study & Critical Appraisal: define target, write formula/model, calculate, check assumptions, and interpret clinically.
$med_m09_l48_ti13$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L48 · Clinical-case protocol',
  $med_m09_l48_ti14$
Clinical-case protocol for Integrated Medical Statistics Case Study & Critical Appraisal: require the learner to choose and defend the method before seeing a p-value.
$med_m09_l48_ti14$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L48 · Visual teaching protocol',
  $med_m09_l48_ti15$
Use the linked M09 visual for Integrated Medical Statistics Case Study & Critical Appraisal, then hide it and require the learner to reconstruct the logic from memory.
$med_m09_l48_ti15$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L48 · R/Python verification protocol',
  $med_m09_l48_ti16$
R/Python protocol for Integrated Medical Statistics Case Study & Critical Appraisal: predict the expected result first, run the code second, and reconcile discrepancies explicitly.
$med_m09_l48_ti16$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L48 · Critical-appraisal protocol',
  $med_m09_l48_ti17$
Critical-appraisal protocol for Integrated Medical Statistics Case Study & Critical Appraisal: inspect whether question, design, method, uncertainty and conclusion align.
$med_m09_l48_ti17$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M09 · L48 · Sensitivity-analysis protocol',
  $med_m09_l48_ti18$
Sensitivity protocol for Integrated Medical Statistics Case Study & Critical Appraisal: identify the most fragile assumption, vary it deliberately, and report whether the substantive conclusion changes.
$med_m09_l48_ti18$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M09 · L48 · Tutor mastery protocol',
  $med_m09_l48_ti19$
Tutor mastery for Integrated Medical Statistics Case Study & Critical Appraisal: teach one advanced point accurately to a novice while preserving the distinction between statistical and clinical interpretation.
$med_m09_l48_ti19$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  190
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M09 · L48 · Mastery criterion',
  $med_m09_l48_ti20$
Mastery of Integrated Medical Statistics Case Study & Critical Appraisal requires independent method selection, correct statistical formulation, software verification, assumption checking and calibrated interpretation.
$med_m09_l48_ti20$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  200
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M09'
  and l.lesson_number=48;


do $verify$
declare
  v_sections integer;
  v_ti integer;
  v_min_sections integer;
  v_max_sections integer;
  v_min_ti integer;
  v_max_ti integer;
begin
  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09';

  if v_sections<>130 then
    raise exception 'Expected 130 M09 sections, found %.',v_sections;
  end if;

  select min(n),max(n) into v_min_sections,v_max_sections
  from (
    select l.id,count(s.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M09'
    group by l.id
  ) x;

  if v_min_sections<>26 or v_max_sections<>26 then
    raise exception 'Expected exactly 26 M09 sections per lesson, found %-%.',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09';

  if v_ti<>100 then
    raise exception 'Expected 100 M09 TI records, found %.',v_ti;
  end if;

  select min(n),max(n) into v_min_ti,v_max_ti
  from (
    select l.id,count(ti.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M09'
    group by l.id
  ) x;

  if v_min_ti<>20 or v_max_ti<>20 then
    raise exception 'Expected exactly 20 M09 TI records per lesson, found %-%.',
      v_min_ti,v_max_ti;
  end if;

  if exists (
    select 1
    from public.academic_lesson_sections s
    join public.academic_lessons l on l.id=s.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M09'
      and s.lifecycle_status<>'draft'
  ) then
    raise exception 'M09 section lifecycle gate failed.';
  end if;

  if exists (
    select 1
    from public.academic_teaching_intelligence ti
    join public.academic_lessons l on l.id=ti.lesson_id
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    where c.code='MEDSTAT-UG-101'
      and m.module_key='M09'
      and ti.lifecycle_status<>'draft'
  ) then
    raise exception 'M09 teaching-intelligence lifecycle gate failed.';
  end if;
end;
$verify$;

commit;
