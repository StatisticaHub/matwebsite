-- MAT MEDSTAT-UG-101 M09 · Applied Medical Statistics & Reproducible Interpretation
-- 130 scholarly sections · 100 teaching-intelligence records · 14 custom visuals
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
    raise exception 'MEDSTAT M09 identity gate failed: expected lessons 44-48, found %.', v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (44,330,5,'Teach complete analysis planning from clinical question and estimand through variable roles, method selection, assumptions, missingness, multiplicity and prespecified sensitivity analyses.','Translate a clinical question into a target estimand, data structure, primary analysis, diagnostics and sensitivity analyses before touching software.'),
  (45,340,5,'Teach reproducibility as statistical quality assurance: immutable raw data, dictionaries, scripted transformations, tests, environments, version control and executable reporting.','Build a reproducible R/Python project from raw data to final report with traceable transformations, automated checks and portable outputs.'),
  (46,365,5,'Run an end-to-end synthetic cohort analysis integrating data audit, continuous/binary/survival outcomes, diagnostics, missingness, sensitivity analyses and clinical interpretation.','Carry a realistic medical dataset from raw structure through multiple models to an evidence-calibrated conclusion.'),
  (47,355,5,'Teach effect-size-first reporting, uncertainty, critical appraisal, multiplicity, missingness transparency, robustness assessment and recognition of statistical spin.','Report analyses transparently, critique published claims and design sensitivity analyses that challenge rather than decorate conclusions.'),
  (48,420,5,'Run a full capstone requiring independent planning, reproducible coding, multiple model families, diagnostics, sensitivity analyses, reporting and oral defence.','Complete an end-to-end synthetic medical-statistics project and defend every major analytical decision from first principles.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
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
  'Analysis begins with the research question',
  $med_m09_l44_s1_body$
### Core principle
Start from the scientific target, not from a menu of tests. The same dataset can support descriptive, predictive, associative and causal questions that require different estimands.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **analysis begins with the research question** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s1_body$,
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
  'goal',
  'theory',
  'Classify the inferential goal',
  $med_m09_l44_s2_body$
### Core principle
Distinguish description, prediction, association and causation because each goal changes what model performance, adjustment and interpretation mean.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **classify the inferential goal** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s2_body$,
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
  'clinical-question',
  'application',
  'Structure the clinical question',
  $med_m09_l44_s3_body$
### Core principle
Specify population, intervention or exposure, comparator, outcome and time horizon so that vague objectives become analysable questions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **structure the clinical question** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s3_body$,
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
  'estimand',
  'theory',
  'Write the estimand explicitly',
  $med_m09_l44_s4_body$
### Core principle
Define the exact population-level quantity to be estimated, including outcome scale, contrast and follow-up horizon.

### Mathematical / statistical anchor
For an average treatment effect,

$$
ATE=E[Y^1-Y^0].
$$

For a binary outcome at time $t$,

$$
RD(t)=P(Y_t^1=1)-P(Y_t^0=1).
$$

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write the estimand explicitly** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s4_body$,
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
  'target-pop',
  'theory',
  'Define the target population',
  $med_m09_l44_s5_body$
### Core principle
Separate the population of scientific interest from the sampling frame and analysed sample; this is central to external validity.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **define the target population** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s5_body$,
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
  'variable-roles',
  'application',
  'Map every variable to a role',
  $med_m09_l44_s6_body$
### Core principle
Label outcomes, exposures, treatments, confounders, mediators, colliders, effect modifiers, predictors, identifiers and stratification variables before modelling.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **map every variable to a role** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s6_body$,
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
  'outcome-structure',
  'theory',
  'Match the outcome structure to a model family',
  $med_m09_l44_s7_body$
### Core principle
Continuous, binary, count/rate and censored time-to-event outcomes imply different likelihoods, links and interpretations.

### Mathematical / statistical anchor
Typical mappings include

$$
\text{continuous}\rightarrow E[Y\mid X],
$$

$$
\text{binary}\rightarrow \operatorname{logit}\{P(Y=1\mid X)\},
$$

$$
\text{survival}\rightarrow h(t\mid X).
$$

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **match the outcome structure to a model family** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s7_body$,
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
  'dependence',
  'theory',
  'Recognise paired, repeated and clustered data',
  $med_m09_l44_s8_body$
### Core principle
Dependence arises when measurements share a person, household, organ, site or cluster; uncertainty must reflect that structure.

### Mathematical / statistical anchor
Within-cluster dependence implies, in general,

$$
\operatorname{Cov}(Y_{ij},Y_{ik})\neq0.
$$

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **recognise paired, repeated and clustered data** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s8_body$,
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
  'continuous-summary',
  'application',
  'Plan continuous-variable summaries',
  $med_m09_l44_s9_body$
### Core principle
Use descriptive summaries and plots to reveal centre, spread, skew, multimodality, impossible values and clinically important tails.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **plan continuous-variable summaries** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s9_body$,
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
  'categorical-summary',
  'application',
  'Plan categorical-variable summaries',
  $med_m09_l44_s10_body$
### Core principle
Report counts with denominators, explicit missingness and clinically meaningful categories rather than percentages detached from their risk sets.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **plan categorical-variable summaries** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s10_body$,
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
  'visual-plan',
  'application',
  'Plan visualisations before models',
  $med_m09_l44_s11_body$
### Core principle
Choose plots that reveal distribution, association, interaction, nonlinearity, censoring or calibration relevant to the planned analysis.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **plan visualisations before models** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s11_body$,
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
  'primary-secondary',
  'theory',
  'Separate primary and secondary analyses',
  $med_m09_l44_s12_body$
### Core principle
Prespecify the primary estimand and model; label supporting, exploratory and sensitivity analyses so evidential weight is clear.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **separate primary and secondary analyses** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s12_body$,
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
  'hypotheses',
  'theory',
  'Align hypotheses with effect scales',
  $med_m09_l44_s13_body$
### Core principle
A null value is 0 for differences and 1 for ratios; hypothesis statements should follow the estimand rather than generic significance testing.

### Mathematical / statistical anchor
Difference-scale null:

$$
H_0:\theta=0.
$$

Ratio-scale null:

$$
H_0:\theta=1.
$$

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **align hypotheses with effect scales** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s13_body$,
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
  'effect-size',
  'application',
  'Use effect-size-first reporting',
  $med_m09_l44_s14_body$
### Core principle
Plan to report effect magnitude, confidence interval and clinical interpretation before p-values or significance labels.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use effect-size-first reporting** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s14_body$,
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
  'confounder-plan',
  'application',
  'Prespecify confounder adjustment',
  $med_m09_l44_s15_body$
### Core principle
Choose adjustment variables using design and causal reasoning, not automated univariable significance screening.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **prespecify confounder adjustment** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s15_body$,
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
  'interaction-plan',
  'application',
  'Prespecify effect-modification analyses',
  $med_m09_l44_s16_body$
### Core principle
Define scientifically plausible interactions, scales and subgroup contrasts before inspecting subgroup results.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **prespecify effect-modification analyses** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s16_body$,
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
  'missing-plan',
  'application',
  'Prespecify a missing-data strategy',
  $med_m09_l44_s17_body$
### Core principle
Describe missingness, define the primary missing-data assumption and identify sensitivity analyses for departures from it.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **prespecify a missing-data strategy** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s17_body$,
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
  'multiplicity',
  'theory',
  'Plan for multiplicity',
  $med_m09_l44_s18_body$
### Core principle
Multiple outcomes, biomarkers, subgroups and interim looks inflate false-positive opportunities; distinguish confirmatory from exploratory inference.

### Mathematical / statistical anchor
For $m$ independent tests at level $\alpha$,

$$
P(\text{at least one false rejection})
=
1-(1-\alpha)^m.
$$

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **plan for multiplicity** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s18_body$,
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
  'sample-size',
  'application',
  'Align sample size with the primary estimand',
  $med_m09_l44_s19_body$
### Core principle
Base information requirements on the clinically relevant effect, variability/event rate, precision or power and the actual analysis model.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **align sample size with the primary estimand** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s19_body$,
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
  'assumptions',
  'theory',
  'Write an assumptions checklist',
  $med_m09_l44_s20_body$
### Core principle
List design, measurement, model, missingness and causal-identification assumptions explicitly rather than hiding them behind software defaults.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write an assumptions checklist** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s20_body$,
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
  'diagnostics',
  'application',
  'Prespecify diagnostic checks',
  $med_m09_l44_s21_body$
### Core principle
State which plots or residual diagnostics will assess functional form, variance, influence, proportional hazards, calibration or other model features.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **prespecify diagnostic checks** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s21_body$,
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
  'sensitivity',
  'application',
  'Prespecify sensitivity analyses',
  $med_m09_l44_s22_body$
### Core principle
Challenge fragile assumptions using alternative functional forms, missingness scenarios, covariate sets, time horizons or robust uncertainty estimators.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **prespecify sensitivity analyses** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s22_body$,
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
  'decision-tree',
  'application',
  'Build a method-selection decision tree',
  $med_m09_l44_s23_body$
### Core principle
Use outcome scale, dependence, follow-up, estimand and assumptions to narrow candidate methods without reducing statistics to a lookup table.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build a method-selection decision tree** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s23_body$,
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
  'sap',
  'application',
  'Structure the Statistical Analysis Plan',
  $med_m09_l44_s24_body$
### Core principle
Create a compact SAP covering objectives, estimands, populations, derived variables, descriptive analyses, models, missingness, multiplicity, diagnostics and sensitivity analyses.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **structure the statistical analysis plan** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s24_body$,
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
  'worked-plan',
  'worked_example',
  'Worked planning example',
  $med_m09_l44_s25_body$
### Core principle
Translate one observational maternal-exposure question into exposure coding, outcome definition, confounder set, adjusted effect measure, missing-data method and sensitivity analysis.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **worked planning example** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s25_body$,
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
  $med_m09_l44_s26_body$
### Core principle
Defend every major analytical choice by tracing it back to the research question, estimand and data-generating process.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A medical-statistics analysis plan should make the clinical question, target population, estimand, variable roles, primary model, missing-data strategy and interpretation scale explicit before outcome-driven decisions are possible.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **lesson 44 mastery** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l44_s26_body$,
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
  'Reproducibility is part of statistical validity',
  $med_m09_l45_s1_body$
### Core principle
A result that cannot be regenerated is difficult to audit, debug or trust; reproducibility protects the statistical argument itself.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **reproducibility is part of statistical validity** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s1_body$,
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
  'raw-data',
  'application',
  'Preserve immutable raw data',
  $med_m09_l45_s2_body$
### Core principle
Treat source extracts as read-only and create derived datasets exclusively through scripted transformations.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **preserve immutable raw data** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s2_body$,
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
  'dictionary',
  'application',
  'Create a data dictionary',
  $med_m09_l45_s3_body$
### Core principle
Document names, meanings, units, coding, allowable ranges, missing-value conventions and derivation rules.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **create a data dictionary** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s3_body$,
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
  'project-structure',
  'application',
  'Use a predictable project structure',
  $med_m09_l45_s4_body$
### Core principle
Separate raw data, derived data, code, analyses, tables, figures and documentation so dependencies are explicit.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use a predictable project structure** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s4_body$,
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
  'paths',
  'application',
  'Use portable paths',
  $med_m09_l45_s5_body$
### Core principle
Avoid analyst-specific absolute paths; analysis should run from the project root on another machine.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use portable paths** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s5_body$,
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
  'script-cleaning',
  'application',
  'Script every cleaning decision',
  $med_m09_l45_s6_body$
### Core principle
Recoding, exclusions, unit conversion, date derivation and impossible-value handling should all be reproducible code.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **script every cleaning decision** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s6_body$,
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
  'validation',
  'application',
  'Validate data before analysis',
  $med_m09_l45_s7_body$
### Core principle
Automate checks for row counts, unique identifiers, ranges, categories, missingness and impossible combinations.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **validate data before analysis** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s7_body$,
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
  'assertions',
  'application',
  'Use assertions and tests',
  $med_m09_l45_s8_body$
### Core principle
Make the pipeline fail loudly when required assumptions about IDs, ranges, dimensions or derived variables are violated.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use assertions and tests** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s8_body$,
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
  'types',
  'application',
  'Control data types explicitly',
  $med_m09_l45_s9_body$
### Core principle
Identifiers, categorical variables, dates, logical flags and measurements should have deliberate types rather than accidental parser defaults.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **control data types explicitly** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s9_body$,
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
  'dates',
  'application',
  'Handle dates and time zones carefully',
  $med_m09_l45_s10_body$
### Core principle
Clinical follow-up, censoring and exposure timing depend on correct date parsing, ordering and time-zone conventions.

### Mathematical / statistical anchor
Follow-up time is often derived as

$$
T=
\text{event/censor date}
-
\text{baseline date}.
$$

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **handle dates and time zones carefully** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s10_body$,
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
  'randomness',
  'application',
  'Control stochastic procedures',
  $med_m09_l45_s11_body$
### Core principle
Set random seeds for bootstrap, simulation, imputation or resampling while also recording software versions.

### Mathematical / statistical anchor
Example controls:

```r
set.seed(2026)
```

```python
import numpy as np
np.random.seed(2026)
```

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **control stochastic procedures** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s11_body$,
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
  'environment',
  'application',
  'Record the software environment',
  $med_m09_l45_s12_body$
### Core principle
Lock package versions or provide environment files so changes in dependencies do not silently change results.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **record the software environment** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s12_body$,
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
  'functions',
  'application',
  'Use reusable functions where they improve reliability',
  $med_m09_l45_s13_body$
### Core principle
Encapsulate repeated transformations, summaries or effect calculations to reduce copy-paste inconsistencies.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use reusable functions where they improve reliability** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s13_body$,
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
  'data-shape',
  'application',
  'Use deliberate data shapes',
  $med_m09_l45_s14_body$
### Core principle
Choose long or wide structure according to repeated measures, modelling and reporting needs, and script every reshape.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use deliberate data shapes** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s14_body$,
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
  'pipeline-stages',
  'application',
  'Separate pipeline stages',
  $med_m09_l45_s15_body$
### Core principle
Import, cleaning, derivation, descriptive analysis, modelling and reporting should be separate but connected reproducibly.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **separate pipeline stages** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s15_body$,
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
  'version-control',
  'application',
  'Use version control',
  $med_m09_l45_s16_body$
### Core principle
Track analytical changes with Git-style commits so model changes, exclusions and sensitivity analyses can be audited.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use version control** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s16_body$,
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
  'code-review',
  'application',
  'Review analytical code',
  $med_m09_l45_s17_body$
### Core principle
Peer review should inspect statistical formulas, filtering, event coding, denominators and model assumptions as well as syntax.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **review analytical code** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s17_body$,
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
  'literate',
  'application',
  'Use executable statistical reports',
  $med_m09_l45_s18_body$
### Core principle
Quarto, R Markdown or controlled notebooks can connect code, results and narrative so reported values come from analysis objects.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use executable statistical reports** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s18_body$,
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
  'r-workflow',
  'application',
  'Build an R workflow',
  $med_m09_l45_s19_body$
### Core principle
Use scripted import, transformation, model fitting and programmatic reporting in an R project.

### Mathematical / statistical anchor
```r
dat <- readr::read_csv("data/raw/cohort.csv")

clean <- dat |>
  dplyr::mutate(
    bmi = weight_kg / height_m^2
  )

fit <- lm(
  sbp ~ age + bmi + treatment,
  data = clean
)
```

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build an r workflow** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s19_body$,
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
  'python-workflow',
  'application',
  'Build a Python workflow',
  $med_m09_l45_s20_body$
### Core principle
Use pandas/statsmodels/scipy or equivalent tools in a structured Python project with explicit environment control.

### Mathematical / statistical anchor
```python
import pandas as pd
import statsmodels.formula.api as smf

dat = pd.read_csv("data/raw/cohort.csv")
dat["bmi"] = dat["weight_kg"] / dat["height_m"]**2

fit = smf.ols(
    "sbp ~ age + bmi + treatment",
    data=dat
).fit()
```

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build a python workflow** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s20_body$,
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
  'qa',
  'application',
  'Run quality-assurance checks',
  $med_m09_l45_s21_body$
### Core principle
Reconcile model sample sizes, event counts, exclusions, denominators and table totals before final reporting.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **run quality-assurance checks** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s21_body$,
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
  'tables',
  'application',
  'Generate tables programmatically',
  $med_m09_l45_s22_body$
### Core principle
Create descriptive and regression tables directly from validated datasets and fitted model objects.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **generate tables programmatically** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s22_body$,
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
  'figures',
  'application',
  'Generate figures programmatically',
  $med_m09_l45_s23_body$
### Core principle
Export analytical figures with scripted labels, units, risk tables, scales and dimensions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **generate figures programmatically** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s23_body$,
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
  'privacy',
  'application',
  'Protect confidential health data',
  $med_m09_l45_s24_body$
### Core principle
Reproducibility does not mean public release of identifiable patient data; governance, de-identification and access control remain mandatory.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **protect confidential health data** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s24_body$,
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
  'clean-room',
  'application',
  'Perform a clean-room rerun',
  $med_m09_l45_s25_body$
### Core principle
Rebuild the project from documented inputs in a clean environment and confirm the final report regenerates without hidden files or manual steps.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **perform a clean-room rerun** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s25_body$,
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
  $med_m09_l45_s26_body$
### Core principle
Produce an analysis project in which every important result is traceable from raw input to code, model object and report.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
A reproducible health-data workflow should allow a second analyst to regenerate every table, figure and estimate from documented inputs using versioned code and an explicit software environment.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **lesson 45 mastery** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l45_s26_body$,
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
  'Case study: from dataset to defensible evidence',
  $med_m09_l46_s1_body$
### Core principle
Integrate design, data management, modelling, diagnostics, missingness and reporting rather than treating each method as an isolated exercise.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **case study: from dataset to defensible evidence** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s1_body$,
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
  'dictionary',
  'application',
  'Read the data dictionary before analysing',
  $med_m09_l46_s2_body$
### Core principle
Confirm variable meaning, units, coding, timing, outcome definitions and missing-value conventions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **read the data dictionary before analysing** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s2_body$,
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
  'eligibility',
  'application',
  'Reconstruct the analysis population',
  $med_m09_l46_s3_body$
### Core principle
Apply eligibility criteria transparently and document every exclusion from source data to analysed sample.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **reconstruct the analysis population** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s3_body$,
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
  'ids',
  'application',
  'Audit identifiers and duplicates',
  $med_m09_l46_s4_body$
### Core principle
Determine whether repeated IDs represent valid longitudinal records, clusters or accidental duplication.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **audit identifiers and duplicates** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s4_body$,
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
  'ranges',
  'application',
  'Check clinical ranges and plausibility',
  $med_m09_l46_s5_body$
### Core principle
Investigate impossible or extreme measurements before deciding whether they are errors, true extremes or unit problems.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **check clinical ranges and plausibility** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s5_body$,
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
  'missing-map',
  'application',
  'Map missingness',
  $med_m09_l46_s6_body$
### Core principle
Describe missing values by variable, group, outcome, site and follow-up time to inform plausible mechanisms.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **map missingness** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s6_body$,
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
  'baseline',
  'application',
  'Create the baseline descriptive table',
  $med_m09_l46_s7_body$
### Core principle
Summarise clinically important covariates by group with explicit denominators and missingness.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **create the baseline descriptive table** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s7_body$,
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
  'continuous',
  'application',
  'Analyse the continuous endpoint',
  $med_m09_l46_s8_body$
### Core principle
Fit a prespecified adjusted linear or related model and report a clinically interpretable mean difference with uncertainty.

### Mathematical / statistical anchor
A typical adjusted model is

$$
E[Y\mid A,L]
=
\beta_0+\beta_AA+\beta_L^\top L.
$$

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **analyse the continuous endpoint** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s8_body$,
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
  'binary',
  'application',
  'Analyse the binary endpoint',
  $med_m09_l46_s9_body$
### Core principle
Fit an appropriate binary-outcome model and report both model-scale and clinically interpretable absolute summaries.

### Mathematical / statistical anchor
For a binary complication,

$$
\operatorname{logit}(p)
=
\beta_0+\beta_AA+\beta_L^\top L.
$$

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **analyse the binary endpoint** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s9_body$,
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
  'absolute',
  'application',
  'Recover adjusted absolute effects',
  $med_m09_l46_s10_body$
### Core principle
Translate adjusted model predictions into risk differences or standardised risks when appropriate.

### Mathematical / statistical anchor
If adjusted standardised risks are $\hat p_1$ and $\hat p_0$,

$$
\widehat{RD}
=
\hat p_1-\hat p_0.
$$

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **recover adjusted absolute effects** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s10_body$,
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
  'survival',
  'application',
  'Analyse censored mortality follow-up',
  $med_m09_l46_s11_body$
### Core principle
Use KM curves, numbers at risk and an appropriate survival model rather than collapsing follow-up into event/no-event.

### Mathematical / statistical anchor
A Cox model may be

$$
h(t\mid A,L)
=
h_0(t)
\exp(\beta_AA+\beta_L^\top L).
$$

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **analyse censored mortality follow-up** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s11_body$,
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
  'ph',
  'application',
  'Check proportional hazards',
  $med_m09_l46_s12_body$
### Core principle
Assess whether a single Cox HR adequately summarises the treatment effect over time.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **check proportional hazards** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s12_body$,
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
  'nonlinear',
  'application',
  'Check nonlinear continuous effects',
  $med_m09_l46_s13_body$
### Core principle
Use plots or spline models for age, BMI or biomarker effects when straight-line assumptions are doubtful.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **check nonlinear continuous effects** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s13_body$,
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
  'interaction',
  'application',
  'Evaluate a prespecified interaction',
  $med_m09_l46_s14_body$
### Core principle
Test effect modification directly and present conditional treatment effects rather than comparing subgroup significance.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **evaluate a prespecified interaction** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s14_body$,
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
  'confounding',
  'application',
  'Compare crude and adjusted effects',
  $med_m09_l46_s15_body$
### Core principle
Use the change in estimates to understand adjustment while remembering non-collapsibility and residual confounding.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **compare crude and adjusted effects** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s15_body$,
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
  'complete-case',
  'application',
  'Run a complete-case reference analysis',
  $med_m09_l46_s16_body$
### Core principle
Record the reduced sample size and compare included versus excluded participants.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **run a complete-case reference analysis** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s16_body$,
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
  'imputation',
  'application',
  'Run the primary multiple-imputation analysis',
  $med_m09_l46_s17_body$
### Core principle
Build an imputation model compatible with the analysis and include predictors of missingness and missing values.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **run the primary multiple-imputation analysis** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s17_body$,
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
  'mnar',
  'application',
  'Challenge MAR with an MNAR sensitivity',
  $med_m09_l46_s18_body$
### Core principle
Vary unobserved values or sensitivity parameters and identify how strong departures must be to change the conclusion.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **challenge mar with an mnar sensitivity** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s18_body$,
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
  'robust-se',
  'application',
  'Compare robust and classical uncertainty',
  $med_m09_l46_s19_body$
### Core principle
Use heteroscedasticity-robust SEs when variance structure is doubtful and explain what they do and do not fix.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **compare robust and classical uncertainty** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s19_body$,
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
  'influence',
  'application',
  'Investigate influential observations',
  $med_m09_l46_s20_body$
### Core principle
Use leverage, residuals and influence diagnostics; correct genuine data errors and label exclusion analyses as sensitivity checks.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **investigate influential observations** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s20_body$,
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
  'model-table',
  'application',
  'Build a coherent model-results table',
  $med_m09_l46_s21_body$
### Core principle
Show effect scale, estimate, CI, units, model sample size and adjustment set in one reproducible table.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build a coherent model-results table** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s21_body$,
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
  'figures',
  'application',
  'Build an integrated figure panel',
  $med_m09_l46_s22_body$
### Core principle
Use a small set of figures that reveal distribution, adjusted effects, interaction or survival structure.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build an integrated figure panel** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s22_body$,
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
  'triangulation',
  'application',
  'Triangulate across reasonable analyses',
  $med_m09_l46_s23_body$
### Core principle
Compare primary and alternative analyses to understand why conclusions agree or differ without cherry-picking.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **triangulate across reasonable analyses** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s23_body$,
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
  'clinical',
  'application',
  'Separate clinical and statistical importance',
  $med_m09_l46_s24_body$
### Core principle
Evaluate effect magnitude against clinically meaningful thresholds, baseline risk, harms and uncertainty.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **separate clinical and statistical importance** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s24_body$,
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
  'conclusion',
  'application',
  'Write an evidence-calibrated conclusion',
  $med_m09_l46_s25_body$
### Core principle
State what was estimated, in whom, with what uncertainty and under which major assumptions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write an evidence-calibrated conclusion** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s25_body$,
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
  $med_m09_l46_s26_body$
### Core principle
Defend a complete integrated analysis in which descriptive results, models, diagnostics, missingness and sensitivity analyses tell a coherent story.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The case study uses a synthetic clinical cohort with treatment/exposure variables, baseline risk factors, a continuous endpoint, a binary complication, censoring and intentionally imperfect data quality.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **lesson 46 mastery** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l46_s26_body$,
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
  'Reporting is part of the statistical method',
  $med_m09_l47_s1_body$
### Core principle
A correct analysis can still mislead if effect scales, denominators, uncertainty or assumptions are hidden or oversimplified.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **reporting is part of the statistical method** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s1_body$,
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
  'estimate-ci',
  'theory',
  'Lead with estimates and confidence intervals',
  $med_m09_l47_s2_body$
### Core principle
Report effect magnitude with uncertainty before significance labels.

### Mathematical / statistical anchor
Report

$$
\hat\theta
\quad
(95\%\ CI:L,U).
$$

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **lead with estimates and confidence intervals** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s2_body$,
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
  'pvalue',
  'theory',
  'Interpret p-values narrowly',
  $med_m09_l47_s3_body$
### Core principle
A p-value measures compatibility with a null model under assumptions, not the probability that the null hypothesis is true.

### Mathematical / statistical anchor
A p-value is not

$$
P(H_0\mid\text{data}).
$$

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **interpret p-values narrowly** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s3_body$,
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
  'nonsig',
  'application',
  'Non-significant is not the same as no effect',
  $med_m09_l47_s4_body$
### Core principle
A wide interval crossing the null can remain compatible with clinically important benefit or harm.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **non-significant is not the same as no effect** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s4_body$,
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
  'clinical-significance',
  'application',
  'Distinguish clinical from statistical significance',
  $med_m09_l47_s5_body$
### Core principle
Clinical importance depends on magnitude, uncertainty, outcome severity, baseline risk, harms, costs and patient preferences.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **distinguish clinical from statistical significance** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s5_body$,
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
  'absolute-relative',
  'application',
  'Report absolute and relative effects together',
  $med_m09_l47_s6_body$
### Core principle
Relative measures describe proportional change; absolute measures communicate impact at the observed baseline risk.

### Mathematical / statistical anchor
For binary outcomes,

$$
RD=p_1-p_0,
\qquad
RR=\frac{p_1}{p_0}.
$$

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **report absolute and relative effects together** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s6_body$,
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
  'denominators',
  'application',
  'Make denominators visible',
  $med_m09_l47_s7_body$
### Core principle
Counts, percentages and model sample sizes should reveal exactly which participants contribute to each result.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **make denominators visible** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s7_body$,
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
  'table1',
  'application',
  'Build transparent descriptive tables',
  $med_m09_l47_s8_body$
### Core principle
Show clinically meaningful summaries and missingness without using baseline p-values as confounder-selection rules.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build transparent descriptive tables** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s8_body$,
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
  'regression-table',
  'application',
  'Build interpretable regression tables',
  $med_m09_l47_s9_body$
### Core principle
Label effect scale, units, reference categories, CI and adjustment set explicitly.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build interpretable regression tables** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s9_body$,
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
  'figures',
  'application',
  'Use figures that answer analytical questions',
  $med_m09_l47_s10_body$
### Core principle
Plot uncertainty, sample support and clinically relevant scales rather than producing decorative graphics.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use figures that answer analytical questions** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s10_body$,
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
  'forest',
  'application',
  'Use forest plots correctly',
  $med_m09_l47_s11_body$
### Core principle
Display estimates and CIs on appropriate axes and avoid inferring interaction from whether separate subgroup CIs cross the null.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use forest plots correctly** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s11_body$,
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
  'multiplicity',
  'application',
  'Report multiplicity transparently',
  $med_m09_l47_s12_body$
### Core principle
State how many outcomes, subgroups, biomarkers and models were examined and which analyses were confirmatory.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **report multiplicity transparently** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s12_body$,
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
  'missing',
  'application',
  'Report missing-data methods',
  $med_m09_l47_s13_body$
### Core principle
Describe amount/pattern of missingness, imputation model, number of imputations, assumptions and sensitivity analyses.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **report missing-data methods** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s13_body$,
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
  'diagnostics',
  'application',
  'Report consequential diagnostics',
  $med_m09_l47_s14_body$
### Core principle
Communicate model failures or non-PH, poor calibration, influential observations and resulting model revisions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **report consequential diagnostics** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s14_body$,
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
  'sensitivity',
  'application',
  'Report sensitivity analyses as robustness evidence',
  $med_m09_l47_s15_body$
### Core principle
Show how effect magnitude and uncertainty change under plausible alternative assumptions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **report sensitivity analyses as robustness evidence** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s15_body$,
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
  'negative-control',
  'application',
  'Use negative controls thoughtfully',
  $med_m09_l47_s16_body$
### Core principle
A negative-control exposure or outcome can reveal residual bias when no causal effect is expected.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **use negative controls thoughtfully** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s16_body$,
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
  'unmeasured-confounding',
  'application',
  'Quantify unmeasured-confounding robustness',
  $med_m09_l47_s17_body$
### Core principle
Use structured sensitivity analyses to ask how strong unmeasured confounding would need to be to explain an association.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **quantify unmeasured-confounding robustness** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s17_body$,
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
  'alternatives',
  'application',
  'Compare reasonable alternative specifications',
  $med_m09_l47_s18_body$
### Core principle
Assess whether conclusions depend on functional form, variance estimator, adjustment set or time horizon.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **compare reasonable alternative specifications** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s18_body$,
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
  'appraise-question',
  'application',
  'Critically appraise the question and estimand',
  $med_m09_l47_s19_body$
### Core principle
Check whether the stated objective matches the population, effect measure and reported model.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **critically appraise the question and estimand** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s19_body$,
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
  'appraise-design',
  'application',
  'Critically appraise the design',
  $med_m09_l47_s20_body$
### Core principle
Evaluate eligibility, comparator, exposure assignment, time zero, follow-up and outcome measurement before statistical sophistication.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **critically appraise the design** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s20_body$,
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
  'appraise-model',
  'application',
  'Critically appraise the model',
  $med_m09_l47_s21_body$
### Core principle
Assess model family, functional form, covariate roles, interactions, dependence and diagnostics.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **critically appraise the model** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s21_body$,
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
  'appraise-inference',
  'application',
  'Critically appraise inference',
  $med_m09_l47_s22_body$
### Core principle
Assess effect magnitude, CI width, multiplicity, missingness and whether conclusions match uncertainty.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **critically appraise inference** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s22_body$,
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
  'spin',
  'application',
  'Recognise statistical spin',
  $med_m09_l47_s23_body$
### Core principle
Identify selective subgroup emphasis, within-group significance, 'trend' language and other reporting strategies that overstate evidence.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **recognise statistical spin** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s23_body$,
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
  'reproducibility',
  'application',
  'Appraise reproducibility',
  $med_m09_l47_s24_body$
### Core principle
Look for sufficient detail, code, variable definitions, model formulas and data-processing information to recreate the analysis.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **appraise reproducibility** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s24_body$,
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
  'balanced-summary',
  'application',
  'Write a balanced evidence summary',
  $med_m09_l47_s25_body$
### Core principle
Combine effect magnitude, uncertainty, design validity, robustness and clinical context in calibrated language.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write a balanced evidence summary** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s25_body$,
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
  $med_m09_l47_s26_body$
### Core principle
Critique a paper or report from research question through design, analysis, robustness and conclusion without being distracted by significance labels.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
Medical-statistical reporting should allow readers to reconstruct the population, denominator, estimand, effect scale, uncertainty, assumptions and robustness of the claimed result.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **lesson 47 mastery** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l47_s26_body$,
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
  'Capstone purpose',
  $med_m09_l48_s1_body$
### Core principle
Integrate statistical reasoning, mathematical understanding, software, reproducibility and scientific communication into one coherent medical-statistics analysis.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **capstone purpose** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s1_body$,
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
  'project',
  'Read the research brief',
  $med_m09_l48_s2_body$
### Core principle
Identify primary and secondary clinical questions before examining analytical results.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **read the research brief** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s2_body$,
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
  'deliverables',
  'project',
  'Define the deliverables',
  $med_m09_l48_s3_body$
### Core principle
Produce a data dictionary, SAP, code repository, derived dataset, tables, figures, report and oral defence.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **define the deliverables** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s3_body$,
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
  'primary-question',
  'project',
  'Define the primary estimand',
  $med_m09_l48_s4_body$
### Core principle
Rewrite the research brief into one precise population-level estimand with outcome, contrast, time horizon and effect scale.

### Mathematical / statistical anchor
The primary target should be written as

$$
\theta
=
\text{population contrast on a prespecified outcome/time scale}.
$$

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **define the primary estimand** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s4_body$,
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
  'causal-map',
  'project',
  'Draw the causal and variable-role map',
  $med_m09_l48_s5_body$
### Core principle
Identify confounders, mediators, colliders, predictors, effect modifiers and post-baseline variables before adjustment decisions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **draw the causal and variable-role map** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s5_body$,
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
  'sap',
  'project',
  'Write and freeze the SAP',
  $med_m09_l48_s6_body$
### Core principle
Prespecify eligibility, analyses, missingness, multiplicity, diagnostics and sensitivity analyses before primary outcome modelling.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write and freeze the sap** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s6_body$,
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
  'import',
  'project',
  'Import and verify source data',
  $med_m09_l48_s7_body$
### Core principle
Write reproducible import code and validate identifiers, variable presence, types and row counts.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **import and verify source data** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s7_body$,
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
  'clean',
  'project',
  'Clean with traceable rules',
  $med_m09_l48_s8_body$
### Core principle
Script exclusions, recoding, unit conversion and impossible-value handling while preserving the raw source.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **clean with traceable rules** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s8_body$,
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
  'derived',
  'project',
  'Create derived variables',
  $med_m09_l48_s9_body$
### Core principle
Derive BMI, follow-up, event indicators or other variables with documented formulas and correct temporal ordering.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **create derived variables** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s9_body$,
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
  'flow',
  'project',
  'Build the participant-flow diagram',
  $med_m09_l48_s10_body$
### Core principle
Reconcile source, eligible and analysis populations and explain all exclusions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **build the participant-flow diagram** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s10_body$,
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
  'descriptive',
  'project',
  'Produce descriptive analyses',
  $med_m09_l48_s11_body$
### Core principle
Create baseline summaries, missingness tables and exploratory plots in clinically meaningful units.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **produce descriptive analyses** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s11_body$,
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
  'continuous',
  'project',
  'Fit the continuous-outcome model',
  $med_m09_l48_s12_body$
### Core principle
Estimate the prespecified adjusted continuous effect with diagnostics and confidence interval.

### Mathematical / statistical anchor
Example:

$$
E[Y\mid A,L]
=
\beta_0+\beta_AA+\beta_L^\top L.
$$

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **fit the continuous-outcome model** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s12_body$,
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
  'binary',
  'project',
  'Fit the binary-outcome model',
  $med_m09_l48_s13_body$
### Core principle
Estimate a binary-outcome effect and translate it into clinically interpretable absolute predictions where appropriate.

### Mathematical / statistical anchor
Example:

$$
\operatorname{logit}(p)
=
\beta_0+\beta_AA+\beta_L^\top L.
$$

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **fit the binary-outcome model** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s13_body$,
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
  'survival',
  'project',
  'Fit the time-to-event model',
  $med_m09_l48_s14_body$
### Core principle
Use KM and Cox or alternative survival summaries, assess PH and report absolute survival information.

### Mathematical / statistical anchor
Example:

$$
h(t\mid A,L)
=
h_0(t)e^{\beta_AA+\beta_L^\top L}.
$$

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **fit the time-to-event model** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s14_body$,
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
  'interaction',
  'project',
  'Evaluate one prespecified interaction',
  $med_m09_l48_s15_body$
### Core principle
Test and visualise effect modification on the declared model scale.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **evaluate one prespecified interaction** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s15_body$,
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
  'missing-primary',
  'project',
  'Implement the primary missing-data analysis',
  $med_m09_l48_s16_body$
### Core principle
Run the prespecified complete-case, likelihood or multiple-imputation strategy and document assumptions.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **implement the primary missing-data analysis** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s16_body$,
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
  'sens-missing',
  'project',
  'Run a missingness sensitivity analysis',
  $med_m09_l48_s17_body$
### Core principle
Challenge the primary missingness assumption using a plausible alternative scenario.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **run a missingness sensitivity analysis** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s17_body$,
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
  'sens-model',
  'project',
  'Run a model-specification sensitivity analysis',
  $med_m09_l48_s18_body$
### Core principle
Challenge functional form, uncertainty estimator, adjustment set or time horizon.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **run a model-specification sensitivity analysis** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s18_body$,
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
  'diagnostics',
  'project',
  'Interpret model diagnostics',
  $med_m09_l48_s19_body$
### Core principle
Use model-appropriate residual, influence, calibration or PH diagnostics and document any justified revision.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **interpret model diagnostics** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s19_body$,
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
  'validation',
  'project',
  'Validate prediction components',
  $med_m09_l48_s20_body$
### Core principle
If prediction is part of the project, use resampling to assess discrimination and calibration rather than training-set performance.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **validate prediction components** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s20_body$,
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
  'tables',
  'project',
  'Generate final tables',
  $med_m09_l48_s21_body$
### Core principle
Create reproducible descriptive and model tables directly from analysis objects.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **generate final tables** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s21_body$,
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
  'figures',
  'project',
  'Generate final figures',
  $med_m09_l48_s22_body$
### Core principle
Create a focused set of analytical figures with uncertainty, denominators and clinically meaningful scales.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **generate final figures** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s22_body$,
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
  'results',
  'project',
  'Write the Results section',
  $med_m09_l48_s23_body$
### Core principle
Report estimates and uncertainty in prespecified order with denominators and analysis sample sizes.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write the results section** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s23_body$,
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
  'discussion',
  'project',
  'Write the Discussion section',
  $med_m09_l48_s24_body$
### Core principle
Interpret effect magnitude, uncertainty, assumptions, limitations, robustness and clinical implications.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **write the discussion section** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s24_body$,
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
  'clean-rerun',
  'project',
  'Perform the clean-room rerun',
  $med_m09_l48_s25_body$
### Core principle
Rebuild every output from raw synthetic data in a fresh environment without manual intervention.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **perform the clean-room rerun** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s25_body$,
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
  'viva',
  'mastery_check',
  'Defend the analysis orally',
  $med_m09_l48_s26_body$
### Core principle
Explain why each primary method was chosen, what assumptions matter most, and which sensitivity result most challenges the conclusion.

### Mathematical / statistical anchor
State the target quantity, denominator, conditioning set and uncertainty before choosing a computational procedure. The method is only meaningful relative to the estimand and data-generating process.

### Applied medical-statistics context
The capstone integrates the entire MEDSTAT-UG-101 course using synthetic longitudinal clinical data with continuous, binary and censored outcomes, confounding, missingness and reproducibility requirements.

### Analysis discipline
Document the decision, state the assumption it relies on, and avoid changing the method merely because a different analysis gives a more favourable p-value.

### Mastery prompt
Explain **defend the analysis orally** in your own words, identify one assumption that could fail, and describe how you would detect or stress-test that failure in a real health-data analysis.
$med_m09_l48_s26_body$,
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
  $med_m09_l44_ti1_body$
Teach From Clinical Question to Statistical Analysis Plan as an end-to-end applied workflow. Start from the scientific question and require justification before software.
$med_m09_l44_ti1_body$,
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
  $med_m09_l44_ti2_body$
Begin with a realistic medical scenario and require plain-language explanation before notation or code.
$med_m09_l44_ti2_body$,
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
  $med_m09_l44_ti3_body$
Require a formal mathematical explanation central to From Clinical Question to Statistical Analysis Plan, linking estimator/model to the estimand.
$med_m09_l44_ti3_body$,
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
  $med_m09_l44_ti4_body$
Diagnose confusion among statistical significance, clinical importance, prediction, association, causation and reproducibility.
$med_m09_l44_ti4_body$,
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
  'M09 · L44 · Research-question diagnostic',
  $med_m09_l44_ti5_body$
Give a research objective and require classification as descriptive, predictive, associative or causal.
$med_m09_l44_ti5_body$,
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
  'M09 · L44 · Estimand diagnostic',
  $med_m09_l44_ti6_body$
Require explicit population, exposure/intervention, comparator, outcome, time horizon and effect scale.
$med_m09_l44_ti6_body$,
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
  'M09 · L44 · Method-selection diagnostic',
  $med_m09_l44_ti7_body$
Present several candidate methods and require rejection of inappropriate choices using data structure, estimand and assumptions.
$med_m09_l44_ti7_body$,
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
  'M09 · L44 · Derivation diagnostic',
  $med_m09_l44_ti8_body$
Require reconstruction or derivation of one central calculation rather than accepting software output as authority.
$med_m09_l44_ti8_body$,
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
  'M09 · L44 · Interpretation diagnostic',
  $med_m09_l44_ti9_body$
Give a result and require a complete clinical interpretation with units, reference group, uncertainty and conditioning variables.
$med_m09_l44_ti9_body$,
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
  'M09 · L44 · Assumption diagnostic',
  $med_m09_l44_ti10_body$
Ask which assumptions are checked by diagnostics and which remain fundamentally untestable.
$med_m09_l44_ti10_body$,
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
  'diagnostic_question',
  'M09 · L44 · Reproducibility diagnostic',
  $med_m09_l44_ti11_body$
Ask the learner to identify undocumented manual steps that would prevent reproducibility.
$med_m09_l44_ti11_body$,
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
  'intervention_strategy',
  'M09 · L44 · Intervention strategy',
  $med_m09_l44_ti12_body$
If stuck, reduce to a small synthetic dataset, hand-calculate the key quantity, then reconnect it to code.
$med_m09_l44_ti12_body$,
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
  'socratic_sequence',
  'M09 · L44 · Socratic sequence',
  $med_m09_l44_ti13_body$
Use Socratic prompts: What is the estimand? What is conditioned on? Which decision would change the clinical conclusion? What remains uncertain?
$med_m09_l44_ti13_body$,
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
  'diagnostic_question',
  'M09 · L44 · Computation diagnostic',
  $med_m09_l44_ti14_body$
Require R/Python verification only after the expected sign, denominator or approximate magnitude has been predicted.
$med_m09_l44_ti14_body$,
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
  $med_m09_l44_ti15_body$
Use the linked M09 visual to map the workflow, then hide it and require reconstruction from memory.
$med_m09_l44_ti15_body$,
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
  'teaching_strategy',
  'M09 · L44 · Workshop protocol',
  $med_m09_l44_ti16_body$
Workshop protocol: question → estimand → data audit → descriptive analysis → model → diagnostics → missingness → sensitivity → reporting → reproducibility.
$med_m09_l44_ti16_body$,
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
  'M09 · L44 · Research-paper critique protocol',
  $med_m09_l44_ti17_body$
Research-paper critique: inspect design, effect measure, model, missingness, multiplicity, diagnostics and whether conclusions exceed evidence.
$med_m09_l44_ti17_body$,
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
  'M09 · L44 · Code-review protocol',
  $med_m09_l44_ti18_body$
Code-review protocol: verify provenance, filters, coding, model formulas, event coding, seeds, environment and programmatic reporting.
$med_m09_l44_ti18_body$,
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
  'explanation_variant',
  'M09 · L44 · Sensitivity-analysis protocol',
  $med_m09_l44_ti19_body$
Sensitivity protocol: identify the most fragile assumption, alter it deliberately and explain whether the scientific conclusion survives.
$med_m09_l44_ti19_body$,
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
  $med_m09_l44_ti20_body$
Mastery requires independent planning, reproducible coding, mathematical justification, diagnostics, robustness analysis and calibrated clinical interpretation.
$med_m09_l44_ti20_body$,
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
  $med_m09_l45_ti1_body$
Teach Reproducible Medical Statistics in R & Python as an end-to-end applied workflow. Start from the scientific question and require justification before software.
$med_m09_l45_ti1_body$,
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
  $med_m09_l45_ti2_body$
Begin with a realistic medical scenario and require plain-language explanation before notation or code.
$med_m09_l45_ti2_body$,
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
  $med_m09_l45_ti3_body$
Require a formal mathematical explanation central to Reproducible Medical Statistics in R & Python, linking estimator/model to the estimand.
$med_m09_l45_ti3_body$,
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
  $med_m09_l45_ti4_body$
Diagnose confusion among statistical significance, clinical importance, prediction, association, causation and reproducibility.
$med_m09_l45_ti4_body$,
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
  'M09 · L45 · Research-question diagnostic',
  $med_m09_l45_ti5_body$
Give a research objective and require classification as descriptive, predictive, associative or causal.
$med_m09_l45_ti5_body$,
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
  'M09 · L45 · Estimand diagnostic',
  $med_m09_l45_ti6_body$
Require explicit population, exposure/intervention, comparator, outcome, time horizon and effect scale.
$med_m09_l45_ti6_body$,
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
  'M09 · L45 · Method-selection diagnostic',
  $med_m09_l45_ti7_body$
Present several candidate methods and require rejection of inappropriate choices using data structure, estimand and assumptions.
$med_m09_l45_ti7_body$,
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
  'M09 · L45 · Derivation diagnostic',
  $med_m09_l45_ti8_body$
Require reconstruction or derivation of one central calculation rather than accepting software output as authority.
$med_m09_l45_ti8_body$,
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
  'M09 · L45 · Interpretation diagnostic',
  $med_m09_l45_ti9_body$
Give a result and require a complete clinical interpretation with units, reference group, uncertainty and conditioning variables.
$med_m09_l45_ti9_body$,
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
  'M09 · L45 · Assumption diagnostic',
  $med_m09_l45_ti10_body$
Ask which assumptions are checked by diagnostics and which remain fundamentally untestable.
$med_m09_l45_ti10_body$,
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
  'diagnostic_question',
  'M09 · L45 · Reproducibility diagnostic',
  $med_m09_l45_ti11_body$
Ask the learner to identify undocumented manual steps that would prevent reproducibility.
$med_m09_l45_ti11_body$,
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
  'intervention_strategy',
  'M09 · L45 · Intervention strategy',
  $med_m09_l45_ti12_body$
If stuck, reduce to a small synthetic dataset, hand-calculate the key quantity, then reconnect it to code.
$med_m09_l45_ti12_body$,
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
  'socratic_sequence',
  'M09 · L45 · Socratic sequence',
  $med_m09_l45_ti13_body$
Use Socratic prompts: What is the estimand? What is conditioned on? Which decision would change the clinical conclusion? What remains uncertain?
$med_m09_l45_ti13_body$,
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
  'diagnostic_question',
  'M09 · L45 · Computation diagnostic',
  $med_m09_l45_ti14_body$
Require R/Python verification only after the expected sign, denominator or approximate magnitude has been predicted.
$med_m09_l45_ti14_body$,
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
  $med_m09_l45_ti15_body$
Use the linked M09 visual to map the workflow, then hide it and require reconstruction from memory.
$med_m09_l45_ti15_body$,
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
  'teaching_strategy',
  'M09 · L45 · Workshop protocol',
  $med_m09_l45_ti16_body$
Workshop protocol: question → estimand → data audit → descriptive analysis → model → diagnostics → missingness → sensitivity → reporting → reproducibility.
$med_m09_l45_ti16_body$,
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
  'M09 · L45 · Research-paper critique protocol',
  $med_m09_l45_ti17_body$
Research-paper critique: inspect design, effect measure, model, missingness, multiplicity, diagnostics and whether conclusions exceed evidence.
$med_m09_l45_ti17_body$,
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
  'M09 · L45 · Code-review protocol',
  $med_m09_l45_ti18_body$
Code-review protocol: verify provenance, filters, coding, model formulas, event coding, seeds, environment and programmatic reporting.
$med_m09_l45_ti18_body$,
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
  'explanation_variant',
  'M09 · L45 · Sensitivity-analysis protocol',
  $med_m09_l45_ti19_body$
Sensitivity protocol: identify the most fragile assumption, alter it deliberately and explain whether the scientific conclusion survives.
$med_m09_l45_ti19_body$,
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
  $med_m09_l45_ti20_body$
Mastery requires independent planning, reproducible coding, mathematical justification, diagnostics, robustness analysis and calibrated clinical interpretation.
$med_m09_l45_ti20_body$,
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
  $med_m09_l46_ti1_body$
Teach Integrated Clinical Data Analysis Case Study as an end-to-end applied workflow. Start from the scientific question and require justification before software.
$med_m09_l46_ti1_body$,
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
  $med_m09_l46_ti2_body$
Begin with a realistic medical scenario and require plain-language explanation before notation or code.
$med_m09_l46_ti2_body$,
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
  $med_m09_l46_ti3_body$
Require a formal mathematical explanation central to Integrated Clinical Data Analysis Case Study, linking estimator/model to the estimand.
$med_m09_l46_ti3_body$,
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
  $med_m09_l46_ti4_body$
Diagnose confusion among statistical significance, clinical importance, prediction, association, causation and reproducibility.
$med_m09_l46_ti4_body$,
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
  'M09 · L46 · Research-question diagnostic',
  $med_m09_l46_ti5_body$
Give a research objective and require classification as descriptive, predictive, associative or causal.
$med_m09_l46_ti5_body$,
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
  'M09 · L46 · Estimand diagnostic',
  $med_m09_l46_ti6_body$
Require explicit population, exposure/intervention, comparator, outcome, time horizon and effect scale.
$med_m09_l46_ti6_body$,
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
  'M09 · L46 · Method-selection diagnostic',
  $med_m09_l46_ti7_body$
Present several candidate methods and require rejection of inappropriate choices using data structure, estimand and assumptions.
$med_m09_l46_ti7_body$,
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
  'M09 · L46 · Derivation diagnostic',
  $med_m09_l46_ti8_body$
Require reconstruction or derivation of one central calculation rather than accepting software output as authority.
$med_m09_l46_ti8_body$,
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
  'M09 · L46 · Interpretation diagnostic',
  $med_m09_l46_ti9_body$
Give a result and require a complete clinical interpretation with units, reference group, uncertainty and conditioning variables.
$med_m09_l46_ti9_body$,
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
  'M09 · L46 · Assumption diagnostic',
  $med_m09_l46_ti10_body$
Ask which assumptions are checked by diagnostics and which remain fundamentally untestable.
$med_m09_l46_ti10_body$,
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
  'diagnostic_question',
  'M09 · L46 · Reproducibility diagnostic',
  $med_m09_l46_ti11_body$
Ask the learner to identify undocumented manual steps that would prevent reproducibility.
$med_m09_l46_ti11_body$,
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
  'intervention_strategy',
  'M09 · L46 · Intervention strategy',
  $med_m09_l46_ti12_body$
If stuck, reduce to a small synthetic dataset, hand-calculate the key quantity, then reconnect it to code.
$med_m09_l46_ti12_body$,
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
  'socratic_sequence',
  'M09 · L46 · Socratic sequence',
  $med_m09_l46_ti13_body$
Use Socratic prompts: What is the estimand? What is conditioned on? Which decision would change the clinical conclusion? What remains uncertain?
$med_m09_l46_ti13_body$,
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
  'diagnostic_question',
  'M09 · L46 · Computation diagnostic',
  $med_m09_l46_ti14_body$
Require R/Python verification only after the expected sign, denominator or approximate magnitude has been predicted.
$med_m09_l46_ti14_body$,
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
  $med_m09_l46_ti15_body$
Use the linked M09 visual to map the workflow, then hide it and require reconstruction from memory.
$med_m09_l46_ti15_body$,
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
  'teaching_strategy',
  'M09 · L46 · Workshop protocol',
  $med_m09_l46_ti16_body$
Workshop protocol: question → estimand → data audit → descriptive analysis → model → diagnostics → missingness → sensitivity → reporting → reproducibility.
$med_m09_l46_ti16_body$,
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
  'M09 · L46 · Research-paper critique protocol',
  $med_m09_l46_ti17_body$
Research-paper critique: inspect design, effect measure, model, missingness, multiplicity, diagnostics and whether conclusions exceed evidence.
$med_m09_l46_ti17_body$,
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
  'M09 · L46 · Code-review protocol',
  $med_m09_l46_ti18_body$
Code-review protocol: verify provenance, filters, coding, model formulas, event coding, seeds, environment and programmatic reporting.
$med_m09_l46_ti18_body$,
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
  'explanation_variant',
  'M09 · L46 · Sensitivity-analysis protocol',
  $med_m09_l46_ti19_body$
Sensitivity protocol: identify the most fragile assumption, alter it deliberately and explain whether the scientific conclusion survives.
$med_m09_l46_ti19_body$,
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
  $med_m09_l46_ti20_body$
Mastery requires independent planning, reproducible coding, mathematical justification, diagnostics, robustness analysis and calibrated clinical interpretation.
$med_m09_l46_ti20_body$,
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
  $med_m09_l47_ti1_body$
Teach Reporting, Critical Appraisal & Sensitivity Analysis as an end-to-end applied workflow. Start from the scientific question and require justification before software.
$med_m09_l47_ti1_body$,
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
  $med_m09_l47_ti2_body$
Begin with a realistic medical scenario and require plain-language explanation before notation or code.
$med_m09_l47_ti2_body$,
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
  $med_m09_l47_ti3_body$
Require a formal mathematical explanation central to Reporting, Critical Appraisal & Sensitivity Analysis, linking estimator/model to the estimand.
$med_m09_l47_ti3_body$,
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
  $med_m09_l47_ti4_body$
Diagnose confusion among statistical significance, clinical importance, prediction, association, causation and reproducibility.
$med_m09_l47_ti4_body$,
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
  'M09 · L47 · Research-question diagnostic',
  $med_m09_l47_ti5_body$
Give a research objective and require classification as descriptive, predictive, associative or causal.
$med_m09_l47_ti5_body$,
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
  'M09 · L47 · Estimand diagnostic',
  $med_m09_l47_ti6_body$
Require explicit population, exposure/intervention, comparator, outcome, time horizon and effect scale.
$med_m09_l47_ti6_body$,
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
  'M09 · L47 · Method-selection diagnostic',
  $med_m09_l47_ti7_body$
Present several candidate methods and require rejection of inappropriate choices using data structure, estimand and assumptions.
$med_m09_l47_ti7_body$,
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
  'M09 · L47 · Derivation diagnostic',
  $med_m09_l47_ti8_body$
Require reconstruction or derivation of one central calculation rather than accepting software output as authority.
$med_m09_l47_ti8_body$,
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
  'M09 · L47 · Interpretation diagnostic',
  $med_m09_l47_ti9_body$
Give a result and require a complete clinical interpretation with units, reference group, uncertainty and conditioning variables.
$med_m09_l47_ti9_body$,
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
  'M09 · L47 · Assumption diagnostic',
  $med_m09_l47_ti10_body$
Ask which assumptions are checked by diagnostics and which remain fundamentally untestable.
$med_m09_l47_ti10_body$,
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
  'diagnostic_question',
  'M09 · L47 · Reproducibility diagnostic',
  $med_m09_l47_ti11_body$
Ask the learner to identify undocumented manual steps that would prevent reproducibility.
$med_m09_l47_ti11_body$,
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
  'intervention_strategy',
  'M09 · L47 · Intervention strategy',
  $med_m09_l47_ti12_body$
If stuck, reduce to a small synthetic dataset, hand-calculate the key quantity, then reconnect it to code.
$med_m09_l47_ti12_body$,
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
  'socratic_sequence',
  'M09 · L47 · Socratic sequence',
  $med_m09_l47_ti13_body$
Use Socratic prompts: What is the estimand? What is conditioned on? Which decision would change the clinical conclusion? What remains uncertain?
$med_m09_l47_ti13_body$,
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
  'diagnostic_question',
  'M09 · L47 · Computation diagnostic',
  $med_m09_l47_ti14_body$
Require R/Python verification only after the expected sign, denominator or approximate magnitude has been predicted.
$med_m09_l47_ti14_body$,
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
  $med_m09_l47_ti15_body$
Use the linked M09 visual to map the workflow, then hide it and require reconstruction from memory.
$med_m09_l47_ti15_body$,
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
  'teaching_strategy',
  'M09 · L47 · Workshop protocol',
  $med_m09_l47_ti16_body$
Workshop protocol: question → estimand → data audit → descriptive analysis → model → diagnostics → missingness → sensitivity → reporting → reproducibility.
$med_m09_l47_ti16_body$,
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
  'M09 · L47 · Research-paper critique protocol',
  $med_m09_l47_ti17_body$
Research-paper critique: inspect design, effect measure, model, missingness, multiplicity, diagnostics and whether conclusions exceed evidence.
$med_m09_l47_ti17_body$,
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
  'M09 · L47 · Code-review protocol',
  $med_m09_l47_ti18_body$
Code-review protocol: verify provenance, filters, coding, model formulas, event coding, seeds, environment and programmatic reporting.
$med_m09_l47_ti18_body$,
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
  'explanation_variant',
  'M09 · L47 · Sensitivity-analysis protocol',
  $med_m09_l47_ti19_body$
Sensitivity protocol: identify the most fragile assumption, alter it deliberately and explain whether the scientific conclusion survives.
$med_m09_l47_ti19_body$,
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
  $med_m09_l47_ti20_body$
Mastery requires independent planning, reproducible coding, mathematical justification, diagnostics, robustness analysis and calibrated clinical interpretation.
$med_m09_l47_ti20_body$,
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
  $med_m09_l48_ti1_body$
Teach Integrated Capstone: Raw Data to Reproducible Medical-Statistics Report as an end-to-end applied workflow. Start from the scientific question and require justification before software.
$med_m09_l48_ti1_body$,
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
  $med_m09_l48_ti2_body$
Begin with a realistic medical scenario and require plain-language explanation before notation or code.
$med_m09_l48_ti2_body$,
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
  $med_m09_l48_ti3_body$
Require a formal mathematical explanation central to Integrated Capstone: Raw Data to Reproducible Medical-Statistics Report, linking estimator/model to the estimand.
$med_m09_l48_ti3_body$,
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
  $med_m09_l48_ti4_body$
Diagnose confusion among statistical significance, clinical importance, prediction, association, causation and reproducibility.
$med_m09_l48_ti4_body$,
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
  'M09 · L48 · Research-question diagnostic',
  $med_m09_l48_ti5_body$
Give a research objective and require classification as descriptive, predictive, associative or causal.
$med_m09_l48_ti5_body$,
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
  'M09 · L48 · Estimand diagnostic',
  $med_m09_l48_ti6_body$
Require explicit population, exposure/intervention, comparator, outcome, time horizon and effect scale.
$med_m09_l48_ti6_body$,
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
  'M09 · L48 · Method-selection diagnostic',
  $med_m09_l48_ti7_body$
Present several candidate methods and require rejection of inappropriate choices using data structure, estimand and assumptions.
$med_m09_l48_ti7_body$,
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
  'M09 · L48 · Derivation diagnostic',
  $med_m09_l48_ti8_body$
Require reconstruction or derivation of one central calculation rather than accepting software output as authority.
$med_m09_l48_ti8_body$,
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
  'M09 · L48 · Interpretation diagnostic',
  $med_m09_l48_ti9_body$
Give a result and require a complete clinical interpretation with units, reference group, uncertainty and conditioning variables.
$med_m09_l48_ti9_body$,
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
  'M09 · L48 · Assumption diagnostic',
  $med_m09_l48_ti10_body$
Ask which assumptions are checked by diagnostics and which remain fundamentally untestable.
$med_m09_l48_ti10_body$,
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
  'diagnostic_question',
  'M09 · L48 · Reproducibility diagnostic',
  $med_m09_l48_ti11_body$
Ask the learner to identify undocumented manual steps that would prevent reproducibility.
$med_m09_l48_ti11_body$,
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
  'intervention_strategy',
  'M09 · L48 · Intervention strategy',
  $med_m09_l48_ti12_body$
If stuck, reduce to a small synthetic dataset, hand-calculate the key quantity, then reconnect it to code.
$med_m09_l48_ti12_body$,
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
  'socratic_sequence',
  'M09 · L48 · Socratic sequence',
  $med_m09_l48_ti13_body$
Use Socratic prompts: What is the estimand? What is conditioned on? Which decision would change the clinical conclusion? What remains uncertain?
$med_m09_l48_ti13_body$,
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
  'diagnostic_question',
  'M09 · L48 · Computation diagnostic',
  $med_m09_l48_ti14_body$
Require R/Python verification only after the expected sign, denominator or approximate magnitude has been predicted.
$med_m09_l48_ti14_body$,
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
  $med_m09_l48_ti15_body$
Use the linked M09 visual to map the workflow, then hide it and require reconstruction from memory.
$med_m09_l48_ti15_body$,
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
  'teaching_strategy',
  'M09 · L48 · Workshop protocol',
  $med_m09_l48_ti16_body$
Workshop protocol: question → estimand → data audit → descriptive analysis → model → diagnostics → missingness → sensitivity → reporting → reproducibility.
$med_m09_l48_ti16_body$,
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
  'M09 · L48 · Research-paper critique protocol',
  $med_m09_l48_ti17_body$
Research-paper critique: inspect design, effect measure, model, missingness, multiplicity, diagnostics and whether conclusions exceed evidence.
$med_m09_l48_ti17_body$,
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
  'M09 · L48 · Code-review protocol',
  $med_m09_l48_ti18_body$
Code-review protocol: verify provenance, filters, coding, model formulas, event coding, seeds, environment and programmatic reporting.
$med_m09_l48_ti18_body$,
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
  'explanation_variant',
  'M09 · L48 · Sensitivity-analysis protocol',
  $med_m09_l48_ti19_body$
Sensitivity protocol: identify the most fragile assumption, alter it deliberately and explain whether the scientific conclusion survives.
$med_m09_l48_ti19_body$,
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
  $med_m09_l48_ti20_body$
Mastery requires independent planning, reproducible coding, mathematical justification, diagnostics, robustness analysis and calibrated clinical interpretation.
$med_m09_l48_ti20_body$,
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
    and m.module_key='M09'
    and l.lesson_number between 44 and 48;

  if v_lessons <> 5 then
    raise exception 'MEDSTAT M09 expected 5 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09'
    and l.lesson_number between 44 and 48;

  if v_sections <> 130 then
    raise exception 'MEDSTAT M09 expected 130 sections, found %.',v_sections;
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
      and m.module_key='M09'
      and l.lesson_number between 44 and 48
    group by l.id
  ) q;

  if v_min_sections <> 26 or v_max_sections <> 26 then
    raise exception 'MEDSTAT M09 expected exactly 26 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09'
    and l.lesson_number between 44 and 48;

  if v_ti <> 100 then
    raise exception 'MEDSTAT M09 expected 100 TI records, found %.',v_ti;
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
      and m.module_key='M09'
      and l.lesson_number between 44 and 48
    group by l.id
  ) q;

  if v_min_ti <> 20 or v_max_ti <> 20 then
    raise exception 'MEDSTAT M09 expected exactly 20 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09'
    and l.lesson_number between 44 and 48
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M09'
    and l.lesson_number between 44 and 48
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M09 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
