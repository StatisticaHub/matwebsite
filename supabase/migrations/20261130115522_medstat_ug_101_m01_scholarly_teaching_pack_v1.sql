-- MAT MEDSTAT-UG-101 M01 · Medical Data & Statistical Thinking
-- 80 scholarly sections · 50 teaching-intelligence records · 5 custom visuals
begin;

do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.id='45b0e04d-b15b-4ab7-9454-7d84821024ef'::uuid
    and c.code='MEDSTAT-UG-101'
    and m.module_key='M01'
    and l.slug in ('medstat-ug-101-l01','medstat-ug-101-l02','medstat-ug-101-l03','medstat-ug-101-l04','medstat-ug-101-l05');
  if v_count <> 5 then
    raise exception 'MEDSTAT M01 identity gate failed: expected 5 lessons, found %.',v_count;
  end if;
end;
$identity$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'orientation','orientation',btrim($med_m01_l01_s001t$
Why medical statistics exists
$med_m01_l01_s001t$),$med_m01_l01_s001$
Medical statistics is the discipline of learning from health data while respecting biological variation, imperfect measurement, sampling uncertainty and the design by which observations were obtained.

A clinical dataset is never merely a spreadsheet of numbers. Each row arose through a sequence of decisions: who was eligible, who participated, what was measured, when it was measured, how it was coded, and which outcomes were eventually analysed. Statistical reasoning connects those decisions to the scientific claim.

![Medical-statistics evidence loop](/academic/medstat-ug-101/m01/medical-statistics-evidence-loop.svg)

A useful organising principle for this course is

$$
\text{question}\rightarrow\text{design}\rightarrow\text{data}\rightarrow\text{model}\rightarrow\text{estimate}\rightarrow\text{uncertainty}\rightarrow\text{interpretation}.
$$

Skipping a link in this chain creates analyses that may be numerically correct but scientifically misleading.
$med_m01_l01_s001$,10,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'variation','theory',btrim($med_m01_l01_s002t$
Variation is the central statistical problem
$med_m01_l01_s002t$),$med_m01_l01_s002$
Patients differ. Measurements fluctuate. Disease risk varies across people and time. Samples differ from one another even when drawn from the same population. Medical statistics exists because observed outcomes contain both systematic structure and variation.

A simple conceptual decomposition is

$$
Y_i = \mu_i + \varepsilon_i,
$$

where $\mu_i$ represents systematic structure relevant to subject $i$ and $\varepsilon_i$ collects unexplained variation and measurement noise. The decomposition is not necessarily a literal model for every outcome, but it forces an important question: which part of what we observe is signal, and which part is uncertainty?

The goal of statistical analysis is therefore not to eliminate variability. It is to describe it, model it, quantify the uncertainty it induces, and avoid mistaking random fluctuation for reproducible scientific evidence.
$med_m01_l01_s002$,20,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'three-tasks','theory',btrim($med_m01_l01_s003t$
Description, estimation and decision-making
$med_m01_l01_s003t$),$med_m01_l01_s003$
Most introductory medical-statistical tasks fall into three connected categories.

**Description** asks what was observed: distributions, frequencies, means, medians, rates, plots and data quality.

**Estimation** asks what population quantity is compatible with the observed sample: a mean, prevalence, risk difference, risk ratio, regression coefficient, survival probability or another estimand. Estimation should normally be accompanied by uncertainty.

**Decision or evidence assessment** asks how strongly the data conflict with a specified model or whether an effect is sufficiently precise or clinically important to support an action.

These categories overlap, but they should not be confused. A p-value is not a descriptive statistic. A sample mean is not automatically a population truth. A statistically detectable effect is not automatically a clinically worthwhile effect.
$med_m01_l01_s003$,30,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'questions','application',btrim($med_m01_l01_s004t$
Scientific questions versus statistical questions
$med_m01_l01_s004t$),$med_m01_l01_s004$
A medical question is often expressed in substantive language: *Does a new antihypertensive reduce blood pressure?* Statistical analysis requires the question to be made operational.

We must specify at least:

- the population to which the conclusion should apply;
- the intervention or exposure;
- the comparator;
- the outcome and how it is measured;
- the time horizon;
- the numerical contrast of interest.

For example, “does treatment work?” may become “among adults with untreated stage-1 hypertension, what is the mean difference in 12-week systolic blood pressure under treatment versus standard care?”

The second wording is closer to an **estimand**: a precisely defined population-level quantity. Good medical statistics starts by sharpening the question before choosing a test or software command.
$med_m01_l01_s004$,40,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'estimand-estimator','theory',btrim($med_m01_l01_s005t$
Estimand, estimator and estimate
$med_m01_l01_s005t$),$med_m01_l01_s005$
These three terms describe different levels of the inferential problem.

An **estimand** is the population quantity we want to know, such as

$$
\Delta = \mu_1-\mu_0,
$$

the difference between two population means.

An **estimator** is a rule calculated from sample data, for example

$$
\widehat{\Delta}=\bar X_1-\bar X_0.
$$

The **estimate** is the realised numerical value produced in the particular dataset.

This distinction matters because properties such as bias and variance belong to the estimator across hypothetical repeated samples, whereas clinical interpretation usually concerns the estimand. Treating the observed estimate as if it were the estimand itself hides sampling uncertainty.
$med_m01_l01_s005$,50,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'population-sample','theory',btrim($med_m01_l01_s006t$
From patients observed to population inference
$med_m01_l01_s006t$),$med_m01_l01_s006$
Medical research usually observes a sample but aims to learn about a broader population. Statistical inference is the bridge between the two.

If $\theta$ denotes a population parameter and $\hat\theta$ a statistic calculated from a sample, inference asks how much information $\hat\theta$ provides about $\theta$ under the study design and model assumptions.

The validity of that bridge depends on more than sample size. It depends on how the sample arose. A very large convenience sample can give a very precise estimate of the wrong target population. Conversely, a smaller carefully sampled or randomised study may support stronger inference.

Precision and representativeness are therefore separate dimensions of evidence.
$med_m01_l01_s006$,60,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'uncertainty','theory',btrim($med_m01_l01_s007t$
Sources of uncertainty in medical research
$med_m01_l01_s007t$),$med_m01_l01_s007$
Uncertainty has multiple origins and should not be reduced to one standard error.

**Sampling uncertainty** arises because another sample could have produced another estimate.

**Measurement uncertainty** arises because instruments, assays, observers and self-reports are imperfect.

**Model uncertainty** arises because several plausible models may fit the same data.

**Design uncertainty and bias** arise when selection, confounding, missingness or outcome ascertainment distort the link between the observed sample and the scientific target.

A confidence interval primarily addresses sampling uncertainty under stated assumptions. It does not automatically account for confounding, misclassification, selection bias or an incorrect estimand. Narrow intervals around a biased estimate can therefore create false confidence.
$med_m01_l01_s007$,70,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'goals','application',btrim($med_m01_l01_s008t$
Association, prediction and causal questions
$med_m01_l01_s008t$),$med_m01_l01_s008$
Three analyses can use the same variables but answer fundamentally different questions.

An **association** question asks whether variables co-vary in the observed population.

A **prediction** question asks how accurately future or unobserved outcomes can be predicted from available information.

A **causal** question asks how outcomes would differ under alternative interventions or exposures.

The methods and evaluation criteria differ. Predictive models may use variables that have no causal interpretation. Causal analyses require stronger design or identification assumptions. A strong association may predict well while being unsuitable for intervention decisions.

Before analysing a dataset, label the primary goal explicitly. This prevents coefficients from being interpreted causally simply because a regression model was fitted.
$med_m01_l01_s008$,80,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'design','application',btrim($med_m01_l01_s009t$
Study design comes before the statistical test
$med_m01_l01_s009t$),$med_m01_l01_s009$
The same numerical comparison can have radically different evidential meaning under different designs.

A difference in mean outcome between treatment groups in a randomised trial has a different interpretation from the same difference observed between self-selected exposure groups in a cohort. Randomisation aims to make treatment assignment independent of baseline prognostic factors; observational comparisons generally require additional reasoning about confounding.

Similarly, paired observations, clustered patients, repeated measurements and case-control sampling all alter the dependence structure and the set of valid estimands.

The correct workflow is therefore

$$
\text{design}\rightarrow\text{estimand}\rightarrow\text{analysis},
$$

not “look at the variable types and pick a test from a menu.”
$med_m01_l01_s009$,90,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'effect-size','theory',btrim($med_m01_l01_s010t$
Effect size and uncertainty belong together
$med_m01_l01_s010t$),$med_m01_l01_s010$
A medical result should normally report both the magnitude of the estimated effect and its uncertainty.

Suppose a treatment lowers mean systolic blood pressure by an estimated $4.8$ mmHg. Reporting only a p-value discards the scale that clinicians care about. Reporting only $4.8$ ignores how uncertain the estimate is.

A better summary may be

$$
\widehat{\Delta}=-4.8\text{ mmHg},\qquad 95\%\text{ CI }(-7.1,-2.5).
$$

The estimate addresses magnitude; the interval addresses compatible values under the analysis assumptions. Interpretation should then ask whether the range includes effects that are trivial, clinically important, beneficial or harmful.
$med_m01_l01_s010$,100,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'clinical-significance','application',btrim($med_m01_l01_s011t$
Statistical significance is not clinical significance
$med_m01_l01_s011t$),$med_m01_l01_s011$
Statistical significance is a property of an analysis relative to a threshold; clinical importance concerns consequences for patients or populations.

With very large samples, tiny effects can be estimated precisely and produce small p-values. With small samples, clinically important effects may remain highly uncertain. Therefore the question “is $p<0.05$?” is not a substitute for asking “how large is the effect, how precise is it, and does it matter?”

A disciplined interpretation considers effect size, confidence interval, baseline risk, harms, feasibility, patient preferences and study limitations. Later modules will formalise these ideas using absolute and relative effect measures.
$med_m01_l01_s011$,110,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'worked-trial','worked_example',btrim($med_m01_l01_s012t$
Worked clinical example: treatment comparison
$med_m01_l01_s012t$),$med_m01_l01_s012$
Consider a parallel randomised study of 120 adults, 60 assigned to a new treatment and 60 to standard care. At 12 weeks, mean systolic blood pressure is 132.4 mmHg in the treatment group and 137.6 mmHg in the control group.

The observed mean difference is

$$
132.4-137.6=-5.2\text{ mmHg}.
$$

That calculation is descriptive. To make a population statement we must quantify sampling uncertainty and examine the trial design, missing outcomes, adherence and measurement process.

If a 95% confidence interval were $(-8.1,-2.3)$ mmHg, the data would be compatible with a moderate reduction but not with a zero difference under the model. Whether that reduction is clinically important remains a substantive judgement.
$med_m01_l01_s012$,120,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'paper-reading','application',btrim($med_m01_l01_s013t$
Reading the statistical spine of a medical paper
$med_m01_l01_s013t$),$med_m01_l01_s013$
When reading a paper, do not begin with the p-values. Reconstruct the inferential chain.

1. What population was targeted?
2. How were participants selected or allocated?
3. What was the primary outcome and time point?
4. What effect measure was estimated?
5. What uncertainty measure accompanied it?
6. Which observations were excluded or missing?
7. Which covariates were adjusted for, and why?
8. Does the conclusion match the design and estimand?

This checklist turns statistical reading into structured reasoning. It also reveals when a paper's title or abstract makes a stronger claim than the study design supports.
$med_m01_l01_s013$,130,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'software','application',btrim($med_m01_l01_s014t$
Software is an implementation layer, not the analysis plan
$med_m01_l01_s014t$),$med_m01_l01_s014$
R, Python, Stata, SAS and SPSS can all calculate sophisticated models. None can decide the scientific target automatically.

A reproducible workflow should separate:

```text
question -> data definition -> analysis plan -> code -> validation -> interpretation
```

Code should make transformations and exclusions explicit. Results should be reproducible from raw or analysis-ready data. Software defaults must be inspected, especially reference groups, handling of missing values, variance formulas and model parameterisations.

Throughout this course, computation will be used to reinforce statistical reasoning rather than replace it.
$med_m01_l01_s014$,140,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'misconception','misconception',btrim($med_m01_l01_s015t$
Foundational misconceptions to eliminate
$med_m01_l01_s015t$),$med_m01_l01_s015$
Common early misconceptions include:

- statistics is only a collection of tests;
- a larger dataset automatically removes bias;
- random variation is equivalent to measurement error;
- a p-value is the probability that the null hypothesis is true;
- a non-significant result proves no effect;
- statistical significance implies clinical importance;
- regression automatically gives a causal effect;
- software output is objective even when the analysis question is poorly defined.

These errors share a theme: they detach numerical procedures from design, estimands and uncertainty. The course will repeatedly reconnect them.
$med_m01_l01_s015$,150,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'mastery','mastery_check',btrim($med_m01_l01_s016t$
Mastery synthesis: think like a medical statistician
$med_m01_l01_s016t$),$med_m01_l01_s016$
A learner has mastered this lesson when they can take a short biomedical study description and identify the scientific question, design, target population, outcome, effect measure, major sources of uncertainty and limits of interpretation.

They should also distinguish description, estimation, prediction, hypothesis testing and causal inference.

A useful final prompt is: *What exactly would have to be true for this numerical result to justify the medical claim being made?* A statistically mature answer refers not only to calculations but also to sampling, measurement, study design, missingness, model assumptions and clinical relevance.
$med_m01_l01_s016$,160,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'orientation','orientation',btrim($med_m01_l02_s017t$
The hierarchy behind every dataset
$med_m01_l02_s017t$),$med_m01_l02_s017$
A biomedical dataset contains observations, but inference concerns populations. Between those two levels lie sampling frames, participants, visits, specimens, measurements and analytic records.

![Population, sample and unit hierarchy](/academic/medstat-ug-101/m01/population-sample-unit-hierarchy.svg)

Many statistical errors begin by assigning the wrong unit to the analysis. Five laboratory measurements from one patient do not automatically provide five independent patients. Ten hospitals with hundreds of patients each are not equivalent to thousands of independently sampled hospitals.

This lesson builds the hierarchy needed to identify what was sampled, what was measured and what constitutes an independent unit for the research question.
$med_m01_l02_s017$,10,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'target-population','theory',btrim($med_m01_l02_s018t$
Target, source and study populations
$med_m01_l02_s018t$),$med_m01_l02_s018$
The **target population** is the population to which the scientific conclusion is intended to apply. The **source population** is the population from which participants could realistically have been selected. The **study population** is the set of people who actually enter the study.

These sets need not coincide.

For example, a trial may target all adults with type 2 diabetes, recruit only from specialist clinics, and ultimately enrol patients who meet strict eligibility criteria and consent. Statistical precision is calculated within the enrolled sample, but external validity concerns the gap between the study population and the target population.
$med_m01_l02_s018$,20,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'sampling-frame','theory',btrim($med_m01_l02_s019t$
Sampling frames, eligibility and selection
$med_m01_l02_s019t$),$med_m01_l02_s019$
A sampling frame is an operational list or mechanism through which eligible units can be identified. Hospital registries, general-practice lists, birth records and surveillance systems are examples.

Selection occurs when the probability of appearing in the study depends on factors related to the exposure, outcome or both. Selection can affect generalisability and, in some settings, internal validity.

A good statistical description records eligibility criteria, recruitment pathway, exclusions, response or consent rates and the final analysed sample. The flow from eligible population to analysed dataset is part of the evidence, not administrative detail.
$med_m01_l02_s019$,30,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'sample-census','theory',btrim($med_m01_l02_s020t$
Samples, censuses and finite populations
$med_m01_l02_s020t$),$med_m01_l02_s020$
A **sample** contains only part of a target population. A **census** attempts to enumerate every unit in a defined finite population. Even census-like data can contain measurement error, missingness and temporal limitations, so the absence of sampling error does not imply the absence of uncertainty.

In routine health databases, investigators often analyse all available records and informally call the dataset a population. Whether inferential methods are still useful depends on the scientific target. If the aim is to learn about future patients, another time period or a superpopulation process, uncertainty remains relevant.
$med_m01_l02_s020$,40,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'observational-unit','theory',btrim($med_m01_l02_s021t$
Observational unit versus measurement
$med_m01_l02_s021t$),$med_m01_l02_s021$
The **observational unit** is the entity on which variables are recorded for the purpose of analysis. It may be a person, pregnancy, eye, tooth, hospital, household, specimen or geographical area.

The unit is determined by the question, not by the spreadsheet row alone. A patient can contribute two eyes, multiple lesions and many repeated laboratory values. Those measurements share biological context and are usually correlated.

Before computing a standard error, ask: *what are the independent or partially independent units that generated these records?*
$med_m01_l02_s021$,50,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'analysis-unit','theory',btrim($med_m01_l02_s022t$
Unit of observation and unit of analysis
$med_m01_l02_s022t$),$med_m01_l02_s022$
The unit of observation and the unit of analysis may differ.

Suppose blood pressure is measured daily for 30 days in 100 patients. The raw dataset contains 3,000 measurement rows, but the research question may concern a patient-level 30-day mean. Alternatively, a longitudinal model may retain all measurements while explicitly modelling within-patient dependence.

Treating all 3,000 rows as independent would usually underestimate uncertainty because repeated observations from one patient are more similar than observations from unrelated patients.
$med_m01_l02_s022$,60,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'repeated-measures','application',btrim($med_m01_l02_s023t$
Repeated measurements create dependence
$med_m01_l02_s023t$),$med_m01_l02_s023$
If patient $i$ is measured at times $j=1,\ldots,m_i$, observations $Y_{ij}$ from the same patient generally satisfy

$$
\operatorname{Corr}(Y_{ij},Y_{ik})\neq 0.
$$

This dependence can arise from stable biology, shared environment, treatment history and measurement process.

Methods later in a statistical curriculum may use mixed models, generalised estimating equations or repeated-measures approaches. At foundation level, the essential principle is that additional measurements on the same unit increase information but do not increase the number of independent units one-for-one.
$med_m01_l02_s023$,70,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'clusters','application',btrim($med_m01_l02_s024t$
Clusters and multilevel health data
$med_m01_l02_s024t$),$med_m01_l02_s024$
Health data are often hierarchical: patients within clinicians, clinicians within practices, pupils within schools, or residents within regions.

Clustered observations may share exposures, protocols, socioeconomic context or provider behaviour. If clustering is ignored, standard errors can be too small because the effective information is less than under independence.

Cluster-randomised trials make this especially visible: the intervention may be assigned to hospitals while outcomes are measured on patients. The randomisation unit and outcome-measurement unit differ, and both matter for analysis.
$med_m01_l02_s024$,80,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'pseudoreplication','misconception',btrim($med_m01_l02_s025t$
Pseudoreplication: more rows are not always more independent evidence
$med_m01_l02_s025t$),$med_m01_l02_s025$
**Pseudoreplication** occurs when correlated or repeated observations are treated as if they were independent replicates.

Examples include analysing multiple technical assay replicates as separate patients, treating two eyes from one patient as independent individuals, or using hundreds of cells from a few biological donors without accounting for donor structure.

The apparent sample size can become dramatically inflated while the true number of independent biological units remains small. This produces overly optimistic precision and can generate misleadingly small p-values.
$med_m01_l02_s025$,90,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'variable-roles','theory',btrim($med_m01_l02_s026t$
Outcome, exposure, treatment, covariate and confounder
$med_m01_l02_s026t$),$med_m01_l02_s026$
Variables have both **data types** and **roles** in an analysis.

The **outcome** is the response being explained or predicted. An **exposure** or **treatment** is a primary explanatory variable. A **covariate** is any additional model variable. A **confounder** is not merely “a variable included in regression”; it is a variable that creates distortion in the exposure-outcome comparison under the relevant causal structure.

The same variable can play different roles in different analyses. Age may be an outcome in one descriptive study, an exposure in another, and an adjustment variable in a third.
$med_m01_l02_s026$,100,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'time-index','theory',btrim($med_m01_l02_s027t$
Index dates, baseline and follow-up time
$med_m01_l02_s027t$),$med_m01_l02_s027$
Medical analyses often require a temporal anchor. The **index date** may be randomisation, diagnosis, treatment initiation or first eligibility. Baseline variables must be defined relative to that anchor, and outcomes must be assigned to explicit follow-up windows.

Ambiguous timing can create serious bias. A variable measured after treatment begins cannot automatically be treated as a baseline confounder. An outcome occurring before cohort entry cannot be a prospective event.

Data architecture should therefore preserve dates and temporal ordering whenever the scientific question depends on time.
$med_m01_l02_s027$,110,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'worked-cohort','worked_example',btrim($med_m01_l02_s028t$
Worked example: repeated biomarkers in a cohort
$med_m01_l02_s028t$),$med_m01_l02_s028$
Imagine 500 participants enrolled at baseline, with C-reactive protein measured at baseline, 6 months and 12 months.

- Target population: adults represented by the cohort's eligibility criteria.
- Study population: the 500 enrolled participants.
- Observational unit for participant-level characteristics: participant.
- Repeated measurement unit: participant-visit.
- Outcome for a longitudinal question: CRP value at each visit.
- Outcome for a simplified endpoint analysis: perhaps 12-month CRP or change from baseline.

The dataset may contain up to 1,500 visit rows, but it still contains 500 participants. Any analysis using all visits must account for within-participant dependence.
$med_m01_l02_s028$,120,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'layout','application',btrim($med_m01_l02_s029t$
Wide and long data layouts
$med_m01_l02_s029t$),$med_m01_l02_s029$
Repeated data are commonly stored in **wide** or **long** form.

Wide form stores repeated values in separate columns such as `crp_baseline`, `crp_6m`, `crp_12m`. Long form stores one row per participant-visit with columns such as `id`, `visit`, `crp`.

Long form is often preferable for longitudinal modelling and visualisation because the repeated-measure index is explicit. Wide form can be convenient for paired calculations or reporting.

Data layout is a computational representation; it must not change the scientific unit or create artificial independence.
$med_m01_l02_s029$,130,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'ecological','application',btrim($med_m01_l02_s030t$
Individual and group-level inference
$med_m01_l02_s030t$),$med_m01_l02_s030$
Aggregated data can reveal population patterns but cannot automatically establish individual-level relationships.

If regions with higher average deprivation have higher mortality, it does not follow that every deprived individual has the corresponding individual risk relation. Inferring individual associations from group-level summaries is the **ecological fallacy**.

The reverse problem can also occur when individual-level associations are assumed to explain between-group differences. Statistical interpretation must match the level at which variables and outcomes were measured.
$med_m01_l02_s030$,140,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'misconception','misconception',btrim($med_m01_l02_s031t$
Common unit-of-analysis errors
$med_m01_l02_s031t$),$med_m01_l02_s031$
Frequent mistakes include equating rows with independent observations, calling a convenience sample “the population,” ignoring cluster assignment, confusing technical replicates with biological replicates, and failing to distinguish participant-level from visit-level variables.

Another error is to describe sample size without its structure. “$n=2,000$ observations” is incomplete if those observations come from 50 patients measured 40 times each.

Always report both the number of records and the number of relevant units when repeated or clustered data are present.
$med_m01_l02_s031$,150,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'mastery','mastery_check',btrim($med_m01_l02_s032t$
Mastery synthesis: reconstruct the data-generating hierarchy
$med_m01_l02_s032t$),$med_m01_l02_s032$
Given a study description, the learner should be able to draw the path from target population to source population, recruited sample, observational unit, repeated or clustered records and final analysis unit.

They should identify whether the apparent row count exaggerates independent information, classify variables by analytical role, and explain how time or clustering affects interpretation.

Mastery is demonstrated when the learner can answer: *What exactly was sampled, what exactly was measured, and what is the unit to which this standard error refers?*
$med_m01_l02_s032$,160,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'orientation','orientation',btrim($med_m01_l03_s033t$
Data type determines what operations make sense
$med_m01_l03_s033t$),$med_m01_l03_s033$
A variable's type constrains sensible summaries, plots and models. Taking the mean of a nominal disease category is meaningless even if the categories are coded as integers. Conversely, converting a continuous biomarker into arbitrary categories can discard information.

![Health-data type decision map](/academic/medstat-ug-101/m01/health-data-type-decision-map.svg)

The correct question is not “what number is stored in the column?” but “what does the variable represent, what values can it take, and what comparisons or arithmetic operations are scientifically meaningful?”
$med_m01_l03_s033$,10,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'binary','theory',btrim($med_m01_l03_s034t$
Binary variables
$med_m01_l03_s034t$),$med_m01_l03_s034$
A binary variable has two categories: disease/no disease, alive/dead at a fixed time, test positive/negative, treatment/control.

Binary outcomes are naturally summarised by counts and proportions. If $X_i\in\{0,1\}$ indicates disease status, then

$$
\bar X=\frac{1}{n}\sum_{i=1}^n X_i
$$

is exactly the sample proportion with disease.

Coding as 0/1 is useful computationally, but the labels and reference category remain scientifically important. Reversing the coding changes the interpretation of regression coefficients and odds ratios.
$med_m01_l03_s034$,20,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'nominal','theory',btrim($med_m01_l03_s035t$
Nominal categorical variables
$med_m01_l03_s035t$),$med_m01_l03_s035$
Nominal categories have names but no intrinsic ordering: blood group, genotype class, hospital site or primary diagnosis category.

Valid summaries include counts, proportions and modes. Bar charts can display frequencies. Numerical codes such as 1, 2 and 3 are identifiers only; differences such as $3-1=2$ have no substantive meaning.

Analyses involving nominal predictors generally require indicator or contrast coding rather than treating the codes as a continuous scale.
$med_m01_l03_s035$,30,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'ordinal','theory',btrim($med_m01_l03_s036t$
Ordinal variables
$med_m01_l03_s036t$),$med_m01_l03_s036$
Ordinal variables have ordered categories but unknown or unequal spacing. Examples include pain severity categories, disease stages and Likert responses.

The statement “severe > moderate > mild” is meaningful, but the difference between severe and moderate need not equal the difference between moderate and mild.

Median, quantiles and rank-based methods often respect ordinal structure better than arithmetic on arbitrary codes. In some applications, carefully justified scores are analysed approximately as continuous, but that is a modelling decision rather than a property of the raw scale.
$med_m01_l03_s036$,40,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'count','theory',btrim($med_m01_l03_s037t$
Count variables
$med_m01_l03_s037t$),$med_m01_l03_s037$
Counts take non-negative integer values: number of hospital admissions, seizures, infections or lesions.

Counts differ from unrestricted continuous variables because zero is often meaningful, the distribution can be strongly right-skewed, and variability may increase with the mean. Counts observed over different exposure times may need to be converted into or modelled as rates.

Poisson and related count models introduced later are motivated by these structural features rather than by the mere fact that the column contains integers.
$med_m01_l03_s037$,50,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'continuous','theory',btrim($med_m01_l03_s038t$
Continuous measurements
$med_m01_l03_s038t$),$med_m01_l03_s038$
Continuous variables can, conceptually, take any value in an interval, although instruments record them to finite precision. Height, blood pressure, concentration and temperature are common examples.

Continuous data permit arithmetic differences and often support means and standard deviations, but distribution shape still matters. A positive biomarker with extreme right skew may be poorly summarised by mean plus standard deviation alone.

Measurement resolution should not be confused with discreteness of the underlying construct.
$med_m01_l03_s038$,60,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'scales','theory',btrim($med_m01_l03_s039t$
Nominal, ordinal, interval and ratio scales
$med_m01_l03_s039t$),$med_m01_l03_s039$
Measurement-scale language describes which transformations preserve meaning.

**Nominal:** labels only.

**Ordinal:** order is meaningful.

**Interval:** differences are meaningful but zero is arbitrary, as with temperature in degrees Celsius.

**Ratio:** differences and ratios are meaningful because zero represents absence of the quantity, as with mass or many concentration measures.

These categories are useful conceptual guides, although real biomedical variables can have additional complications such as detection limits, truncation and derived scoring rules.
$med_m01_l03_s039$,70,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'time-to-event','theory',btrim($med_m01_l03_s040t$
Time-to-event variables are not ordinary continuous outcomes
$med_m01_l03_s040t$),$med_m01_l03_s040$
Survival time, time to relapse and time to hospitalisation are positive time variables, but they carry an additional feature: **censoring**.

For some participants the event time is not fully observed because follow-up ends first. The data therefore consist of both a time and an event indicator.

Ignoring censoring and analysing observed times as ordinary continuous measurements can be seriously biased. Later modules will introduce survival functions, Kaplan-Meier estimation and hazard models.
$med_m01_l03_s040$,80,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'proportions','theory',btrim($med_m01_l03_s041t$
Proportions, percentages and bounded outcomes
$med_m01_l03_s041t$),$med_m01_l03_s041$
A proportion is bounded between 0 and 1; a percentage is the same scale multiplied by 100. Boundedness affects possible distributions and transformations.

A patient-level proportion, such as adherence proportion, is different from a sample proportion summarising a binary variable across people. The first is an outcome attached to each patient; the second is an estimator of a population prevalence or risk.

Always distinguish the level at which the proportion is defined.
$med_m01_l03_s041$,90,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'derived','application',btrim($med_m01_l03_s042t$
Derived variables, scores and transformations
$med_m01_l03_s042t$),$med_m01_l03_s042$
Many health variables are constructed from other measurements: BMI from weight and height, estimated glomerular filtration rate from laboratory and demographic inputs, risk scores from multiple predictors, and log-transformed biomarkers from raw concentrations.

Derived variables inherit assumptions from their formulas. A categorised BMI variable also discards within-category information relative to continuous BMI.

The analysis dataset should document both the original variables and the reproducible derivation rules used to create transformed or composite measures.
$med_m01_l03_s042$,100,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'units','application',btrim($med_m01_l03_s043t$
Units are part of the variable definition
$med_m01_l03_s043t$),$med_m01_l03_s043$
A numerical value without a unit is often incomplete. Glucose measured in mmol/L and mg/dL uses different scales; weight in kilograms and pounds differs by a constant conversion.

Unit errors can generate clinically impossible results while remaining syntactically valid data. Units should therefore appear in data dictionaries, table labels, plots and effect interpretations.

For regression, a coefficient's meaning depends on the predictor unit. A slope per 1 mmHg and a slope per 10 mmHg differ numerically by a factor of ten while representing the same underlying relation.
$med_m01_l03_s043$,110,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'summary-choice','application',btrim($med_m01_l03_s044t$
Matching summaries and displays to data type
$med_m01_l03_s044t$),$med_m01_l03_s044$
A practical first-pass mapping is:

| Variable type | Common summaries | Common displays |
|---|---|---|
| Binary/nominal | count, proportion | bar chart |
| Ordinal | count, proportion, median/ranks | ordered bar chart |
| Count | mean/median, range, zero fraction | histogram, dot plot |
| Continuous | mean/SD or median/IQR | histogram, density, boxplot |
| Time-to-event | survival probability, median survival | Kaplan-Meier curve |

This is not a rigid recipe. Distribution shape, study design and scientific purpose determine the final choice.
$med_m01_l03_s044$,120,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'worked-classification','worked_example',btrim($med_m01_l03_s045t$
Worked classification: a clinical study dataset
$med_m01_l03_s045t$),$med_m01_l03_s045$
Consider variables from a cardiovascular study:

- smoking status: nominal categorical;
- previous myocardial infarction: binary;
- NYHA functional class I-IV: ordinal;
- number of admissions in 12 months: count;
- systolic blood pressure: continuous ratio-scale measurement;
- Celsius body temperature: continuous interval-scale measurement;
- time to cardiovascular death: time-to-event with censoring;
- medication adherence percentage: bounded proportion/percentage.

The exercise is not just naming types. For each variable, state a plausible descriptive summary and identify one analysis choice that would be inappropriate.
$med_m01_l03_s045$,130,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'software-types','application',btrim($med_m01_l03_s046t$
R and Python data types are not scientific data types
$med_m01_l03_s046t$),$med_m01_l03_s046$
Software classes help implementation but do not replace scientific classification.

In R, a categorical variable may be represented as a `factor`; ordered categories can use `ordered`. In pandas, categorical columns may use `category`. Dates have dedicated date/time classes.

A column imported as integer may still represent nominal categories. Conversely, a continuous measurement imported as character because of values such as `"<5"` requires data cleaning before analysis.

Always inspect both storage type and semantic meaning.
$med_m01_l03_s046$,140,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'misconception','misconception',btrim($med_m01_l03_s047t$
Measurement-scale misconceptions
$med_m01_l03_s047t$),$med_m01_l03_s047$
Common errors include assuming every integer variable is quantitative, averaging nominal category codes, treating ordinal steps as exactly equal without justification, calling all percentages continuous, ignoring censoring in time-to-event variables, and converting continuous variables into categories merely to simplify analysis.

Another frequent mistake is choosing a statistical test directly from a data-type flowchart without defining the estimand or study design. Variable type is necessary information, not sufficient information.
$med_m01_l03_s047$,150,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'mastery','mastery_check',btrim($med_m01_l03_s048t$
Mastery synthesis: classify, justify, then analyse
$med_m01_l03_s048t$),$med_m01_l03_s048$
A learner has mastered the lesson when they can classify unfamiliar biomedical variables by support, categorical structure, measurement scale and analytical role; justify suitable summaries; recognise special structures such as counts, bounded outcomes and censoring; and explain why software storage type may be misleading.

For every variable, the learner should be able to answer: *What values are possible, what comparisons are meaningful, what does zero mean, what unit is used, and what information would be lost by recoding it?*
$med_m01_l03_s048$,160,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'orientation','orientation',btrim($med_m01_l04_s049t$
Data cleaning is part of statistical inference
$med_m01_l04_s049t$),$med_m01_l04_s049$
Data quality is not a clerical stage that happens before “real statistics.” Every correction, exclusion, recoding and missing-value decision changes the dataset from which inference is made.

![Medical data-quality pipeline](/academic/medstat-ug-101/m01/medical-data-quality-pipeline.svg)

A defensible workflow preserves provenance: raw data remain unchanged, transformations are scripted, quality checks are reproducible, and every derived analysis variable can be traced back to its source.

The aim is not to make data look tidy. It is to distinguish genuine biological variation from recording errors and to document uncertainty that cannot simply be cleaned away.
$med_m01_l04_s049$,10,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'dictionary','application',btrim($med_m01_l04_s050t$
Start with a data dictionary
$med_m01_l04_s050t$),$med_m01_l04_s050$
A data dictionary should define variable name, meaning, unit, allowed values, coding, missing-value representation, collection time and source.

For example, `smoke=1` is uninterpretable without knowing whether 1 means current smoker, ever smoker or yes to a specific questionnaire item. A laboratory variable requires its unit and assay context.

A strong dictionary also identifies derived variables and records version changes. Statistical reproducibility begins with semantic clarity before any model is fitted.
$med_m01_l04_s050$,20,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'range-checks','application',btrim($med_m01_l04_s051t$
Range, type and plausibility checks
$med_m01_l04_s051t$),$med_m01_l04_s051$
Automated validation should test whether values are structurally and clinically plausible.

Examples include negative ages, diastolic pressure exceeding systolic pressure, impossible dates, percentages above 100, and laboratory values stored in the wrong unit.

Not every extreme value is an error. A very high biomarker concentration may represent severe disease. Quality control should therefore separate **impossible**, **implausible**, and merely **unusual** values. The appropriate action can differ for each category.
$med_m01_l04_s051$,30,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'missingness','theory',btrim($med_m01_l04_s052t$
Missing data are observations about the data process
$med_m01_l04_s052t$),$med_m01_l04_s052$
A missing value may mean not measured, not applicable, refused, lost, below detection limit, unavailable from records or accidentally omitted. Collapsing all reasons into a single blank cell discards information.

Define a missingness indicator

$$
R_i=\begin{cases}1,&\text{value observed}\\0,&\text{value missing.}\end{cases}
$$

Later analysis asks whether missingness is related to observed or unobserved information. At this stage, the crucial practice is to preserve reason codes where possible and report the amount and pattern of missingness.
$med_m01_l04_s052$,40,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'missing-codes','application',btrim($med_m01_l04_s053t$
Special missing codes must never masquerade as data
$med_m01_l04_s053t$),$med_m01_l04_s053$
Legacy datasets often use values such as `-9`, `99`, `999` or `8888` to encode missingness. If these are imported as genuine numbers, summaries can be catastrophically distorted.

A cleaning pipeline should convert documented sentinel values to an explicit missing representation while retaining the original reason where necessary.

Never infer missing codes solely because a value looks unusual. Confirm them against documentation or source systems.
$med_m01_l04_s053$,50,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'duplicates','application',btrim($med_m01_l04_s054t$
Duplicates and repeated records
$med_m01_l04_s054t$),$med_m01_l04_s054$
Duplicate rows may represent accidental data duplication, legitimate repeated visits, amended records or multiple events.

The correct check therefore uses meaningful keys: patient identifier, visit date, specimen identifier, event number or another domain-specific combination.

Deleting exact duplicates automatically can remove valid information when repeated identical measurements are possible. Investigate the data-generating process before deduplication.
$med_m01_l04_s054$,60,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'outliers','theory',btrim($med_m01_l04_s055t$
What is an outlier?
$med_m01_l04_s055t$),$med_m01_l04_s055$
An outlier is an observation that is unusual relative to a chosen reference distribution or pattern. It is not synonymous with “bad data.”

Outliers can arise from transcription error, instrument failure, unit mismatch, unusual but genuine physiology, rare disease or a mixture of populations.

Statistical rules such as “more than three standard deviations” are screening devices, not automatic deletion rules. The scientific provenance of the observation determines the appropriate response.
$med_m01_l04_s055$,70,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'influence','theory',btrim($med_m01_l04_s056t$
Outlying values and influential observations are different
$med_m01_l04_s056t$),$med_m01_l04_s056$
An observation can be extreme without materially changing a model, and a moderately unusual observation can be highly influential if it occupies a strategically important location in predictor space.

Influence is therefore model-dependent. Later regression diagnostics will formalise leverage and influence.

At the data-cleaning stage, avoid deleting observations merely because a future model may find them inconvenient. Maintain a transparent audit trail and consider sensitivity analyses where appropriate.
$med_m01_l04_s056$,80,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'measurement-error','theory',btrim($med_m01_l04_s057t$
Measurement error and misclassification
$med_m01_l04_s057t$),$med_m01_l04_s057$
Continuous measurements can contain random or systematic error; categorical variables can be misclassified.

If a blood-pressure device systematically reads 5 mmHg high, the problem is not solved by increasing sample size. If disease status is misclassified differently by exposure group, association estimates may be biased in complex ways.

Data quality therefore includes understanding the measurement instrument, calibration, inter-rater reliability, assay limits and coding rules—not simply checking for empty cells.
$med_m01_l04_s057$,90,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'consistency','application',btrim($med_m01_l04_s058t$
Cross-variable and temporal consistency
$med_m01_l04_s058t$),$med_m01_l04_s058$
Some errors are visible only when variables are checked together.

Examples include pregnancy recorded for an impossible demographic combination, treatment date before birth date, discharge before admission, baseline laboratory results collected after the outcome, or mutually inconsistent questionnaire responses.

Temporal consistency is particularly important in causal and longitudinal research because the ordering of exposure, covariates and outcomes affects interpretation.
$med_m01_l04_s058$,100,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'provenance','application',btrim($med_m01_l04_s059t$
Preserve provenance and raw data
$med_m01_l04_s059t$),$med_m01_l04_s059$
A reproducible project should preserve raw data as read-only and create analysis-ready data through scripted transformations.

A minimal structure is:

```text
raw data -> validation -> cleaning -> derived variables -> analysis dataset -> models -> outputs
```

Every transformation should be reproducible. Manual spreadsheet edits without an audit trail make it difficult to know what changed, why it changed, or whether the analysis can be reconstructed.
$med_m01_l04_s059$,110,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'recode','application',btrim($med_m01_l04_s060t$
Recode explicitly and reversibly
$med_m01_l04_s060t$),$med_m01_l04_s060$
Reclassification should be documented with explicit rules. For instance, converting age into categories should specify boundaries, treatment of exact cut-points and missing values.

Whenever possible, retain the original continuous variable alongside the derived category. This allows sensitivity analyses and avoids irreversible information loss.

Derived binary outcomes should also document their clinical definition. “Hypertension=yes” is incomplete without the threshold, measurement protocol, medication rule and time point.
$med_m01_l04_s060$,120,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'worked-audit','worked_example',btrim($med_m01_l04_s061t$
Worked data audit: primary-care extract
$med_m01_l04_s061t$),$med_m01_l04_s061$
Suppose a primary-care extract contains age, sex, systolic BP, diastolic BP, smoking status and visit date.

A structured audit might check:

1. uniqueness and format of patient identifiers;
2. age range and missingness;
3. valid smoking categories;
4. BP units and plausible ranges;
5. whether DBP exceeds SBP;
6. duplicated patient-date records;
7. visit dates outside the study window;
8. missingness patterns by practice or age group.

Each flagged record is then classified as confirmed error, unresolved anomaly or plausible observation. The audit produces a report rather than silent deletion.
$med_m01_l04_s061$,130,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'software','application',btrim($med_m01_l04_s062t$
Programmatic quality checks in R and Python
$med_m01_l04_s062t$),$med_m01_l04_s062$
Quality checks should be executable and repeatable.

### R
```r
stopifnot(all(df$age >= 0 | is.na(df$age)))
with(df, table(is.na(sbp), practice))
subset(df, dbp > sbp)
```

### Python
```python
assert ((df['age'] >= 0) | df['age'].isna()).all()
df.groupby('practice')['sbp'].apply(lambda x: x.isna().mean())
df.loc[df['dbp'] > df['sbp']]
```

The code should flag records for investigation; scientific judgement determines the resolution.
$med_m01_l04_s062$,140,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'misconception','misconception',btrim($med_m01_l04_s063t$
Data-cleaning misconceptions
$med_m01_l04_s063t$),$med_m01_l04_s063$
Common mistakes include deleting all outliers, replacing missing values with zero, assuming a complete-case dataset is automatically unbiased, changing raw files manually, treating sentinel codes as measurements, and relying on visual inspection alone.

Another dangerous misconception is that cleaning should make the data conform to the planned analysis. Cleaning should enforce documented definitions and resolve data-quality issues; it should not remove inconvenient observations merely to improve normality or statistical significance.
$med_m01_l04_s063$,150,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'mastery','mastery_check',btrim($med_m01_l04_s064t$
Mastery synthesis: build an auditable analysis dataset
$med_m01_l04_s064t$),$med_m01_l04_s064$
A learner has mastered this lesson when they can design a data dictionary, distinguish missingness from zero or not-applicable values, identify structural and clinical validation rules, investigate duplicates and outliers, preserve provenance, and implement reproducible transformations.

They should be able to explain why an unusual observation is not deleted until its origin is understood and why a narrow confidence interval cannot compensate for systematic measurement error or biased exclusions.
$med_m01_l04_s064$,160,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'orientation','orientation',btrim($med_m01_l05_s065t$
The estimand is the target of inference
$med_m01_l05_s065t$),$med_m01_l05_s065$
Before choosing a statistical method, define the quantity the study seeks to estimate.

![Clinical question to estimand map](/academic/medstat-ug-101/m01/clinical-question-to-estimand-map.svg)

An estimand links the scientific question to a mathematical target. It specifies *who*, *what treatment or exposure*, *what comparator*, *what outcome*, *when*, and *which population summary or contrast*.

Without an estimand, analysts can calculate many valid numbers from the same dataset while answering different questions. The most important methodological discipline is therefore to define the target before selecting the estimator.
$med_m01_l05_s065$,10,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'pico','application',btrim($med_m01_l05_s066t$
PICO and PECO as question structures
$med_m01_l05_s066t$),$med_m01_l05_s066$
Clinical questions are often structured with **PICO**: Population, Intervention, Comparator, Outcome. Observational questions may use **PECO**: Population, Exposure, Comparator, Outcome.

These structures are useful but incomplete for statistical analysis unless they also specify time and the numerical effect measure.

For example: “Among adults hospitalised with pneumonia (P), does early mobilisation (I) versus usual care (C) reduce 30-day length of stay and readmission (O)?” still contains two outcomes and potentially different estimands.
$med_m01_l05_s066$,20,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'population','theory',btrim($med_m01_l05_s067t$
Define the population component precisely
$med_m01_l05_s067t$),$med_m01_l05_s067$
The population component should state eligibility conditions relevant to the scientific target. Age range, disease definition, disease severity, treatment history, setting and calendar period can all matter.

Broad language such as “patients with diabetes” may hide major heterogeneity. An estimand for newly diagnosed adults in primary care is not automatically transportable to long-standing insulin-treated patients in specialist clinics.

The population definition determines what the final estimate is intended to summarise.
$med_m01_l05_s067$,30,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'intervention','theory',btrim($med_m01_l05_s068t$
Intervention or exposure must be operational
$med_m01_l05_s068t$),$med_m01_l05_s068$
“Treatment,” “smoking,” or “exercise” may be too vague for a statistical target.

Specify dose, duration, initiation rule, adherence strategy or exposure window when relevant. In observational work, distinguish current exposure, cumulative history and baseline status.

Ambiguity in exposure definition can create immortal-time bias, reverse causation or misclassification. A well-defined estimand begins with a well-defined intervention or exposure strategy.
$med_m01_l05_s068$,40,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'comparator','theory',btrim($med_m01_l05_s069t$
Comparators define the contrast
$med_m01_l05_s069t$),$med_m01_l05_s069$
An effect is inherently comparative. “Treatment effect” has no meaning without specifying *relative to what*.

Possible comparators include placebo, standard care, another active treatment, no exposure, lower exposure or a different policy strategy.

Changing the comparator changes the estimand. A drug can appear highly beneficial relative to no treatment but only modestly beneficial relative to an effective standard therapy.
$med_m01_l05_s069$,50,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'outcome','theory',btrim($med_m01_l05_s070t$
Outcome definition includes scale and measurement process
$med_m01_l05_s070t$),$med_m01_l05_s070$
An outcome should specify what is measured and how.

“Improvement” could mean a continuous symptom score change, a binary threshold of response, time to remission or patient-reported global improvement. These targets are not interchangeable.

Outcome definitions should include measurement instrument, assessor where relevant, handling of competing events and whether the outcome is continuous, binary, count or time-to-event. The chosen scale determines which effect measures are meaningful.
$med_m01_l05_s070$,60,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'time','theory',btrim($med_m01_l05_s071t$
Time horizon is part of the estimand
$med_m01_l05_s071t$),$med_m01_l05_s071$
Treatment effects can vary over time. A 7-day outcome, 30-day outcome and 5-year outcome answer different questions.

The estimand should therefore specify follow-up time or an analysis horizon. For repeated outcomes, one may target a specific time point, average trajectory, area under a curve or time-to-event quantity.

Without a time component, even a precisely measured outcome can remain scientifically ambiguous.
$med_m01_l05_s071$,70,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'effect-measure','theory',btrim($med_m01_l05_s072t$
Choose an effect measure that matches the outcome and question
$med_m01_l05_s072t$),$med_m01_l05_s072$
For continuous outcomes, a mean difference may be natural. For binary outcomes, possible measures include risk difference, risk ratio and odds ratio. For event rates, rate differences or rate ratios may be relevant. For survival outcomes, survival-probability differences or hazard ratios may be considered.

Different measures emphasise different aspects of the same data. Relative effects can look impressive when baseline risk is low; absolute effects often communicate clinical impact more directly.

Later modules will derive these measures formally. Here the key principle is that the estimand includes the effect scale.
$med_m01_l05_s072$,80,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'formal','theory',btrim($med_m01_l05_s073t$
Formalising a treatment-effect estimand
$med_m01_l05_s073t$),$med_m01_l05_s073$
For a continuous outcome, a simple target might be

$$
\Delta = E[Y^{(1)}]-E[Y^{(0)}],
$$

where $Y^{(1)}$ and $Y^{(0)}$ represent outcomes under two treatment strategies in the target population.

This notation makes the causal target explicit: compare outcomes under alternative interventions for the same conceptual population. A randomised trial can help identify such contrasts because treatment assignment is controlled.

The notation is introductory; later causal-inference courses would develop identification assumptions in greater depth.
$med_m01_l05_s073$,90,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'intercurrent','theory',btrim($med_m01_l05_s074t$
Intercurrent events change what treatment effect means
$med_m01_l05_s074t$),$med_m01_l05_s074$
After treatment begins, events such as discontinuation, rescue medication, treatment switching or death may affect how the outcome should be defined and interpreted.

For example, a trial of pain treatment must decide how to handle patients who switch to rescue medication before the scheduled pain assessment. Different strategies answer different questions: effect regardless of switching, effect had switching not occurred, or effect under a specified treatment policy.

Even at foundation level, analysts should recognise that “what happened after treatment” can be part of the estimand rather than an afterthought.
$med_m01_l05_s074$,100,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'descriptive-causal-predictive','application',btrim($med_m01_l05_s075t$
Descriptive, causal and predictive targets differ
$med_m01_l05_s075t$),$med_m01_l05_s075$
Consider hospital readmission.

A descriptive question asks: *What proportion of discharged patients are readmitted within 30 days?*

A predictive question asks: *Which patients are likely to be readmitted?*

A causal question asks: *Would a post-discharge intervention reduce 30-day readmission compared with usual care?*

The same outcome appears in all three questions, but the targets, assumptions and suitable evaluation criteria differ. Always state which problem is being solved.
$med_m01_l05_s075$,110,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'confounding','application',btrim($med_m01_l05_s076t$
Why the estimand clarifies confounding
$med_m01_l05_s076t$),$med_m01_l05_s076$
Confounding is relevant when an exposure-outcome association is used to estimate a causal contrast and common causes of exposure and outcome distort that comparison.

Once the target intervention contrast is explicit, one can ask which baseline variables must be controlled to make exposed and unexposed groups comparable for that causal question.

This prevents the common practice of adding covariates simply because they are statistically significant or available in the dataset. Adjustment should follow the estimand and causal reasoning.
$med_m01_l05_s076$,120,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'worked-hypertension','worked_example',btrim($med_m01_l05_s077t$
Worked example: from hypertension question to estimand
$med_m01_l05_s077t$),$med_m01_l05_s077$
Initial question: *Does Drug A lower blood pressure?*

A more precise target is:

> Among adults aged 40-70 with untreated stage-1 hypertension, what is the mean difference in clinic systolic blood pressure at 12 weeks under Drug A 10 mg daily versus standard first-line therapy?

This defines population, intervention, comparator, continuous outcome, time point and effect measure.

A corresponding estimand can be written

$$
\Delta_{12}=E[Y_{12}^{A}]-E[Y_{12}^{C}].
$$

Only after defining this target should we choose an estimator, variance formula and analysis model.
$med_m01_l05_s077$,130,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'analysis-plan','application',btrim($med_m01_l05_s078t$
Method selection follows the estimand and design
$med_m01_l05_s078t$),$med_m01_l05_s078$
Once the estimand is explicit, method selection becomes more disciplined.

A difference in independent group means suggests one family of estimators; paired changes suggest another; binary risk contrasts require different summaries; censored survival outcomes require methods that respect censoring.

Covariate adjustment, transformations and model choice should be justified by design, estimand, efficiency and assumptions—not by whichever procedure produces a preferred p-value.

The statistical method is a tool for estimating the target, not the definition of the target itself.
$med_m01_l05_s078$,140,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'misconception','misconception',btrim($med_m01_l05_s079t$
Question-to-estimand misconceptions
$med_m01_l05_s079t$),$med_m01_l05_s079$
Common errors include choosing a test before defining the outcome, using “association” and “effect” interchangeably, omitting the comparator, changing the primary outcome after inspecting results, reporting an odds ratio as though it were a risk ratio, and assuming adjustment automatically creates a causal effect.

Another mistake is to define the estimand only after seeing which analysis is easiest. The scientific target should be specified independently of the realised data wherever possible.
$med_m01_l05_s079$,150,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select l.id,'mastery','mastery_check',btrim($med_m01_l05_s080t$
M01 synthesis: from medical question to analysable target
$med_m01_l05_s080t$),$med_m01_l05_s080$
M01 mastery requires the learner to take a biomedical question and reconstruct the entire pre-analysis structure:

1. target/source/study populations;
2. observational and analysis units;
3. variable types, roles and units;
4. data-quality and missingness concerns;
5. study design and temporal ordering;
6. estimand with population, exposure/intervention, comparator, outcome, time and effect measure.

The learner should then propose an appropriate *class* of analysis while explaining why the method is downstream of the design and estimand.

This is the foundation on which every later calculation in MEDSTAT-UG-101 rests.
$med_m01_l05_s080$,160,'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05'
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type, title=excluded.title, body=excluded.body, sort_order=excluded.sort_order, lifecycle_status='draft', updated_at=now();

delete from public.academic_teaching_intelligence ti
using public.academic_lessons l, public.academic_course_modules m, public.academic_courses c
where ti.lesson_id=l.id
  and l.module_id=m.id
  and m.course_id=c.id
  and c.code='MEDSTAT-UG-101'
  and m.module_key='M01'
  and l.lesson_number between 1 and 5
  and ti.title like 'M01 · L0%';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_001t$
M01 · L01 · Teaching progression
$med_m01_ti_001t$),$med_m01_ti_001$
Start with a medical claim, identify variation and uncertainty, then separate description, estimation, prediction and causal interpretation before introducing any test.
$med_m01_ti_001$,'tutor_and_ai','undergraduate',3,'draft',10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_002t$
M01 · L01 · Explanation variants
$med_m01_ti_002t$),$med_m01_ti_002$
Use the evidence-loop visual, a trial example, a diagnostic example, and a paper-reading example so the learner sees the same inferential structure across settings.
$med_m01_ti_002$,'tutor_and_ai','undergraduate',3,'draft',20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'misconception',btrim($med_m01_ti_003t$
M01 · L01 · Misconception diagnostic
$med_m01_ti_003t$),$med_m01_ti_003$
Diagnose p-value-as-truth, big-sample-removes-bias, and regression-implies-causation misconceptions.
$med_m01_ti_003$,'tutor_and_ai','undergraduate',3,'draft',30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_004t$
M01 · L01 · Concept diagnostic
$med_m01_ti_004t$),$med_m01_ti_004$
Given a short abstract, ask the learner to identify design, population, estimand, estimate, uncertainty measure and the strongest claim justified.
$med_m01_ti_004$,'tutor_and_ai','undergraduate',3,'draft',40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'intervention_strategy',btrim($med_m01_ti_005t$
M01 · L01 · Intervention strategy
$med_m01_ti_005t$),$med_m01_ti_005$
If the learner jumps to a test name, require them to state population, outcome, comparator and effect measure first.
$med_m01_ti_005$,'tutor_and_ai','undergraduate',3,'draft',50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'socratic_sequence',btrim($med_m01_ti_006t$
M01 · L01 · Socratic sequence
$med_m01_ti_006t$),$med_m01_ti_006$
Ask: What is random here? What would change in another sample? Which part is design and which part is calculation? What medical decision would this number inform?
$med_m01_ti_006$,'tutor_and_ai','undergraduate',3,'draft',60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_007t$
M01 · L01 · Computation/data diagnostic
$med_m01_ti_007t$),$med_m01_ti_007$
Give a two-group summary and require effect size plus an uncertainty statement before any hypothesis-test language.
$med_m01_ti_007$,'tutor_and_ai','undergraduate',3,'draft',70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_008t$
M01 · L01 · Visual teaching protocol
$med_m01_ti_008t$),$med_m01_ti_008$
Use the evidence-loop diagram and have the learner point to where bias, random error and interpretation enter.
$med_m01_ti_008$,'tutor_and_ai','undergraduate',3,'draft',80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_009t$
M01 · L01 · Workshop protocol
$med_m01_ti_009t$),$med_m01_ti_009$
Run a paper deconstruction workshop: question -> design -> data -> estimand -> estimate -> uncertainty -> claim.
$med_m01_ti_009$,'tutor_and_ai','undergraduate',3,'draft',90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'mastery_criterion',btrim($med_m01_ti_010t$
M01 · L01 · Mastery criterion
$med_m01_ti_010t$),$med_m01_ti_010$
Mastery means the learner can critique a numerical medical claim without relying on a test-selection flowchart.
$med_m01_ti_010$,'tutor_and_ai','undergraduate',3,'draft',100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l01';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_011t$
M01 · L02 · Teaching progression
$med_m01_ti_011t$),$med_m01_ti_011$
Build outward from one row of data to patient, visit, cluster, source population and target population; only then discuss sample size.
$med_m01_ti_011$,'tutor_and_ai','undergraduate',3,'draft',10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_012t$
M01 · L02 · Explanation variants
$med_m01_ti_012t$),$med_m01_ti_012$
Use patient-visits, two-eye ophthalmology data, clustered hospitals and laboratory technical replicates as contrasting unit structures.
$med_m01_ti_012$,'tutor_and_ai','undergraduate',3,'draft',20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'misconception',btrim($med_m01_ti_013t$
M01 · L02 · Misconception diagnostic
$med_m01_ti_013t$),$med_m01_ti_013$
Diagnose rows-equal-independent-sample-size and technical-replicates-equal-biological-replicates errors.
$med_m01_ti_013$,'tutor_and_ai','undergraduate',3,'draft',30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_014t$
M01 · L02 · Concept diagnostic
$med_m01_ti_014t$),$med_m01_ti_014$
Ask the learner to identify target population, study population, observational unit, analysis unit, cluster and repeated-measure index in a cohort vignette.
$med_m01_ti_014$,'tutor_and_ai','undergraduate',3,'draft',40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'intervention_strategy',btrim($med_m01_ti_015t$
M01 · L02 · Intervention strategy
$med_m01_ti_015t$),$med_m01_ti_015$
When the learner reports n, require two numbers when appropriate: number of independent units and number of records/measurements.
$med_m01_ti_015$,'tutor_and_ai','undergraduate',3,'draft',50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'socratic_sequence',btrim($med_m01_ti_016t$
M01 · L02 · Socratic sequence
$med_m01_ti_016t$),$med_m01_ti_016$
Ask: What was sampled? What was measured? What can repeat within the same unit? Which observations share biology or environment?
$med_m01_ti_016$,'tutor_and_ai','undergraduate',3,'draft',60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_017t$
M01 · L02 · Computation/data diagnostic
$med_m01_ti_017t$),$med_m01_ti_017$
Give a long-format repeated-measures table and ask for participant count, record count and visits per participant.
$med_m01_ti_017$,'tutor_and_ai','undergraduate',3,'draft',70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_018t$
M01 · L02 · Visual teaching protocol
$med_m01_ti_018t$),$med_m01_ti_018$
Use the population-sample-unit hierarchy and ask the learner to redraw it for a cluster trial.
$med_m01_ti_018$,'tutor_and_ai','undergraduate',3,'draft',80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_019t$
M01 · L02 · Workshop protocol
$med_m01_ti_019t$),$med_m01_ti_019$
Convert a messy study description into a hierarchy diagram and then into a tidy long-format data plan.
$med_m01_ti_019$,'tutor_and_ai','undergraduate',3,'draft',90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'mastery_criterion',btrim($med_m01_ti_020t$
M01 · L02 · Mastery criterion
$med_m01_ti_020t$),$med_m01_ti_020$
Mastery means the learner can detect pseudoreplication before any model is fitted.
$med_m01_ti_020$,'tutor_and_ai','undergraduate',3,'draft',100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l02';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_021t$
M01 · L03 · Teaching progression
$med_m01_ti_021t$),$med_m01_ti_021$
Teach semantic variable type first, software storage type second, and method selection only after the variable role and scientific question are known.
$med_m01_ti_021$,'tutor_and_ai','undergraduate',4,'draft',10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_022t$
M01 · L03 · Explanation variants
$med_m01_ti_022t$),$med_m01_ti_022$
Classify the same numeric codes under different meanings to demonstrate why integer storage does not imply quantitative measurement.
$med_m01_ti_022$,'tutor_and_ai','undergraduate',4,'draft',20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'misconception',btrim($med_m01_ti_023t$
M01 · L03 · Misconception diagnostic
$med_m01_ti_023t$),$med_m01_ti_023$
Diagnose averaging category codes, treating ordinal spacing as exact, and ignoring censoring or bounded support.
$med_m01_ti_023$,'tutor_and_ai','undergraduate',4,'draft',30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_024t$
M01 · L03 · Concept diagnostic
$med_m01_ti_024t$),$med_m01_ti_024$
Present 12 biomedical variables and require type, scale, unit, suitable summary and one inappropriate analysis choice for each.
$med_m01_ti_024$,'tutor_and_ai','undergraduate',4,'draft',40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'intervention_strategy',btrim($med_m01_ti_025t$
M01 · L03 · Intervention strategy
$med_m01_ti_025t$),$med_m01_ti_025$
If uncertain, ask what values are possible, whether ordering exists, whether differences or ratios are meaningful, and whether censoring is possible.
$med_m01_ti_025$,'tutor_and_ai','undergraduate',4,'draft',50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'socratic_sequence',btrim($med_m01_ti_026t$
M01 · L03 · Socratic sequence
$med_m01_ti_026t$),$med_m01_ti_026$
Ask: What does zero mean? Is 20 twice 10 scientifically? Can values between recorded points exist? Does the variable contain an event indicator?
$med_m01_ti_026$,'tutor_and_ai','undergraduate',4,'draft',60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_027t$
M01 · L03 · Computation/data diagnostic
$med_m01_ti_027t$),$med_m01_ti_027$
Inspect dtypes in R/Python and identify where storage type conflicts with scientific meaning.
$med_m01_ti_027$,'tutor_and_ai','undergraduate',4,'draft',70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_028t$
M01 · L03 · Visual teaching protocol
$med_m01_ti_028t$),$med_m01_ti_028$
Use the health-data decision map and have the learner extend it with count and time-to-event branches.
$med_m01_ti_028$,'tutor_and_ai','undergraduate',4,'draft',80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_029t$
M01 · L03 · Workshop protocol
$med_m01_ti_029t$),$med_m01_ti_029$
Build a Table 1 variable dictionary with type, unit, role, summary and display choice.
$med_m01_ti_029$,'tutor_and_ai','undergraduate',4,'draft',90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'mastery_criterion',btrim($med_m01_ti_030t$
M01 · L03 · Mastery criterion
$med_m01_ti_030t$),$med_m01_ti_030$
Mastery means classification is justified from meaning and support rather than from how the column happens to be encoded.
$med_m01_ti_030$,'tutor_and_ai','undergraduate',4,'draft',100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l03';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_031t$
M01 · L04 · Teaching progression
$med_m01_ti_031t$),$med_m01_ti_031$
Move from documentation to validation, missingness, duplicates, outliers, measurement error, provenance and reproducible transformation.
$med_m01_ti_031$,'tutor_and_ai','undergraduate',4,'draft',10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_032t$
M01 · L04 · Explanation variants
$med_m01_ti_032t$),$med_m01_ti_032$
Use impossible values, plausible extremes, unit errors and repeated visits to show why one generic cleaning rule is unsafe.
$med_m01_ti_032$,'tutor_and_ai','undergraduate',4,'draft',20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'misconception',btrim($med_m01_ti_033t$
M01 · L04 · Misconception diagnostic
$med_m01_ti_033t$),$med_m01_ti_033$
Diagnose delete-all-outliers, missing-equals-zero, manual-spreadsheet-cleaning and complete-case-is-unbiased misconceptions.
$med_m01_ti_033$,'tutor_and_ai','undergraduate',4,'draft',30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_034t$
M01 · L04 · Concept diagnostic
$med_m01_ti_034t$),$med_m01_ti_034$
Provide a deliberately flawed clinical extract and ask the learner to design checks before proposing any corrections.
$med_m01_ti_034$,'tutor_and_ai','undergraduate',4,'draft',40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'intervention_strategy',btrim($med_m01_ti_035t$
M01 · L04 · Intervention strategy
$med_m01_ti_035t$),$med_m01_ti_035$
Require each flagged value to be classified as impossible, implausible, unusual-but-possible, or unresolved before action.
$med_m01_ti_035$,'tutor_and_ai','undergraduate',4,'draft',50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'socratic_sequence',btrim($med_m01_ti_036t$
M01 · L04 · Socratic sequence
$med_m01_ti_036t$),$med_m01_ti_036$
Ask: Could this value occur biologically? Could it be a unit problem? What source record would verify it? What analysis changes if we delete it?
$med_m01_ti_036$,'tutor_and_ai','undergraduate',4,'draft',60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_037t$
M01 · L04 · Computation/data diagnostic
$med_m01_ti_037t$),$med_m01_ti_037$
Write programmatic assertions for ranges, chronology, duplicate keys and missingness by site.
$med_m01_ti_037$,'tutor_and_ai','undergraduate',4,'draft',70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_038t$
M01 · L04 · Visual teaching protocol
$med_m01_ti_038t$),$med_m01_ti_038$
Use the data-quality pipeline and make the learner identify where provenance is lost by manual editing.
$med_m01_ti_038$,'tutor_and_ai','undergraduate',4,'draft',80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_039t$
M01 · L04 · Workshop protocol
$med_m01_ti_039t$),$med_m01_ti_039$
Create a cleaning log with issue, rule, evidence, action and sensitivity-analysis flag.
$med_m01_ti_039$,'tutor_and_ai','undergraduate',4,'draft',90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'mastery_criterion',btrim($med_m01_ti_040t$
M01 · L04 · Mastery criterion
$med_m01_ti_040t$),$med_m01_ti_040$
Mastery means producing an analysis-ready dataset without erasing the audit trail or confusing cleaning with model optimisation.
$med_m01_ti_040$,'tutor_and_ai','undergraduate',4,'draft',100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l04';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_041t$
M01 · L05 · Teaching progression
$med_m01_ti_041t$),$med_m01_ti_041$
Begin with the clinical question, expand PICO/PECO with time and effect measure, formalise the estimand, and only then discuss estimators and models.
$med_m01_ti_041$,'tutor_and_ai','undergraduate',4,'draft',10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_042t$
M01 · L05 · Explanation variants
$med_m01_ti_042t$),$med_m01_ti_042$
Use a continuous treatment outcome, binary risk outcome, diagnostic marker and observational exposure to show different estimand structures.
$med_m01_ti_042$,'tutor_and_ai','undergraduate',4,'draft',20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'misconception',btrim($med_m01_ti_043t$
M01 · L05 · Misconception diagnostic
$med_m01_ti_043t$),$med_m01_ti_043$
Diagnose test-first reasoning, missing comparators, association-as-causation and post-hoc outcome switching.
$med_m01_ti_043$,'tutor_and_ai','undergraduate',4,'draft',30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_044t$
M01 · L05 · Concept diagnostic
$med_m01_ti_044t$),$med_m01_ti_044$
Give a vague question such as does treatment work and require a complete estimand statement with population, treatment, comparator, outcome, time and effect measure.
$med_m01_ti_044$,'tutor_and_ai','undergraduate',4,'draft',40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'intervention_strategy',btrim($med_m01_ti_045t$
M01 · L05 · Intervention strategy
$med_m01_ti_045t$),$med_m01_ti_045$
If a method is named too early, ask which numerical population quantity that method is supposed to estimate.
$med_m01_ti_045$,'tutor_and_ai','undergraduate',4,'draft',50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'socratic_sequence',btrim($med_m01_ti_046t$
M01 · L05 · Socratic sequence
$med_m01_ti_046t$),$med_m01_ti_046$
Ask: For whom? Compared with what? What exactly is measured? When? On what scale? Under which treatment strategy?
$med_m01_ti_046$,'tutor_and_ai','undergraduate',4,'draft',60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'diagnostic_question',btrim($med_m01_ti_047t$
M01 · L05 · Computation/data diagnostic
$med_m01_ti_047t$),$med_m01_ti_047$
Translate an estimand into the columns and contrasts that an analysis dataset must contain; do not fit a model yet.
$med_m01_ti_047$,'tutor_and_ai','undergraduate',4,'draft',70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'explanation_variant',btrim($med_m01_ti_048t$
M01 · L05 · Visual teaching protocol
$med_m01_ti_048t$),$med_m01_ti_048$
Use the question-to-estimand map and ask the learner to locate where a vague research question remains underspecified.
$med_m01_ti_048$,'tutor_and_ai','undergraduate',4,'draft',80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'teaching_strategy',btrim($med_m01_ti_049t$
M01 · L05 · Workshop protocol
$med_m01_ti_049t$),$med_m01_ti_049$
Run an estimand clinic: rewrite five vague biomedical questions into precise analysis targets and defend the chosen effect scale.
$med_m01_ti_049$,'tutor_and_ai','undergraduate',4,'draft',90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select l.id,'mastery_criterion',btrim($med_m01_ti_050t$
M01 · L05 · Mastery criterion
$med_m01_ti_050t$),$med_m01_ti_050$
Mastery means the learner can reject an attractive statistical method when it estimates the wrong scientific target.
$med_m01_ti_050$,'tutor_and_ai','undergraduate',4,'draft',100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.slug='medstat-ug-101-l05';


-- MEDSTAT M01 TITLE NORMALIZATION
-- Dollar-quoted generated content intentionally uses readable line breaks.
-- Normalize stored title/body whitespace before release verification.

update public.academic_lesson_sections s
set
  title = btrim(s.title),
  body = btrim(s.body),
  updated_at = now()
from public.academic_lessons l
join public.academic_course_modules m
  on m.id = l.module_id
join public.academic_courses c
  on c.id = m.course_id
where s.lesson_id = l.id
  and c.code = 'MEDSTAT-UG-101'
  and m.module_key = 'M01'
  and l.lesson_number between 1 and 5;


update public.academic_teaching_intelligence ti
set
  title = btrim(ti.title),
  body = btrim(ti.body),
  updated_at = now()
from public.academic_lessons l
join public.academic_course_modules m
  on m.id = l.module_id
join public.academic_courses c
  on c.id = m.course_id
where ti.lesson_id = l.id
  and c.code = 'MEDSTAT-UG-101'
  and m.module_key = 'M01'
  and l.lesson_number between 1 and 5
  and btrim(ti.title) like 'M01 · L0%';


-- MEDSTAT M01 WHITESPACE NORMALIZATION V2
-- Generated dollar-quoted titles contain surrounding line breaks.
-- PostgreSQL btrim(text) removes spaces only, so explicitly trim
-- spaces, LF, CR and TAB before release verification.

update public.academic_lesson_sections s
set
  title = btrim(s.title, E' \n\r\t'),
  body = btrim(s.body, E' \n\r\t'),
  updated_at = now()
from public.academic_lessons l
join public.academic_course_modules m
  on m.id = l.module_id
join public.academic_courses c
  on c.id = m.course_id
where s.lesson_id = l.id
  and c.code = 'MEDSTAT-UG-101'
  and m.module_key = 'M01'
  and l.lesson_number between 1 and 5;


update public.academic_teaching_intelligence ti
set
  title = btrim(ti.title, E' \n\r\t'),
  body = btrim(ti.body, E' \n\r\t'),
  updated_at = now()
from public.academic_lessons l
join public.academic_course_modules m
  on m.id = l.module_id
join public.academic_courses c
  on c.id = m.course_id
where ti.lesson_id = l.id
  and c.code = 'MEDSTAT-UG-101'
  and m.module_key = 'M01'
  and l.lesson_number between 1 and 5
  and btrim(ti.title, E' \n\r\t') like 'M01 · L0%';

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
  where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5;
  if v_lessons <> 5 then raise exception 'MEDSTAT M01 expected 5 lessons, found %.',v_lessons; end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5;
  if v_sections <> 80 then raise exception 'MEDSTAT M01 expected 80 sections, found %.',v_sections; end if;

  select min(n),max(n) into v_min_sections,v_max_sections from (
    select l.id,count(s.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5
    group by l.id
  )x;
  if v_min_sections <> 16 or v_max_sections <> 16 then
    raise exception 'MEDSTAT M01 expected exactly 16 sections per lesson, found range %-%',v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5
    and ti.title like 'M01 · L0%';
  if v_ti <> 50 then raise exception 'MEDSTAT M01 expected 50 teaching-intelligence records, found %.',v_ti; end if;

  select min(n),max(n) into v_min_ti,v_max_ti from (
    select l.id,count(ti.id) n
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    join public.academic_courses c on c.id=m.course_id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id and ti.title like 'M01 · L0%'
    where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5
    group by l.id
  )x;
  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'MEDSTAT M01 expected exactly 10 teaching-intelligence records per lesson, found range %-%',v_min_ti,v_max_ti;
  end if;

  select count(*) into v_non_draft_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5 and s.lifecycle_status<>'draft';

  select count(*) into v_non_draft_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101' and m.module_key='M01' and l.lesson_number between 1 and 5 and ti.title like 'M01 · L0%' and ti.lifecycle_status<>'draft';

  if v_non_draft_sections<>0 or v_non_draft_ti<>0 then
    raise exception 'MEDSTAT M01 lifecycle gate failed: sections %, TI % outside draft.',v_non_draft_sections,v_non_draft_ti;
  end if;
end;
$verify$;

commit;
