
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M06 · Hypothesis Testing & Power
-- Scholarly Teaching Pack v1
--
-- L30-L35
-- 6 lessons
-- 120 scholarly sections
-- 60 teaching-intelligence records
-- rigor level 5
-- ============================================================

begin;

do $preflight$
declare
  v_lessons integer;
  v_sections integer;
  v_ti integer;
begin

  select count(*)
  into v_lessons
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06'
    and l.lesson_number between 30 and 35
    and l.lifecycle_status='draft';

  if v_lessons <> 6 then
    raise exception
      'STAT-UG-102 M06 expected 6 draft lessons, found %',
      v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'STAT-UG-102 M06 requires empty shells. sections=%, TI=%',
      v_sections,
      v_ti;
  end if;

end;
$preflight$;

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s01-orientation',
  'orientation',
  'Hypothesis testing as a formal decision procedure',
  $stat102_m06_l30_s1$
Statistical hypothesis testing begins by partitioning the parameter space.

Let

$$
\Theta
=
\Theta_0
\cup
\Theta_1,
\qquad
\Theta_0\cap\Theta_1=\varnothing.
$$

The hypotheses are

$$
H_0:\theta\in\Theta_0
$$

versus

$$
H_1:\theta\in\Theta_1.
$$

A statistical test uses the random sample to decide whether the observed evidence is sufficiently incompatible with the null model to reject $H_0$.
$stat102_m06_l30_s1$,
  10,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s02-hypotheses',
  'theory',
  'Hypotheses are subsets of parameter space',
  $stat102_m06_l30_s2$
A statistical hypothesis is not merely a verbal statement.

It corresponds to a subset of the parameter space.

For example, if

$$
X_i\sim N(\mu,\sigma^2)
$$

with known $\sigma^2$, then

$$
H_0:\mu=0
$$

means

$$
\Theta_0=\{0\}.
$$

The alternative

$$
H_1:\mu>0
$$

means

$$
\Theta_1=(0,\infty).
$$

Writing hypotheses as parameter subsets makes the testing problem mathematically precise.
$stat102_m06_l30_s2$,
  20,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s03-simple-composite',
  'theory',
  'Simple and composite hypotheses',
  $stat102_m06_l30_s3$
A hypothesis is simple if it specifies exactly one distribution.

For example,

$$
H_0:\theta=\theta_0
$$

is simple in a one-parameter identifiable model.

A hypothesis is composite if it contains more than one possible distribution, for example

$$
H_0:\theta\le\theta_0.
$$

Composite hypotheses require error control across an entire parameter subset rather than at one single parameter value.
$stat102_m06_l30_s3$,
  30,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s04-test-statistic',
  'theory',
  'A test statistic is not the whole test',
  $stat102_m06_l30_s4$
A test statistic is a measurable function

$$
T=T(X).
$$

It compresses the data into a quantity used for testing.

But a test also requires a decision rule.

For example, using the statistic $T$ one might reject whenever

$$
T>c.
$$

Thus the statistic and its rejection rule together define the test.
$stat102_m06_l30_s4$,
  40,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s05-test-function',
  'theory',
  'Formal test functions',
  $stat102_m06_l30_s5$
A test can be represented by a function

$$
\phi(x)
\in[0,1].
$$

Interpret

$$
\phi(x)
$$

as the probability of rejecting $H_0$ after observing $x$.

For a non-randomised test,

$$
\phi(x)\in\{0,1\}.
$$

For a randomised test, intermediate values are allowed.

The rejection probability under parameter $\theta$ is

$$
E_\theta[\phi(X)].
$$
$stat102_m06_l30_s5$,
  50,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s06-randomized',
  'theory',
  'Randomised tests',
  $stat102_m06_l30_s6$
Suppose

$$
\phi(x)=\gamma
$$

for some sample outcome, where

$$
0<\gamma<1.
$$

Then when that outcome occurs, an independent randomisation device rejects with probability $\gamma$.

Randomisation can achieve an exact significance level in discrete models where no ordinary rejection region has exactly the desired null probability.

It is mathematically important even though many applied analyses prefer non-randomised procedures.
$stat102_m06_l30_s6$,
  60,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s07-critical-region',
  'theory',
  'Critical and acceptance regions',
  $stat102_m06_l30_s7$
For a non-randomised test define the critical region

$$
R
=
\{x:\phi(x)=1\}.
$$

The null is rejected when

$$
X\in R.
$$

The complementary acceptance region is

$$
A
=
R^c.
$$

The terminology “acceptance region” is conventional, but observing $X\in A$ does not establish that $H_0$ is true.
$stat102_m06_l30_s7$,
  70,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s08-asymmetry',
  'theory',
  'The null and alternative play asymmetric roles',
  $stat102_m06_l30_s8$
Frequentist testing controls the probability of rejecting the null when the null is true.

This gives the null a special calibration role.

The two conclusions are therefore asymmetric:

- reject $H_0$;
- fail to reject $H_0$.

Failure to reject does not mean that the null has been proved or assigned high probability.
$stat102_m06_l30_s8$,
  80,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s09-one-two-sided',
  'theory',
  'One-sided and two-sided alternatives',
  $stat102_m06_l30_s9$
If the scientific alternative is directional,

$$
H_1:\theta>\theta_0,
$$

large values of a suitably ordered statistic may provide evidence against the null.

For

$$
H_1:\theta\ne\theta_0,
$$

evidence can arise in either direction.

The rejection region must therefore allocate probability to both tails or otherwise detect departures on both sides.
$stat102_m06_l30_s9$,
  90,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s10-normal-one-sided',
  'worked_example',
  'One-sided z test for a normal mean',
  $stat102_m06_l30_s10$
Suppose

$$
X_i\overset{iid}{\sim}N(\mu,\sigma^2),
$$

with known $\sigma$.

Test

$$
H_0:\mu\le\mu_0
$$

against

$$
H_1:\mu>\mu_0.
$$

Use

$$
Z
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}.
$$

Reject when

$$
Z>z_{1-\alpha}.
$$

At the boundary $\mu=\mu_0$,

$$
Z\sim N(0,1),
$$

so the rejection probability is exactly $\alpha$.
$stat102_m06_l30_s10$,
  100,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s11-normal-two-sided',
  'worked_example',
  'Two-sided z test',
  $stat102_m06_l30_s11$
For

$$
H_0:\mu=\mu_0
$$

versus

$$
H_1:\mu\ne\mu_0,
$$

use

$$
Z
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}.
$$

The conventional equal-tailed level-$\alpha$ rule rejects when

$$
|Z|>
z_{1-\alpha/2}.
$$

Under the simple null,

$$
P_{\mu_0}(
|Z|>z_{1-\alpha/2}
)
=
\alpha.
$$
$stat102_m06_l30_s11$,
  110,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s12-binomial',
  'worked_example',
  'A binomial testing problem',
  $stat102_m06_l30_s12$
Suppose

$$
X\sim\operatorname{Binomial}(n,p)
$$

and test

$$
H_0:p\le p_0
$$

against

$$
H_1:p>p_0.
$$

Large values of $X$ favour the alternative.

A critical region can therefore take the form

$$
R=\{X\ge c\}.
$$

The integer threshold $c$ is chosen so that the rejection probability under the null is controlled.
$stat102_m06_l30_s12$,
  120,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s13-reject-prob',
  'theory',
  'The rejection probability function',
  $stat102_m06_l30_s13$
Every test has a rejection probability function

$$
\pi(\theta)
=
E_\theta[\phi(X)].
$$

For a non-randomised test,

$$
\pi(\theta)
=
P_\theta(X\in R).
$$

This single function describes:

- Type I error probabilities on $\Theta_0$;
- power on $\Theta_1$.

Lesson 31 studies this function in detail.
$stat102_m06_l30_s13$,
  130,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s14-level',
  'theory',
  'Level of a test',
  $stat102_m06_l30_s14$
A test has level $\alpha$ if

$$
E_\theta[\phi(X)]
\le
\alpha
$$

for every

$$
\theta\in\Theta_0.
$$

Equivalently,

$$
\sup_{\theta\in\Theta_0}
E_\theta[\phi(X)]
\le
\alpha.
$$

A level specification is therefore a uniform error-control statement across the whole null parameter space.
$stat102_m06_l30_s14$,
  140,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s15-size',
  'theory',
  'Size of a test',
  $stat102_m06_l30_s15$
The size of a test is the actual worst-case null rejection probability:

$$
\operatorname{size}(\phi)
=
\sup_{\theta\in\Theta_0}
E_\theta[\phi(X)].
$$

A test can have level $0.05$ but size strictly less than $0.05$.

This occurs commonly in discrete problems where attainable rejection probabilities jump over the target level.
$stat102_m06_l30_s15$,
  150,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s16-consistency',
  'theory',
  'Consistency of a sequence of tests',
  $stat102_m06_l30_s16$
A sequence of tests

$$
\phi_n
$$

is consistent against a fixed alternative $\theta\in\Theta_1$ if

$$
E_\theta[
\phi_n(X)
]
\to1
$$

as

$$
n\to\infty.
$$

Thus with increasing information, the probability of rejecting a false null approaches one.

Consistency is an asymptotic property, not a finite-sample guarantee.
$stat102_m06_l30_s16$,
  160,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s17-language',
  'theory',
  'Why ''fail to reject'' is the correct conclusion',
  $stat102_m06_l30_s17$
Suppose the test does not reject.

This means only that the observed statistic was not sufficiently extreme according to the chosen rule.

Possible explanations include:

- the null is true;
- the alternative effect is small;
- the sample is noisy;
- the sample size is too small;
- the test has low power.

Therefore “accept $H_0$” generally overstates what the procedure establishes.
$stat102_m06_l30_s17$,
  170,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s18-workflow',
  'application',
  'Formal hypothesis-testing workflow',
  $stat102_m06_l30_s18$
A rigorous testing workflow is:

1. specify the sampling model;
2. identify the parameter and parameter space;
3. define $\Theta_0$ and $\Theta_1$;
4. choose a statistic or test function;
5. derive its null distribution;
6. construct a rejection rule;
7. verify the level or size;
8. study power;
9. compute the observed test result;
10. interpret the conclusion in scientific context.
$stat102_m06_l30_s18$,
  180,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s19-misconception',
  'misconception',
  'Testing-framework misconceptions',
  $stat102_m06_l30_s19$
Common errors include:

- treating hypotheses as statements about observed statistics rather than parameters;
- confusing a test statistic with a complete test;
- saying the null is proved when it is not rejected;
- ignoring whether the alternative is directional;
- confusing level with power;
- failing to control rejection probability across a composite null.
$stat102_m06_l30_s19$,
  190,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'stat-ug-102-l30-s20-mastery',
  'mastery_check',
  'Lesson 30 mastery synthesis',
  $stat102_m06_l30_s20$
A learner has mastered this lesson when they can formulate null and alternative hypotheses as parameter subsets, distinguish simple from composite hypotheses, represent tests using critical regions and test functions, define level and size and construct formal one- and two-sided testing procedures.
$stat102_m06_l30_s20$,
  200,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s01-orientation',
  'orientation',
  'Errors and power are all encoded by the rejection probability',
  $stat102_m06_l31_s1$
For a test function $\phi$, define

$$
\pi(\theta)
=
E_\theta[
\phi(X)
].
$$

This is the power function over the full parameter space.

When $\theta\in\Theta_0$, $\pi(\theta)$ is a Type I rejection probability.

When $\theta\in\Theta_1$, $\pi(\theta)$ is the probability of correctly rejecting the false null.
$stat102_m06_l31_s1$,
  10,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s02-power-def',
  'theory',
  'Power function',
  $stat102_m06_l31_s2$
For

$$
\theta\in\Theta_1,
$$

the power is

$$
\pi(\theta)
=
P_\theta(
\text{reject }H_0
).
$$

Power is not generally a single number.

It is a function of the true parameter value.

Different alternatives can be much easier or harder to detect.
$stat102_m06_l31_s2$,
  20,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s03-type1',
  'theory',
  'Type I error',
  $stat102_m06_l31_s3$
A Type I error occurs when the test rejects while the true parameter lies in the null region.

For a simple null

$$
H_0:\theta=\theta_0,
$$

the Type I error probability is

$$
P_{\theta_0}(
\text{reject }H_0
).
$$

For a composite null, this probability varies across $\Theta_0$.
$stat102_m06_l31_s3$,
  30,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s04-type2',
  'theory',
  'Type II error',
  $stat102_m06_l31_s4$
For a fixed alternative value

$$
\theta\in\Theta_1,
$$

the Type II error probability is

$$
\beta(\theta)
=
P_\theta(
\text{fail to reject }H_0
).
$$

Because rejection and non-rejection partition the decision space,

$$
\beta(\theta)
=
1-\pi(\theta).
$$
$stat102_m06_l31_s4$,
  40,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s05-size',
  'theory',
  'Size is the maximum Type I error probability',
  $stat102_m06_l31_s5$
For a composite null,

$$
\alpha(\theta)
=
P_\theta(
\text{reject }H_0
),
\qquad
\theta\in\Theta_0.
$$

The test size is

$$
\sup_{\theta\in\Theta_0}
\alpha(\theta).
$$

Thus controlling test size requires identifying the least favourable null parameter value or otherwise proving a uniform bound.
$stat102_m06_l31_s5$,
  50,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s06-normal-power',
  'derivation',
  'Power of a one-sided z test',
  $stat102_m06_l31_s6$
Test

$$
H_0:\mu\le\mu_0
$$

against

$$
H_1:\mu>\mu_0
$$

with known $\sigma$.

Reject when

$$
\bar X
>
\mu_0
+
z_{1-\alpha}
\frac{\sigma}{\sqrt n}.
$$

Under true mean $\mu$,

$$
\bar X
\sim
N\left(
\mu,\frac{\sigma^2}{n}
\right).
$$

Therefore

$$
\pi(\mu)
=
1-
\Phi\left[
z_{1-\alpha}
-
\frac{
(\mu-\mu_0)\sqrt n
}{\sigma}
\right].
$$
$stat102_m06_l31_s6$,
  60,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s07-power-shift',
  'theory',
  'Power depends on standardised separation',
  $stat102_m06_l31_s7$
For the one-sided z test, power depends on

$$
\frac{
(\mu-\mu_0)\sqrt n
}{\sigma}.
$$

Thus power increases when:

- the true effect $\mu-\mu_0$ grows;
- sample size increases;
- noise $\sigma$ decreases.

The relevant quantity is signal relative to sampling uncertainty.
$stat102_m06_l31_s7$,
  70,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s08-sample-size',
  'derivation',
  'Sample-size formula from desired power',
  $stat102_m06_l31_s8$
Suppose the scientifically important alternative is

$$
\mu_1>\mu_0.
$$

Require power

$$
1-\beta
$$

at $\mu_1$.

Then

$$
1-\beta
=
1-
\Phi\left[
z_{1-\alpha}
-
\frac{
(\mu_1-\mu_0)\sqrt n
}{\sigma}
\right].
$$

Solving gives

$$
n
=
\left[
\frac{
(z_{1-\alpha}+z_{1-\beta})\sigma
}{
\mu_1-\mu_0
}
\right]^2
$$

before rounding up.
$stat102_m06_l31_s8$,
  80,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s09-two-sided-power',
  'derivation',
  'Power of a two-sided z test',
  $stat102_m06_l31_s9$
Reject

$$
H_0:\mu=\mu_0
$$

when

$$
|Z|>z_{1-\alpha/2}.
$$

Under true $\mu$,

$$
Z
\sim
N\left(
\delta,1
\right),
$$

where

$$
\delta
=
\frac{
(\mu-\mu_0)\sqrt n
}{\sigma}.
$$

Therefore

$$
\pi(\mu)
=
P_\mu(
Z<-z_{1-\alpha/2}
)
+
P_\mu(
Z>z_{1-\alpha/2}
).
$$
$stat102_m06_l31_s9$,
  90,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s10-beta-relation',
  'theory',
  'Power and Type II error are complements at a fixed alternative',
  $stat102_m06_l31_s10$
At a specified alternative $\theta$,

$$
\beta(\theta)
=
1-\pi(\theta).
$$

Therefore increasing power automatically decreases Type II error at that alternative.

However, changing the rejection region to increase power can also increase Type I error.

The testing problem is therefore constrained optimisation: obtain high power while controlling null rejection probability.
$stat102_m06_l31_s10$,
  100,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s11-effect-size',
  'theory',
  'Effect size and statistical detectability',
  $stat102_m06_l31_s11$
A small scientific effect can become statistically detectable with a sufficiently large sample.

Conversely, a scientifically important effect may fail to reach significance with a small sample.

Power analysis therefore separates:

- magnitude of the target effect;
- sampling variability;
- test calibration;
- sample size.
$stat102_m06_l31_s11$,
  110,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s12-monotone-power',
  'theory',
  'Monotone power functions in ordered models',
  $stat102_m06_l31_s12$
In many one-parameter models, a one-sided test has a power function that increases with the parameter.

For example, in the normal mean problem,

$$
\pi(\mu)
$$

increases with $\mu$.

This monotonicity often implies that the largest Type I error under

$$
H_0:\mu\le\mu_0
$$

occurs at the boundary

$$
\mu=\mu_0.
$$
$stat102_m06_l31_s12$,
  120,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s13-unbiased-test',
  'theory',
  'Unbiased tests',
  $stat102_m06_l31_s13$
A level-$\alpha$ test is called unbiased if

$$
\pi(\theta)
\ge\alpha
$$

for every

$$
\theta\in\Theta_1,
$$

while maintaining null rejection probability at most $\alpha$.

Informally, every alternative should be at least as likely to produce rejection as a null configuration.

Unbiasedness becomes important in optimal testing theory.
$stat102_m06_l31_s13$,
  130,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s14-consistent',
  'theory',
  'Consistency through the power function',
  $stat102_m06_l31_s14$
For a sequence of tests $\phi_n$, consistency against a fixed alternative means

$$
\pi_n(\theta)\to1.
$$

In many regular problems the noncentrality or standardised effect grows like

$$
\sqrt n.
$$

Therefore a fixed nonzero effect becomes increasingly separated from the null as sample size grows.
$stat102_m06_l31_s14$,
  140,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s15-composite-alt',
  'theory',
  'Power across a composite alternative',
  $stat102_m06_l31_s15$
If

$$
\Theta_1
$$

contains many parameter values, reporting power at one value is incomplete.

Useful summaries include:

- the full power curve;
- minimum power over a scientifically relevant region;
- power at a prespecified design alternative;
- power over several effect sizes.

The alternative parameter value should always be stated.
$stat102_m06_l31_s15$,
  150,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s16-discrete',
  'theory',
  'Discrete power functions change in steps',
  $stat102_m06_l31_s16$
For discrete data, rejection regions are based on integer outcomes.

As a result:

- exact size may be below the nominal level;
- power changes in step-like patterns;
- small sample-size changes can alter the critical value discontinuously.

This is one reason exact discrete design calculations can differ from continuous approximations.
$stat102_m06_l31_s16$,
  160,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s17-tradeoff',
  'theory',
  'The Type I–Type II trade-off',
  $stat102_m06_l31_s17$
With sample size fixed, enlarging the rejection region tends to:

- increase Type I error;
- increase power;
- decrease Type II error.

Reducing $\alpha$ usually makes rejection harder and therefore reduces power unless sample size is increased.

Study design must choose error tolerances before observing the data.
$stat102_m06_l31_s17$,
  170,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s18-simulation',
  'application',
  'Empirical power simulation',
  $stat102_m06_l31_s18$
Power can be estimated computationally:

1. choose a true alternative parameter;
2. simulate many datasets;
3. apply the planned test to each;
4. record whether $H_0$ is rejected;
5. estimate power as the rejection proportion;
6. repeat across a parameter grid.

This is especially useful when analytic power formulas are unavailable.
$stat102_m06_l31_s18$,
  180,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s19-misconception',
  'misconception',
  'Power-analysis misconceptions',
  $stat102_m06_l31_s19$
Common errors include:

- treating power as a property of the realised dataset;
- reporting power without specifying an alternative effect;
- interpreting $1-\alpha$ as power;
- assuming low p-values imply the study had high pre-study power;
- ignoring sample size and effect size;
- confusing failure to reject with a small Type I error.
$stat102_m06_l31_s19$,
  190,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'stat-ug-102-l31-s20-mastery',
  'mastery_check',
  'Lesson 31 mastery synthesis',
  $stat102_m06_l31_s20$
A learner has mastered this lesson when they can derive and interpret Type I and Type II error probabilities, compute complete power functions, derive normal-theory sample-size formulas, explain error trade-offs and evaluate power analytically or by simulation.
$stat102_m06_l31_s20$,
  200,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s01-orientation',
  'orientation',
  'Critical regions translate probability control into a decision rule',
  $stat102_m06_l32_s1$
A non-randomised test rejects when

$$
X\in R,
$$

where $R$ is the critical region.

The region must be chosen so that null rejection probabilities are adequately controlled.

For level $\alpha$,

$$
\sup_{\theta\in\Theta_0}
P_\theta(X\in R)
\le\alpha.
$$

Constructing $R$ is therefore a probability-calibration problem.
$stat102_m06_l32_s1$,
  10,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s02-critical',
  'theory',
  'Critical regions in statistic space',
  $stat102_m06_l32_s2$
Often a test is based on a statistic $T(X)$.

Then a critical region may be represented as

$$
R_T
=
\{t:t>c\}
$$

or

$$
R_T
=
\{t:|t|>c\}.
$$

The corresponding sample-space rejection region is

$$
R
=
\{x:T(x)\in R_T\}.
$$
$stat102_m06_l32_s2$,
  20,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s03-exact-level',
  'theory',
  'Exact level',
  $stat102_m06_l32_s3$
A test has exact level $\alpha$ when

$$
\sup_{\theta\in\Theta_0}
P_\theta(
X\in R
)
=
\alpha.
$$

This differs from merely having level $\alpha$, which permits a strictly smaller supremum.

Continuous test statistics often allow exact calibration through quantiles.
$stat102_m06_l32_s3$,
  30,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s04-size-level',
  'theory',
  'Level is a bound; size is an achieved supremum',
  $stat102_m06_l32_s4$
Suppose

$$
\sup_{\theta\in\Theta_0}
P_\theta(
X\in R
)
=
0.043.
$$

Then the test:

- has size $0.043$;
- is a level-$0.05$ test;
- is also a level-$0.10$ test.

Thus level is not a unique numerical property of a test, while size is.
$stat102_m06_l32_s4$,
  40,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s05-normal-region',
  'worked_example',
  'Exact critical region for a normal mean',
  $stat102_m06_l32_s5$
For

$$
H_0:\mu\le\mu_0
$$

versus

$$
H_1:\mu>\mu_0,
$$

with known $\sigma$, reject when

$$
Z
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}
>
z_{1-\alpha}.
$$

At $\mu=\mu_0$ the rejection probability equals $\alpha$.

For $\mu<\mu_0$ it is smaller.

Hence the test has size exactly $\alpha$.
$stat102_m06_l32_s5$,
  50,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s06-binomial-exact',
  'worked_example',
  'Exact one-sided binomial critical region',
  $stat102_m06_l32_s6$
Suppose

$$
X\sim\operatorname{Binomial}(n,p)
$$

and test

$$
H_0:p\le p_0
$$

against

$$
H_1:p>p_0.
$$

Choose the smallest integer $c$ satisfying

$$
P_{p_0}(X\ge c)
\le\alpha.
$$

Then

$$
R=\{c,c+1,\ldots,n\}
$$

defines a non-randomised exact level-$\alpha$ test.
$stat102_m06_l32_s6$,
  60,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s07-randomized',
  'derivation',
  'Randomisation can fill the discrete probability gap',
  $stat102_m06_l32_s7$
Suppose

$$
P_{p_0}(X>c)<\alpha
$$

but

$$
P_{p_0}(X\ge c)>\alpha.
$$

Reject automatically when $X>c$.

When $X=c$, reject with probability $\gamma$ chosen so that

$$
P_{p_0}(X>c)
+
\gamma P_{p_0}(X=c)
=
\alpha.
$$

Therefore

$$
\gamma
=
\frac{
\alpha-P_{p_0}(X>c)
}{
P_{p_0}(X=c)
}.
$$
$stat102_m06_l32_s7$,
  70,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s08-conservative',
  'theory',
  'Non-randomised exact discrete tests are often conservative',
  $stat102_m06_l32_s8$
If no attainable tail probability equals $\alpha$, a non-randomised procedure must choose a critical region whose null probability is below $\alpha$.

Then

$$
\operatorname{size}<\alpha.
$$

Such a test is conservative.

The price of stronger Type I error control is generally lower power.
$stat102_m06_l32_s8$,
  80,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s09-one-tail',
  'theory',
  'Tail direction should follow the alternative',
  $stat102_m06_l32_s9$
For

$$
H_1:\theta>\theta_0,
$$

the critical region should lie where the statistic tends to move under larger $\theta$.

For

$$
H_1:\theta<\theta_0,
$$

the lower tail is typically relevant.

Using a two-sided rejection region for a clearly directional alternative usually sacrifices power.
$stat102_m06_l32_s9$,
  90,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s10-two-tail',
  'theory',
  'Two-sided tail allocation',
  $stat102_m06_l32_s10$
A conventional symmetric two-sided test allocates

$$
\alpha/2
$$

to each tail.

But equal-tail allocation is not mathematically mandatory.

When the null distribution is asymmetric or the alternative structure is uneven, another allocation may produce a more suitable test while maintaining total level $\alpha$.
$stat102_m06_l32_s10$,
  100,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s11-nuisance',
  'theory',
  'Exact tests with nuisance parameters',
  $stat102_m06_l32_s11$
Suppose the null distribution of $T$ depends on nuisance parameter $\lambda$.

Then calibration must ensure

$$
P_{\theta,\lambda}(
T\in R
)
\le\alpha
$$

for all nuisance values allowed under the null.

Approaches include:

- conditioning;
- maximising tail probabilities over nuisance parameters;
- exact pivots;
- permutation or randomisation arguments.
$stat102_m06_l32_s11$,
  110,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s12-conditional',
  'theory',
  'Conditional exact testing',
  $stat102_m06_l32_s12$
If a statistic $S$ is sufficient for a nuisance parameter under the null, conditioning on $S$ can sometimes remove nuisance dependence.

One then derives

$$
\mathcal L(
T\mid S
)
$$

under $H_0$.

If this conditional law is nuisance-free, it can define an exact test.

Fisher's exact test is a classical example of this strategy.
$stat102_m06_l32_s12$,
  120,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s13-permutation',
  'theory',
  'Permutation tests as exact randomisation procedures',
  $stat102_m06_l32_s13$
Under an exchangeability null hypothesis, all permitted label permutations may be equally likely.

The permutation distribution of a statistic can therefore provide an exact finite-sample reference distribution.

Validity depends on the randomisation or exchangeability assumptions, not merely on the act of shuffling data.
$stat102_m06_l32_s13$,
  130,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s14-pvalue',
  'theory',
  'Critical regions and p-values encode the same ordered evidence',
  $stat102_m06_l32_s14$
For a nested family of level-$\alpha$ critical regions, the p-value can be understood as the smallest significance level at which the observed data would enter the rejection region.

Thus

$$
p\le\alpha
$$

is equivalent to rejection at level $\alpha$ under the corresponding testing family.
$stat102_m06_l32_s14$,
  140,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s15-acceptance',
  'theory',
  'Acceptance regions have controlled null probability',
  $stat102_m06_l32_s15$
For a simple null $\theta_0$, an acceptance region $A$ satisfies

$$
P_{\theta_0}(X\in A)
\ge
1-\alpha.
$$

Its complement is the critical region.

Inverting acceptance regions indexed by candidate parameter values produces confidence sets, linking this lesson directly to M05.
$stat102_m06_l32_s15$,
  150,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s16-inversion',
  'theory',
  'Exact tests generate exact confidence procedures',
  $stat102_m06_l32_s16$
Suppose each point null

$$
H_0:\theta=\theta_0
$$

has a level-$\alpha$ exact test.

Collect all $\theta_0$ values not rejected.

The resulting set has coverage at least

$$
1-\alpha.
$$

Thus exact tests and exact confidence sets are dual constructions.
$stat102_m06_l32_s16$,
  160,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s17-design',
  'application',
  'Critical-region design checklist',
  $stat102_m06_l32_s17$
To design a critical region:

1. identify the alternative direction;
2. choose a statistic ordered by evidence;
3. derive its null law;
4. locate the rejection tail or tails;
5. choose critical values;
6. verify the worst-case null probability;
7. inspect discreteness and nuisance parameters;
8. calculate power.
$stat102_m06_l32_s17$,
  170,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s18-software',
  'application',
  'Numerically verifying an exact test',
  $stat102_m06_l32_s18$
Software calculations should be audited.

For a proposed critical region:

1. enumerate or simulate null outcomes;
2. calculate the null rejection probability;
3. identify the least favourable null value;
4. verify the claimed level;
5. compute power at alternatives.

Exact methods are only exact if the probability calculation and model assumptions are correct.
$stat102_m06_l32_s18$,
  180,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s19-misconception',
  'misconception',
  'Critical-region misconceptions',
  $stat102_m06_l32_s19$
Common errors include:

- calling a conservative test “exact size $\alpha$”;
- forgetting that size is a supremum over a composite null;
- choosing tails without reference to the alternative;
- using randomisation arguments without exchangeability;
- confusing exact finite-sample calibration with asymptotic approximation.
$stat102_m06_l32_s19$,
  190,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'stat-ug-102-l32-s20-mastery',
  'mastery_check',
  'Lesson 32 mastery synthesis',
  $stat102_m06_l32_s20$
A learner has mastered this lesson when they can construct and verify exact critical regions, distinguish size from level, explain conservative and randomised discrete tests and handle nuisance parameters through exact conditional or randomisation arguments.
$stat102_m06_l32_s20$,
  200,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s01-orientation',
  'orientation',
  'The p-value is itself a statistic before the data are observed',
  $stat102_m06_l33_s1$
A p-value is calculated from the random sample.

Therefore, before observing the data,

$$
P=P(X)
$$

is a random variable.

After observing $X=x$, the realised value

$$
p=P(x)
$$

is a fixed number.

Studying the sampling distribution of the p-value clarifies both validity and power.
$stat102_m06_l33_s1$,
  10,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s02-definition',
  'theory',
  'Definition through a testing family',
  $stat102_m06_l33_s2$
For a test statistic ordered so that larger values provide stronger evidence against $H_0$, an observed p-value often has the form

$$
p(x)
=
\sup_{\theta\in\Theta_0}
P_\theta(
T(X)\ge T(x)
).
$$

The supremum is needed when the null is composite.

The p-value measures extremeness relative to the null model and testing rule.
$stat102_m06_l33_s2$,
  20,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s03-tail',
  'theory',
  'Tail probability interpretation',
  $stat102_m06_l33_s3$
For a simple null with continuous statistic $T$,

$$
p
=
P_{\theta_0}(
T\ge T_{\mathrm{obs}}
).
$$

This is the null probability of obtaining a statistic at least as extreme as the observed one in the direction specified by the test.

It is not the probability that the null hypothesis is true.
$stat102_m06_l33_s3$,
  30,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s04-valid',
  'theory',
  'Validity condition for p-values',
  $stat102_m06_l33_s4$
A p-value is valid for a composite null if

$$
P_\theta(
P\le u
)
\le u
$$

for every

$$
u\in[0,1]
$$

and every

$$
\theta\in\Theta_0.
$$

This condition ensures that the decision rule

$$
P\le\alpha
$$

has Type I error at most $\alpha$.
$stat102_m06_l33_s4$,
  40,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s05-uniform',
  'theory',
  'Continuous exact p-values are Uniform under a simple null',
  $stat102_m06_l33_s5$
For a continuous simple-null test statistic with CDF $F_0$, define

$$
P
=
1-F_0(T).
$$

Under $H_0$,

$$
F_0(T)
\sim
U(0,1).
$$

Therefore

$$
P\sim U(0,1).
$$

This is the probability integral transform applied to the null test statistic.
$stat102_m06_l33_s5$,
  50,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s06-uniform-proof',
  'proof',
  'Proof of Uniform null p-values',
  $stat102_m06_l33_s6$
For

$$
0\le u\le1,
$$

consider

$$
P=1-F_0(T).
$$

Then

$$
P(P\le u)
=
P(
1-F_0(T)\le u
).
$$

Equivalently,

$$
P(
F_0(T)\ge1-u
).
$$

Since $F_0(T)\sim U(0,1)$,

$$
P(
F_0(T)\ge1-u
)
=
u.
$$

Hence

$$
P\sim U(0,1).
$$
$stat102_m06_l33_s6$,
  60,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s07-discrete',
  'theory',
  'Discrete exact p-values are generally super-uniform',
  $stat102_m06_l33_s7$
With discrete statistics, attainable p-values occur on a finite or countable set.

A valid exact p-value typically satisfies

$$
P_{\theta_0}(
P\le u
)
\le u,
$$

but equality need not hold.

The p-value distribution is then super-uniform or conservative.

This mirrors conservative exact critical regions.
$stat102_m06_l33_s7$,
  70,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s08-random',
  'theory',
  'Observed p-value versus p-value distribution',
  $stat102_m06_l33_s8$
The observed value may be

$$
p=0.032.
$$

That number is one realisation of a random variable.

Questions about calibration require studying

$$
\mathcal L_\theta(P),
$$

not merely the observed value.

Under alternatives, the distribution should shift toward zero for a useful test.
$stat102_m06_l33_s8$,
  80,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s09-not-posterior',
  'theory',
  'A p-value is not P(H₀ is true | data)',
  $stat102_m06_l33_s9$
The expression

$$
P(H_0\mid X=x)
$$

requires a probability model over hypotheses or parameters.

Ordinary frequentist hypothesis testing does not assign such a probability.

The p-value instead calculates a probability of data extremeness under null assumptions.
$stat102_m06_l33_s9$,
  90,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s10-conditional-error',
  'theory',
  'A p-value is not the probability that rejection is an error',
  $stat102_m06_l33_s10$
If a test rejects because

$$
p<0.05,
$$

it is incorrect to say there is a 5% probability the rejection is wrong.

The 5% calibration concerns repeated-sampling Type I error when the null is true and the pre-specified procedure is used.

It is not a posterior error probability for this specific decision.
$stat102_m06_l33_s10$,
  100,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s11-z-one',
  'worked_example',
  'One-sided z-test p-value',
  $stat102_m06_l33_s11$
Suppose the observed statistic is

$$
z_{\mathrm{obs}}.
$$

For

$$
H_1:\mu>\mu_0,
$$

the p-value is

$$
p
=
1-\Phi(
z_{\mathrm{obs}}
).
$$

Larger positive values of $z_{\mathrm{obs}}$ produce smaller p-values.
$stat102_m06_l33_s11$,
  110,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s12-z-two',
  'worked_example',
  'Two-sided z-test p-value',
  $stat102_m06_l33_s12$
For

$$
H_1:\mu\ne\mu_0,
$$

with symmetric standard normal null statistic,

$$
p
=
2[
1-\Phi(
|z_{\mathrm{obs}}|
)
].
$$

The factor two reflects extremeness in both directions.

Simply doubling a one-sided p-value is valid only when the testing construction has the corresponding symmetry.
$stat102_m06_l33_s12$,
  120,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s13-binomial',
  'worked_example',
  'Exact binomial p-values',
  $stat102_m06_l33_s13$
Suppose

$$
X\sim\operatorname{Binomial}(n,p_0)
$$

under a simple null and the alternative is

$$
p>p_0.
$$

For observed count $x$,

$$
p_{\mathrm{obs}}
=
P_{p_0}(X\ge x).
$$

Because $X$ is discrete, the resulting p-values take discrete values and are generally conservative.
$stat102_m06_l33_s13$,
  130,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s14-alpha-link',
  'theory',
  'p≤α is equivalent to rejection in the corresponding test family',
  $stat102_m06_l33_s14$
If the p-value is defined from a nested family of critical regions, then

$$
p(X)
\le
\alpha
$$

if and only if the level-$\alpha$ test rejects.

Therefore the validity condition

$$
P_\theta(
p(X)\le\alpha
)
\le\alpha
$$

is precisely Type I error control.
$stat102_m06_l33_s14$,
  140,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s15-pvalue-function',
  'theory',
  'The p-value as a function of a candidate null parameter',
  $stat102_m06_l33_s15$
For each candidate value $\theta_0$, compute

$$
p(\theta_0).
$$

The function

$$
\theta_0\mapsto p(\theta_0)
$$

summarises compatibility across parameter values.

The confidence set obtained by inversion is

$$
\{
\theta_0:
p(\theta_0)>\alpha
\}.
$$
$stat102_m06_l33_s15$,
  150,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s16-optional',
  'theory',
  'Calibration depends on the full sampling and stopping procedure',
  $stat102_m06_l33_s16$
A valid p-value is calibrated relative to a specified experiment and testing rule.

If the analyst repeatedly examines the data and stops when

$$
p<0.05
$$

without accounting for that stopping rule, the nominal p-value may no longer satisfy its advertised Type I error guarantee.

The procedure, not just the final formula, determines calibration.
$stat102_m06_l33_s16$,
  160,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s17-alt-distribution',
  'theory',
  'The p-value distribution under alternatives determines power',
  $stat102_m06_l33_s17$
For a level-$\alpha$ test,

$$
\pi(\theta)
=
P_\theta(
P\le\alpha
).
$$

Thus power at an alternative parameter value is the lower-tail probability of the p-value distribution under that alternative.

A powerful test produces p-values concentrated near zero when the alternative is true.
$stat102_m06_l33_s17$,
  170,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s18-simulation',
  'application',
  'Simulating p-value distributions',
  $stat102_m06_l33_s18$
To study calibration:

1. simulate many datasets under the null;
2. compute the p-value for each dataset;
3. inspect the empirical distribution;
4. verify

$$
P(p\le0.05)\approx0.05
$$

for a continuous exact test.

Then repeat under alternatives to visualise the shift toward smaller p-values.
$stat102_m06_l33_s18$,
  180,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s19-misconception',
  'misconception',
  'p-value misconceptions',
  $stat102_m06_l33_s19$
Common errors include:

- interpreting $p$ as the probability the null is true;
- interpreting $1-p$ as the probability the alternative is true;
- treating $p=0.049$ and $p=0.051$ as qualitatively different scientific evidence;
- ignoring discreteness;
- forgetting the testing direction;
- ignoring optional stopping or data-dependent test selection.
$stat102_m06_l33_s19$,
  190,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'stat-ug-102-l33-s20-mastery',
  'mastery_check',
  'Lesson 33 mastery synthesis',
  $stat102_m06_l33_s20$
A learner has mastered this lesson when they can define valid p-values, derive their Uniform null distribution in continuous simple-null problems, explain conservative discrete p-values, relate p-value distributions to power and avoid posterior-probability interpretations.
$stat102_m06_l33_s20$,
  200,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s01-orientation',
  'orientation',
  'Parametric tests arise from model-specific standardisation',
  $stat102_m06_l34_s1$
Many classical tests compare an estimator with its null value after standardising by its sampling uncertainty.

The exact reference distribution depends on:

- the sampling model;
- whether variance parameters are known;
- independence or pairing;
- equality or inequality of group variances;
- sample size.

The test formula is therefore inseparable from its assumptions.
$stat102_m06_l34_s1$,
  10,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s02-one-z',
  'worked_example',
  'One-sample z test',
  $stat102_m06_l34_s2$
For

$$
X_i\sim N(\mu,\sigma^2)
$$

with known $\sigma$, test

$$
H_0:\mu=\mu_0.
$$

Use

$$
Z
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}.
$$

Under $H_0$,

$$
Z\sim N(0,1).
$$

This yields exact one- and two-sided tests under the normal model.
$stat102_m06_l34_s2$,
  20,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s03-one-t',
  'worked_example',
  'One-sample t test',
  $stat102_m06_l34_s3$
When $\sigma$ is unknown and the sample is normal,

$$
T
=
\frac{
\bar X-\mu_0
}{
S/\sqrt n
}
\sim
t_{n-1}
$$

under the null.

The denominator estimates the unknown scale.

The exact $t$ reference distribution follows from normality and the independence of $\bar X$ and $S^2$.
$stat102_m06_l34_s3$,
  30,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s04-paired',
  'worked_example',
  'Paired t test',
  $stat102_m06_l34_s4$
For paired observations

$$
(X_i,Y_i),
$$

define

$$
D_i=X_i-Y_i.
$$

Testing equal paired means becomes

$$
H_0:E[D_i]=0.
$$

Use

$$
T
=
\frac{
\bar D
}{
S_D/\sqrt n
}.
$$

The pairs are the independent units; the two columns are not independent samples.
$stat102_m06_l34_s4$,
  40,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s05-two-z',
  'worked_example',
  'Two-sample z test with known variances',
  $stat102_m06_l34_s5$
Suppose independent samples satisfy

$$
X_i\sim N(\mu_1,\sigma_1^2),
\qquad
Y_j\sim N(\mu_2,\sigma_2^2),
$$

with known variances.

For

$$
H_0:\mu_1-\mu_2=\Delta_0,
$$

use

$$
Z
=
\frac{
(\bar X-\bar Y)-\Delta_0
}{
\sqrt{
\sigma_1^2/n_1+
\sigma_2^2/n_2
}
}.
$$

Under the null,

$$
Z\sim N(0,1).
$$
$stat102_m06_l34_s5$,
  50,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s06-pooled-t',
  'derivation',
  'Pooled two-sample t test under equal variances',
  $stat102_m06_l34_s6$
Assume independent normal samples with

$$
\sigma_1^2=\sigma_2^2=\sigma^2.
$$

The pooled variance estimator is

$$
S_p^2
=
\frac{
(n_1-1)S_1^2+
(n_2-1)S_2^2
}{
n_1+n_2-2
}.
$$

Then

$$
T
=
\frac{
(\bar X-\bar Y)-\Delta_0
}{
S_p
\sqrt{
1/n_1+1/n_2
}
}
\sim
t_{n_1+n_2-2}.
$$
$stat102_m06_l34_s6$,
  60,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s07-welch',
  'theory',
  'Welch t test does not assume equal variances',
  $stat102_m06_l34_s7$
For independent groups with unequal variances, use

$$
T
=
\frac{
(\bar X-\bar Y)-\Delta_0
}{
\sqrt{
S_1^2/n_1+
S_2^2/n_2
}
}.
$$

The null distribution is approximated by a Student $t$ distribution with Welch–Satterthwaite degrees of freedom.

Welch's procedure is generally preferable to automatic variance pooling when equality is doubtful.
$stat102_m06_l34_s7$,
  70,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s08-welch-df',
  'derivation',
  'Welch–Satterthwaite degrees of freedom',
  $stat102_m06_l34_s8$
Let

$$
a=\frac{S_1^2}{n_1},
\qquad
b=\frac{S_2^2}{n_2}.
$$

The approximate degrees of freedom are

$$
\nu
=
\frac{
(a+b)^2
}{
a^2/(n_1-1)+
b^2/(n_2-1)
}.
$$

The value need not be an integer.

Software commonly evaluates the $t$ distribution using this real-valued degrees-of-freedom parameter.
$stat102_m06_l34_s8$,
  80,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s09-f-test',
  'worked_example',
  'F test for two normal variances',
  $stat102_m06_l34_s9$
For independent normal samples,

$$
\frac{
S_1^2/\sigma_1^2
}{
S_2^2/\sigma_2^2
}
\sim
F_{n_1-1,n_2-1}.
$$

Under

$$
H_0:\sigma_1^2=\sigma_2^2,
$$

the statistic

$$
F=\frac{S_1^2}{S_2^2}
$$

has an $F$ distribution.

The test is sensitive to departures from normality.
$stat102_m06_l34_s9$,
  90,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s10-direction',
  'theory',
  'One-sided versus two-sided parametric tests',
  $stat102_m06_l34_s10$
The alternative hypothesis should be specified before examining the data.

For

$$
H_1:\mu>\mu_0,
$$

only sufficiently large positive statistics reject.

For

$$
H_1:\mu\ne\mu_0,
$$

both signs matter.

Choosing a one-sided test after observing the sign of the result invalidates the nominal calibration.
$stat102_m06_l34_s10$,
  100,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s11-assumptions',
  'theory',
  'Assumptions behind classical t procedures',
  $stat102_m06_l34_s11$
Classical exact t theory relies on normal sampling.

Additional structural assumptions include:

- independent observational units;
- correct paired versus independent design;
- equal variances for the pooled two-sample test.

Large-sample robustness can relax some distributional concerns, but it does not repair dependence or design errors.
$stat102_m06_l34_s11$,
  110,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s12-effect',
  'theory',
  'Testing should be accompanied by effect estimation',
  $stat102_m06_l34_s12$
A p-value answers a testing question.

It does not quantify the magnitude of the effect.

For a two-sample problem one should generally report:

$$
\widehat\Delta
=
\bar X-\bar Y
$$

together with a confidence interval.

This separates statistical evidence from scientific magnitude.
$stat102_m06_l34_s12$,
  120,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s13-duality',
  'theory',
  'Confidence-interval duality',
  $stat102_m06_l34_s13$
For a two-sided level-$\alpha$ test of

$$
H_0:\Delta=\Delta_0,
$$

the null is rejected exactly when the corresponding

$$
100(1-\alpha)\%
$$

confidence interval excludes $\Delta_0$, provided both procedures arise from the same pivotal or test construction.
$stat102_m06_l34_s13$,
  130,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s14-power-one',
  'derivation',
  'Power for the one-sample z test',
  $stat102_m06_l34_s14$
For a one-sided z test,

$$
\pi(\mu)
=
1-
\Phi\left[
z_{1-\alpha}
-
\frac{
(\mu-\mu_0)\sqrt n
}{\sigma}
\right].
$$

This formula determines the sample size required to detect a specified difference with desired power.

Replacing exact parameters with planning values turns inference theory into study design.
$stat102_m06_l34_s14$,
  140,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s15-allocation',
  'theory',
  'Two-sample allocation affects power',
  $stat102_m06_l34_s15$
For fixed total sample size

$$
N=n_1+n_2,
$$

the variance of the difference is

$$
\frac{\sigma_1^2}{n_1}
+
\frac{\sigma_2^2}{n_2}.
$$

When costs are equal and variances similar, balanced allocation is efficient.

With unequal variances or sampling costs, another allocation may minimise variance.
$stat102_m06_l34_s15$,
  150,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s16-robustness',
  'theory',
  'Robustness of mean-based tests',
  $stat102_m06_l34_s16$
Mean-based t procedures can tolerate moderate non-normality as sample size grows.

However, heavy tails, strong skewness or influential outliers can affect finite-sample behaviour.

Robustness depends on:

- sample size;
- distribution shape;
- balance;
- variance heterogeneity;
- the estimand itself.
$stat102_m06_l34_s16$,
  160,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s17-diagnostics',
  'application',
  'Design and assumption diagnostics',
  $stat102_m06_l34_s17$
Before choosing a parametric test, check:

1. what units are independent;
2. whether observations are paired;
3. whether the target is a mean difference;
4. whether variance equality is justified;
5. whether extreme skew or outliers make mean-based inference unstable;
6. whether an exact, asymptotic or robust procedure is being claimed.
$stat102_m06_l34_s17$,
  170,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s18-workflow',
  'application',
  'Parametric-test selection workflow',
  $stat102_m06_l34_s18$
A practical decision structure is:

- one mean + known variance → z test;
- one mean + unknown variance → one-sample t;
- paired means → t test on differences;
- two independent means + known variances → two-sample z;
- equal unknown variances → pooled t if justified;
- unequal or uncertain variances → Welch t.

The scientific design must be identified before the formula.
$stat102_m06_l34_s18$,
  180,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s19-misconception',
  'misconception',
  'Parametric-testing misconceptions',
  $stat102_m06_l34_s19$
Common errors include:

- using an independent two-sample test on paired data;
- pooling variances automatically;
- selecting one-sided testing after seeing the result;
- treating non-significance as equality;
- reporting only p-values without effect estimates;
- assuming large sample size repairs dependence violations.
$stat102_m06_l34_s19$,
  190,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'stat-ug-102-l34-s20-mastery',
  'mastery_check',
  'Lesson 34 mastery synthesis',
  $stat102_m06_l34_s20$
A learner has mastered this lesson when they can derive and select one-sample, paired, pooled and Welch procedures, identify their assumptions, connect tests to confidence intervals and quantify power and effect magnitude alongside significance.
$stat102_m06_l34_s20$,
  200,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s01-orientation',
  'orientation',
  'A testing problem is solved by structure, not by formula recognition',
  $stat102_m06_l35_s1$
A strong statistical analysis begins by translating the scientific question into a mathematical model.

The test statistic should emerge from:

- the estimand;
- the sampling design;
- the null and alternative;
- the stochastic model;
- the required error guarantee.

This lesson integrates the complete M06 framework into a systematic problem-solving method.
$stat102_m06_l35_s1$,
  10,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s02-claim',
  'application',
  'Step 1: identify the scientific claim',
  $stat102_m06_l35_s2$
Begin by stating the substantive question without statistical notation.

Examples include:

- is a new treatment mean higher than control?
- is an event rate above a regulatory threshold?
- is a proportion different from a benchmark?
- is a paired change nonzero?

Only after the scientific direction is clear should hypotheses be formalised.
$stat102_m06_l35_s2$,
  20,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s03-estimand',
  'application',
  'Step 2: identify the estimand and hypotheses',
  $stat102_m06_l35_s3$
Specify the parameter of interest.

For example,

$$
\Delta=\mu_1-\mu_2.
$$

Then define

$$
H_0:\Delta=0
$$

and an alternative such as

$$
H_1:\Delta\ne0.
$$

The estimand must correspond to the scientific claim.

A mathematically valid test of the wrong estimand is still the wrong analysis.
$stat102_m06_l35_s3$,
  30,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s04-model',
  'application',
  'Step 3: specify the sampling model',
  $stat102_m06_l35_s4$
State what is random and how observations arise.

Questions include:

- are units independent?
- are observations paired?
- are data counts, proportions or continuous measurements?
- is a normal model plausible?
- are variances known?
- is the sample generated by randomisation?

The null distribution cannot be justified without a sampling model.
$stat102_m06_l35_s4$,
  40,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s05-assumptions',
  'application',
  'Step 4: separate structural and distributional assumptions',
  $stat102_m06_l35_s5$
Structural assumptions include:

- independence;
- pairing;
- clustering;
- randomisation;
- exposure structure.

Distributional assumptions include:

- Normal;
- Binomial;
- Poisson;
- asymptotic approximations.

Structural violations often matter more severely than modest distributional departures.
$stat102_m06_l35_s5$,
  50,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s06-statistic',
  'application',
  'Step 5: choose or derive a test statistic',
  $stat102_m06_l35_s6$
The statistic should increase or decrease systematically as data become more supportive of the alternative.

Examples include:

$$
Z
=
\frac{
\widehat\theta-\theta_0
}{
\operatorname{SE}_0
},
$$

or an exact count statistic such as

$$
X\sim\operatorname{Binomial}(n,p_0).
$$

Choice of statistic determines how evidence is ordered.
$stat102_m06_l35_s6$,
  60,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s07-null-law',
  'application',
  'Step 6: derive the null distribution',
  $stat102_m06_l35_s7$
The reference distribution must be derived under

$$
H_0.
$$

It may be:

- exact;
- conditional exact;
- permutation-based;
- asymptotic.

The derivation should identify all nuisance parameters and explain how they are handled.
$stat102_m06_l35_s7$,
  70,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s08-critical',
  'application',
  'Step 7: construct the rejection region',
  $stat102_m06_l35_s8$
Choose a critical region $R$ satisfying

$$
\sup_{\theta\in\Theta_0}
P_\theta(
X\in R
)
\le\alpha.
$$

The location of $R$ must match the alternative.

For a directional alternative, concentrating rejection probability in the relevant tail generally increases power.
$stat102_m06_l35_s8$,
  80,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s09-size',
  'application',
  'Step 8: verify level and size',
  $stat102_m06_l35_s9$
Do not merely state that a test is “5%”.

Check whether:

$$
P_\theta(
\text{reject}
)
=
0.05
$$

at a simple null, or whether

$$
\sup_{\theta\in\Theta_0}
P_\theta(
\text{reject}
)
\le0.05
$$

for a composite null.

In discrete problems the achieved size may be below the nominal level.
$stat102_m06_l35_s9$,
  90,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s10-pvalue',
  'application',
  'Step 9: calculate and interpret the p-value',
  $stat102_m06_l35_s10$
Compute the tail probability according to the pre-specified test.

Report the observed p-value as evidence relative to the null testing model.

Do not interpret it as:

- $P(H_0\mid\text{data})$;
- the probability the result occurred by chance;
- the probability the decision is wrong.
$stat102_m06_l35_s10$,
  100,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s11-power',
  'application',
  'Step 10: examine power',
  $stat102_m06_l35_s11$
The inferential quality of a test cannot be understood from Type I error alone.

Calculate

$$
\pi(\theta)
=
P_\theta(
\text{reject}
)
$$

over scientifically relevant alternatives.

A non-significant result from a low-powered procedure is very different from a tightly estimated near-null effect.
$stat102_m06_l35_s11$,
  110,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s12-ci-check',
  'application',
  'Step 11: cross-check with a confidence interval',
  $stat102_m06_l35_s12$
When the test has a dual confidence procedure, verify that the conclusions agree.

For a two-sided level-$\alpha$ test,

$$
H_0:\theta=\theta_0
$$

should be rejected if the corresponding

$$
100(1-\alpha)\%
$$

confidence interval excludes $\theta_0$.

This is also a valuable implementation check.
$stat102_m06_l35_s12$,
  120,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s13-nuisance',
  'application',
  'Step 12: handle nuisance parameters explicitly',
  $stat102_m06_l35_s13$
Do not silently substitute nuisance estimates into an exact test unless the resulting null distribution remains justified.

Possible approaches include:

- exact conditioning;
- pivots;
- profile likelihood;
- Studentisation;
- worst-case null calibration;
- asymptotic approximation.

The method should be stated.
$stat102_m06_l35_s13$,
  130,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s14-boundary',
  'application',
  'Step 13: inspect boundaries and discreteness',
  $stat102_m06_l35_s14$
Parameters such as probabilities and rates have constrained spaces.

Discrete test statistics also produce non-continuous rejection probabilities.

Therefore inspect:

- parameter boundaries;
- unattainable significance levels;
- conservative exact tests;
- one-sided limits;
- failures of regular asymptotic theory.
$stat102_m06_l35_s14$,
  140,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s15-computation',
  'application',
  'Step 14: use computation as verification',
  $stat102_m06_l35_s15$
Computation can verify:

- tail probabilities;
- critical values;
- exact size;
- power curves;
- asymptotic approximations;
- Monte Carlo calibration.

Numerical output should support mathematical reasoning rather than replace it.
$stat102_m06_l35_s15$,
  150,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s16-interpretation',
  'application',
  'Step 15: write the inferential conclusion',
  $stat102_m06_l35_s16$
A complete conclusion should communicate:

- the estimated effect;
- uncertainty;
- the test statistic;
- p-value;
- direction;
- confidence interval where appropriate;
- assumptions;
- practical interpretation.

Statistical significance alone is not a scientific conclusion.
$stat102_m06_l35_s16$,
  160,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s17-normal-case',
  'worked_example',
  'Integrated case: normal mean superiority test',
  $stat102_m06_l35_s17$
Suppose

$$
X_i\sim N(\mu,\sigma^2)
$$

with known $\sigma$ and test

$$
H_0:\mu\le\mu_0
$$

against

$$
H_1:\mu>\mu_0.
$$

Use

$$
Z
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}.
$$

Reject if

$$
Z>z_{1-\alpha}.
$$

The power function is

$$
\pi(\mu)
=
1-
\Phi\left[
z_{1-\alpha}
-
\frac{
(\mu-\mu_0)\sqrt n
}{\sigma}
\right].
$$

This single example connects critical regions, size, p-values and power.
$stat102_m06_l35_s17$,
  170,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s18-binomial-case',
  'worked_example',
  'Integrated case: exact binomial benchmark test',
  $stat102_m06_l35_s18$
Suppose

$$
X\sim\operatorname{Binomial}(n,p)
$$

and test

$$
H_0:p\le p_0
$$

versus

$$
H_1:p>p_0.
$$

Choose integer $c$ so that

$$
P_{p_0}(X\ge c)\le\alpha.
$$

For observed $x$, the exact one-sided p-value is

$$
P_{p_0}(X\ge x).
$$

Power is

$$
\pi(p)
=
P_p(X\ge c).
$$

Discreteness typically makes the achieved size smaller than $\alpha$.
$stat102_m06_l35_s18$,
  180,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s19-misconception',
  'misconception',
  'Problem-solving misconceptions',
  $stat102_m06_l35_s19$
Common errors include:

- choosing a test before defining the estimand;
- ignoring the sampling design;
- computing a p-value without stating the alternative;
- assuming nominal $\alpha$ equals achieved size;
- skipping power analysis;
- using software defaults without understanding their assumptions;
- reporting statistical significance without effect magnitude.
$stat102_m06_l35_s19$,
  190,
  'draft'
);

insert into public.academic_lesson_sections
(
  lesson_id,
  section_key,
  section_type,
  title,
  body,
  sort_order,
  lifecycle_status
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'stat-ug-102-l35-s20-mastery',
  'mastery_check',
  'M06 mastery synthesis',
  $stat102_m06_l35_s20$
A learner has mastered M06 when they can formulate tests using parameter spaces and test functions, derive Type I and Type II errors and complete power functions, construct exact and approximate critical regions, interpret p-values as calibrated random variables and solve one- and two-sample testing problems from first principles.
$stat102_m06_l35_s20$,
  200,
  'draft'
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'teaching_strategy',
  'M06 · L30 · Teaching progression',
  $stat102_m06_l30_ti1$
Start from parameter-space partitions and only then introduce statistics, rejection regions and test functions.
$stat102_m06_l30_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'explanation_variant',
  'M06 · L30 · Alternative explanation',
  $stat102_m06_l30_ti2$
Present a test as a rule mapping every possible dataset to a rejection probability.
$stat102_m06_l30_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'misconception',
  'M06 · L30 · Misconception diagnostic',
  $stat102_m06_l30_ti3$
Ask whether failing to reject H0 means H0 has been shown to be true.
$stat102_m06_l30_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'diagnostic_question',
  'M06 · L30 · Mathematical diagnostic',
  $stat102_m06_l30_ti4$
Construct one-sided and two-sided z-test functions and verify their level.
$stat102_m06_l30_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'intervention_strategy',
  'M06 · L30 · Intervention strategy',
  $stat102_m06_l30_ti5$
Require students to write Θ0 and Θ1 before selecting a test statistic.
$stat102_m06_l30_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'socratic_sequence',
  'M06 · L30 · Socratic sequence',
  $stat102_m06_l30_ti6$
What parameter values define the null, what data patterns contradict them, and how will rejection probability be controlled?
$stat102_m06_l30_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'diagnostic_question',
  'M06 · L30 · Composite-null diagnostic',
  $stat102_m06_l30_ti7$
Ask where the largest null rejection probability occurs for H0: μ≤μ0.
$stat102_m06_l30_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'explanation_variant',
  'M06 · L30 · Randomisation explanation',
  $stat102_m06_l30_ti8$
Use a discrete test to show why φ(x) may lie strictly between zero and one.
$stat102_m06_l30_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'teaching_strategy',
  'M06 · L30 · Decision-language discipline',
  $stat102_m06_l30_ti9$
Use reject versus fail to reject consistently and prohibit unsupported acceptance language.
$stat102_m06_l30_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=30
limit 1
),
  'mastery_criterion',
  'M06 · L30 · Mastery criterion',
  $stat102_m06_l30_ti10$
Learner formalises testing problems using parameter spaces, test functions, size and level.
$stat102_m06_l30_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'teaching_strategy',
  'M06 · L31 · Teaching progression',
  $stat102_m06_l31_ti1$
Build the complete rejection probability function before separating Type I error, Type II error and power.
$stat102_m06_l31_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'explanation_variant',
  'M06 · L31 · Alternative explanation',
  $stat102_m06_l31_ti2$
Use one power curve and label its null and alternative regions rather than treating error rates as disconnected definitions.
$stat102_m06_l31_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'misconception',
  'M06 · L31 · Misconception diagnostic',
  $stat102_m06_l31_ti3$
Ask whether 1−α is the power of a level-α test.
$stat102_m06_l31_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'diagnostic_question',
  'M06 · L31 · Mathematical diagnostic',
  $stat102_m06_l31_ti4$
Derive the one-sided normal power function and solve it for sample size.
$stat102_m06_l31_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'intervention_strategy',
  'M06 · L31 · Intervention strategy',
  $stat102_m06_l31_ti5$
Require every power statement to include a specific alternative effect and sample size.
$stat102_m06_l31_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'socratic_sequence',
  'M06 · L31 · Socratic sequence',
  $stat102_m06_l31_ti6$
How does the rejection probability change as the true parameter moves away from the null boundary?
$stat102_m06_l31_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'diagnostic_question',
  'M06 · L31 · Design diagnostic',
  $stat102_m06_l31_ti7$
Calculate how power changes when n quadruples while effect size and variance remain fixed.
$stat102_m06_l31_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'explanation_variant',
  'M06 · L31 · Signal-to-noise explanation',
  $stat102_m06_l31_ti8$
Express power through standardised separation √n(θ−θ0)/σ.
$stat102_m06_l31_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'teaching_strategy',
  'M06 · L31 · Simulation bridge',
  $stat102_m06_l31_ti9$
Verify analytic power curves through repeated simulated experiments.
$stat102_m06_l31_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=31
limit 1
),
  'mastery_criterion',
  'M06 · L31 · Mastery criterion',
  $stat102_m06_l31_ti10$
Learner derives power functions and uses them for principled study design.
$stat102_m06_l31_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'teaching_strategy',
  'M06 · L32 · Teaching progression',
  $stat102_m06_l32_ti1$
Move from continuous exact critical regions to discrete conservative and randomised tests.
$stat102_m06_l32_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'explanation_variant',
  'M06 · L32 · Alternative explanation',
  $stat102_m06_l32_ti2$
Describe the critical region as a probability budget that cannot exceed α under the null.
$stat102_m06_l32_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'misconception',
  'M06 · L32 · Misconception diagnostic',
  $stat102_m06_l32_ti3$
Ask whether every level-0.05 test has size exactly 0.05.
$stat102_m06_l32_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'diagnostic_question',
  'M06 · L32 · Mathematical diagnostic',
  $stat102_m06_l32_ti4$
Construct an exact binomial rejection region and calculate its achieved size.
$stat102_m06_l32_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'intervention_strategy',
  'M06 · L32 · Intervention strategy',
  $stat102_m06_l32_ti5$
Require worst-case null probability checks for composite hypotheses.
$stat102_m06_l32_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'socratic_sequence',
  'M06 · L32 · Socratic sequence',
  $stat102_m06_l32_ti6$
Which outcomes are most incompatible with H0 and how much null probability do they consume?
$stat102_m06_l32_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'diagnostic_question',
  'M06 · L32 · Randomisation diagnostic',
  $stat102_m06_l32_ti7$
Derive the boundary randomisation probability needed to attain exact α.
$stat102_m06_l32_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'explanation_variant',
  'M06 · L32 · Conditional explanation',
  $stat102_m06_l32_ti8$
Use nuisance conditioning to explain the logic behind exact conditional tests.
$stat102_m06_l32_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'teaching_strategy',
  'M06 · L32 · Software verification',
  $stat102_m06_l32_ti9$
Enumerate the discrete null distribution and verify rejection probabilities numerically.
$stat102_m06_l32_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=32
limit 1
),
  'mastery_criterion',
  'M06 · L32 · Mastery criterion',
  $stat102_m06_l32_ti10$
Learner constructs exact, conservative and randomised critical regions with correct size control.
$stat102_m06_l32_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'teaching_strategy',
  'M06 · L33 · Teaching progression',
  $stat102_m06_l33_ti1$
Treat p-values first as random variables, then derive observed tail probabilities and calibration.
$stat102_m06_l33_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'explanation_variant',
  'M06 · L33 · Alternative explanation',
  $stat102_m06_l33_ti2$
Show a histogram of null p-values before interpreting a single observed value.
$stat102_m06_l33_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'misconception',
  'M06 · L33 · Misconception diagnostic',
  $stat102_m06_l33_ti3$
Ask whether p=0.03 means there is a 3% probability H0 is true.
$stat102_m06_l33_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'diagnostic_question',
  'M06 · L33 · Mathematical diagnostic',
  $stat102_m06_l33_ti4$
Prove Uniform(0,1) null p-values using the probability integral transform.
$stat102_m06_l33_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'intervention_strategy',
  'M06 · L33 · Intervention strategy',
  $stat102_m06_l33_ti5$
Separate the sampling probability statement from posterior probability language.
$stat102_m06_l33_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'socratic_sequence',
  'M06 · L33 · Socratic sequence',
  $stat102_m06_l33_ti6$
Under repeated null experiments, how often should valid p-values fall below 0.01, 0.05 and 0.10?
$stat102_m06_l33_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'diagnostic_question',
  'M06 · L33 · Discrete diagnostic',
  $stat102_m06_l33_ti7$
Explain why exact discrete p-values are super-uniform rather than exactly Uniform.
$stat102_m06_l33_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'explanation_variant',
  'M06 · L33 · Power explanation',
  $stat102_m06_l33_ti8$
Interpret power as Pθ(p≤α) under an alternative.
$stat102_m06_l33_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'teaching_strategy',
  'M06 · L33 · Procedure awareness',
  $stat102_m06_l33_ti9$
Include stopping rules and data-dependent testing choices in calibration discussions.
$stat102_m06_l33_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=33
limit 1
),
  'mastery_criterion',
  'M06 · L33 · Mastery criterion',
  $stat102_m06_l33_ti10$
Learner derives, simulates and correctly interprets valid p-values.
$stat102_m06_l33_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'teaching_strategy',
  'M06 · L34 · Teaching progression',
  $stat102_m06_l34_ti1$
Organise classical tests by study design before presenting formulas.
$stat102_m06_l34_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'explanation_variant',
  'M06 · L34 · Alternative explanation',
  $stat102_m06_l34_ti2$
Use a decision tree separating one sample, paired samples and independent samples.
$stat102_m06_l34_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'misconception',
  'M06 · L34 · Misconception diagnostic',
  $stat102_m06_l34_ti3$
Ask whether paired observations can be analysed as two independent groups.
$stat102_m06_l34_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'diagnostic_question',
  'M06 · L34 · Mathematical diagnostic',
  $stat102_m06_l34_ti4$
Derive pooled and Welch standard errors and identify their different assumptions.
$stat102_m06_l34_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'intervention_strategy',
  'M06 · L34 · Intervention strategy',
  $stat102_m06_l34_ti5$
Require the independent observational unit to be identified before selecting a test.
$stat102_m06_l34_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'socratic_sequence',
  'M06 · L34 · Socratic sequence',
  $stat102_m06_l34_ti6$
What is the estimand, which units are independent, and which variance assumptions are justified?
$stat102_m06_l34_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'diagnostic_question',
  'M06 · L34 · Degrees-of-freedom diagnostic',
  $stat102_m06_l34_ti7$
Compute Welch–Satterthwaite degrees of freedom from sample variances and sizes.
$stat102_m06_l34_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'explanation_variant',
  'M06 · L34 · Effect-estimation explanation',
  $stat102_m06_l34_ti8$
Pair every testing result with its estimated mean difference and confidence interval.
$stat102_m06_l34_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'teaching_strategy',
  'M06 · L34 · Robustness discipline',
  $stat102_m06_l34_ti9$
Distinguish distributional robustness from violations of dependence or study design.
$stat102_m06_l34_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=34
limit 1
),
  'mastery_criterion',
  'M06 · L34 · Mastery criterion',
  $stat102_m06_l34_ti10$
Learner chooses and derives the correct parametric test from the design and assumptions.
$stat102_m06_l34_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'teaching_strategy',
  'M06 · L35 · Teaching progression',
  $stat102_m06_l35_ti1$
Require a fixed 15-step analysis workflow from scientific question through interpretation.
$stat102_m06_l35_ti1$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  10
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'explanation_variant',
  'M06 · L35 · Alternative explanation',
  $stat102_m06_l35_ti2$
Treat every hypothesis-testing problem as model construction followed by probability calibration.
$stat102_m06_l35_ti2$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  20
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'misconception',
  'M06 · L35 · Misconception diagnostic',
  $stat102_m06_l35_ti3$
Present a p-value and ask whether the test can be interpreted without knowing the design and alternative.
$stat102_m06_l35_ti3$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  30
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'diagnostic_question',
  'M06 · L35 · Mathematical diagnostic',
  $stat102_m06_l35_ti4$
Solve complete normal and binomial testing cases including size, p-value, power and confidence interval.
$stat102_m06_l35_ti4$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  40
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'intervention_strategy',
  'M06 · L35 · Intervention strategy',
  $stat102_m06_l35_ti5$
If a learner jumps directly to a formula, return them to estimand, design and parameter-space specification.
$stat102_m06_l35_ti5$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  50
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'socratic_sequence',
  'M06 · L35 · Socratic sequence',
  $stat102_m06_l35_ti6$
What is being estimated, what is random, what is the null law, and what error guarantee is required?
$stat102_m06_l35_ti6$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  60
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'diagnostic_question',
  'M06 · L35 · Audit diagnostic',
  $stat102_m06_l35_ti7$
Given software output, reconstruct the actual test and identify every assumption required.
$stat102_m06_l35_ti7$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  70
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'explanation_variant',
  'M06 · L35 · Computational explanation',
  $stat102_m06_l35_ti8$
Use simulation to audit size and power after deriving the analytic test.
$stat102_m06_l35_ti8$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  80
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'teaching_strategy',
  'M06 · L35 · Reporting discipline',
  $stat102_m06_l35_ti9$
Require effect estimate, uncertainty, test statistic, p-value, assumptions and scientific interpretation.
$stat102_m06_l35_ti9$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  90
);

insert into public.academic_teaching_intelligence
(
  lesson_id,
  intelligence_type,
  title,
  body,
  intended_for,
  learner_level,
  rigor_level,
  lifecycle_status,
  sort_order
)
values
(
  (
select l.id
from public.academic_lessons l
join public.academic_course_modules m
  on m.id=l.module_id
where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
  and m.module_key='M06'
  and l.lesson_number=35
limit 1
),
  'mastery_criterion',
  'M06 · L35 · Mastery criterion',
  $stat102_m06_l35_ti10$
Learner solves unfamiliar testing problems from first principles without relying on formula recognition.
$stat102_m06_l35_ti10$,
  'tutor_and_ai',
  'undergraduate',
  5,
  'draft',
  100
);

do $verify$
declare
  v_sections integer;
  v_ti integer;
  v_min_sections integer;
  v_max_sections integer;
  v_min_ti integer;
  v_max_ti integer;
  v_bad_sections integer;
  v_bad_ti integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06';

  select min(n),max(n)
  into v_min_sections,v_max_sections
  from (
    select
      l.id,
      count(s.id) as n
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id=l.module_id
    left join public.academic_lesson_sections s
      on s.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M06'
    group by l.id
  ) q;

  select min(n),max(n)
  into v_min_ti,v_max_ti
  from (
    select
      l.id,
      count(ti.id) as n
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id=l.module_id
    left join public.academic_teaching_intelligence ti
      on ti.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M06'
    group by l.id
  ) q;

  select count(*)
  into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M06'
    and ti.lifecycle_status <> 'draft';

  if v_sections <> 120 then
    raise exception
      'M06 expected 120 sections, found %',
      v_sections;
  end if;

  if v_ti <> 60 then
    raise exception
      'M06 expected 60 TI records, found %',
      v_ti;
  end if;

  if v_min_sections <> 20
     or v_max_sections <> 20
  then
    raise exception
      'M06 expected 20 sections per lesson. min=%, max=%',
      v_min_sections,
      v_max_sections;
  end if;

  if v_min_ti <> 10
     or v_max_ti <> 10
  then
    raise exception
      'M06 expected 10 TI per lesson. min=%, max=%',
      v_min_ti,
      v_max_ti;
  end if;

  if v_bad_sections <> 0
     or v_bad_ti <> 0
  then
    raise exception
      'M06 expected all draft. bad sections=%, bad TI=%',
      v_bad_sections,
      v_bad_ti;
  end if;

end;
$verify$;

commit;
