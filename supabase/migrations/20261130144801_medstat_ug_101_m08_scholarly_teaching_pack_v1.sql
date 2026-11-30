-- MAT MEDSTAT-UG-101 M08 · Study Design, Bias & Time-to-Event Data
-- 120 scholarly sections · 90 teaching-intelligence records · 12 custom visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M08'
    and l.lesson_number between 39 and 43;

  if v_count <> 5 then
    raise exception 'MEDSTAT M08 identity gate failed: expected lessons 39-43, found %.', v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (39,300,5,'Build study-design reasoning from scientific question and target population through causal estimands, randomisation, cohort, case-control and cross-sectional designs.','Match study design to research question, specify target estimands, distinguish descriptive/predictive/causal goals, and identify the assumptions each design creates.'),
  (40,325,5,'Develop systematic error through selection, information, confounding and missingness; introduce DAG reasoning, identification assumptions, multiple imputation, weighting and sensitivity analysis.','Identify major biases, use causal structure to reason about adjustment, distinguish MCAR/MAR/MNAR, and evaluate whether assumptions plausibly recover the target estimand.'),
  (41,330,5,'Build survival analysis from observed event/censoring data through survival, hazard and cumulative hazard functions, Kaplan–Meier estimation, Greenwood variance and RMST.','Define survival and hazard functions, explain censoring assumptions, construct Kaplan–Meier estimates and interpret survival probabilities, medians and RMST.'),
  (42,320,5,'Develop group survival comparison from risk-set expected events through log-rank testing, fixed-time survival contrasts, RMST and interpretation under crossing curves.','Compare survival curves, derive log-rank logic, interpret time-specific survival and RMST differences, and recognise non-proportional-hazards patterns.'),
  (43,355,5,'Develop Cox regression from hazard modelling and partial likelihood; teach PH diagnostics, time-varying effects/covariates, adjusted survival prediction and competing-risk estimands.','Interpret Cox models, understand partial likelihood and PH, diagnose violations, handle time-varying structures, and distinguish cause-specific from cumulative-incidence analyses.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M08'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Design comes before analysis',
  $med_m08_l39_s1_body$
Statistical validity begins with the data-generating process. The study question, target population, estimand, eligibility criteria, exposure assignment and follow-up structure determine what an analysis can legitimately estimate.

A useful hierarchy is

$$
\text{question}
\rightarrow
\text{target population}
\rightarrow
\text{estimand}
\rightarrow
\text{design}
\rightarrow
\text{analysis}.
$$

### Biomedical example
A drug-effect question, a prevalence question and a prognosis question can involve the same variables but require different designs.

### Interpretation safeguard
No regression model can fully repair a design that does not identify the scientific target.

### Tutor focus
Require learners to name the estimand before naming a statistical test.
$med_m08_l39_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'question-types',
  'theory',
  'Descriptive, predictive and causal questions',
  $med_m08_l39_s2_body$
Descriptive questions summarise observed populations, predictive questions forecast future outcomes, and causal questions compare outcomes under alternative interventions or exposures.

A causal contrast can be represented using potential outcomes:

$$
ATE=E[Y^1-Y^0].
$$

### Biomedical example
Predicting cardiovascular events from cholesterol is different from estimating the effect of lowering cholesterol.

### Interpretation safeguard
Good prediction does not imply a causal relationship.

### Tutor focus
Ask the learner to classify study questions before choosing methods.
$med_m08_l39_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'What exactly is the estimand?',
  $med_m08_l39_s3_body$
An estimand is the precise population-level quantity the study aims to estimate. It should specify population, treatment or exposure contrast, outcome, time horizon and effect measure.

Examples include

$$
E[Y^1-Y^0],
\qquad
P(Y^1=1)-P(Y^0=1),
\qquad
RMST_1(\tau)-RMST_0(\tau).
$$

### Biomedical example
Different handling of treatment discontinuation or competing events can define different estimands within the same trial.

### Interpretation safeguard
An estimator can be mathematically correct yet target the wrong estimand.

### Tutor focus
Have learners rewrite vague objectives into explicit estimands.
$med_m08_l39_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'target-population',
  'theory',
  'Target population and sampling frame',
  $med_m08_l39_s4_body$
The target population is the population to which the inference is intended to apply. The sampling frame is the operational source from which participants are recruited.

### Biomedical example
A tertiary-hospital cohort may represent severe disease cases but not community patients.

### Interpretation safeguard
A large sample can still have poor external validity if the sampling frame is narrow.

### Tutor focus
Ask who is absent from the sampling frame and why.
$med_m08_l39_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'unit-analysis',
  'theory',
  'Unit of analysis',
  $med_m08_l39_s5_body$
The unit of analysis may be a person, eye, pregnancy, hospital, school, household or repeated visit. The analysis must respect dependence created when several observations come from the same higher-level unit.

Within-cluster dependence implies, in general,

$$
\operatorname{Cov}(Y_{ij},Y_{ik})\neq0.
$$

### Biomedical example
Two eyes from one patient are usually more similar than eyes from unrelated patients.

### Interpretation safeguard
Treating correlated units as independent typically underestimates uncertainty.

### Tutor focus
Make learners identify the independent sampling unit.
$med_m08_l39_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'rct',
  'theory',
  'Randomised controlled trials',
  $med_m08_l39_s6_body$
Randomisation assigns treatment by chance, aiming to make treatment independent of baseline prognostic factors in expectation.

Under ideal randomisation,

$$
A\perp\!\!\!\perp\{Y^0,Y^1\}.
$$

### Biomedical example
Random allocation supports unbiased comparison of assigned treatment groups.

### Interpretation safeguard
Randomisation does not eliminate outcome measurement error, missing data or non-adherence.

### Tutor focus
Separate random sequence generation from all later trial conduct.
$med_m08_l39_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'concealment',
  'application',
  'Allocation concealment',
  $med_m08_l39_s7_body$
Allocation concealment prevents recruiters from knowing upcoming assignments before enrolment. It protects the randomisation process from manipulation.

### Biomedical example
Central web randomisation or pharmacy-controlled assignment can preserve concealment.

### Interpretation safeguard
Allocation concealment is distinct from blinding after treatment assignment.

### Tutor focus
Ask learners to identify how recruiters could otherwise influence assignment.
$med_m08_l39_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'blinding',
  'application',
  'Blinding',
  $med_m08_l39_s8_body$
Blinding aims to reduce differential behaviour, co-intervention or outcome assessment after assignment.

### Biomedical example
Blinded outcome adjudication can reduce measurement bias even when participant blinding is impossible.

### Interpretation safeguard
Blinding is not always feasible and does not substitute for concealment.

### Tutor focus
Discuss who can realistically be blinded in each design.
$med_m08_l39_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'itt',
  'theory',
  'Intention-to-treat principle',
  $med_m08_l39_s9_body$
Intention-to-treat analysis compares participants according to randomised assignment, preserving the prognostic balance produced by randomisation.

A simple treatment-policy contrast is

$$
E[Y\mid A=1]-E[Y\mid A=0]
$$

under random assignment.

### Biomedical example
Participants who discontinue treatment remain analysed in their assigned group.

### Interpretation safeguard
ITT answers an assignment-policy question, not necessarily the biological effect of perfect adherence.

### Tutor focus
Contrast ITT with per-protocol estimands.
$med_m08_l39_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'per-protocol',
  'theory',
  'Per-protocol effects',
  $med_m08_l39_s10_body$
Per-protocol analyses target effects under adherence to specified treatment strategies. Because adherence is post-randomisation, causal per-protocol estimation usually requires stronger assumptions and adjustment.

### Biomedical example
Patients who adhere may differ prognostically from those who do not.

### Interpretation safeguard
Simply excluding non-adherent participants can introduce selection bias.

### Tutor focus
Ask which post-randomisation variables affect adherence and outcome.
$med_m08_l39_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cluster-rct',
  'theory',
  'Cluster-randomised trials',
  $med_m08_l39_s11_body$
Cluster randomisation assigns groups such as clinics or schools, creating correlated outcomes within clusters.

A common design-effect approximation is

$$
DE=1+(m-1)\rho,
$$

where $m$ is average cluster size and $\rho$ the intracluster correlation.

### Biomedical example
A vaccination programme might be assigned by practice rather than patient.

### Interpretation safeguard
Individual-level sample size overstates effective information when clustering is ignored.

### Tutor focus
Require cluster-aware analysis and sample-size reasoning.
$med_m08_l39_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Crossover trials',
  $med_m08_l39_s12_body$
In crossover designs each participant receives multiple interventions in different periods, creating within-person comparisons.

### Biomedical example
Useful when outcomes are reversible and treatment effects wash out.

### Interpretation safeguard
Carryover, period effects and irreversible disease progression can invalidate simple crossover analysis.

### Tutor focus
Ask whether the condition returns to baseline between periods.
$med_m08_l39_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cohort',
  'theory',
  'Prospective cohort studies',
  $med_m08_l39_s13_body$
A prospective cohort measures exposures and covariates before outcomes and follows participants over time.

### Biomedical example
Cohorts can estimate incidence, risk, rates and temporal ordering.

### Interpretation safeguard
Exposure is not randomised, so confounding remains central.

### Tutor focus
Have learners draw exposure, follow-up and outcome timing.
$med_m08_l39_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'retrospective-cohort',
  'theory',
  'Retrospective cohort studies',
  $med_m08_l39_s14_body$
A retrospective cohort reconstructs a cohort from existing records while preserving eligibility, exposure and follow-up logic.

### Biomedical example
Electronic health-record cohorts can be large and efficient.

### Interpretation safeguard
Measurement timing and missingness may be less controlled than in prospective studies.

### Tutor focus
Ask whether all relevant data existed before outcome ascertainment.
$med_m08_l39_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Case-control studies',
  $med_m08_l39_s15_body$
Case-control studies sample individuals according to outcome status and compare prior exposures.

For a 2×2 exposure table,

$$
OR=\frac{ad}{bc}.
$$

### Biomedical example
Efficient for rare disease and long-latency outcomes.

### Interpretation safeguard
The sampled case proportion is set by design and does not directly estimate population disease risk.

### Tutor focus
Emphasise control selection from the population that generated cases.
$med_m08_l39_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'nested-case-control',
  'theory',
  'Nested case-control designs',
  $med_m08_l39_s16_body$
A nested case-control study samples controls from a defined parent cohort, often from risk sets at each case time.

### Biomedical example
This can preserve temporal structure while reducing assay cost.

### Interpretation safeguard
Incorrect control sampling can distort effect estimates.

### Tutor focus
Ask what population each control should represent.
$med_m08_l39_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cross-sectional',
  'theory',
  'Cross-sectional studies',
  $med_m08_l39_s17_body$
Cross-sectional studies measure exposure and outcome at approximately the same time.

### Biomedical example
They are useful for prevalence estimation and burden description.

### Interpretation safeguard
Temporal ordering is often unclear, limiting causal interpretation.

### Tutor focus
Ask whether exposure preceded disease.
$med_m08_l39_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ecological',
  'theory',
  'Ecological studies',
  $med_m08_l39_s18_body$
Ecological studies analyse aggregate groups rather than individuals.

### Biomedical example
Country-level smoking prevalence may be related to country-level mortality.

### Interpretation safeguard
Group-level association does not imply the same individual-level relationship.

### Tutor focus
Use this to teach ecological fallacy.
$med_m08_l39_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'case-series',
  'theory',
  'Case series and uncontrolled studies',
  $med_m08_l39_s19_body$
Case series describe outcomes among selected patients without a formal comparator.

### Biomedical example
They can identify new syndromes, unusual adverse events or feasibility signals.

### Interpretation safeguard
They cannot isolate treatment effects from natural history, regression to the mean or selection.

### Tutor focus
Ask what counterfactual comparison is missing.
$med_m08_l39_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sampling',
  'theory',
  'Probability sampling and survey inference',
  $med_m08_l39_s20_body$
Population description depends on the participant inclusion mechanism. Unequal inclusion probabilities may require weighting.

A basic inverse-probability sampling weight is

$$
w_i\propto\frac{1}{\pi_i},
$$

where $\pi_i$ is the inclusion probability.

### Biomedical example
National health surveys often use strata, clusters and weights.

### Interpretation safeguard
Naive unweighted analysis can misrepresent the target population.

### Tutor focus
Require learners to distinguish design weights from causal treatment weights.
$med_m08_l39_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'internal-external',
  'theory',
  'Internal and external validity',
  $med_m08_l39_s21_body$
Internal validity asks whether the estimate is credible for the study population; external validity asks whether the result transports to the target population.

### Biomedical example
A tightly controlled trial may have strong internal validity but limited generalisability.

### Interpretation safeguard
External representativeness cannot rescue internally biased estimation.

### Tutor focus
Ask which threat affects which validity domain.
$med_m08_l39_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'target-trial',
  'application',
  'Target-trial emulation',
  $med_m08_l39_s22_body$
Target-trial thinking asks investigators to write down the hypothetical randomised trial an observational study is intended to emulate.

### Biomedical example
Specify eligibility, treatment strategies, assignment, time zero, follow-up, outcome, estimand and analysis.

### Interpretation safeguard
Failure to align these elements can produce immortal-time and selection bias.

### Tutor focus
Use a treatment-initiation observational study as an exercise.
$med_m08_l39_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'time-zero',
  'application',
  'Time-zero alignment',
  $med_m08_l39_s23_body$
Eligibility, treatment assignment and start of follow-up should align at a common time origin.

### Biomedical example
If treated patients must survive long enough to receive treatment, counting pre-treatment survival as exposed time creates immortal-time bias.

### Interpretation safeguard
Time zero is a causal-design decision, not merely a date variable.

### Tutor focus
Have learners mark time zero on a timeline.
$med_m08_l39_s23_body$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m08_l39_s24_body$
Mastery requires moving from the scientific question to a design that can plausibly identify the target quantity.

Learners should distinguish

$$
P(Y=1),
\qquad
P(Y=1\mid A=1),
\qquad
E[Y^1-Y^0].
$$

### Biomedical example
They should correctly choose among randomised, cohort, case-control, cross-sectional and other designs.

### Interpretation safeguard
Design constraints should shape conclusions more strongly than statistical significance.

### Tutor focus
Require a complete question→estimand→design justification.
$med_m08_l39_s24_body$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Bias is systematic error',
  $med_m08_l40_s1_body$
Bias is systematic deviation of an estimator from the target caused by design, selection, measurement or analysis.

Conceptually,

$$
\operatorname{Bias}(\hat\theta)=E[\hat\theta]-\theta.
$$

### Biomedical example
Ten thousand biased observations can produce an extremely precise but wrong estimate.

### Interpretation safeguard
Sample size addresses random error more readily than systematic error.

### Tutor focus
![Bias pathways](/academic/medstat-ug-101/m08/bias-pathways.svg)
$med_m08_l40_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'random-systematic',
  'theory',
  'Random versus systematic error',
  $med_m08_l40_s2_body$
Random error changes from sample to sample; systematic error persists according to a mechanism.

### Biomedical example
SEs and CIs address sampling uncertainty under assumptions.

### Interpretation safeguard
A narrow CI does not represent uncontrolled confounding, measurement error or selection bias.

### Tutor focus
Ask which uncertainties are and are not inside the CI.
$med_m08_l40_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'selection',
  'theory',
  'Selection bias',
  $med_m08_l40_s3_body$
Selection bias occurs when study inclusion, retention or analysis depends on variables related to the exposure and outcome in a way that distorts the target comparison.

### Biomedical example
Loss to follow-up among severely ill treated patients can distort treatment comparisons.

### Interpretation safeguard
Selection mechanisms should be represented explicitly rather than described vaguely.

### Tutor focus
Ask who was eligible but absent from analysis.
$med_m08_l40_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'collider-selection',
  'theory',
  'Collider stratification',
  $med_m08_l40_s4_body$
Conditioning on a common effect of two causes can induce an association between those causes.

A simple structure is

$$
X\rightarrow S\leftarrow U.
$$

### Biomedical example
If both exposure and illness severity influence hospital admission, analysing only admitted patients can associate exposure with severity.

### Interpretation safeguard
Selection into a clinical sample can create associations that were absent in the source population.

### Tutor focus
![DAG adjustment logic](/academic/medstat-ug-101/m08/dag-confounding.svg)
$med_m08_l40_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'healthy-worker',
  'application',
  'Healthy-worker effect',
  $med_m08_l40_s5_body$
Employed populations are often healthier than the general population because employment itself selects on health.

### Biomedical example
Occupational mortality compared with national mortality can appear artificially low.

### Interpretation safeguard
Choose a comparator compatible with the source population.
$med_m08_l40_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'information',
  'theory',
  'Information bias',
  $med_m08_l40_s6_body$
Information bias arises from systematic differences in how exposure, outcome or covariates are measured.

### Biomedical example
Examples include recall bias, interviewer bias, coding differences and instrument calibration problems.

### Interpretation safeguard
Measurement validity is part of the causal design, not merely data cleaning.
$med_m08_l40_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'misclassification',
  'theory',
  'Misclassification',
  $med_m08_l40_s7_body$
Binary measurement can be characterised by sensitivity and specificity relative to the underlying true variable.

For measured exposure $X^\ast$ and true exposure $X$,

$$
P(X^\ast=1\mid X=1)
$$

and

$$
P(X^\ast=0\mid X=0)
$$

describe classification quality.

### Biomedical example
Misclassification can attenuate or exaggerate effects depending on the structure.

### Interpretation safeguard
'Non-differential always biases toward the null' is not a universal rule.
$med_m08_l40_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'recall',
  'application',
  'Recall bias',
  $med_m08_l40_s8_body$
Cases may recall prior exposure differently from controls because disease status changes memory, motivation or questioning.

### Biomedical example
Self-reported pregnancy medication use after a congenital anomaly diagnosis is a classic concern.

### Interpretation safeguard
Prospective measurement or objective records can reduce this bias.
$med_m08_l40_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Confounding',
  $med_m08_l40_s9_body$
Confounding occurs when the exposure groups differ in causes of the outcome, mixing the exposure contrast with other prognostic differences.

### Biomedical example
Older patients may be more likely to receive one treatment and also have higher mortality.

### Interpretation safeguard
A variable is not a confounder merely because it predicts the outcome.
$med_m08_l40_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'backdoor',
  'theory',
  'Backdoor paths',
  $med_m08_l40_s10_body$
A backdoor path connects exposure and outcome through a path that begins with an arrow into the exposure.

### Biomedical example
Appropriate adjustment aims to block non-causal backdoor paths without blocking causal pathways or opening collider paths.

### Interpretation safeguard
DAGs encode assumptions; they do not discover causal truth automatically.
$med_m08_l40_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'exchangeability',
  'theory',
  'Conditional exchangeability',
  $med_m08_l40_s11_body$
A key identification assumption is that, after conditioning on measured covariates, treatment groups are comparable in potential outcomes.

$$
Y^a\perp\!\!\!\perp A\mid L.
$$

### Biomedical example
This formalises the idea of no unmeasured confounding conditional on $L$.

### Interpretation safeguard
It cannot be verified from observed data alone.
$med_m08_l40_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'positivity',
  'theory',
  'Positivity',
  $med_m08_l40_s12_body$
Every covariate pattern relevant to the target population should have some chance of receiving each treatment strategy.

$$
0<P(A=a\mid L=l)<1.
$$

### Biomedical example
If frail patients never receive surgery, surgery versus no-surgery effects for that stratum are not empirically supported.

### Interpretation safeguard
Extreme weights often reveal practical positivity violations.
$med_m08_l40_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Consistency',
  $med_m08_l40_s13_body$
Consistency links the observed outcome to the potential outcome under the treatment actually received.

If $A=a$, then

$$
Y=Y^a.
$$

### Biomedical example
This requires well-defined treatment versions.

### Interpretation safeguard
Vague exposures such as 'healthy diet' may violate consistency unless intervention versions are specified.
$med_m08_l40_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'overadjustment',
  'application',
  'Overadjustment and mediation',
  $med_m08_l40_s14_body$
Adjusting for a mediator can remove part of the effect the investigator intended to estimate.

A basic mediated path is

$$
A\rightarrow M\rightarrow Y.
$$

### Biomedical example
Controlling post-treatment blood pressure may change a total treatment effect into a more direct effect.

### Interpretation safeguard
Adjustment strategy must follow the estimand.
$med_m08_l40_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Missing Completely At Random',
  $med_m08_l40_s15_body$
MCAR means missingness is unrelated to observed and unobserved analysis variables.

Conceptually,

$$
R\perp\!\!\!\perp(Y,X).
$$

### Biomedical example
Random laboratory sample loss might approximate MCAR.

### Interpretation safeguard
MCAR is strong and rarely guaranteed.
$med_m08_l40_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Missing At Random',
  $med_m08_l40_s16_body$
MAR means missingness may depend on observed variables but, conditional on them, not on the unseen value itself.

$$
R\perp\!\!\!\perp Y_{\mathrm{mis}}
\mid
Y_{\mathrm{obs}},X.
$$

### Biomedical example
Follow-up missingness depending on observed baseline severity may be compatible with MAR after modelling severity.

### Interpretation safeguard
MAR is an assumption, not a test result.
$med_m08_l40_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Missing Not At Random',
  $med_m08_l40_s17_body$
MNAR allows missingness to depend on the unobserved value even after conditioning on observed information.

### Biomedical example
Patients with unrecorded severe symptoms may be less likely to attend follow-up precisely because symptoms are severe.

### Interpretation safeguard
MNAR generally requires sensitivity analysis.
$med_m08_l40_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'missing-visual',
  'application',
  'Missingness mechanisms map',
  $med_m08_l40_s18_body$
Missing-data analysis should begin with the substantive missingness process, not the software method.

### Biomedical example
Plot missingness by treatment, outcome history, site, time and baseline severity.

### Interpretation safeguard
Observed patterns can inform plausibility but cannot prove MAR or MNAR.

### Tutor focus
![Missingness mechanisms](/academic/medstat-ug-101/m08/missingness-mechanisms.svg)
$med_m08_l40_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m08_l40_s19_body$
Complete-case analysis discards any observation missing a required analysis variable.

### Biomedical example
It may be unbiased under specific missingness structures but often loses precision and changes the analysed population.

### Interpretation safeguard
Do not justify complete-case analysis simply because it is the default.
$med_m08_l40_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multiple-imputation',
  'application',
  'Multiple imputation',
  $med_m08_l40_s20_body$
Multiple imputation replaces each missing value with several draws reflecting uncertainty, analyses each completed dataset and combines results.

Rubin-style variance combines within-imputation variance $\bar U$ and between-imputation variance $B$.

### Biomedical example
Imputation models should include variables predictive of missingness and of the missing values.

### Interpretation safeguard
Imputed values are not recovered truth.
$med_m08_l40_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ipw',
  'application',
  'Inverse probability weighting',
  $med_m08_l40_s21_body$
Inverse probability weighting creates a pseudo-population in which observed covariate distributions are rebalanced.

A basic treatment weight is

$$
w_i=\frac{1}{P(A_i=a_i\mid L_i)}.
$$

### Biomedical example
Related weights can address censoring or selection.

### Interpretation safeguard
Extreme weights increase variance and may signal poor overlap.
$med_m08_l40_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'measurement-error',
  'application',
  'Continuous measurement error',
  $med_m08_l40_s22_body$
Measurement error in a continuous exposure can attenuate or otherwise distort regression relationships depending on the error model.

### Biomedical example
Single noisy biomarker measurements can underestimate long-term exposure associations.

### Interpretation safeguard
Replicate measurements or validation subsamples can support correction.
$med_m08_l40_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Sensitivity analysis',
  $med_m08_l40_s23_body$
Sensitivity analysis asks how conclusions change when key untestable assumptions are varied.

### Biomedical example
Examples include stronger unmeasured confounding, MNAR departures, misclassification rates or informative censoring.

### Interpretation safeguard
Robust conclusions should not depend on one fragile assumption.
$med_m08_l40_s23_body$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m08_l40_s24_body$
Mastery means tracing how design and measurement mechanisms create bias and knowing which assumptions are required for identification.

Core causal assumptions include

$$
Y^a\perp\!\!\!\perp A\mid L,
$$

positivity and consistency.

### Biomedical example
Learners should distinguish selection bias, information bias, confounding and MCAR/MAR/MNAR.

### Interpretation safeguard
Bias analysis should be integrated with the estimand, not added after the results.
$med_m08_l40_s24_body$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Time-to-event outcomes contain timing information',
  $med_m08_l41_s1_body$
Survival analysis studies both whether and when an event occurs while accommodating incomplete follow-up.

For event time $T\ge0$,

$$
S(t)=P(T>t).
$$

### Biomedical example
Examples include death, relapse, discharge, infection and device failure.

### Interpretation safeguard
Reducing the outcome to event/no-event discards timing and censoring information.

### Tutor focus
![Survival and censoring timeline](/academic/medstat-ug-101/m08/survival-censoring.svg)
$med_m08_l41_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'observed-time',
  'theory',
  'Observed time and event indicator',
  $med_m08_l41_s2_body$
Each participant has a true event time $T$ and a censoring time $C$; only the earlier may be observed.

$$
\tilde T=\min(T,C),
\qquad
\Delta=I(T\le C).
$$

### Biomedical example
$\Delta=1$ denotes an observed event and $\Delta=0$ right censoring.

### Interpretation safeguard
Censoring provides partial information rather than an observed event.
$med_m08_l41_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'right-censor',
  'theory',
  'Right censoring',
  $med_m08_l41_s3_body$
Right censoring means the true event time is known to exceed the censoring time.

If censored at $c$,

$$
T>c.
$$

### Biomedical example
Common reasons include administrative study end, withdrawal or loss to follow-up.

### Interpretation safeguard
The censoring reason matters for validity.
$med_m08_l41_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'left-censor',
  'theory',
  'Left censoring',
  $med_m08_l41_s4_body$
Left censoring occurs when the event happened before the first observation but the exact time is unknown.

### Biomedical example
A disease may already be present at first screening without known onset time.

### Interpretation safeguard
Standard right-censoring methods do not automatically solve left-censoring problems.
$med_m08_l41_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'interval-censor',
  'theory',
  'Interval censoring',
  $med_m08_l41_s5_body$
Interval censoring occurs when an event is known to happen between two observation times.

### Biomedical example
Seroconversion between annual visits is an example.

### Interpretation safeguard
Treating interval-censored times as exact can bias timing estimates.
$med_m08_l41_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Survival function',
  $med_m08_l41_s6_body$
The survival function is the probability of remaining event-free beyond time $t$.

$$
S(t)=P(T>t).
$$

### Biomedical example
$S(t)$ is non-increasing and begins at 1 when everyone is event-free at time zero.

### Interpretation safeguard
Always define which event terminates survival.
$med_m08_l41_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cdf',
  'theory',
  'CDF and cumulative risk',
  $med_m08_l41_s7_body$
For a single event type without competing risks, the cumulative distribution is the complement of survival.

$$
F(t)=P(T\le t)=1-S(t).
$$

### Biomedical example
If 2-year survival is 0.80, 2-year cumulative event risk is 0.20.

### Interpretation safeguard
With competing risks, event-specific cumulative incidence is not simply $1-S(t)$.
$med_m08_l41_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'density',
  'theory',
  'Event-time density',
  $med_m08_l41_s8_body$
For continuous event times, the density is the negative derivative of survival.

$$
f(t)=-\frac{d}{dt}S(t).
$$

### Biomedical example
The density describes how event times are distributed locally.

### Interpretation safeguard
Survival and hazard are usually more interpretable in clinical follow-up.
$med_m08_l41_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'hazard',
  'theory',
  'Hazard function',
  $med_m08_l41_s9_body$
The hazard is the instantaneous event rate among individuals still event-free just before time $t$.

$$
h(t)=
\lim_{\Delta t\to0}
\frac{
P(t\le T<t+\Delta t\mid T\ge t)
}{
\Delta t
}.
$$

### Biomedical example
Hazard is conditional on survival to $t$.

### Interpretation safeguard
Hazard is a rate, not a probability, and can exceed 1.
$med_m08_l41_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cumhaz',
  'theory',
  'Cumulative hazard',
  $med_m08_l41_s10_body$
Cumulative hazard integrates the instantaneous hazard over follow-up.

$$
H(t)=\int_0^t h(u)\,du.
$$

### Biomedical example
It is useful for modelling and diagnostics.

### Interpretation safeguard
It does not itself lie on a probability scale.
$med_m08_l41_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'surv-hazard',
  'theory',
  'Survival–hazard relationship',
  $med_m08_l41_s11_body$
Survival and cumulative hazard are linked exactly for continuous event times.

$$
S(t)=e^{-H(t)},
\qquad
H(t)=-\log S(t).
$$

### Biomedical example
This identity underlies Cox and parametric survival models.

### Interpretation safeguard
Do not interpret cumulative hazard as cumulative risk.

### Tutor focus
![Survival and hazard relationship](/academic/medstat-ug-101/m08/survival-hazard.svg)
$med_m08_l41_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'constant-hazard',
  'worked_example',
  'Constant-hazard model',
  $med_m08_l41_s12_body$
If $h(t)=\lambda$ is constant, the event time follows an exponential survival model.

$$
H(t)=\lambda t,
\qquad
S(t)=e^{-\lambda t}.
$$

### Biomedical example
A constant monthly hazard of 0.02 implies exponentially decreasing survival.

### Interpretation safeguard
Real clinical hazards often change over time.
$med_m08_l41_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'risk-set',
  'theory',
  'Risk sets',
  $med_m08_l41_s13_body$
At each event time, the risk set contains participants still observed and event-free immediately beforehand.

### Biomedical example
Kaplan–Meier and Cox methods are built around dynamic risk sets.

### Interpretation safeguard
Censored participants leave later risk sets after their censoring times.
$med_m08_l41_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'independent-censor',
  'theory',
  'Independent censoring',
  $med_m08_l41_s14_body$
Standard survival estimators assume that, conditional on included information, censored participants have future event risk comparable to those remaining under observation.

Conceptually,

$$
T\perp\!\!\!\perp C\mid X.
$$

### Biomedical example
If sicker patients are preferentially lost, survival can be overestimated.

### Interpretation safeguard
This assumption cannot be tested using censored event times alone.
$med_m08_l41_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Kaplan–Meier product-limit estimator',
  $med_m08_l41_s15_body$
Kaplan–Meier multiplies conditional survival probabilities across observed event times.

If $d_j$ events occur among $n_j$ at risk at time $t_j$,

$$
\hat S(t)
=
\prod_{t_j\le t}
\left(
1-\frac{d_j}{n_j}
\right).
$$

### Biomedical example
Survival drops only at event times.

### Interpretation safeguard
Censoring changes future risk-set denominators but does not create a drop.

### Tutor focus
![Kaplan–Meier product-limit estimator](/academic/medstat-ug-101/m08/km-product-limit.svg)
$med_m08_l41_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'km-worked',
  'worked_example',
  'Worked Kaplan–Meier calculation',
  $med_m08_l41_s16_body$
Suppose five are initially at risk; one event occurs, then later another event occurs when three remain at risk.

After the first event,

$$
\hat S=\frac45.
$$

After the second,

$$
\hat S=
\frac45\left(\frac23\right)
=
\frac{8}{15}.
$$

### Biomedical example
A censoring time between the two events reduces the second risk set.

### Interpretation safeguard
Do not multiply a censoring factor into KM.
$med_m08_l41_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Tied event times',
  $med_m08_l41_s17_body$
When multiple events occur at the same recorded time, $d_j$ can exceed one.

The KM step remains

$$
1-\frac{d_j}{n_j}.
$$

### Biomedical example
Ties are common when times are recorded in days or months.

### Interpretation safeguard
Ties require extra care in Cox partial-likelihood calculations.
$med_m08_l41_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'greenwood',
  'theory',
  'Greenwood variance',
  $med_m08_l41_s18_body$
Greenwood's formula estimates uncertainty in the KM survival estimator.

$$
\widehat{\operatorname{Var}}\{\hat S(t)\}
=
\hat S(t)^2
\sum_{t_j\le t}
\frac{d_j}{n_j(n_j-d_j)}.
$$

### Biomedical example
This supports survival confidence intervals.

### Interpretation safeguard
Transformed intervals may behave better near 0 or 1 than simple symmetric intervals.
$med_m08_l41_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Median survival',
  $med_m08_l41_s19_body$
Median survival is the time at which the estimated survival curve reaches 0.5.

$$
t_{0.5}
=
\inf\{t:S(t)\le0.5\}.
$$

### Biomedical example
It is clinically intuitive when estimable.

### Interpretation safeguard
If fewer than half experience the event, the median may not be reached.
$med_m08_l41_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Other survival quantiles',
  $med_m08_l41_s20_body$
Any survival quantile can be defined through the time at which survival crosses a specified probability.

### Biomedical example
25th and 75th percentiles can describe distributional spread in event times.

### Interpretation safeguard
Heavy censoring can make upper quantiles unidentified.
$med_m08_l41_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Restricted mean survival time',
  $med_m08_l41_s21_body$
RMST is the expected event-free time accumulated up to a chosen horizon $\tau$.

$$
RMST(\tau)
=
\int_0^\tau S(t)\,dt.
$$

### Biomedical example
An RMST of 4.3 years through 5 years has an absolute time interpretation.

### Interpretation safeguard
The truncation horizon must be clinically meaningful and supported by follow-up.
$med_m08_l41_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'km-plot',
  'application',
  'Reading Kaplan–Meier plots',
  $med_m08_l41_s22_body$
Good KM figures include confidence bands and numbers at risk.

### Biomedical example
Late tails often become unstable because few participants remain under observation.

### Interpretation safeguard
Never interpret late curve separation without checking risk counts.
$med_m08_l41_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python survival objects',
  $med_m08_l41_s23_body$
Software requires explicit construction of follow-up time and event indicators.

```r
library(survival)
fit <- survfit(Surv(time, event) ~ 1, data = dat)
```

```python
from lifelines import KaplanMeierFitter
km = KaplanMeierFitter()
km.fit(time, event_observed=event)
```

### Biomedical example
Verify that event coding matches the function convention.

### Interpretation safeguard
Reversed event/censor coding can silently invalidate the analysis.
$med_m08_l41_s23_body$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m08_l41_s24_body$
Mastery requires connecting censored observed data to survival, hazard and Kaplan–Meier estimation.

Learners should know

$$
S(t)=e^{-H(t)}
$$

and

$$
\hat S(t)=
\prod_{t_j\le t}
\left(1-\frac{d_j}{n_j}\right).
$$

### Biomedical example
They should explain risk sets, censoring assumptions, Greenwood uncertainty, median survival and RMST.

### Interpretation safeguard
Censoring must never be treated as a failure event.
$med_m08_l41_s24_body$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Group survival comparison is time-dependent',
  $med_m08_l42_s1_body$
Two groups can have the same final event count but very different timing. Survival comparison must therefore use event times, censoring and risk sets.

### Biomedical example
Early treatment benefit and late harm can cancel in crude end-of-study event proportions.

### Interpretation safeguard
Naive event proportions discard time structure.

### Tutor focus
![Log-rank risk-set comparison](/academic/medstat-ug-101/m08/logrank.svg)
$med_m08_l42_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'group-km',
  'theory',
  'Group-specific Kaplan–Meier curves',
  $med_m08_l42_s2_body$
Estimate a separate survival function for each group.

$$
\hat S_g(t)
=
\prod_{t_j\le t}
\left(
1-\frac{d_{gj}}{n_{gj}}
\right).
$$

### Biomedical example
Curves reveal when differences emerge and whether they persist.

### Interpretation safeguard
Visual separation is not a substitute for uncertainty quantification.
$med_m08_l42_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'fixed-time',
  'theory',
  'Survival difference at a fixed time',
  $med_m08_l42_s3_body$
A clinically meaningful absolute comparison is the survival probability difference at a prespecified time.

$$
\Delta_S(t^\ast)
=
S_1(t^\ast)-S_0(t^\ast).
$$

### Biomedical example
A 5-year survival difference can be easier to communicate than a hazard ratio.

### Interpretation safeguard
Choose $t^\ast$ before examining results when possible.
$med_m08_l42_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'surv-ratio',
  'theory',
  'Survival probability ratio',
  $med_m08_l42_s4_body$
A multiplicative fixed-time comparison is

$$
R_S(t)=\frac{S_1(t)}{S_0(t)}.
$$

### Biomedical example
This compares cumulative survival probabilities at time $t$.

### Interpretation safeguard
It is not a hazard ratio.
$med_m08_l42_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'Comparing median survival',
  $med_m08_l42_s5_body$
Median survival can be compared when both curves fall below 0.5.

### Biomedical example
Median differences are intuitive but summarise only one point of each distribution.

### Interpretation safeguard
They can miss early or late treatment effects.
$med_m08_l42_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'RMST comparison',
  $med_m08_l42_s6_body$
RMST integrates the whole survival curve up to $\tau$.

$$
RMST_g(\tau)
=
\int_0^\tau S_g(t)\,dt.
$$

The absolute contrast is

$$
\Delta_{RMST}
=
RMST_1(\tau)-RMST_0(\tau).
$$

### Biomedical example
The result is interpretable as average additional event-free time through $\tau$.

### Interpretation safeguard
RMST does not require proportional hazards.
$med_m08_l42_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'logrank-intuition',
  'theory',
  'Log-rank test intuition',
  $med_m08_l42_s7_body$
At each event time, the log-rank test compares observed group events with the number expected if hazards were equal.

### Biomedical example
Evidence is accumulated across all event times.

### Interpretation safeguard
The test is global and does not itself estimate effect magnitude.
$med_m08_l42_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Expected events under the null',
  $med_m08_l42_s8_body$
If group 1 has $n_{1j}$ of $n_j$ people at risk and $d_j$ total events occur at time $j$,

$$
E_{1j}
=
d_j\frac{n_{1j}}{n_j}.
$$

### Biomedical example
Expected events follow the group's proportion of the current risk set.

### Interpretation safeguard
Censoring affects expected counts through risk-set membership.
$med_m08_l42_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'oe',
  'theory',
  'Observed minus expected',
  $med_m08_l42_s9_body$
The log-rank numerator accumulates risk-set discrepancies.

$$
O_1-E_1
=
\sum_j
(O_{1j}-E_{1j}).
$$

### Biomedical example
Large cumulative deviations indicate different event experiences.

### Interpretation safeguard
The sign depends on which group is labelled 1.
$med_m08_l42_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Standardising the log-rank statistic',
  $med_m08_l42_s10_body$
The observed-minus-expected sum is divided by its null standard deviation.

A common form is

$$
Z=
\frac{O_1-E_1}{\sqrt V},
$$

with

$$
Z^2\overset{approx}{\sim}\chi^2_1.
$$

### Biomedical example
This creates a two-group global test.

### Interpretation safeguard
Variance calculations must account for ties appropriately.
$med_m08_l42_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ph-efficiency',
  'theory',
  'Why log-rank aligns with proportional hazards',
  $med_m08_l42_s11_body$
The standard log-rank test is particularly powerful when the relative hazard is roughly constant over time.

### Biomedical example
Under strong non-proportional hazards, the global test can obscure changing effects.

### Interpretation safeguard
Test choice should match the temporal alternative.
$med_m08_l42_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'crossing',
  'application',
  'Crossing survival curves',
  $med_m08_l42_s12_body$
Crossing curves often indicate time-varying relative effects.

### Biomedical example
An intervention may reduce early mortality but increase late complications.

### Interpretation safeguard
A single hazard ratio or log-rank p-value may be inadequate.
$med_m08_l42_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Weighted log-rank tests',
  $med_m08_l42_s13_body$
Weighted tests place more emphasis on selected event-time regions.

### Biomedical example
Some emphasise early events, others late events.

### Interpretation safeguard
Choosing the weight after seeing the curves compromises prespecified inference.
$med_m08_l42_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multiple-groups',
  'theory',
  'More than two survival groups',
  $med_m08_l42_s14_body$
The log-rank framework extends to several groups with a multi-degree-of-freedom chi-square statistic.

The global null is

$$
H_0:S_1(t)=S_2(t)=\cdots=S_k(t).
$$

### Biomedical example
A significant test indicates some survival difference.

### Interpretation safeguard
Pairwise follow-up comparisons require multiplicity control.
$med_m08_l42_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Stratified log-rank testing',
  $med_m08_l42_s15_body$
Stratification allows risk-set comparisons to be made within levels of a categorical factor and then combined.

### Biomedical example
Useful when baseline hazards differ strongly by centre or stage.

### Interpretation safeguard
Stratification controls for the factor without estimating its hazard ratio.
$med_m08_l42_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'risk-table',
  'application',
  'Numbers at risk',
  $med_m08_l42_s16_body$
Risk tables communicate how many participants continue to support each part of the curve.

### Biomedical example
A dramatic late separation based on six remaining patients is highly uncertain.

### Interpretation safeguard
Always read the risk table with the curve.
$med_m08_l42_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Follow-up distribution',
  $med_m08_l42_s17_body$
Median follow-up should be described using methods appropriate for censored follow-up, such as reverse Kaplan–Meier.

### Biomedical example
Simple median observed time can be misleading because events and censoring have different roles.

### Interpretation safeguard
Follow-up adequacy determines how far curves are interpretable.
$med_m08_l42_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'ci-bands',
  'application',
  'Pointwise confidence intervals',
  $med_m08_l42_s18_body$
KM confidence bands quantify uncertainty in survival at each time point.

### Biomedical example
Overlapping pointwise bands do not provide the same inference as a global log-rank test.

### Interpretation safeguard
Do not infer significance purely from visual overlap.
$med_m08_l42_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'Survival comparisons in non-inferiority settings',
  $med_m08_l42_s19_body$
Non-inferiority requires a prespecified margin and effect scale; a non-significant superiority test does not demonstrate non-inferiority.

### Biomedical example
Time-to-event non-inferiority may be expressed on hazard, survival or RMST scales.

### Interpretation safeguard
Margin choice requires clinical justification.
$med_m08_l42_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'competing-preview',
  'application',
  'Competing risks preview',
  $med_m08_l42_s20_body$
If one event prevents another, treating the competing event as ordinary censoring can overestimate cause-specific cumulative risk.

### Biomedical example
Death can prevent later disease recurrence.

### Interpretation safeguard
Competing-risk estimands are developed in Lesson 43.
$med_m08_l42_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python log-rank workflow',
  $med_m08_l42_s21_body$
Software should be used alongside KM curves and effect estimates.

```r
fit <- survfit(Surv(time, event) ~ group, data = dat)
survdiff(Surv(time, event) ~ group, data = dat)
```

```python
from lifelines.statistics import logrank_test
result = logrank_test(t1, t0, e1, e0)
```

### Biomedical example
Report event counts, survival estimates and uncertainty.

### Interpretation safeguard
A p-value alone is an incomplete survival comparison.
$med_m08_l42_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reporting group survival results',
  $med_m08_l42_s22_body$
Strong reports include numbers at risk, event counts, meaningful fixed-time survival estimates, RMST or another interpretable contrast and a global test where relevant.

### Biomedical example
Median survival should be reported only when estimable.

### Interpretation safeguard
Effect measures should match curve shape.
$med_m08_l42_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common survival-comparison mistakes',
  $med_m08_l42_s23_body$
Typical errors include comparing crude event proportions, interpreting log-rank as an effect estimate, ignoring crossing curves and overreading KM tails.

### Biomedical example
These errors throw away timing or misstate what the method estimates.

### Interpretation safeguard
Separate testing from effect estimation.
$med_m08_l42_s23_body$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $med_m08_l42_s24_body$
Mastery requires deriving risk-set expected events and matching the summary measure to the temporal pattern.

Learners should know

$$
E_{1j}=d_j\frac{n_{1j}}{n_j}
$$

and

$$
RMST(\tau)=\int_0^\tau S(t)\,dt.
$$

### Biomedical example
They should recognise when proportional-hazards summaries are inadequate.

### Interpretation safeguard
Time-specific and global summaries should complement rather than contradict each other.
$med_m08_l42_s24_body$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Cox regression models relative hazards',
  $med_m08_l43_s1_body$
The Cox proportional-hazards model multiplies an unspecified baseline hazard by a covariate effect.

$$
h(t\mid X)
=
h_0(t)\exp(\beta^\top X).
$$

### Biomedical example
This supports adjusted hazard-ratio estimation without specifying a parametric baseline hazard shape.

### Interpretation safeguard
Hazard ratios are not risk ratios.

### Tutor focus
![Cox proportional hazards model](/academic/medstat-ug-101/m08/cox-ph.svg)
$med_m08_l43_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Baseline hazard and covariate multiplier',
  $med_m08_l43_s2_body$
The baseline hazard $h_0(t)$ describes time variation for the reference covariate profile, while $\exp(\beta^\top X)$ scales that hazard.

### Biomedical example
The baseline hazard may rise, fall or vary irregularly with time.

### Interpretation safeguard
Proportional hazards does not mean constant hazard.
$med_m08_l43_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'hr',
  'theory',
  'Hazard ratio',
  $med_m08_l43_s3_body$
For two covariate profiles, the Cox model implies a multiplicative hazard contrast.

$$
HR
=
\exp\{\beta^\top(X_a-X_b)\}.
$$

### Biomedical example
For binary treatment, $e^{\beta_T}$ compares instantaneous hazards between treatment groups at a common time among those still event-free.

### Interpretation safeguard
An HR of 0.7 does not mean 30% lower 5-year risk.
$med_m08_l43_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Proportional-hazards assumption',
  $med_m08_l43_s4_body$
The standard model assumes the hazard ratio between two fixed covariate profiles does not change over time.

$$
\frac{h(t\mid X_a)}{h(t\mid X_b)}
=
\exp\{\beta^\top(X_a-X_b)\}.
$$

### Biomedical example
The relative hazard can be constant even while both groups' absolute hazards change.

### Interpretation safeguard
PH is an effect-constancy assumption, not a baseline-hazard assumption.
$med_m08_l43_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'partial-likelihood',
  'theory',
  'Partial likelihood',
  $med_m08_l43_s5_body$
At each observed event time, Cox estimation compares the covariates of the event case with covariates of everyone currently at risk.

For an event from subject $i$ at time $t$,

$$
\frac{
e^{\beta^\top X_i}
}{
\sum_{k\in R(t)}
e^{\beta^\top X_k}
}
$$

is a basic risk-set contribution.

### Biomedical example
The baseline hazard cancels from this conditional comparison.

### Interpretation safeguard
Censoring affects which participants remain in the risk set.
$med_m08_l43_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'score',
  'theory',
  'Partial score intuition',
  $med_m08_l43_s6_body$
The Cox score balances observed covariate values among event cases against risk-set-weighted expected values.

### Biomedical example
Estimation finds coefficients for which these discrepancies balance overall.

### Interpretation safeguard
This provides intuition for Schoenfeld residuals.
$med_m08_l43_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Tied event times',
  $med_m08_l43_s7_body$
When several events share the same recorded time, their exact ordering within the risk set is unknown.

### Biomedical example
Breslow and Efron are common tie-handling approximations.

### Interpretation safeguard
Efron is often preferred when ties are common.
$med_m08_l43_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Adjusted hazard ratios',
  $med_m08_l43_s8_body$
Multiple covariates can be included to estimate conditional hazard ratios.

### Biomedical example
An adjusted HR conditions on the other variables in the model.

### Interpretation safeguard
Adjustment does not automatically remove all confounding or create a causal effect.
$med_m08_l43_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Continuous predictors',
  $med_m08_l43_s9_body$
For continuous $X$, $e^\beta$ is the HR for a one-unit predictor difference.

For a 10-unit contrast,

$$
HR_{10}=e^{10\beta}.
$$

### Biomedical example
Rescaling age per 10 years often improves interpretability.

### Interpretation safeguard
Check functional form on the log-hazard scale.
$med_m08_l43_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Nonlinear covariate effects',
  $med_m08_l43_s10_body$
Splines can model nonlinear relationships between continuous predictors and log hazard.

### Biomedical example
Plot adjusted hazard-ratio curves relative to a clinically meaningful reference.

### Interpretation safeguard
Arbitrary categorisation can create misleading thresholds.
$med_m08_l43_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Interactions in Cox models',
  $med_m08_l43_s11_body$
Interaction terms allow hazard ratios to differ across another variable.

$$
h(t)=h_0(t)
\exp(\beta_1X+\beta_2Z+\beta_3XZ).
$$

### Biomedical example
$e^{\beta_3}$ is a ratio of hazard ratios.

### Interpretation safeguard
Hazard-scale interaction may differ from risk-scale interaction.
$med_m08_l43_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'schoenfeld',
  'theory',
  'Schoenfeld residuals',
  $med_m08_l43_s12_body$
Schoenfeld residuals compare event-case covariates with risk-set-weighted expected covariates at each event time.

### Biomedical example
Systematic trends over time suggest non-proportional hazards.

### Interpretation safeguard
Use plots and clinical reasoning alongside formal tests.

### Tutor focus
![PH diagnostics](/academic/medstat-ug-101/m08/schoenfeld-ph.svg)
$med_m08_l43_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'loglog',
  'application',
  'Log-minus-log plots',
  $med_m08_l43_s13_body$
Under proportional hazards, transformed survival curves may appear approximately parallel.

A common transform is

$$
\log[-\log S(t)].
$$

### Biomedical example
Strong nonparallelism can suggest time-varying relative effects.

### Interpretation safeguard
Visual diagnostics are approximate and should not be used alone.
$med_m08_l43_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'time-effect',
  'theory',
  'Time-varying coefficients',
  $med_m08_l43_s14_body$
When a covariate effect changes over time, extend the model with a time interaction.

$$
h(t\mid X)
=
h_0(t)
\exp\{\beta_1X+\beta_2Xg(t)\}.
$$

### Biomedical example
The HR for $X$ now depends explicitly on time.

### Interpretation safeguard
A single constant HR can hide early benefit and late harm.
$med_m08_l43_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'time-covariate',
  'theory',
  'Time-dependent covariates',
  $med_m08_l43_s15_body$
A time-dependent covariate changes its value during follow-up.

$$
h(t)
=
h_0(t)
\exp\{\beta^\top X(t)\}.
$$

### Biomedical example
Current medication use or a repeatedly measured biomarker can be time-dependent.

### Interpretation safeguard
Time-dependent covariates are different from time-varying coefficients.
$med_m08_l43_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'immortal-time',
  'application',
  'Immortal-time bias',
  $med_m08_l43_s16_body$
Immortal time occurs when exposure classification requires surviving event-free for a period that is incorrectly attributed to the exposed group.

### Biomedical example
Classifying patients as 'treated' from baseline even though treatment begins months later can create artificial survival benefit.

### Interpretation safeguard
Use time-varying exposure coding or target-trial alignment.
$med_m08_l43_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'landmark',
  'application',
  'Landmark analysis',
  $med_m08_l43_s17_body$
Landmark analysis defines a fixed future time, restricts to individuals event-free at that point and predicts subsequent outcomes using information available up to the landmark.

### Biomedical example
This can simplify dynamic prediction questions.

### Interpretation safeguard
Results apply to survivors at the landmark, not the original baseline population.
$med_m08_l43_s17_body$,
  170,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'baseline-surv',
  'theory',
  'Baseline survival and individual predictions',
  $med_m08_l43_s18_body$
After estimating $\beta$, the baseline survival function can be estimated and used for covariate-specific predictions.

$$
S(t\mid X)
=
S_0(t)^{\exp(\beta^\top X)}.
$$

### Biomedical example
This converts relative hazard modelling into absolute survival prediction.

### Interpretation safeguard
Absolute prediction quality requires calibration validation.
$med_m08_l43_s18_body$,
  180,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'theory',
  'Competing risks',
  $med_m08_l43_s19_body$
A competing event prevents the event of interest or changes the possibility of observing it.

### Biomedical example
Death before cancer recurrence is a competing event for recurrence.

### Interpretation safeguard
Treating competing events as non-informative censoring changes the event-probability estimand.

### Tutor focus
![Competing risks](/academic/medstat-ug-101/m08/competing-risks.svg)
$med_m08_l43_s19_body$,
  190,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cause-specific',
  'theory',
  'Cause-specific hazard',
  $med_m08_l43_s20_body$
For event type $k$, the cause-specific hazard is the instantaneous rate of that event among individuals still free of all event types.

$$
h_k(t)
=
\lim_{\Delta t\to0}
\frac{
P(t\le T<t+\Delta t,J=k\mid T\ge t)
}{
\Delta t
}.
$$

### Biomedical example
Cause-specific Cox models estimate covariate associations with this hazard.

### Interpretation safeguard
Cause-specific HRs do not directly equal effects on cumulative incidence.
$med_m08_l43_s20_body$,
  200,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'cif',
  'theory',
  'Cumulative incidence function',
  $med_m08_l43_s21_body$
The cumulative incidence function gives the absolute probability of experiencing cause $k$ by time $t$ in the presence of competing events.

$$
F_k(t)=P(T\le t,J=k).
$$

### Biomedical example
This is often the clinically relevant cause-specific risk.

### Interpretation safeguard
Ordinary $1-KM$ can overestimate cause-specific risk when competing events exist.
$med_m08_l43_s21_body$,
  210,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'fine-gray',
  'application',
  'Fine–Gray regression',
  $med_m08_l43_s22_body$
Fine–Gray models the subdistribution hazard associated with the cumulative incidence function.

### Biomedical example
It is useful when the scientific focus is covariate association with cause-specific cumulative incidence.

### Interpretation safeguard
A subdistribution HR and a cause-specific HR answer different questions.
$med_m08_l43_s22_body$,
  220,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reporting Cox and competing-risk analyses',
  $med_m08_l43_s23_body$
Strong reporting includes the event definition, censoring rule, covariate coding, HR with CI, PH diagnostics and absolute survival or cumulative-incidence summaries.

### Biomedical example
Report time-varying effects if PH fails.

### Interpretation safeguard
Do not present one HR as a complete description when hazards clearly change over time.
$med_m08_l43_s23_body$,
  230,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'M08 integrated mastery',
  $med_m08_l43_s24_body$
Mastery requires connecting study design, censoring, risk sets, relative hazards and competing-risk probabilities.

Learners should understand

$$
h(t\mid X)=h_0(t)e^{\beta^\top X},
$$

the partial-likelihood contribution

$$
\frac{e^{\beta^\top X_i}}
{\sum_{k\in R(t)}e^{\beta^\top X_k}},
$$

and

$$
F_k(t)=P(T\le t,J=k).
$$

### Biomedical example
They should diagnose PH violations and distinguish time-dependent covariates, time-varying effects, cause-specific hazards and cumulative incidence.

### Interpretation safeguard
Survival models must be matched to the scientific estimand and design assumptions.
$med_m08_l43_s24_body$,
  240,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43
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
  and m.module_key='M08'
  and l.lesson_number between 39 and 43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L39 · Teaching progression',
  $med_m08_l39_ti1_body$
Teach Study Designs, Research Questions & Causal Estimands by starting with the scientific question, target population and estimand before discussing design or software.
$med_m08_l39_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L39 · Intuitive explanation',
  $med_m08_l39_ti2_body$
Begin with a concrete medical study and ask what was assigned, measured, selected, censored or followed over time. Only then introduce notation.
$med_m08_l39_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L39 · Formal mathematical explanation',
  $med_m08_l39_ti3_body$
Provide a rigorous mathematical explanation for a core result in Study Designs, Research Questions & Causal Estimands, connecting each probability, risk-set or weighting term to its study-design meaning.
$med_m08_l39_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M08 · L39 · Misconception diagnostic',
  $med_m08_l39_ti4_body$
Diagnose misconceptions such as equating association with causation, censoring with failure, hazard with probability, or adjustment with removal of all bias.
$med_m08_l39_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L39 · Design diagnostic',
  $med_m08_l39_ti5_body$
Give a short study description and ask the learner to identify design, unit of analysis, time zero, target population and comparison group.
$med_m08_l39_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L39 · Estimand diagnostic',
  $med_m08_l39_ti6_body$
Require explicit estimand statements: population, exposure/intervention, outcome, time horizon and effect scale.
$med_m08_l39_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L39 · Derivation diagnostic',
  $med_m08_l39_ti7_body$
Require at least one derivation by hand: a KM factor, Greenwood component, log-rank expected count, Cox risk-set term or bias pathway.
$med_m08_l39_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L39 · Interpretation diagnostic',
  $med_m08_l39_ti8_body$
Present a published-style result and require a precise interpretation that preserves the conditioning structure and time horizon.
$med_m08_l39_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L39 · Bias and assumption diagnostic',
  $med_m08_l39_ti9_body$
Ask which assumptions are design-based, which are model assumptions and which are fundamentally untestable identification assumptions.
$med_m08_l39_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M08 · L39 · Intervention strategy',
  $med_m08_l39_ti10_body$
If the learner is stuck, reduce to a tiny cohort, a four-node DAG or a three-event survival table and reconstruct the mechanism manually.
$med_m08_l39_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M08 · L39 · Socratic sequence',
  $med_m08_l39_ti11_body$
Use Socratic prompts: Who is at risk? Who was selected? What causes censoring? Which path is blocked? Which path might be opened?
$med_m08_l39_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L39 · Computation diagnostic',
  $med_m08_l39_ti12_body$
Require R/Python verification for at least one calculation after the learner predicts direction and approximate magnitude.
$med_m08_l39_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L39 · Visual teaching protocol',
  $med_m08_l39_ti13_body$
Use the linked M08 visual as a design or risk-set map; hide it and require the learner to redraw the logic from memory.
$med_m08_l39_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L39 · Workshop protocol',
  $med_m08_l39_ti14_body$
Workshop protocol: question → target population → estimand → design → bias structure → observed data → estimator/model → diagnostics → sensitivity analysis → interpretation.
$med_m08_l39_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L39 · Research-paper critique protocol',
  $med_m08_l39_ti15_body$
Research-paper critique: identify design, eligibility, time zero, exposure assignment, censoring, confounding strategy, effect measure and whether conclusions exceed the design.
$med_m08_l39_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L39 · Software-output interpretation protocol',
  $med_m08_l39_ti16_body$
Software-output protocol: before p-values, identify what the model conditions on, which event is coded, what the risk set represents and which effect scale is reported.
$med_m08_l39_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L39 · Sensitivity-analysis protocol',
  $med_m08_l39_ti17_body$
Sensitivity-analysis protocol: identify the key untestable assumption, specify a plausible violation and predict how the estimate would move if it failed.
$med_m08_l39_ti17_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M08 · L39 · Mastery criterion',
  $med_m08_l39_ti18_body$
Mastery requires design identification, estimand precision, mathematical derivation, bias reasoning, survival-model interpretation and disciplined causal language.
$med_m08_l39_ti18_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=39;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L40 · Teaching progression',
  $med_m08_l40_ti1_body$
Teach Bias, Confounding, Missing Data & Causal Structure by starting with the scientific question, target population and estimand before discussing design or software.
$med_m08_l40_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L40 · Intuitive explanation',
  $med_m08_l40_ti2_body$
Begin with a concrete medical study and ask what was assigned, measured, selected, censored or followed over time. Only then introduce notation.
$med_m08_l40_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L40 · Formal mathematical explanation',
  $med_m08_l40_ti3_body$
Provide a rigorous mathematical explanation for a core result in Bias, Confounding, Missing Data & Causal Structure, connecting each probability, risk-set or weighting term to its study-design meaning.
$med_m08_l40_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M08 · L40 · Misconception diagnostic',
  $med_m08_l40_ti4_body$
Diagnose misconceptions such as equating association with causation, censoring with failure, hazard with probability, or adjustment with removal of all bias.
$med_m08_l40_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L40 · Design diagnostic',
  $med_m08_l40_ti5_body$
Give a short study description and ask the learner to identify design, unit of analysis, time zero, target population and comparison group.
$med_m08_l40_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L40 · Estimand diagnostic',
  $med_m08_l40_ti6_body$
Require explicit estimand statements: population, exposure/intervention, outcome, time horizon and effect scale.
$med_m08_l40_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L40 · Derivation diagnostic',
  $med_m08_l40_ti7_body$
Require at least one derivation by hand: a KM factor, Greenwood component, log-rank expected count, Cox risk-set term or bias pathway.
$med_m08_l40_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L40 · Interpretation diagnostic',
  $med_m08_l40_ti8_body$
Present a published-style result and require a precise interpretation that preserves the conditioning structure and time horizon.
$med_m08_l40_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L40 · Bias and assumption diagnostic',
  $med_m08_l40_ti9_body$
Ask which assumptions are design-based, which are model assumptions and which are fundamentally untestable identification assumptions.
$med_m08_l40_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M08 · L40 · Intervention strategy',
  $med_m08_l40_ti10_body$
If the learner is stuck, reduce to a tiny cohort, a four-node DAG or a three-event survival table and reconstruct the mechanism manually.
$med_m08_l40_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M08 · L40 · Socratic sequence',
  $med_m08_l40_ti11_body$
Use Socratic prompts: Who is at risk? Who was selected? What causes censoring? Which path is blocked? Which path might be opened?
$med_m08_l40_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L40 · Computation diagnostic',
  $med_m08_l40_ti12_body$
Require R/Python verification for at least one calculation after the learner predicts direction and approximate magnitude.
$med_m08_l40_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L40 · Visual teaching protocol',
  $med_m08_l40_ti13_body$
Use the linked M08 visual as a design or risk-set map; hide it and require the learner to redraw the logic from memory.
$med_m08_l40_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L40 · Workshop protocol',
  $med_m08_l40_ti14_body$
Workshop protocol: question → target population → estimand → design → bias structure → observed data → estimator/model → diagnostics → sensitivity analysis → interpretation.
$med_m08_l40_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L40 · Research-paper critique protocol',
  $med_m08_l40_ti15_body$
Research-paper critique: identify design, eligibility, time zero, exposure assignment, censoring, confounding strategy, effect measure and whether conclusions exceed the design.
$med_m08_l40_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L40 · Software-output interpretation protocol',
  $med_m08_l40_ti16_body$
Software-output protocol: before p-values, identify what the model conditions on, which event is coded, what the risk set represents and which effect scale is reported.
$med_m08_l40_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L40 · Sensitivity-analysis protocol',
  $med_m08_l40_ti17_body$
Sensitivity-analysis protocol: identify the key untestable assumption, specify a plausible violation and predict how the estimate would move if it failed.
$med_m08_l40_ti17_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M08 · L40 · Mastery criterion',
  $med_m08_l40_ti18_body$
Mastery requires design identification, estimand precision, mathematical derivation, bias reasoning, survival-model interpretation and disciplined causal language.
$med_m08_l40_ti18_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=40;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L41 · Teaching progression',
  $med_m08_l41_ti1_body$
Teach Time-to-Event Data, Censoring, Survival & Hazard Functions by starting with the scientific question, target population and estimand before discussing design or software.
$med_m08_l41_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L41 · Intuitive explanation',
  $med_m08_l41_ti2_body$
Begin with a concrete medical study and ask what was assigned, measured, selected, censored or followed over time. Only then introduce notation.
$med_m08_l41_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L41 · Formal mathematical explanation',
  $med_m08_l41_ti3_body$
Provide a rigorous mathematical explanation for a core result in Time-to-Event Data, Censoring, Survival & Hazard Functions, connecting each probability, risk-set or weighting term to its study-design meaning.
$med_m08_l41_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M08 · L41 · Misconception diagnostic',
  $med_m08_l41_ti4_body$
Diagnose misconceptions such as equating association with causation, censoring with failure, hazard with probability, or adjustment with removal of all bias.
$med_m08_l41_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L41 · Design diagnostic',
  $med_m08_l41_ti5_body$
Give a short study description and ask the learner to identify design, unit of analysis, time zero, target population and comparison group.
$med_m08_l41_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L41 · Estimand diagnostic',
  $med_m08_l41_ti6_body$
Require explicit estimand statements: population, exposure/intervention, outcome, time horizon and effect scale.
$med_m08_l41_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L41 · Derivation diagnostic',
  $med_m08_l41_ti7_body$
Require at least one derivation by hand: a KM factor, Greenwood component, log-rank expected count, Cox risk-set term or bias pathway.
$med_m08_l41_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L41 · Interpretation diagnostic',
  $med_m08_l41_ti8_body$
Present a published-style result and require a precise interpretation that preserves the conditioning structure and time horizon.
$med_m08_l41_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L41 · Bias and assumption diagnostic',
  $med_m08_l41_ti9_body$
Ask which assumptions are design-based, which are model assumptions and which are fundamentally untestable identification assumptions.
$med_m08_l41_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M08 · L41 · Intervention strategy',
  $med_m08_l41_ti10_body$
If the learner is stuck, reduce to a tiny cohort, a four-node DAG or a three-event survival table and reconstruct the mechanism manually.
$med_m08_l41_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M08 · L41 · Socratic sequence',
  $med_m08_l41_ti11_body$
Use Socratic prompts: Who is at risk? Who was selected? What causes censoring? Which path is blocked? Which path might be opened?
$med_m08_l41_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L41 · Computation diagnostic',
  $med_m08_l41_ti12_body$
Require R/Python verification for at least one calculation after the learner predicts direction and approximate magnitude.
$med_m08_l41_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L41 · Visual teaching protocol',
  $med_m08_l41_ti13_body$
Use the linked M08 visual as a design or risk-set map; hide it and require the learner to redraw the logic from memory.
$med_m08_l41_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L41 · Workshop protocol',
  $med_m08_l41_ti14_body$
Workshop protocol: question → target population → estimand → design → bias structure → observed data → estimator/model → diagnostics → sensitivity analysis → interpretation.
$med_m08_l41_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L41 · Research-paper critique protocol',
  $med_m08_l41_ti15_body$
Research-paper critique: identify design, eligibility, time zero, exposure assignment, censoring, confounding strategy, effect measure and whether conclusions exceed the design.
$med_m08_l41_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L41 · Software-output interpretation protocol',
  $med_m08_l41_ti16_body$
Software-output protocol: before p-values, identify what the model conditions on, which event is coded, what the risk set represents and which effect scale is reported.
$med_m08_l41_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L41 · Sensitivity-analysis protocol',
  $med_m08_l41_ti17_body$
Sensitivity-analysis protocol: identify the key untestable assumption, specify a plausible violation and predict how the estimate would move if it failed.
$med_m08_l41_ti17_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M08 · L41 · Mastery criterion',
  $med_m08_l41_ti18_body$
Mastery requires design identification, estimand precision, mathematical derivation, bias reasoning, survival-model interpretation and disciplined causal language.
$med_m08_l41_ti18_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=41;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L42 · Teaching progression',
  $med_m08_l42_ti1_body$
Teach Kaplan–Meier Curves, Log-Rank Tests & Group Survival Comparisons by starting with the scientific question, target population and estimand before discussing design or software.
$med_m08_l42_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L42 · Intuitive explanation',
  $med_m08_l42_ti2_body$
Begin with a concrete medical study and ask what was assigned, measured, selected, censored or followed over time. Only then introduce notation.
$med_m08_l42_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L42 · Formal mathematical explanation',
  $med_m08_l42_ti3_body$
Provide a rigorous mathematical explanation for a core result in Kaplan–Meier Curves, Log-Rank Tests & Group Survival Comparisons, connecting each probability, risk-set or weighting term to its study-design meaning.
$med_m08_l42_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M08 · L42 · Misconception diagnostic',
  $med_m08_l42_ti4_body$
Diagnose misconceptions such as equating association with causation, censoring with failure, hazard with probability, or adjustment with removal of all bias.
$med_m08_l42_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L42 · Design diagnostic',
  $med_m08_l42_ti5_body$
Give a short study description and ask the learner to identify design, unit of analysis, time zero, target population and comparison group.
$med_m08_l42_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L42 · Estimand diagnostic',
  $med_m08_l42_ti6_body$
Require explicit estimand statements: population, exposure/intervention, outcome, time horizon and effect scale.
$med_m08_l42_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L42 · Derivation diagnostic',
  $med_m08_l42_ti7_body$
Require at least one derivation by hand: a KM factor, Greenwood component, log-rank expected count, Cox risk-set term or bias pathway.
$med_m08_l42_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L42 · Interpretation diagnostic',
  $med_m08_l42_ti8_body$
Present a published-style result and require a precise interpretation that preserves the conditioning structure and time horizon.
$med_m08_l42_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L42 · Bias and assumption diagnostic',
  $med_m08_l42_ti9_body$
Ask which assumptions are design-based, which are model assumptions and which are fundamentally untestable identification assumptions.
$med_m08_l42_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M08 · L42 · Intervention strategy',
  $med_m08_l42_ti10_body$
If the learner is stuck, reduce to a tiny cohort, a four-node DAG or a three-event survival table and reconstruct the mechanism manually.
$med_m08_l42_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M08 · L42 · Socratic sequence',
  $med_m08_l42_ti11_body$
Use Socratic prompts: Who is at risk? Who was selected? What causes censoring? Which path is blocked? Which path might be opened?
$med_m08_l42_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L42 · Computation diagnostic',
  $med_m08_l42_ti12_body$
Require R/Python verification for at least one calculation after the learner predicts direction and approximate magnitude.
$med_m08_l42_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L42 · Visual teaching protocol',
  $med_m08_l42_ti13_body$
Use the linked M08 visual as a design or risk-set map; hide it and require the learner to redraw the logic from memory.
$med_m08_l42_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L42 · Workshop protocol',
  $med_m08_l42_ti14_body$
Workshop protocol: question → target population → estimand → design → bias structure → observed data → estimator/model → diagnostics → sensitivity analysis → interpretation.
$med_m08_l42_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L42 · Research-paper critique protocol',
  $med_m08_l42_ti15_body$
Research-paper critique: identify design, eligibility, time zero, exposure assignment, censoring, confounding strategy, effect measure and whether conclusions exceed the design.
$med_m08_l42_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L42 · Software-output interpretation protocol',
  $med_m08_l42_ti16_body$
Software-output protocol: before p-values, identify what the model conditions on, which event is coded, what the risk set represents and which effect scale is reported.
$med_m08_l42_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L42 · Sensitivity-analysis protocol',
  $med_m08_l42_ti17_body$
Sensitivity-analysis protocol: identify the key untestable assumption, specify a plausible violation and predict how the estimate would move if it failed.
$med_m08_l42_ti17_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M08 · L42 · Mastery criterion',
  $med_m08_l42_ti18_body$
Mastery requires design identification, estimand precision, mathematical derivation, bias reasoning, survival-model interpretation and disciplined causal language.
$med_m08_l42_ti18_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=42;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L43 · Teaching progression',
  $med_m08_l43_ti1_body$
Teach Cox Regression, Proportional Hazards, Time-Varying Effects & Competing Risks by starting with the scientific question, target population and estimand before discussing design or software.
$med_m08_l43_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L43 · Intuitive explanation',
  $med_m08_l43_ti2_body$
Begin with a concrete medical study and ask what was assigned, measured, selected, censored or followed over time. Only then introduce notation.
$med_m08_l43_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L43 · Formal mathematical explanation',
  $med_m08_l43_ti3_body$
Provide a rigorous mathematical explanation for a core result in Cox Regression, Proportional Hazards, Time-Varying Effects & Competing Risks, connecting each probability, risk-set or weighting term to its study-design meaning.
$med_m08_l43_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M08 · L43 · Misconception diagnostic',
  $med_m08_l43_ti4_body$
Diagnose misconceptions such as equating association with causation, censoring with failure, hazard with probability, or adjustment with removal of all bias.
$med_m08_l43_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L43 · Design diagnostic',
  $med_m08_l43_ti5_body$
Give a short study description and ask the learner to identify design, unit of analysis, time zero, target population and comparison group.
$med_m08_l43_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L43 · Estimand diagnostic',
  $med_m08_l43_ti6_body$
Require explicit estimand statements: population, exposure/intervention, outcome, time horizon and effect scale.
$med_m08_l43_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L43 · Derivation diagnostic',
  $med_m08_l43_ti7_body$
Require at least one derivation by hand: a KM factor, Greenwood component, log-rank expected count, Cox risk-set term or bias pathway.
$med_m08_l43_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L43 · Interpretation diagnostic',
  $med_m08_l43_ti8_body$
Present a published-style result and require a precise interpretation that preserves the conditioning structure and time horizon.
$med_m08_l43_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L43 · Bias and assumption diagnostic',
  $med_m08_l43_ti9_body$
Ask which assumptions are design-based, which are model assumptions and which are fundamentally untestable identification assumptions.
$med_m08_l43_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M08 · L43 · Intervention strategy',
  $med_m08_l43_ti10_body$
If the learner is stuck, reduce to a tiny cohort, a four-node DAG or a three-event survival table and reconstruct the mechanism manually.
$med_m08_l43_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M08 · L43 · Socratic sequence',
  $med_m08_l43_ti11_body$
Use Socratic prompts: Who is at risk? Who was selected? What causes censoring? Which path is blocked? Which path might be opened?
$med_m08_l43_ti11_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  110
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M08 · L43 · Computation diagnostic',
  $med_m08_l43_ti12_body$
Require R/Python verification for at least one calculation after the learner predicts direction and approximate magnitude.
$med_m08_l43_ti12_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  120
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L43 · Visual teaching protocol',
  $med_m08_l43_ti13_body$
Use the linked M08 visual as a design or risk-set map; hide it and require the learner to redraw the logic from memory.
$med_m08_l43_ti13_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  130
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M08 · L43 · Workshop protocol',
  $med_m08_l43_ti14_body$
Workshop protocol: question → target population → estimand → design → bias structure → observed data → estimator/model → diagnostics → sensitivity analysis → interpretation.
$med_m08_l43_ti14_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  140
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L43 · Research-paper critique protocol',
  $med_m08_l43_ti15_body$
Research-paper critique: identify design, eligibility, time zero, exposure assignment, censoring, confounding strategy, effect measure and whether conclusions exceed the design.
$med_m08_l43_ti15_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  150
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L43 · Software-output interpretation protocol',
  $med_m08_l43_ti16_body$
Software-output protocol: before p-values, identify what the model conditions on, which event is coded, what the risk set represents and which effect scale is reported.
$med_m08_l43_ti16_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  160
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M08 · L43 · Sensitivity-analysis protocol',
  $med_m08_l43_ti17_body$
Sensitivity-analysis protocol: identify the key untestable assumption, specify a plausible violation and predict how the estimate would move if it failed.
$med_m08_l43_ti17_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  170
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M08 · L43 · Mastery criterion',
  $med_m08_l43_ti18_body$
Mastery requires design identification, estimand precision, mathematical derivation, bias reasoning, survival-model interpretation and disciplined causal language.
$med_m08_l43_ti18_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  180
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M08'
  and l.lesson_number=43;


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
    and m.module_key='M08'
    and l.lesson_number between 39 and 43;

  if v_lessons <> 5 then
    raise exception 'MEDSTAT M08 expected 5 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M08'
    and l.lesson_number between 39 and 43;

  if v_sections <> 120 then
    raise exception 'MEDSTAT M08 expected 120 sections, found %.',v_sections;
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
      and m.module_key='M08'
      and l.lesson_number between 39 and 43
    group by l.id
  ) q;

  if v_min_sections <> 24 or v_max_sections <> 24 then
    raise exception 'MEDSTAT M08 expected exactly 24 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M08'
    and l.lesson_number between 39 and 43;

  if v_ti <> 90 then
    raise exception 'MEDSTAT M08 expected 90 TI records, found %.',v_ti;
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
      and m.module_key='M08'
      and l.lesson_number between 39 and 43
    group by l.id
  ) q;

  if v_min_ti <> 18 or v_max_ti <> 18 then
    raise exception 'MEDSTAT M08 expected exactly 18 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M08'
    and l.lesson_number between 39 and 43
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M08'
    and l.lesson_number between 39 and 43
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M08 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
