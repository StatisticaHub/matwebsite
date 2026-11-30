-- MAT MEDSTAT-UG-101 M03 · Probability, Distributions & Sampling Uncertainty
-- 80 scholarly sections · 50 teaching-intelligence records · 6 visuals
begin;


do $identity$
declare v_count integer;
begin
  select count(*) into v_count
  from public.academic_lessons l
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M03'
    and l.lesson_number between 11 and 15;

  if v_count <> 5 then
    raise exception 'MEDSTAT M03 identity gate failed: expected lessons 11-15, found %.', v_count;
  end if;
end;
$identity$;


with lesson_updates(lesson_number,estimated_minutes,rigor_level,tutor_focus,student_focus) as (
  values
  (11,165,5,'Develop probability from events and axioms into conditional reasoning, independence and Bayes, always tying formulas to diagnosis, prognosis, screening and treatment decisions.','Use probability rules correctly in medical contexts, distinguish joint/marginal/conditional probabilities, apply Bayes'' theorem and recognise base-rate effects.'),
  (12,170,5,'Build random variables as mappings from outcomes to numbers, then develop PMF/PDF/CDF, expectation, variance and indicator methods in biomedical settings.','Move fluently between random variables, distributions, probabilities and moments, and understand how theoretical models abstract repeated biomedical measurements.'),
  (13,180,5,'Develop each distribution from a data-generating mechanism, derive key moments, compare assumptions and show when approximations are scientifically defensible.','Recognise and analyse Binomial, Poisson and Normal models, derive probabilities and moments, standardise Normal variables and choose models from mechanism rather than appearance.'),
  (14,180,5,'Separate population, sample, parameter, statistic and estimator; then derive sampling distributions and standard errors for means and proportions using repeated-sampling logic.','Understand why statistics vary from sample to sample, derive standard errors and distinguish population spread from estimator uncertainty.'),
  (15,185,5,'Use simulation to make asymptotic ideas visible, then state LLN and CLT carefully, emphasising what converges, how scaling works, and when finite-sample approximations can fail.','Explain LLN and CLT conceptually and mathematically, standardise sample means, understand approximation quality and use simulation to assess repeated-sampling behaviour.')
)
update public.academic_lessons l
set estimated_minutes=u.estimated_minutes,
    rigor_level=u.rigor_level,
    tutor_focus=u.tutor_focus,
    student_focus=u.student_focus,
    ai_teaching_note='Draft MAT medical-statistics teaching material. Use for AI teaching only after academic review and explicit AI Tutor delivery approval.',
    updated_at=now()
from lesson_updates u
join public.academic_course_modules m on m.module_key='M03'
join public.academic_courses c on c.id=m.course_id and c.code='MEDSTAT-UG-101'
where l.module_id=m.id
  and l.lesson_number=u.lesson_number;


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'orientation',
  'orientation',
  'Probability as a language for uncertainty',
  $m03_l11_s1_body$
Medical decisions are made under uncertainty: whether a patient has disease, whether an adverse event will occur, whether a treatment will help, or whether a test result is misleading.

Probability provides a coherent language for this uncertainty. It does not remove uncertainty; it quantifies it.

If \(A\) is an event, then

\[
0\le P(A)\le 1.
\]

A probability near 1 means the event is highly compatible with the assumed model and information, not that it is guaranteed.

![Probability relationships in medical reasoning](/academic/medstat-ug-101/m03/probability-event-map.svg)

This lesson develops events, axioms, addition and multiplication rules, conditional probability, independence and Bayes' theorem.
$m03_l11_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l11_s2_body$
Before formal probability, the learner should be comfortable with fractions, proportions and set language such as union and intersection.

Suppose 200 patients include 60 with hypertension, 50 with diabetes and 20 with both.

Ask for:

\[
P(H),\quad P(D),\quad P(H\cap D),\quad P(H\cup D).
\]

The diagnostic purpose is to reveal whether “and” and “or” are already being confused.
$m03_l11_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sample-space',
  'theory',
  'Sample spaces and events',
  $m03_l11_s3_body$
A **sample space** \(\Omega\) contains all possible outcomes under the model.

An event \(A\subseteq\Omega\) is a set of outcomes.

For a diagnostic test, one simple outcome description might combine true disease state and observed test result:

\[
\Omega=\{(D,+),(D,-),(\bar D,+),(\bar D,-)\}.
\]

The event “test positive” includes two outcomes:

\[
+\;=\{(D,+),(\bar D,+)\}.
\]

Thinking in events prevents formula memorisation from becoming detached from meaning.
$m03_l11_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'axioms',
  'theory',
  'Kolmogorov axioms and consequences',
  $m03_l11_s4_body$
Probability obeys three foundational rules:

\[
P(A)\ge0,
\]

\[
P(\Omega)=1,
\]

and for mutually exclusive events \(A_i\),

\[
P\left(\bigcup_i A_i\right)=\sum_iP(A_i).
\]

From these follow important identities such as

\[
P(A^c)=1-P(A)
\]

and

\[
P(\varnothing)=0.
\]

These are structural properties of probability measures, not empirical approximations.
$m03_l11_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'addition',
  'theory',
  'Addition rule and overlapping clinical events',
  $m03_l11_s5_body$
For any events \(A\) and \(B\),

\[
P(A\cup B)=P(A)+P(B)-P(A\cap B).
\]

The intersection must be subtracted once because it is counted twice.

If 30% of patients have hypertension, 25% diabetes, and 10% both,

\[
P(H\cup D)=0.30+0.25-0.10=0.45.
\]

Thus 45% have at least one of the two conditions.

The simplified formula \(P(A\cup B)=P(A)+P(B)\) is valid only when the events are mutually exclusive.
$m03_l11_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Conditional probability',
  $m03_l11_s6_body$
Conditional probability updates the reference population.

For \(P(B)>0\),

\[
P(A\mid B)=\frac{P(A\cap B)}{P(B)}.
\]

This says: among outcomes where \(B\) occurred, what fraction also satisfy \(A\)?

If 20 of 50 patients with diabetes also have hypertension,

\[
P(H\mid D)=\frac{20}{50}=0.40.
\]

The denominator is no longer the full cohort. Conditional probability is therefore a formal version of denominator discipline.
$m03_l11_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'multiplication',
  'theory',
  'Multiplication rule',
  $m03_l11_s7_body$
Rearranging the conditional-probability definition gives

\[
P(A\cap B)=P(A\mid B)P(B).
\]

Equivalently,

\[
P(A\cap B)=P(B\mid A)P(A).
\]

For a sequence of events,

\[
P(A_1\cap A_2\cap\cdots\cap A_k)
=
P(A_1)
P(A_2\mid A_1)
P(A_3\mid A_1,A_2)\cdots.
\]

This chain rule underlies probability trees, longitudinal event modelling and likelihood construction.
$m03_l11_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Independence is a probability statement',
  $m03_l11_s8_body$
Events \(A\) and \(B\) are independent when

\[
P(A\cap B)=P(A)P(B).
\]

Equivalently, when probabilities are nonzero,

\[
P(A\mid B)=P(A).
\]

Independence means learning that \(B\) occurred does not change the probability of \(A\) under the model.

Mutual exclusivity is very different. Two nontrivial mutually exclusive events cannot be independent because one occurring makes the other impossible.
$m03_l11_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'total-probability',
  'theory',
  'Law of total probability',
  $m03_l11_s9_body$
Suppose \(B_1,\ldots,B_k\) partition the sample space. Then

\[
P(A)=\sum_{j=1}^kP(A\mid B_j)P(B_j).
\]

For disease status \(D\) and \(\bar D\),

\[
P(+)
=
P(+\mid D)P(D)
+
P(+\mid\bar D)P(\bar D).
\]

This identity provides the denominator needed for Bayes' theorem and shows why test-positive probability depends on disease prevalence.
$m03_l11_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bayes',
  'theory',
  'Bayes'' theorem',
  $m03_l11_s10_body$
Bayes' theorem reverses conditioning:

\[
P(D\mid +)
=
\frac{P(+\mid D)P(D)}
{P(+)}.
\]

Using total probability,

\[
P(D\mid +)
=
\frac{P(+\mid D)P(D)}
{P(+\mid D)P(D)+P(+\mid\bar D)P(\bar D)}.
\]

![Bayes diagnostic-test flow](/academic/medstat-ug-101/m03/bayes-diagnostic-tree.svg)

The prior probability \(P(D)\) matters. A highly sensitive and specific test can still generate many false positives when disease is rare.
$m03_l11_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked screening example: base-rate effect',
  $m03_l11_s11_body$
Suppose disease prevalence is 1%,

\[
P(D)=0.01,
\]

sensitivity is 95%,

\[
P(+\mid D)=0.95,
\]

and specificity is 90%, so

\[
P(+\mid\bar D)=0.10.
\]

Then

\[
P(+)=0.95(0.01)+0.10(0.99)=0.1085.
\]

Therefore

\[
P(D\mid +)=\frac{0.0095}{0.1085}\approx0.0876.
\]

Only about 8.8% of positive tests correspond to disease under these assumptions. The low prevalence dominates the posterior probability.
$m03_l11_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'trees',
  'application',
  'Probability trees and 2×2 tables',
  $m03_l11_s12_body$
Bayes calculations can be represented with either a probability tree or a 2×2 table.

For 10,000 people in the screening example:

- 100 have disease;
- 95 of them test positive;
- 9,900 do not have disease;
- 990 of them test positive.

So there are \(95+990=1085\) positive tests, and

\[
\frac{95}{1085}\approx0.0876.
\]

Natural frequencies often make Bayesian updating easier to understand than abstract percentages.
$m03_l11_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'risk-odds',
  'application',
  'Probability, risk and odds',
  $m03_l11_s13_body$
For an event probability \(p\), the odds are

\[
\text{odds}=\frac{p}{1-p}.
\]

Conversely,

\[
p=\frac{\text{odds}}{1+\text{odds}}.
\]

If risk is 0.20, odds are \(0.20/0.80=0.25\).

Probability and odds are not interchangeable. Later, logistic regression models log-odds rather than probability directly, so this distinction becomes essential.
$m03_l11_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python probability calculations',
  $m03_l11_s14_body$
### R

```r
prev <- 0.01
sens <- 0.95
spec <- 0.90

p_pos <- sens*prev + (1-spec)*(1-prev)
ppv <- sens*prev / p_pos
```

### Python

```python
prev = 0.01
sens = 0.95
spec = 0.90

p_pos = sens*prev + (1-spec)*(1-prev)
ppv = sens*prev / p_pos
```

Code should confirm reasoning, not replace it. Write the conditioning statement before writing the formula.
$m03_l11_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Common probability misconceptions',
  $m03_l11_s15_body$
Frequent errors include:

- treating \(P(A\mid B)\) as \(P(B\mid A)\);
- adding probabilities for overlapping events without subtracting the intersection;
- confusing mutual exclusivity with independence;
- ignoring prevalence in diagnostic-test interpretation;
- interpreting probability as certainty for an individual;
- using percentages without identifying the denominator.

The cure for most probability errors is to state the conditioning population explicitly.
$m03_l11_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l11_s16_body$
A learner has mastered this lesson when they can:

1. translate a medical scenario into events;
2. use addition and multiplication rules;
3. distinguish independence from mutual exclusivity;
4. derive a conditional probability from a joint probability;
5. apply total probability and Bayes;
6. solve a diagnostic-test problem by both formula and natural frequencies;
7. explain why prevalence affects positive predictive value.

The goal is structural reasoning, not formula recall.
$m03_l11_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'From events to numerical outcomes',
  $m03_l12_s1_body$
A random variable converts uncertain outcomes into numerical values.

Formally,

\[
X:\Omega\to\mathbb R.
\]

For example, \(X\) might be the number of adverse events in 30 days, a blood-pressure measurement, or time to hospital discharge.

![Random variable as a mapping](/academic/medstat-ug-101/m03/random-variable-map.svg)

The random variable is not “random” because its realised value changes after observation; it is random because before observation its value is uncertain under the probability model.
$m03_l12_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l12_s2_body$
The learner should distinguish an event from a numerical variable.

If \(X\) is the number of rehospitalisations in 12 months, then

\[
\{X\ge2\}
\]

is an event.

Ask the learner to explain the difference between \(X\), the event \(\{X\ge2\}\), and the probability \(P(X\ge2)\).

This distinction is fundamental for later modelling.
$m03_l12_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'discrete',
  'theory',
  'Discrete random variables and PMFs',
  $m03_l12_s3_body$
A discrete random variable takes values in a finite or countable set.

Its probability mass function is

\[
p_X(x)=P(X=x),
\]

with

\[
p_X(x)\ge0
\]

and

\[
\sum_xp_X(x)=1.
\]

For adverse-event counts, possible values might be \(0,1,2,\ldots\).

PMF heights are probabilities themselves, unlike continuous density heights.
$m03_l12_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Continuous random variables and densities',
  $m03_l12_s4_body$
A continuous random variable is described by a probability density function \(f_X(x)\) satisfying

\[
f_X(x)\ge0
\]

and

\[
\int_{-\infty}^{\infty}f_X(x)\,dx=1.
\]

Probabilities are areas:

\[
P(a<X<b)=\int_a^bf_X(x)\,dx.
\]

For continuous variables,

\[
P(X=x)=0.
\]

A density value is not itself a probability.
$m03_l12_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'CDF as a unifying representation',
  $m03_l12_s5_body$
For any random variable,

\[
F_X(x)=P(X\le x)
\]

defines the cumulative distribution function.

The CDF is nondecreasing, right-continuous and satisfies

\[
\lim_{x\to-\infty}F_X(x)=0,
\qquad
\lim_{x\to\infty}F_X(x)=1.
\]

For continuous differentiable distributions,

\[
f_X(x)=F_X'(x).
\]

The CDF therefore unifies discrete, continuous and mixed distributions.
$m03_l12_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'expectation',
  'theory',
  'Expectation as probability-weighted average',
  $m03_l12_s6_body$
For a discrete variable,

\[
E[X]=\sum_xx\,p_X(x).
\]

For a continuous variable,

\[
E[X]=\int_{-\infty}^{\infty}x f_X(x)\,dx.
\]

Expectation is a property of the distribution, not necessarily a value that can actually occur.

It is best interpreted as a long-run probability-weighted centre under repeated draws from the model.
$m03_l12_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'lotus',
  'theory',
  'Expectation of functions: LOTUS',
  $m03_l12_s7_body$
For a function \(g\),

\[
E[g(X)]
=
\sum_x g(x)p_X(x)
\]

in the discrete case, or

\[
E[g(X)]
=
\int g(x)f_X(x)\,dx
\]

in the continuous case.

This is often called the law of the unconscious statistician.

It allows moments, costs, utilities and transformed outcomes to be computed without first deriving the full distribution of \(g(X)\).
$m03_l12_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Variance and moment identity',
  $m03_l12_s8_body$
Population variance is

\[
\operatorname{Var}(X)
=
E[(X-\mu)^2],
\qquad
\mu=E[X].
\]

Expanding,

\[
E[(X-\mu)^2]
=
E[X^2-2\mu X+\mu^2].
\]

By linearity of expectation,

\[
\operatorname{Var}(X)
=
E[X^2]-\mu^2.
\]

Thus

\[
\boxed{\operatorname{Var}(X)=E[X^2]-E[X]^2}.
\]

This identity is central throughout probability and statistics.
$m03_l12_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'linearity',
  'theory',
  'Linearity of expectation',
  $m03_l12_s9_body$
For constants \(a,b\),

\[
E[aX+b]=aE[X]+b.
\]

More generally,

\[
E\left[\sum_iX_i\right]
=
\sum_iE[X_i],
\]

whether or not the variables are independent.

This is surprisingly powerful. Independence is required for many variance simplifications, but not for linearity of expectation.
$m03_l12_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'indicators',
  'theory',
  'Indicator variables',
  $m03_l12_s10_body$
For an event \(A\), define

\[
I_A=
\begin{cases}
1,&A\text{ occurs},\\
0,&A\text{ does not occur}.
\end{cases}
\]

Then

\[
E[I_A]=P(A).
\]

If \(X=\sum_{i=1}^n I_i\) counts how many participants experience an event,

\[
E[X]=\sum_{i=1}^nP(I_i=1).
\]

Indicator methods turn counting problems into expectation problems and later simplify derivations of Binomial models.
$m03_l12_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked biomedical random-variable example',
  $m03_l12_s11_body$
Suppose the number \(X\) of treatment-related symptoms has PMF

\[
P(X=0)=0.50,\quad
P(X=1)=0.30,\quad
P(X=2)=0.15,\quad
P(X=3)=0.05.
\]

Then

\[
E[X]
=
0(0.50)+1(0.30)+2(0.15)+3(0.05)
=
0.75.
\]

Also,

\[
E[X^2]
=
0+0.30+0.60+0.45
=
1.35.
\]

Therefore

\[
\operatorname{Var}(X)=1.35-0.75^2=0.7875.
\]
$m03_l12_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'empirical',
  'application',
  'Empirical versus theoretical distributions',
  $m03_l12_s12_body$
A theoretical distribution describes a probability model.

An empirical distribution describes observed data.

If 100 patients produce counts of 0,1,2,3 adverse events, their relative frequencies estimate the PMF but are not identical to the theoretical probabilities.

As sample size increases, empirical frequencies often stabilise around underlying probabilities under suitable repeated-sampling assumptions.

This distinction prepares the learner for the law of large numbers.
$m03_l12_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'model-choice',
  'application',
  'Choosing a probability model',
  $m03_l12_s13_body$
A probability model should respect:

- support;
- measurement scale;
- scientific mechanism;
- dependence structure;
- heterogeneity;
- time scale.

Counts may suggest Binomial or Poisson structures; positive continuous times may suggest exponential, Gamma or Weibull families; approximately symmetric continuous measurements may be modelled with Normal distributions.

Model choice should begin with mechanism and support, not visual curve matching alone.
$m03_l12_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Simulation as a probability laboratory',
  $m03_l12_s14_body$
Simulation generates artificial observations from an assumed model.

### R

```r
x <- rbinom(100000, size=10, prob=0.2)
mean(x)
var(x)
```

### Python

```python
import numpy as np
rng = np.random.default_rng(12)
x = rng.binomial(10, 0.2, 100000)
x.mean(), x.var()
```

Simulation helps verify theoretical moments and build intuition about repeated sampling.
$m03_l12_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Random-variable misconceptions',
  $m03_l12_s15_body$
Common errors include:

- treating a PDF value as a probability;
- confusing a variable with an event involving that variable;
- assuming expectation must be an attainable value;
- believing linearity of expectation requires independence;
- confusing empirical frequencies with exact model probabilities;
- ignoring support when proposing a distribution.

The model should encode the type of quantity being measured.
$m03_l12_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l12_s16_body$
The learner should be able to:

1. define a random variable from a medical process;
2. identify discrete versus continuous support;
3. use PMF, PDF and CDF correctly;
4. compute expectation and variance;
5. derive \(\operatorname{Var}(X)=E[X^2]-E[X]^2\);
6. use indicator variables;
7. distinguish empirical and theoretical distributions;
8. verify moments using simulation.

Mastery means moving between mathematical representation and biomedical interpretation.
$m03_l12_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Three foundational biomedical models',
  $m03_l13_s1_body$
The Binomial, Poisson and Normal distributions recur throughout medical statistics because they represent three different structural situations:

- Binomial: number of successes in a fixed number of Bernoulli trials;
- Poisson: number of events in an exposure interval under a constant-rate idealisation;
- Normal: continuous symmetric variation around a mean.

![Model-selection map](/academic/medstat-ug-101/m03/binomial-poisson-normal-map.svg)

The distributions are not interchangeable curve shapes. Each encodes assumptions about how data arise.
$m03_l13_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l13_s2_body$
Ask the learner to classify:

1. number of infections among 50 patients;
2. number of emergency arrivals per hour;
3. adult systolic BP under an approximately symmetric model.

Then ask what the support is for each variable.

A proposed model that assigns impossible values to the outcome should immediately trigger scrutiny.
$m03_l13_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bernoulli',
  'theory',
  'Bernoulli building block',
  $m03_l13_s3_body$
A Bernoulli variable \(X\) takes values 0 and 1:

\[
P(X=1)=p,\qquad P(X=0)=1-p.
\]

Then

\[
E[X]=p
\]

and

\[
\operatorname{Var}(X)=p(1-p).
\]

Indicators are Bernoulli variables, so Bernoulli models provide the bridge between events and Binomial counts.
$m03_l13_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'binomial',
  'theory',
  'Binomial distribution from repeated Bernoulli trials',
  $m03_l13_s4_body$
If \(X\) counts successes in \(n\) independent Bernoulli trials with common success probability \(p\),

\[
X\sim\operatorname{Bin}(n,p).
\]

For \(x=0,\ldots,n\),

\[
P(X=x)
=
\binom{n}{x}p^x(1-p)^{n-x}.
\]

The combination term

\[
\binom{n}{x}
\]

counts the number of sequences containing exactly \(x\) successes.
$m03_l13_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'binomial-moments',
  'theory',
  'Deriving Binomial mean and variance',
  $m03_l13_s5_body$
Write

\[
X=\sum_{i=1}^nI_i,
\]

where \(I_i\sim\text{Bernoulli}(p)\).

Then

\[
E[X]
=
\sum_iE[I_i]
=
np.
\]

Under independence,

\[
\operatorname{Var}(X)
=
\sum_i\operatorname{Var}(I_i)
=
np(1-p).
\]

Thus the familiar Binomial moments emerge directly from indicator variables.
$m03_l13_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'poisson',
  'theory',
  'Poisson distribution for event counts',
  $m03_l13_s6_body$
A Poisson random variable with mean parameter \(\lambda>0\) has PMF

\[
P(X=x)
=
e^{-\lambda}\frac{\lambda^x}{x!},
\qquad
x=0,1,2,\ldots.
\]

Its mean and variance are both

\[
E[X]=\lambda,
\qquad
\operatorname{Var}(X)=\lambda.
\]

In applications, \(\lambda\) often represents a rate multiplied by exposure time or person-time.
$m03_l13_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'poisson-process',
  'theory',
  'Rate × exposure interpretation',
  $m03_l13_s7_body$
If events occur at rate \(r\) per unit exposure and total exposure is \(t\), then a simple Poisson model uses

\[
\lambda=rt.
\]

For a hospital with an average of 2 emergency arrivals per hour over 3 hours,

\[
\lambda=6.
\]

This interpretation is essential because Poisson counts without exposure information can be misleading when observation times differ.
$m03_l13_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'normal',
  'theory',
  'Normal distribution',
  $m03_l13_s8_body$
A Normal random variable satisfies

\[
X\sim N(\mu,\sigma^2)
\]

with density

\[
f(x)
=
\frac{1}{\sigma\sqrt{2\pi}}
\exp\left[
-\frac{(x-\mu)^2}{2\sigma^2}
\right].
\]

The parameter \(\mu\) controls location and \(\sigma\) controls spread.

The Normal distribution has support on the entire real line, so it is not appropriate for every positive or bounded biomedical quantity.
$m03_l13_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'standardisation',
  'theory',
  'Standardisation and z-scores',
  $m03_l13_s9_body$
If

\[
X\sim N(\mu,\sigma^2),
\]

then

\[
Z=\frac{X-\mu}{\sigma}
\sim N(0,1).
\]

A z-score measures location in standard-deviation units.

For \(\mu=120\) and \(\sigma=15\),

\[
X=150
\]

corresponds to

\[
z=\frac{150-120}{15}=2.
\]

A z-score is a coordinate, not a probability.
$m03_l13_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-binomial',
  'worked_example',
  'Worked Binomial example: treatment response',
  $m03_l13_s10_body$
Suppose 20 independently treated patients each have response probability \(p=0.60\).

Then

\[
X\sim\operatorname{Bin}(20,0.60).
\]

The expected number responding is

\[
E[X]=20(0.60)=12,
\]

and variance is

\[
20(0.60)(0.40)=4.8.
\]

The probability exactly 15 respond is

\[
P(X=15)
=
\binom{20}{15}(0.6)^{15}(0.4)^5.
\]
$m03_l13_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'worked-poisson',
  'worked_example',
  'Worked Poisson example: rare events',
  $m03_l13_s11_body$
Suppose adverse-event reports occur at a rate of 0.4 per 100 person-months. For 500 person-months,

\[
\lambda=0.4\times5=2.
\]

Under a Poisson model,

\[
P(X=0)=e^{-2}\approx0.1353.
\]

The probability of at least one report is

\[
1-e^{-2}\approx0.8647.
\]

The exposure scale must be converted consistently before calculation.
$m03_l13_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'approximations',
  'theory',
  'Connections and approximations',
  $m03_l13_s12_body$
For large \(n\) and small \(p\) with \(np\approx\lambda\), a Binomial distribution can be approximated by a Poisson distribution.

For sufficiently large Binomial counts away from extreme probabilities, a Normal approximation can also be useful:

\[
X\approx N(np,np(1-p)).
\]

Because Binomial data are discrete and Normal data continuous, continuity correction can improve approximate probability calculations.

Approximations should be justified, not automatic.
$m03_l13_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'model-diagnostics',
  'application',
  'When these models fail',
  $m03_l13_s13_body$
Binomial assumptions may fail if success probabilities differ across individuals or outcomes are dependent.

Poisson assumptions may fail under overdispersion, underdispersion, clustering or time-varying rates.

Normal models may fail for strongly skewed, bounded, zero-inflated or heavy-tailed variables.

A distribution should be challenged by both data and mechanism.
$m03_l13_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'R and Python distribution calculations',
  $m03_l13_s14_body$
### R

```r
dbinom(15, 20, .60)
pbinom(15, 20, .60)

dpois(0, lambda=2)
ppois(3, lambda=2)

pnorm(150, mean=120, sd=15)
qnorm(.975)
```

### Python

```python
from scipy.stats import binom, poisson, norm

binom.pmf(15, 20, .60)
poisson.pmf(0, 2)
norm.cdf(150, loc=120, scale=15)
```
$m03_l13_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Distribution-model misconceptions',
  $m03_l13_s15_body$
Common errors include:

- using Binomial when \(n\) is not fixed or trials are dependent;
- confusing Poisson rate with expected count without accounting for exposure;
- assuming Poisson variance must match observed variance exactly;
- standardising by variance instead of SD;
- treating every bell-shaped histogram as Normal;
- using an approximation without checking whether parameters support it.

Mechanism comes before formula.
$m03_l13_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l13_s16_body$
The learner should:

1. derive Binomial PMF logic;
2. derive Binomial mean/variance using indicators;
3. interpret Poisson \(\lambda\) as rate × exposure;
4. standardise Normal observations;
5. calculate probabilities and quantiles;
6. identify assumptions that make each model plausible;
7. explain Binomial–Poisson and Binomial–Normal approximations;
8. verify results computationally.

Mastery means choosing the family for a reason.
$m03_l13_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'A statistic is itself a random variable',
  $m03_l14_s1_body$
Before data are collected, a sample statistic such as \(\bar X\) is random because it depends on the random sample.

Its probability distribution across hypothetical repeated samples is called the **sampling distribution**.

![Sampling distribution and standard-error shrinkage](/academic/medstat-ug-101/m03/sampling-distribution-shrinkage.svg)

This idea is the bridge from descriptive statistics to statistical inference.
$m03_l14_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l14_s2_body$
The learner should distinguish:

- population;
- sample;
- parameter;
- statistic.

If the population mean is \(\mu\) and a sample of \(n\) individuals yields \(\bar x\), then \(\mu\) is fixed but unknown, whereas \(\bar X\) varies across hypothetical samples.

Ask the learner why two random samples from the same population need not have identical means.
$m03_l14_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'estimators',
  'theory',
  'Estimator versus estimate',
  $m03_l14_s3_body$
An **estimator** is a rule applied to random data.

For example,

\[
\bar X=\frac{1}{n}\sum_{i=1}^nX_i
\]

is an estimator of \(\mu\).

After data are observed, the realised value

\[
\bar x
\]

is an estimate.

This notation matters because sampling distributions describe estimators before observation.
$m03_l14_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sampling-distribution',
  'theory',
  'Definition of a sampling distribution',
  $m03_l14_s4_body$
Imagine repeatedly drawing samples of size \(n\) from the same population and recalculating a statistic \(T\).

The distribution of those values of \(T\) is the sampling distribution.

It is a theoretical repeated-sampling construct. We usually observe only one actual sample, but probability theory tells us how the estimator would behave under repetition.

Inferential procedures rely on this hypothetical repetition.
$m03_l14_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mean-expectation',
  'theory',
  'Mean of the sample mean',
  $m03_l14_s5_body$
For independent identically distributed observations with mean \(\mu\),

\[
\bar X=\frac{1}{n}\sum_{i=1}^nX_i.
\]

By linearity,

\[
E[\bar X]
=
\frac1n\sum_{i=1}^nE[X_i]
=
\frac1n(n\mu)
=
\mu.
\]

Thus the sample mean is unbiased for the population mean under this sampling model.
$m03_l14_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'mean-variance',
  'theory',
  'Variance of the sample mean',
  $m03_l14_s6_body$
If \(X_1,\ldots,X_n\) are independent with variance \(\sigma^2\),

\[
\operatorname{Var}(\bar X)
=
\operatorname{Var}\left(
\frac1n\sum_iX_i
\right).
\]

Using independence,

\[
\operatorname{Var}(\bar X)
=
\frac{1}{n^2}
\sum_i\sigma^2
=
\frac{\sigma^2}{n}.
\]

Therefore

\[
SD(\bar X)=\frac{\sigma}{\sqrt n}.
\]

This is the population standard error of the sample mean.
$m03_l14_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'standard-error',
  'theory',
  'What a standard error measures',
  $m03_l14_s7_body$
A standard error is the standard deviation of an estimator's sampling distribution.

For the sample mean,

\[
SE(\bar X)=\frac{\sigma}{\sqrt n}.
\]

When \(\sigma\) is unknown, it is commonly estimated by

\[
\widehat{SE}(\bar X)=\frac{s}{\sqrt n}.
\]

Standard deviation describes variability among individuals. Standard error describes variability of an estimator across hypothetical samples.
$m03_l14_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sqrt-n',
  'theory',
  'The square-root law',
  $m03_l14_s8_body$
Because

\[
SE(\bar X)\propto \frac1{\sqrt n},
\]

quadrupling sample size halves the standard error.

Doubling sample size reduces SE by a factor

\[
\frac1{\sqrt2}\approx0.707.
\]

Precision therefore improves with sample size, but with diminishing returns.

This square-root law is central to sample-size planning.
$m03_l14_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'proportion',
  'theory',
  'Sampling distribution of a sample proportion',
  $m03_l14_s9_body$
Let

\[
X\sim\operatorname{Bin}(n,p)
\]

and define

\[
\hat p=\frac{X}{n}.
\]

Then

\[
E[\hat p]
=
\frac{E[X]}n
=
p.
\]

Also,

\[
\operatorname{Var}(\hat p)
=
\frac{np(1-p)}{n^2}
=
\frac{p(1-p)}n.
\]

Hence

\[
SE(\hat p)
=
\sqrt{\frac{p(1-p)}n}.
\]
$m03_l14_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked example: mean systolic blood pressure',
  $m03_l14_s10_body$
Suppose systolic BP has population SD \(\sigma=15\) mmHg.

For samples of \(n=25\),

\[
SE(\bar X)
=
\frac{15}{\sqrt{25}}
=
3.
\]

For \(n=100\),

\[
SE(\bar X)=1.5.
\]

The individual-level SD remains 15 mmHg in both cases. What changes is uncertainty in the sample mean.
$m03_l14_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'repeated-sampling',
  'application',
  'Simulation of repeated samples',
  $m03_l14_s11_body$
### R

```r
set.seed(14)
means <- replicate(
  10000,
  mean(rnorm(25, mean=120, sd=15))
)
sd(means)
```

The simulated SD of sample means should be close to

\[
15/\sqrt{25}=3.
\]

### Python

```python
import numpy as np
rng = np.random.default_rng(14)
x = rng.normal(120, 15, size=(10000,25))
x.mean(axis=1).std(ddof=1)
```
$m03_l14_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'bias-precision',
  'theory',
  'Bias and precision are different properties',
  $m03_l14_s12_body$
Bias concerns the centre of a sampling distribution:

\[
\operatorname{Bias}(\hat\theta)
=
E[\hat\theta]-\theta.
\]

Precision concerns its spread.

An estimator can be unbiased but imprecise, or biased but highly precise.

Mean squared error combines both:

\[
MSE(\hat\theta)
=
\operatorname{Var}(\hat\theta)
+
\operatorname{Bias}(\hat\theta)^2.
\]

This decomposition is developed further in the estimation module.
$m03_l14_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'Why independence matters',
  $m03_l14_s13_body$
The variance derivation

\[
\operatorname{Var}(\bar X)=\sigma^2/n
\]

assumes independent observations.

If measurements are clustered within hospitals, families or individuals, covariance terms enter:

\[
\operatorname{Var}\left(\sum_iX_i\right)
=
\sum_i\operatorname{Var}(X_i)
+
2\sum_{i<j}\operatorname{Cov}(X_i,X_j).
\]

Ignoring positive dependence usually makes uncertainty look too small.
$m03_l14_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading SD and SE in medical papers',
  $m03_l14_s14_body$
A paper may report “120 ± 2 mmHg” without saying whether 2 is SD or SE.

Those convey very different information.

If 2 is SD, individuals are tightly clustered. If 2 is SE, individual variability may be much larger.

Error bars should therefore always be defined. A reader should never have to infer whether they represent SD, SE or a confidence interval.
$m03_l14_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Sampling-distribution misconceptions',
  $m03_l14_s15_body$
Common errors include:

- confusing the distribution of observations with the distribution of a statistic;
- saying a parameter changes from sample to sample;
- interpreting SE as individual-level variability;
- believing \(n\) rather than \(\sqrt n\) controls precision;
- using \(\sigma/\sqrt n\) without considering dependence;
- treating one realised sample mean as the whole sampling distribution.

Repeated-sampling thinking is the conceptual core of inference.
$m03_l14_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l14_s16_body$
The learner should:

1. distinguish estimator and estimate;
2. define a sampling distribution;
3. derive \(E[\bar X]=\mu\);
4. derive \(\operatorname{Var}(\bar X)=\sigma^2/n\);
5. derive the standard error of \(\hat p\);
6. explain SD versus SE;
7. demonstrate square-root sample-size scaling;
8. explain how dependence changes the variance calculation;
9. verify standard errors by simulation.

Mastery means being able to reason in repeated samples.
$m03_l14_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Why large samples behave predictably',
  $m03_l15_s1_body$
Two foundational results explain much of classical statistical practice.

The **law of large numbers (LLN)** explains why sample averages stabilise around population expectations.

The **central limit theorem (CLT)** explains why properly standardised sums and means often become approximately Normal.

![LLN and CLT convergence](/academic/medstat-ug-101/m03/clt-convergence.svg)

These are different theorems answering different questions.
$m03_l15_s1_body$,
  10,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  $m03_l15_s2_body$
The learner should understand expectation, variance, sample means and standard errors.

Ask:

1. If sample size grows, what happens to \(SE(\bar X)\)?
2. Does the raw population distribution itself become Normal?
3. Does the sample mean become exactly equal to \(\mu\) at finite \(n\)?

These questions expose common asymptotic misunderstandings before formal statements.
$m03_l15_s2_body$,
  20,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'lln',
  'theory',
  'Law of large numbers',
  $m03_l15_s3_body$
For independent identically distributed observations with finite mean \(\mu\), a law of large numbers states, under appropriate conditions,

\[
\bar X_n
\to
\mu
\]

in a specified mode of convergence as \(n\to\infty\).

The practical message is that long-run averages stabilise near the population expectation.

The LLN is about **concentration around the target**, not about Normal shape.
$m03_l15_s3_body$,
  30,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'weak-lln',
  'theory',
  'Weak-law interpretation',
  $m03_l15_s4_body$
A weak law can be expressed as

\[
P(|\bar X_n-\mu|>\varepsilon)\to0
\]

for every \(\varepsilon>0\).

This says that as \(n\) grows, the probability that the sample mean differs from \(\mu\) by more than any fixed tolerance becomes small.

It does not say that every finite sample mean must be close to \(\mu\), nor that convergence is monotone.
$m03_l15_s4_body$,
  40,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'chebyshev-link',
  'theory',
  'Variance shrinking and LLN intuition',
  $m03_l15_s5_body$
If observations are iid with variance \(\sigma^2<\infty\),

\[
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n}.
\]

Chebyshev's inequality gives

\[
P(|\bar X_n-\mu|\ge\varepsilon)
\le
\frac{\sigma^2}{n\varepsilon^2}.
\]

The upper bound tends to zero as \(n\to\infty\), providing one route to a weak law under finite variance.
$m03_l15_s5_body$,
  50,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'clt',
  'theory',
  'Central limit theorem',
  $m03_l15_s6_body$
For iid observations with mean \(\mu\) and finite positive variance \(\sigma^2\),

\[
\frac{\bar X_n-\mu}{\sigma/\sqrt n}
\overset{d}{\longrightarrow}
N(0,1).
\]

Equivalently,

\[
\bar X_n
\approx
N\left(
\mu,
\frac{\sigma^2}{n}
\right)
\]

for sufficiently large \(n\), with approximation quality depending on the underlying distribution.

The CLT concerns the sampling distribution of a standardised mean, not the raw observations.
$m03_l15_s6_body$,
  60,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'scaling',
  'theory',
  'Why \(\sqrt n\) scaling is essential',
  $m03_l15_s7_body$
Because

\[
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n},
\]

the unscaled quantity

\[
\bar X_n-\mu
\]

collapses toward zero.

Multiplying by \(\sqrt n\) produces a nondegenerate scale:

\[
\sqrt n(\bar X_n-\mu).
\]

Dividing further by \(\sigma\) yields the standardised statistic in the CLT.
$m03_l15_s7_body$,
  70,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'How the sampling distribution changes with n',
  $m03_l15_s8_body$
Suppose the population is strongly right-skewed.

For \(n=1\), the sampling distribution of \(\bar X\) is just the population distribution.

As \(n\) increases:

- the centre remains near \(\mu\);
- the spread decreases like \(1/\sqrt n\);
- the shape often becomes more symmetric and Normal-like.

The speed of this shape change depends on skewness, tail heaviness and other features of the population.
$m03_l15_s8_body$,
  80,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Worked CLT approximation',
  $m03_l15_s9_body$
Suppose a population has

\[
\mu=40,\qquad \sigma=12.
\]

For samples of \(n=36\),

\[
SE(\bar X)=\frac{12}{6}=2.
\]

Under a CLT approximation,

\[
\bar X\approx N(40,2^2).
\]

Then

\[
P(\bar X>44)
=
P\left(
Z>\frac{44-40}{2}
\right)
=
P(Z>2)
\approx0.0228.
\]

The approximation quality depends on the population distribution and \(n\).
$m03_l15_s9_body$,
  90,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Monte Carlo demonstration of the CLT',
  $m03_l15_s10_body$
### R

```r
set.seed(15)

sim_means <- function(n, B=10000) {
  replicate(B, mean(rexp(n, rate=1)))
}

m1  <- sim_means(1)
m5  <- sim_means(5)
m30 <- sim_means(30)
```

### Python

```python
import numpy as np
rng = np.random.default_rng(15)

def sim_means(n, B=10000):
    return rng.exponential(1, size=(B,n)).mean(axis=1)
```

Exponential observations remain skewed, while the distribution of their means becomes progressively more symmetric.
$m03_l15_s10_body$,
  100,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'monte-carlo',
  'theory',
  'Monte Carlo error',
  $m03_l15_s11_body$
Simulation itself has sampling variability.

If a probability \(p\) is estimated from \(B\) independent simulation replicates by

\[
\hat p=\frac{\text{number of successes}}{B},
\]

then approximately

\[
SE(\hat p)
=
\sqrt{\frac{p(1-p)}{B}}.
\]

Thus simulation results should stabilise as the number of replicates grows.

Monte Carlo error is computational sampling error, distinct from uncertainty in the original medical study.
$m03_l15_s11_body$,
  110,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
    title=excluded.title,
    body=excluded.body,
    sort_order=excluded.sort_order,
    lifecycle_status='draft',
    updated_at=now();


insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
select
  l.id,
  'sample-size-myth',
  'application',
  'There is no universal CLT sample size',
  $m03_l15_s12_body$
Rules such as “\(n\ge30\) guarantees Normality” are oversimplifications.

A mildly skewed distribution may yield a good approximation at smaller \(n\), while a very heavy-tailed distribution may require much larger samples.

Approximation quality depends on the population distribution and the statistic.

Simulation can help assess whether a finite-sample approximation is plausible for a proposed data-generating model.
$m03_l15_s12_body$,
  120,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'application',
  'What the CLT does and does not rescue',
  $m03_l15_s13_body$
The CLT can justify approximate Normality of some estimators even when raw observations are not Normal.

But it does not automatically fix:

- strong dependence;
- selection bias;
- measurement error;
- infinite-variance distributions;
- badly specified estimators;
- informative missingness.

Large samples reduce some forms of random error; they do not erase systematic bias.
$m03_l15_s13_body$,
  130,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Reading asymptotic claims in biomedical analysis',
  $m03_l15_s14_body$
When a method is justified by “large sample theory”, ask:

- What statistic is being approximated?
- What tends to infinity?
- Are observations independent or clustered?
- Is the sample genuinely large relative to skewness or rarity?
- Is an exact or resampling method available?

“Asymptotic” is a mathematical justification, not a synonym for “sample size seems big”.
$m03_l15_s14_body$,
  140,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'LLN and CLT misconceptions',
  $m03_l15_s15_body$
Common errors include:

- saying the population becomes Normal as \(n\) grows;
- confusing LLN with CLT;
- believing \(n=30\) is a universal threshold;
- believing large \(n\) removes bias;
- forgetting the \(\sqrt n\) scaling;
- treating simulation output as exact;
- assuming dependence has no effect on asymptotic behaviour.

Theorems apply under conditions that must be stated.
$m03_l15_s15_body$,
  150,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
on conflict(lesson_id,section_key) do update
set section_type=excluded.section_type,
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
  'Integrated M03 mastery',
  $m03_l15_s16_body$
To complete M03, the learner should:

1. distinguish LLN from CLT;
2. state a weak-law probability statement;
3. derive \(\operatorname{Var}(\bar X)=\sigma^2/n\);
4. standardise a sample mean;
5. use a CLT approximation for a probability;
6. simulate sampling distributions for skewed data;
7. explain why there is no universal \(n=30\) rule;
8. distinguish Monte Carlo error from study uncertainty;
9. identify conditions under which large-sample approximations may fail.

Mastery means connecting probability theory, repeated sampling and computation.
$m03_l15_s16_body$,
  160,
  'draft'
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15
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
  and m.module_key='M03'
  and l.lesson_number between 11 and 15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L11 · Teaching progression',
  $m03_l11_ti1_body$
Teach Probability for Medical Decision-Making from biomedical mechanism to notation to computation. Require every formula to be accompanied by a sentence naming the random quantity, conditioning set and scientific interpretation.
$m03_l11_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L11 · Explanation variants',
  $m03_l11_ti2_body$
Use at least three representations: verbal clinical reasoning, symbolic probability/statistical notation, and a diagram or simulation. Move between them until the learner can explain the same idea without relying on one representation.
$m03_l11_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M03 · L11 · Misconception diagnostic',
  $m03_l11_ti3_body$
Diagnose whether the learner is confusing events, random variables, parameters, estimators, distributions or realised observations. Do not repair notation errors by calculation alone; repair the conceptual object first.
$m03_l11_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L11 · Mathematical diagnostic',
  $m03_l11_ti4_body$
Give a short medical-probability problem and require derivation, numerical calculation, unit/denominator check and one interpretation sentence. For asymptotic topics, require the learner to name what converges and what remains random.
$m03_l11_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M03 · L11 · Intervention strategy',
  $m03_l11_ti5_body$
If the learner is stuck, simplify to a two-outcome or two-sample example, reconstruct the quantity from first principles, then restore the full biomedical problem. Avoid introducing a memorised formula before the object is understood.
$m03_l11_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M03 · L11 · Socratic sequence',
  $m03_l11_ti6_body$
Ask sequentially: What is random? What is fixed? What is conditioned on? What is the support? What happens under repeated sampling? Which assumption would fail first in real clinical data?
$m03_l11_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L11 · Computation diagnostic',
  $m03_l11_ti7_body$
Use R/Python simulation or distribution functions to verify one theoretical result. The learner must predict the result before running code and explain any simulation discrepancy as Monte Carlo variation or model mismatch.
$m03_l11_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L11 · Visual teaching protocol',
  $m03_l11_ti8_body$
Use the M03 visual linked to the lesson as a teaching map. Then hide it and ask the learner to reconstruct the arrows, denominators, transformations or sampling logic unaided.
$m03_l11_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L11 · Workshop protocol',
  $m03_l11_ti9_body$
Workshop: mechanism → mathematical model → derivation → exact/approximate probability → simulation → biomedical interpretation → assumption critique.
$m03_l11_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M03 · L11 · Mastery criterion',
  $m03_l11_ti10_body$
Mastery requires the learner to derive core results, calculate correctly, interpret in medical language, identify assumptions and verify at least one result computationally without conflating probability-model uncertainty with observed-data summaries.
$m03_l11_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=11;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L12 · Teaching progression',
  $m03_l12_ti1_body$
Teach Random Variables & Biomedical Probability Models from biomedical mechanism to notation to computation. Require every formula to be accompanied by a sentence naming the random quantity, conditioning set and scientific interpretation.
$m03_l12_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L12 · Explanation variants',
  $m03_l12_ti2_body$
Use at least three representations: verbal clinical reasoning, symbolic probability/statistical notation, and a diagram or simulation. Move between them until the learner can explain the same idea without relying on one representation.
$m03_l12_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M03 · L12 · Misconception diagnostic',
  $m03_l12_ti3_body$
Diagnose whether the learner is confusing events, random variables, parameters, estimators, distributions or realised observations. Do not repair notation errors by calculation alone; repair the conceptual object first.
$m03_l12_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L12 · Mathematical diagnostic',
  $m03_l12_ti4_body$
Give a short medical-probability problem and require derivation, numerical calculation, unit/denominator check and one interpretation sentence. For asymptotic topics, require the learner to name what converges and what remains random.
$m03_l12_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M03 · L12 · Intervention strategy',
  $m03_l12_ti5_body$
If the learner is stuck, simplify to a two-outcome or two-sample example, reconstruct the quantity from first principles, then restore the full biomedical problem. Avoid introducing a memorised formula before the object is understood.
$m03_l12_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M03 · L12 · Socratic sequence',
  $m03_l12_ti6_body$
Ask sequentially: What is random? What is fixed? What is conditioned on? What is the support? What happens under repeated sampling? Which assumption would fail first in real clinical data?
$m03_l12_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L12 · Computation diagnostic',
  $m03_l12_ti7_body$
Use R/Python simulation or distribution functions to verify one theoretical result. The learner must predict the result before running code and explain any simulation discrepancy as Monte Carlo variation or model mismatch.
$m03_l12_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L12 · Visual teaching protocol',
  $m03_l12_ti8_body$
Use the M03 visual linked to the lesson as a teaching map. Then hide it and ask the learner to reconstruct the arrows, denominators, transformations or sampling logic unaided.
$m03_l12_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L12 · Workshop protocol',
  $m03_l12_ti9_body$
Workshop: mechanism → mathematical model → derivation → exact/approximate probability → simulation → biomedical interpretation → assumption critique.
$m03_l12_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M03 · L12 · Mastery criterion',
  $m03_l12_ti10_body$
Mastery requires the learner to derive core results, calculate correctly, interpret in medical language, identify assumptions and verify at least one result computationally without conflating probability-model uncertainty with observed-data summaries.
$m03_l12_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=12;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L13 · Teaching progression',
  $m03_l13_ti1_body$
Teach Binomial, Poisson & Normal Models in Health Data from biomedical mechanism to notation to computation. Require every formula to be accompanied by a sentence naming the random quantity, conditioning set and scientific interpretation.
$m03_l13_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L13 · Explanation variants',
  $m03_l13_ti2_body$
Use at least three representations: verbal clinical reasoning, symbolic probability/statistical notation, and a diagram or simulation. Move between them until the learner can explain the same idea without relying on one representation.
$m03_l13_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M03 · L13 · Misconception diagnostic',
  $m03_l13_ti3_body$
Diagnose whether the learner is confusing events, random variables, parameters, estimators, distributions or realised observations. Do not repair notation errors by calculation alone; repair the conceptual object first.
$m03_l13_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L13 · Mathematical diagnostic',
  $m03_l13_ti4_body$
Give a short medical-probability problem and require derivation, numerical calculation, unit/denominator check and one interpretation sentence. For asymptotic topics, require the learner to name what converges and what remains random.
$m03_l13_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M03 · L13 · Intervention strategy',
  $m03_l13_ti5_body$
If the learner is stuck, simplify to a two-outcome or two-sample example, reconstruct the quantity from first principles, then restore the full biomedical problem. Avoid introducing a memorised formula before the object is understood.
$m03_l13_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M03 · L13 · Socratic sequence',
  $m03_l13_ti6_body$
Ask sequentially: What is random? What is fixed? What is conditioned on? What is the support? What happens under repeated sampling? Which assumption would fail first in real clinical data?
$m03_l13_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L13 · Computation diagnostic',
  $m03_l13_ti7_body$
Use R/Python simulation or distribution functions to verify one theoretical result. The learner must predict the result before running code and explain any simulation discrepancy as Monte Carlo variation or model mismatch.
$m03_l13_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L13 · Visual teaching protocol',
  $m03_l13_ti8_body$
Use the M03 visual linked to the lesson as a teaching map. Then hide it and ask the learner to reconstruct the arrows, denominators, transformations or sampling logic unaided.
$m03_l13_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L13 · Workshop protocol',
  $m03_l13_ti9_body$
Workshop: mechanism → mathematical model → derivation → exact/approximate probability → simulation → biomedical interpretation → assumption critique.
$m03_l13_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M03 · L13 · Mastery criterion',
  $m03_l13_ti10_body$
Mastery requires the learner to derive core results, calculate correctly, interpret in medical language, identify assumptions and verify at least one result computationally without conflating probability-model uncertainty with observed-data summaries.
$m03_l13_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=13;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L14 · Teaching progression',
  $m03_l14_ti1_body$
Teach Sampling Distributions, Standard Errors & Repeated Sampling from biomedical mechanism to notation to computation. Require every formula to be accompanied by a sentence naming the random quantity, conditioning set and scientific interpretation.
$m03_l14_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L14 · Explanation variants',
  $m03_l14_ti2_body$
Use at least three representations: verbal clinical reasoning, symbolic probability/statistical notation, and a diagram or simulation. Move between them until the learner can explain the same idea without relying on one representation.
$m03_l14_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M03 · L14 · Misconception diagnostic',
  $m03_l14_ti3_body$
Diagnose whether the learner is confusing events, random variables, parameters, estimators, distributions or realised observations. Do not repair notation errors by calculation alone; repair the conceptual object first.
$m03_l14_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L14 · Mathematical diagnostic',
  $m03_l14_ti4_body$
Give a short medical-probability problem and require derivation, numerical calculation, unit/denominator check and one interpretation sentence. For asymptotic topics, require the learner to name what converges and what remains random.
$m03_l14_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M03 · L14 · Intervention strategy',
  $m03_l14_ti5_body$
If the learner is stuck, simplify to a two-outcome or two-sample example, reconstruct the quantity from first principles, then restore the full biomedical problem. Avoid introducing a memorised formula before the object is understood.
$m03_l14_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M03 · L14 · Socratic sequence',
  $m03_l14_ti6_body$
Ask sequentially: What is random? What is fixed? What is conditioned on? What is the support? What happens under repeated sampling? Which assumption would fail first in real clinical data?
$m03_l14_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L14 · Computation diagnostic',
  $m03_l14_ti7_body$
Use R/Python simulation or distribution functions to verify one theoretical result. The learner must predict the result before running code and explain any simulation discrepancy as Monte Carlo variation or model mismatch.
$m03_l14_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L14 · Visual teaching protocol',
  $m03_l14_ti8_body$
Use the M03 visual linked to the lesson as a teaching map. Then hide it and ask the learner to reconstruct the arrows, denominators, transformations or sampling logic unaided.
$m03_l14_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L14 · Workshop protocol',
  $m03_l14_ti9_body$
Workshop: mechanism → mathematical model → derivation → exact/approximate probability → simulation → biomedical interpretation → assumption critique.
$m03_l14_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M03 · L14 · Mastery criterion',
  $m03_l14_ti10_body$
Mastery requires the learner to derive core results, calculate correctly, interpret in medical language, identify assumptions and verify at least one result computationally without conflating probability-model uncertainty with observed-data summaries.
$m03_l14_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=14;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L15 · Teaching progression',
  $m03_l15_ti1_body$
Teach LLN, CLT & Simulation-Based Sampling Intuition from biomedical mechanism to notation to computation. Require every formula to be accompanied by a sentence naming the random quantity, conditioning set and scientific interpretation.
$m03_l15_ti1_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L15 · Explanation variants',
  $m03_l15_ti2_body$
Use at least three representations: verbal clinical reasoning, symbolic probability/statistical notation, and a diagram or simulation. Move between them until the learner can explain the same idea without relying on one representation.
$m03_l15_ti2_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'misconception',
  'M03 · L15 · Misconception diagnostic',
  $m03_l15_ti3_body$
Diagnose whether the learner is confusing events, random variables, parameters, estimators, distributions or realised observations. Do not repair notation errors by calculation alone; repair the conceptual object first.
$m03_l15_ti3_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L15 · Mathematical diagnostic',
  $m03_l15_ti4_body$
Give a short medical-probability problem and require derivation, numerical calculation, unit/denominator check and one interpretation sentence. For asymptotic topics, require the learner to name what converges and what remains random.
$m03_l15_ti4_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'intervention_strategy',
  'M03 · L15 · Intervention strategy',
  $m03_l15_ti5_body$
If the learner is stuck, simplify to a two-outcome or two-sample example, reconstruct the quantity from first principles, then restore the full biomedical problem. Avoid introducing a memorised formula before the object is understood.
$m03_l15_ti5_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'socratic_sequence',
  'M03 · L15 · Socratic sequence',
  $m03_l15_ti6_body$
Ask sequentially: What is random? What is fixed? What is conditioned on? What is the support? What happens under repeated sampling? Which assumption would fail first in real clinical data?
$m03_l15_ti6_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'diagnostic_question',
  'M03 · L15 · Computation diagnostic',
  $m03_l15_ti7_body$
Use R/Python simulation or distribution functions to verify one theoretical result. The learner must predict the result before running code and explain any simulation discrepancy as Monte Carlo variation or model mismatch.
$m03_l15_ti7_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'explanation_variant',
  'M03 · L15 · Visual teaching protocol',
  $m03_l15_ti8_body$
Use the M03 visual linked to the lesson as a teaching map. Then hide it and ask the learner to reconstruct the arrows, denominators, transformations or sampling logic unaided.
$m03_l15_ti8_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'teaching_strategy',
  'M03 · L15 · Workshop protocol',
  $m03_l15_ti9_body$
Workshop: mechanism → mathematical model → derivation → exact/approximate probability → simulation → biomedical interpretation → assumption critique.
$m03_l15_ti9_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
select
  l.id,
  'mastery_criterion',
  'M03 · L15 · Mastery criterion',
  $m03_l15_ti10_body$
Mastery requires the learner to derive core results, calculate correctly, interpret in medical language, identify assumptions and verify at least one result computationally without conflating probability-model uncertainty with observed-data summaries.
$m03_l15_ti10_body$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
from public.academic_lessons l
join public.academic_course_modules m on m.id=l.module_id
join public.academic_courses c on c.id=m.course_id
where c.code='MEDSTAT-UG-101'
  and m.module_key='M03'
  and l.lesson_number=15;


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
    and m.module_key='M03'
    and l.lesson_number between 11 and 15;

  if v_lessons <> 5 then
    raise exception 'MEDSTAT M03 expected 5 lessons, found %.',v_lessons;
  end if;

  select count(*) into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M03'
    and l.lesson_number between 11 and 15;

  if v_sections <> 80 then
    raise exception 'MEDSTAT M03 expected 80 sections, found %.',v_sections;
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
      and m.module_key='M03'
      and l.lesson_number between 11 and 15
    group by l.id
  ) x;

  if v_min_sections <> 16 or v_max_sections <> 16 then
    raise exception 'MEDSTAT M03 expected exactly 16 sections per lesson, found range %-%',
      v_min_sections,v_max_sections;
  end if;

  select count(*) into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M03'
    and l.lesson_number between 11 and 15;

  if v_ti <> 50 then
    raise exception 'MEDSTAT M03 expected 50 teaching-intelligence records, found %.',v_ti;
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
      and m.module_key='M03'
      and l.lesson_number between 11 and 15
    group by l.id
  ) x;

  if v_min_ti <> 10 or v_max_ti <> 10 then
    raise exception 'MEDSTAT M03 expected exactly 10 TI per lesson, found range %-%',
      v_min_ti,v_max_ti;
  end if;

  select count(*) into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M03'
    and l.lesson_number between 11 and 15
    and s.lifecycle_status<>'draft';

  select count(*) into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  join public.academic_courses c on c.id=m.course_id
  where c.code='MEDSTAT-UG-101'
    and m.module_key='M03'
    and l.lesson_number between 11 and 15
    and ti.lifecycle_status<>'draft';

  if v_bad_sections<>0 or v_bad_ti<>0 then
    raise exception 'MEDSTAT M03 lifecycle gate failed: sections %, TI % outside draft.',
      v_bad_sections,v_bad_ti;
  end if;
end;
$verify$;

commit;
