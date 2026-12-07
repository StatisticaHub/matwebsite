
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M05 · Confidence Sets & Interval Estimation
-- Scholarly Teaching Pack v1
--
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
    and m.module_key='M05'
    and l.lesson_number between 24 and 29
    and l.lifecycle_status='draft';

  if v_lessons <> 6 then
    raise exception
      'STAT-UG-102 M05 expected 6 draft lessons, found %',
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
    and m.module_key='M05';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M05';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'M05 requires empty shells. sections=%, TI=%',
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s01-orientation',
  'orientation',
  'Confidence sets are random procedures before the data are observed',
  $stat102_m05_l24_s1$
A confidence set is a random set

$$
C(X)
\subseteq
\Theta
$$

constructed from the sample.

Before the data are observed, $C(X)$ is random because it depends on the random sample.

After observing $X=x$, the realised set

$$
C(x)
$$

is fixed.

This distinction is fundamental to frequentist confidence inference.
$stat102_m05_l24_s1$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s02-random-set',
  'theory',
  'A confidence interval is a special confidence set',
  $stat102_m05_l24_s2$
For a scalar parameter $\theta$, a two-sided confidence interval often has the form

$$
C(X)
=
[L(X),U(X)].
$$

Both endpoints are statistics.

More generally, for vector parameters, confidence sets may be ellipses, regions or disconnected subsets of parameter space.

The central frequentist property is coverage probability, not geometric shape.
$stat102_m05_l24_s2$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s03-coverage',
  'theory',
  'Coverage probability',
  $stat102_m05_l24_s3$
The coverage probability of a confidence procedure is

$$
P_\theta\{
\theta\in C(X)
\}.
$$

A procedure has confidence coefficient at least $1-\alpha$ when

$$
P_\theta\{
\theta\in C(X)
\}
\ge
1-\alpha
$$

for every

$$
\theta\in\Theta.
$$

For an exact procedure, the coverage may equal $1-\alpha$ for every parameter value.
$stat102_m05_l24_s3$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s04-realised',
  'theory',
  'The realised interval does not have repeated-sampling probability',
  $stat102_m05_l24_s4$
After observing data $x$, suppose the realised interval is

$$
[a,b].
$$

In the frequentist model, $\theta$ is fixed.

Therefore, after the interval is realised, either

$$
\theta\in[a,b]
$$

or it is not.

The statement “there is a 95% probability that $\theta$ lies in this realised interval” is not the standard frequentist interpretation.
$stat102_m05_l24_s4$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s05-coefficient',
  'theory',
  'Confidence level and confidence coefficient',
  $stat102_m05_l24_s5$
A nominal $100(1-\alpha)\%$ confidence procedure is designed so that

$$
P_\theta\{
\theta\in C(X)
\}
\approx
1-\alpha
$$

or, for an exact construction,

$$
P_\theta\{
\theta\in C(X)
\}
=
1-\alpha.
$$

The probability statement concerns the random procedure across repeated samples generated at the fixed parameter value.
$stat102_m05_l24_s5$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s06-exact-approx',
  'theory',
  'Exact and approximate coverage',
  $stat102_m05_l24_s6$
An exact confidence procedure satisfies its advertised coverage under the stated finite-sample model.

An approximate procedure satisfies

$$
P_\theta\{
\theta\in C_n(X)
\}
\to
1-\alpha
$$

as sample size grows, or is otherwise calibrated approximately.

Large-sample normal intervals are generally approximate.

Intervals derived from exact pivots can have exact finite-sample coverage.
$stat102_m05_l24_s6$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s07-normal-known',
  'worked_example',
  'Normal mean with known variance',
  $stat102_m05_l24_s7$
Suppose

$$
X_1,\ldots,X_n
\overset{iid}{\sim}
N(\mu,\sigma^2)
$$

with $\sigma$ known.

Then

$$
Z
=
\frac{
\bar X-\mu
}{
\sigma/\sqrt n
}
\sim
N(0,1).
$$

Hence

$$
P\left(
-z_{1-\alpha/2}
\le
Z
\le
z_{1-\alpha/2}
\right)
=
1-\alpha.
$$

Rearranging gives

$$
\bar X
\pm
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$
$stat102_m05_l24_s7$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s08-normal-proof',
  'proof',
  'Exact coverage proof for the known-variance normal interval',
  $stat102_m05_l24_s8$
Define

$$
C(X)
=
\left[
\bar X-z_{1-\alpha/2}\frac{\sigma}{\sqrt n},
\;
\bar X+z_{1-\alpha/2}\frac{\sigma}{\sqrt n}
\right].
$$

Then

$$
\mu\in C(X)
$$

if and only if

$$
\left|
\frac{\bar X-\mu}
{\sigma/\sqrt n}
\right|
\le
z_{1-\alpha/2}.
$$

The standardised statistic is exactly $N(0,1)$.

Therefore

$$
P_\mu\{
\mu\in C(X)
\}
=
1-\alpha.
$$
$stat102_m05_l24_s8$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s09-one-sided',
  'theory',
  'One-sided confidence bounds',
  $stat102_m05_l24_s9$
A lower confidence bound has the form

$$
[L(X),\infty)
$$

and satisfies

$$
P_\theta\{
L(X)\le\theta
\}
\ge
1-\alpha.
$$

An upper bound has the form

$$
(-\infty,U(X)]
$$

with

$$
P_\theta\{
\theta\le U(X)
\}
\ge
1-\alpha.
$$

One-sided procedures allocate all tail probability to one side.
$stat102_m05_l24_s9$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s10-general-set',
  'theory',
  'Confidence regions for vector parameters',
  $stat102_m05_l24_s10$
For

$$
\theta\in\mathbb R^p,
$$

a confidence region is a random subset

$$
C(X)\subseteq\mathbb R^p
$$

satisfying a coverage requirement.

For approximately normal estimators,

$$
\widehat\theta
\approx
N_p(
\theta,\Sigma
),
$$

quadratic forms often generate ellipsoidal confidence regions.
$stat102_m05_l24_s10$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s11-width',
  'theory',
  'Interval width measures precision, not coverage alone',
  $stat102_m05_l24_s11$
For

$$
C(X)=[L(X),U(X)],
$$

the width is

$$
W(X)=U(X)-L(X).
$$

Two procedures may have identical coverage but very different expected widths.

A useful interval procedure therefore balances:

- adequate coverage;
- short expected length;
- stability;
- interpretability.
$stat102_m05_l24_s11$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s12-sample-size',
  'derivation',
  'Sample size and confidence width',
  $stat102_m05_l24_s12$
For a normal mean with known variance, the two-sided interval width is

$$
W
=
2z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$

To achieve half-width at most $d$,

$$
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}
\le d.
$$

Thus

$$
n
\ge
\left(
\frac{
z_{1-\alpha/2}\sigma
}{d}
\right)^2.
$$

Precision improves only at the square-root rate.
$stat102_m05_l24_s12$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s13-equivariance',
  'theory',
  'Confidence sets under one-to-one transformations',
  $stat102_m05_l24_s13$
Suppose

$$
\eta=g(\theta)
$$

is one-to-one and monotone.

If

$$
[L,U]
$$

is a confidence interval for $\theta$, then transforming the endpoints appropriately gives a confidence interval for $\eta$.

For increasing $g$,

$$
[g(L),g(U)].
$$

For decreasing $g$, the endpoint order reverses.
$stat102_m05_l24_s13$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s14-nuisance',
  'theory',
  'Nuisance parameters complicate exact coverage',
  $stat102_m05_l24_s14$
Suppose the parameter is

$$
(\psi,\lambda)
$$

and inference concerns $\psi$.

A confidence procedure for $\psi$ should ideally satisfy

$$
P_{\psi,\lambda}\{
\psi\in C(X)
\}
\ge
1-\alpha
$$

for all nuisance values $\lambda$.

Exact elimination of nuisance parameters is often difficult.

Pivots, conditioning, profiling and asymptotic approximations are common solutions.
$stat102_m05_l24_s14$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s15-simultaneous',
  'theory',
  'Marginal and simultaneous confidence differ',
  $stat102_m05_l24_s15$
Suppose separate intervals $C_1,\ldots,C_k$ each have 95% marginal coverage.

It does not follow that

$$
P(
\theta_j\in C_j
\text{ for all }j
)
=
0.95.
$$

Simultaneous confidence procedures control joint coverage across several parameters or contrasts.

Multiplicity therefore matters for confidence statements as well as hypothesis tests.
$stat102_m05_l24_s15$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s16-conditional',
  'theory',
  'Conditional versus unconditional coverage',
  $stat102_m05_l24_s16$
A standard frequentist confidence procedure is calibrated unconditionally:

$$
P_\theta\{
\theta\in C(X)
\}.
$$

One may also study coverage conditional on ancillary or design variables.

Conditional and unconditional guarantees need not coincide.

Understanding which sampling distribution defines the confidence statement is part of specifying the inferential procedure.
$stat102_m05_l24_s16$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s17-coverage-function',
  'theory',
  'The coverage function',
  $stat102_m05_l24_s17$
For a procedure $C$ define

$$
\gamma(\theta)
=
P_\theta\{
\theta\in C(X)
\}.
$$

An ideal exact $1-\alpha$ procedure has

$$
\gamma(\theta)=1-\alpha
$$

throughout the parameter space.

Discrete procedures often have conservative, oscillating coverage functions because exact equality cannot be achieved at every parameter value.
$stat102_m05_l24_s17$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s18-simulation',
  'application',
  'Empirical coverage diagnostics',
  $stat102_m05_l24_s18$
Coverage can be studied computationally.

For each parameter value $\theta$:

1. simulate many samples;
2. compute the confidence interval from each sample;
3. record whether each interval contains $\theta$;
4. estimate coverage by the containment proportion;
5. repeat over a parameter grid.

Simulation is especially valuable for approximate or complicated intervals.
$stat102_m05_l24_s18$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s19-misconception',
  'misconception',
  'Confidence-interval misconceptions',
  $stat102_m05_l24_s19$
Common errors include:

- assigning 95% probability to a realised frequentist interval;
- confusing confidence level with the probability the model is correct;
- interpreting wider intervals as having failed;
- assuming nominal and actual coverage are identical;
- forgetting nuisance parameters;
- using marginal intervals as though they give simultaneous coverage.
$stat102_m05_l24_s19$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'stat-ug-102-l24-s20-mastery',
  'mastery_check',
  'Lesson 24 mastery synthesis',
  $stat102_m05_l24_s20$
A learner has mastered this lesson when they can define confidence sets as random procedures, distinguish realised intervals from repeated-sampling coverage, prove exact coverage in a normal model, interpret interval width and diagnose approximate coverage computationally.
$stat102_m05_l24_s20$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s01-orientation',
  'orientation',
  'Pivots convert sampling distributions into confidence procedures',
  $stat102_m05_l25_s1$
A pivotal quantity is a function

$$
Q(X,\theta)
$$

whose sampling distribution does not depend on unknown parameters.

If constants $a$ and $b$ satisfy

$$
P\{
a\le Q(X,\theta)\le b
\}
=
1-\alpha,
$$

then solving the inequalities for $\theta$ can produce an exact confidence set.
$stat102_m05_l25_s1$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s02-definition',
  'theory',
  'Definition of a pivotal quantity',
  $stat102_m05_l25_s2$
A statistic involving both the data and parameter,

$$
Q(X,\theta),
$$

is pivotal if its distribution is fully known and free of unknown parameters.

The pivot itself usually is not a statistic because it contains $\theta$.

Its value cannot generally be computed until a candidate parameter value is specified.
$stat102_m05_l25_s2$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s03-inversion',
  'theory',
  'Pivot inversion principle',
  $stat102_m05_l25_s3$
Suppose

$$
P_\theta\{
a\le Q(X,\theta)\le b
\}
=
1-\alpha
$$

for all $\theta$.

Define

$$
C(X)
=
\{
\theta:
a\le Q(X,\theta)\le b
\}.
$$

Then

$$
P_\theta\{
\theta\in C(X)
\}
=
1-\alpha.
$$

Thus exact pivot probabilities become exact confidence sets by algebraic inversion.
$stat102_m05_l25_s3$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s04-normal-pivot',
  'worked_example',
  'Normal mean pivot with known variance',
  $stat102_m05_l25_s4$
For

$$
X_i\sim N(\mu,\sigma^2)
$$

with known $\sigma$,

$$
Q
=
\frac{
\bar X-\mu
}{
\sigma/\sqrt n
}
\sim
N(0,1).
$$

This distribution contains no unknown parameter.

Therefore $Q$ is a pivot.
$stat102_m05_l25_s4$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s05-normal-invert',
  'derivation',
  'Deriving the exact normal interval by pivot inversion',
  $stat102_m05_l25_s5$
Start from

$$
P\left(
-z_{1-\alpha/2}
\le
\frac{\bar X-\mu}{\sigma/\sqrt n}
\le
z_{1-\alpha/2}
\right)
=
1-\alpha.
$$

Multiplying by $\sigma/\sqrt n$ and rearranging gives

$$
P\left(
\bar X-z_{1-\alpha/2}\frac{\sigma}{\sqrt n}
\le
\mu
\le
\bar X+z_{1-\alpha/2}\frac{\sigma}{\sqrt n}
\right)
=
1-\alpha.
$$
$stat102_m05_l25_s5$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s06-exp-gamma',
  'derivation',
  'Exact pivot for an exponential rate',
  $stat102_m05_l25_s6$
Suppose

$$
X_i\overset{iid}{\sim}\operatorname{Exp}(\lambda)
$$

with rate $\lambda$.

Then

$$
S=\sum X_i
\sim
\operatorname{Gamma}
(n,\text{ rate }\lambda).
$$

Therefore

$$
2\lambda S
\sim
\chi^2_{2n}.
$$

Hence

$$
Q=2\lambda S
$$

is a pivot.
$stat102_m05_l25_s6$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s07-exp-ci',
  'derivation',
  'Exact exponential-rate confidence interval',
  $stat102_m05_l25_s7$
Let

$$
q_L=\chi^2_{2n,\alpha/2},
\qquad
q_U=\chi^2_{2n,1-\alpha/2}.
$$

Then

$$
P(
q_L
\le
2\lambda S
\le
q_U
)
=
1-\alpha.
$$

Since $S>0$,

$$
P\left(
\frac{q_L}{2S}
\le
\lambda
\le
\frac{q_U}{2S}
\right)
=
1-\alpha.
$$
$stat102_m05_l25_s7$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s08-uniform-pivot',
  'derivation',
  'A Uniform endpoint pivot',
  $stat102_m05_l25_s8$
Suppose

$$
X_i\sim U(0,\theta)
$$

and let

$$
M=X_{(n)}.
$$

Then for $0<m<\theta$,

$$
P_\theta(M\le m)
=
\left(
\frac m\theta
\right)^n.
$$

Therefore

$$
\frac M\theta
$$

has CDF

$$
P\left(
\frac M\theta\le u
\right)
=
u^n,
\qquad 0\le u\le1,
$$

which does not depend on $\theta$.
$stat102_m05_l25_s8$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s09-uniform-ci',
  'worked_example',
  'One-sided exact interval for a Uniform endpoint',
  $stat102_m05_l25_s9$
Choose $c$ so that

$$
P\left(
\frac M\theta\ge c
\right)
=
1-\alpha.
$$

Since

$$
P(M/\theta<c)=c^n,
$$

take

$$
c=\alpha^{1/n}.
$$

Then

$$
P\left(
M
\le
\theta
\le
\frac{M}{\alpha^{1/n}}
\right)
=
1-\alpha.
$$
$stat102_m05_l25_s9$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s10-transform',
  'theory',
  'Monotone transformation of a pivot',
  $stat102_m05_l25_s10$
If $Q(X,\theta)$ is pivotal and $g$ is one-to-one, then

$$
g(Q(X,\theta))
$$

is also pivotal.

This can produce more convenient algebra.

However, the resulting confidence set depends on how probability is allocated within the pivotal distribution.
$stat102_m05_l25_s10$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s11-asymmetric',
  'theory',
  'Equal-tailed intervals are not the only pivotal intervals',
  $stat102_m05_l25_s11$
Suppose

$$
Q\sim F_Q
$$

is a pivot.

One may choose $a,b$ satisfying

$$
P(a\le Q\le b)=1-\alpha.
$$

Equal tails choose

$$
P(Q<a)
=
P(Q>b)
=
\alpha/2.
$$

But asymmetric tail allocations may yield shorter or scientifically preferable intervals.
$stat102_m05_l25_s11$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s12-nuisance-free',
  'theory',
  'A useful pivot eliminates nuisance parameters',
  $stat102_m05_l25_s12$
A quantity is not fully pivotal if its distribution still depends on an unknown nuisance parameter.

A central goal in exact interval construction is therefore to find a transformation whose sampling distribution is free of all unknown quantities.

Student's $t$ statistic is a major example.
$stat102_m05_l25_s12$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s13-approx-pivot',
  'theory',
  'Asymptotic pivots',
  $stat102_m05_l25_s13$
Some quantities are only approximately pivotal.

For example, under regularity,

$$
\frac{
\widehat\theta-\theta
}{
\widehat{\operatorname{SE}}(\widehat\theta)
}
\overset{d}{\longrightarrow}
N(0,1).
$$

Inverting this asymptotic pivot gives a large-sample Wald interval.

The resulting coverage is generally approximate rather than exact.
$stat102_m05_l25_s13$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s14-generalized',
  'theory',
  'Generalised pivotal ideas',
  $stat102_m05_l25_s14$
In complicated models, one sometimes constructs quantities whose distributions depend less strongly on nuisance parameters or whose observed forms eliminate them.

Such generalised pivotal methods extend the classical idea but require careful justification.

The cleanest exact theory remains the ordinary pivot with a completely parameter-free sampling distribution.
$stat102_m05_l25_s14$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s15-confidence-distribution',
  'theory',
  'A pivot does not automatically define a probability distribution for the parameter',
  $stat102_m05_l25_s15$
After inversion, one can sometimes manipulate pivot-based quantities into functions resembling CDFs over $\theta$.

This does not change the frequentist parameter into a random variable.

The confidence procedure remains calibrated through repeated sampling.

Probability statements about $\theta$ require additional modelling assumptions.
$stat102_m05_l25_s15$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s16-target-transform',
  'derivation',
  'Exact intervals for transformed parameters',
  $stat102_m05_l25_s16$
Suppose

$$
[L,U]
$$

has exact coverage for positive $\theta$, and the target is

$$
\eta=\log\theta.
$$

Because $\log$ is increasing,

$$
P(
L\le\theta\le U
)
=
P(
\log L
\le
\eta
\le
\log U
).
$$

Thus

$$
[\log L,\log U]
$$

inherits the same exact coverage.
$stat102_m05_l25_s16$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s17-discrete',
  'theory',
  'Discrete pivots cannot usually achieve every nominal coverage exactly',
  $stat102_m05_l25_s17$
For discrete data, attainable tail probabilities occur in jumps.

Therefore a non-randomised confidence procedure may be unable to satisfy

$$
P_\theta(
\theta\in C(X)
)
=
1-\alpha
$$

for every $\theta$.

Exact discrete intervals are often conservative:

$$
P_\theta(
\theta\in C(X)
)
\ge
1-\alpha.
$$
$stat102_m05_l25_s17$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s18-algorithm',
  'application',
  'Exact pivot workflow',
  $stat102_m05_l25_s18$
To construct a pivot-based interval:

1. identify a statistic with known sampling distribution;
2. combine it with the parameter to eliminate unknown quantities;
3. verify the distribution is parameter-free;
4. choose a probability region of size $1-\alpha$;
5. algebraically invert the inequalities;
6. respect parameter-space constraints;
7. verify coverage.
$stat102_m05_l25_s18$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s19-misconception',
  'misconception',
  'Pivot misconceptions',
  $stat102_m05_l25_s19$
Common errors include:

- calling any standardised estimator a pivot;
- overlooking nuisance parameters still present in the distribution;
- confusing exact and asymptotic pivots;
- reversing inequalities incorrectly during inversion;
- assuming equal-tailed intervals are automatically shortest;
- interpreting a pivot-derived confidence interval as a posterior probability interval.
$stat102_m05_l25_s19$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'stat-ug-102-l25-s20-mastery',
  'mastery_check',
  'Lesson 25 mastery synthesis',
  $stat102_m05_l25_s20$
A learner has mastered this lesson when they can define and recognise pivotal quantities, prove the pivot inversion principle, derive exact intervals for normal, exponential and Uniform models and distinguish exact pivots from asymptotic standardisation.
$stat102_m05_l25_s20$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s01-orientation',
  'orientation',
  'Normal theory gives an exact finite-sample confidence system',
  $stat102_m05_l26_s1$
For a normal random sample,

$$
X_1,\ldots,X_n
\overset{iid}{\sim}
N(\mu,\sigma^2),
$$

the sample mean and sample variance possess unusually strong exact distributional properties.

These properties produce exact confidence intervals for:

- $\mu$ when $\sigma$ is unknown;
- $\sigma^2$;
- $\sigma$.

Student's $t$ distribution emerges from combining the mean and variance pivots.
$stat102_m05_l26_s1$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s02-decomposition',
  'derivation',
  'Sum-of-squares decomposition',
  $stat102_m05_l26_s2$
The identity

$$
\sum_{i=1}^n
(X_i-\mu)^2
=
\sum_{i=1}^n
(X_i-\bar X)^2
+
n(\bar X-\mu)^2
$$

splits total variation around $\mu$ into:

- residual variation around $\bar X$;
- variation of the sample mean around $\mu$.

This decomposition underlies the exact normal sampling theory.
$stat102_m05_l26_s2$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s03-chisq',
  'theory',
  'Chi-square distribution of the sample variance',
  $stat102_m05_l26_s3$
For a normal sample,

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^n
(X_i-\bar X)^2.
$$

Then

$$
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim
\chi^2_{n-1}.
$$

This is an exact finite-sample result.
$stat102_m05_l26_s3$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s04-independence',
  'theory',
  'Sample mean and sample variance are independent under normality',
  $stat102_m05_l26_s4$
For normal data,

$$
\bar X
\perp
S^2.
$$

This independence is highly special.

For general distributions the sample mean and sample variance are not independent.

The independence allows replacement of unknown $\sigma$ by $S$ while retaining an exact known distribution after suitable standardisation.
$stat102_m05_l26_s4$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s05-t-construction',
  'derivation',
  'Construction of Student''s t statistic',
  $stat102_m05_l26_s5$
For normal data,

$$
Z
=
\frac{
\bar X-\mu
}{
\sigma/\sqrt n
}
\sim
N(0,1).
$$

Also,

$$
V
=
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim
\chi^2_{n-1},
$$

with $Z$ independent of $V$.

Therefore

$$
T
=
\frac{
Z
}{
\sqrt{V/(n-1)}
}
=
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\sim
t_{n-1}.
$$
$stat102_m05_l26_s5$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s06-t-shape',
  'theory',
  'Why Student t has heavier tails than Normal',
  $stat102_m05_l26_s6$
The denominator

$$
\sqrt{V/\nu}
$$

is random.

When it happens to be small, the magnitude of the ratio

$$
T=
Z/\sqrt{V/\nu}
$$

becomes large.

This additional denominator uncertainty produces heavier tails than $N(0,1)$.

As $\nu$ increases, $V/\nu$ concentrates near one and the $t$ distribution approaches Normal.
$stat102_m05_l26_s6$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s07-mean-ci',
  'derivation',
  'Exact confidence interval for a normal mean with unknown variance',
  $stat102_m05_l26_s7$
Because

$$
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\sim
t_{n-1},
$$

we have

$$
P\left(
-t_{n-1,1-\alpha/2}
\le
\frac{
\bar X-\mu
}{
S/\sqrt n
}
\le
t_{n-1,1-\alpha/2}
\right)
=
1-\alpha.
$$

Rearranging gives

$$
\boxed{
\bar X
\pm
t_{n-1,1-\alpha/2}
\frac S{\sqrt n}
}.
$$
$stat102_m05_l26_s7$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s08-mean-coverage',
  'proof',
  'Exact coverage of the t interval',
  $stat102_m05_l26_s8$
Define

$$
C(X)
=
\left[
\bar X-t_{\nu,1-\alpha/2}\frac S{\sqrt n},
\;
\bar X+t_{\nu,1-\alpha/2}\frac S{\sqrt n}
\right],
$$

where

$$
\nu=n-1.
$$

Then

$$
\mu\in C(X)
$$

if and only if

$$
|T|
\le
t_{\nu,1-\alpha/2}.
$$

Since $T\sim t_\nu$ exactly under normality,

$$
P_{\mu,\sigma^2}(
\mu\in C(X)
)
=
1-\alpha.
$$
$stat102_m05_l26_s8$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s09-unknown-cost',
  'theory',
  'Unknown variance increases interval width',
  $stat102_m05_l26_s9$
If $\sigma$ were known, the interval would use

$$
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$

When $\sigma$ is unknown, the exact interval uses

$$
t_{n-1,1-\alpha/2}
\frac S{\sqrt n}.
$$

The larger $t$ critical value accounts for uncertainty from estimating the scale.
$stat102_m05_l26_s9$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s10-one-sided',
  'derivation',
  'One-sided t confidence bounds',
  $stat102_m05_l26_s10$
A lower $1-\alpha$ bound for $\mu$ is

$$
\bar X
-
t_{n-1,1-\alpha}
\frac S{\sqrt n}.
$$

Thus

$$
P\left(
\mu
\ge
\bar X
-
t_{n-1,1-\alpha}
\frac S{\sqrt n}
\right)
=
1-\alpha.
$$

Upper bounds are derived analogously.
$stat102_m05_l26_s10$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s11-variance-ci',
  'derivation',
  'Exact confidence interval for the normal variance',
  $stat102_m05_l26_s11$
Using

$$
Q
=
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim
\chi^2_{n-1},
$$

let

$$
q_L
=
\chi^2_{n-1,\alpha/2},
\qquad
q_U
=
\chi^2_{n-1,1-\alpha/2}.
$$

Then

$$
P(q_L\le Q\le q_U)
=
1-\alpha.
$$

Solving for $\sigma^2$ gives

$$
\boxed{
\frac{(n-1)S^2}{q_U}
\le
\sigma^2
\le
\frac{(n-1)S^2}{q_L}
}.
$$
$stat102_m05_l26_s11$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s12-sd-ci',
  'derivation',
  'Confidence interval for the normal standard deviation',
  $stat102_m05_l26_s12$
Because

$$
\sigma>0
$$

and square root is monotone increasing, transform the exact variance interval:

$$
\left[
\frac{(n-1)S^2}{q_U},
\frac{(n-1)S^2}{q_L}
\right].
$$

The corresponding exact interval for $\sigma$ is

$$
\left[
S\sqrt{\frac{n-1}{q_U}},
\;
S\sqrt{\frac{n-1}{q_L}}
\right].
$$
$stat102_m05_l26_s12$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s13-asymmetry',
  'theory',
  'Variance intervals are naturally asymmetric',
  $stat102_m05_l26_s13$
The chi-square distribution is right-skewed, especially for small degrees of freedom.

Therefore the exact interval for $\sigma^2$ is generally asymmetric around $S^2$.

Symmetry on the original variance scale is not required for correct coverage.
$stat102_m05_l26_s13$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s14-noncentral',
  'theory',
  'Noncentral t as a preview of power and non-null inference',
  $stat102_m05_l26_s14$
If the numerator is shifted away from zero,

$$
Z+\delta,
$$

then

$$
\frac{
Z+\delta
}{
\sqrt{V/\nu}
}
$$

has a noncentral $t$ distribution.

Noncentral distributions become important for:

- power calculations;
- confidence intervals for standardised effects;
- non-null sampling theory.

The central $t$ distribution corresponds to $\delta=0$.
$stat102_m05_l26_s14$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s15-asymptotic',
  'theory',
  'Student t converges to Standard Normal',
  $stat102_m05_l26_s15$
As

$$
\nu\to\infty,
$$

the chi-square ratio satisfies

$$
V/\nu\to1
$$

in probability.

Hence

$$
T
=
\frac Z{\sqrt{V/\nu}}
\Rightarrow
Z.
$$

Therefore

$$
t_\nu
\Rightarrow
N(0,1).
$$

The distinction between $t$ and $z$ becomes small for large degrees of freedom.
$stat102_m05_l26_s15$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s16-robustness',
  'theory',
  'Exactness depends on the normal model',
  $stat102_m05_l26_s16$
The exact statements

$$
\bar X\perp S^2
$$

and

$$
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim
\chi^2_{n-1}
$$

depend on normality.

The one-sample $t$ interval can be reasonably robust for moderate samples under some departures from normality, but its exact finite-sample coverage is a model-based result.
$stat102_m05_l26_s16$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s17-software',
  'application',
  'Computational verification of normal theory',
  $stat102_m05_l26_s17$
A useful simulation exercise is:

1. generate normal samples;
2. compute $\bar X$, $S^2$ and the $t$ statistic;
3. compare its empirical distribution with $t_{n-1}$;
4. estimate interval coverage;
5. repeat under skewed or heavy-tailed data.

This separates exact theory from robustness behaviour.
$stat102_m05_l26_s17$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s18-synthesis',
  'theory',
  'Normal-theory pivot system',
  $stat102_m05_l26_s18$
The exact normal confidence theory is generated by three linked facts:

$$
\frac{
\bar X-\mu
}{
\sigma/\sqrt n
}
\sim N(0,1),
$$

$$
\frac{
(n-1)S^2
}{
\sigma^2
}
\sim\chi^2_{n-1},
$$

and

$$
\bar X\perp S^2.
$$

Together they produce Student's $t$ and the exact variance interval.
$stat102_m05_l26_s18$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s19-misconception',
  'misconception',
  'Student t and variance-interval misconceptions',
  $stat102_m05_l26_s19$
Common errors include:

- using $z$ instead of $t$ merely because $n>30$;
- using degrees of freedom $n$ rather than $n-1$;
- forgetting that $t$ exactness depends on normality;
- reversing chi-square quantiles in the variance interval;
- expecting the variance interval to be symmetric;
- confusing the $t$ distribution with a normal distribution having larger variance.
$stat102_m05_l26_s19$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'stat-ug-102-l26-s20-mastery',
  'mastery_check',
  'Lesson 26 mastery synthesis',
  $stat102_m05_l26_s20$
A learner has mastered this lesson when they can derive Student's $t$ from independent Normal and chi-square components, construct exact confidence intervals for $\mu$, $\sigma^2$ and $\sigma$, prove their coverage and explain where normality assumptions enter.
$stat102_m05_l26_s20$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s01-orientation',
  'orientation',
  'Confidence procedures depend strongly on the parameter scale and sampling model',
  $stat102_m05_l27_s1$
Means are only one class of inferential target.

Important applications require confidence intervals for:

- proportions;
- event rates;
- differences;
- ratios;
- odds ratios;
- linear contrasts.

Different parameter spaces and sampling distributions require different interval constructions.
$stat102_m05_l27_s1$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s02-wald-p',
  'derivation',
  'Large-sample Wald interval for a proportion',
  $stat102_m05_l27_s2$
For

$$
X\sim\operatorname{Binomial}(n,p),
\qquad
\widehat p=X/n,
$$

the central limit theorem suggests

$$
\frac{
\widehat p-p
}{
\sqrt{p(1-p)/n}
}
\approx
N(0,1).
$$

Replacing $p$ in the standard error by $\widehat p$ gives

$$
\widehat p
\pm
z_{1-\alpha/2}
\sqrt{
\frac{
\widehat p(1-\widehat p)
}{n}
}.
$$
$stat102_m05_l27_s2$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s03-wald-failure',
  'theory',
  'Why the naive Wald proportion interval can fail',
  $stat102_m05_l27_s3$
The Wald interval may have poor coverage when:

- $n$ is small;
- $p$ is near zero or one;
- $X$ is near a boundary.

It can even produce endpoints below zero or above one.

The problem is not merely cosmetic: the normal approximation and plug-in standard error can be inaccurate precisely in difficult regions.
$stat102_m05_l27_s3$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s04-wilson',
  'derivation',
  'Wilson score interval for a binomial proportion',
  $stat102_m05_l27_s4$
Invert the score statistic

$$
\frac{
\widehat p-p
}{
\sqrt{
p(1-p)/n
}
}
$$

rather than substituting $\widehat p$ into the denominator before inversion.

Solving

$$
\left|
\frac{
\widehat p-p
}{
\sqrt{
p(1-p)/n
}
}
\right|
\le z
$$

for $p$ yields the Wilson interval.

Its centre and width adapt better near the boundaries.
$stat102_m05_l27_s4$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s05-clopper',
  'theory',
  'Clopper–Pearson exact binomial interval',
  $stat102_m05_l27_s5$
The Clopper–Pearson interval is obtained by inversion of exact binomial tests.

Its endpoints can be expressed using Beta quantiles.

Because the binomial distribution is discrete, exact equality to the nominal confidence level is generally impossible without randomisation.

The interval is therefore typically conservative.
$stat102_m05_l27_s5$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s06-agresti',
  'theory',
  'Adjusted proportion intervals',
  $stat102_m05_l27_s6$
The Agresti–Coull idea modifies the effective success and sample counts before applying a Wald-like formula.

For a 95% interval, the common “plus four” approximation adds roughly two successes and two failures.

It often improves coverage over the naive Wald interval, although Wilson intervals are more directly tied to score-test inversion.
$stat102_m05_l27_s6$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s07-poisson-exact',
  'derivation',
  'Exact interval for a Poisson rate',
  $stat102_m05_l27_s7$
If

$$
Y\sim\operatorname{Poisson}(\mu),
$$

exact confidence limits for $\mu$ can be obtained by inverting Poisson tail probabilities.

For a count observed over exposure $E$ with

$$
\mu=\lambda E,
$$

transform the resulting interval for $\mu$ by dividing both endpoints by $E$ to obtain an interval for the rate $\lambda$.
$stat102_m05_l27_s7$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s08-poisson-large',
  'derivation',
  'Large-sample interval for a Poisson rate',
  $stat102_m05_l27_s8$
For large counts,

$$
Y\approx N(\mu,\mu).
$$

If the exposure is $E$,

$$
\widehat\lambda
=
Y/E.
$$

An approximate standard error is

$$
\widehat{\operatorname{SE}}(
\widehat\lambda
)
=
\frac{\sqrt Y}{E}.
$$

A Wald-type interval is therefore

$$
\widehat\lambda
\pm
z_{1-\alpha/2}
\frac{\sqrt Y}{E}.
$$
$stat102_m05_l27_s8$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s09-diff-prop',
  'theory',
  'Difference between two independent proportions',
  $stat102_m05_l27_s9$
For independent binomial samples,

$$
\widehat p_1-\widehat p_2
$$

estimates

$$
p_1-p_2.
$$

A large-sample standard error is

$$
\sqrt{
\frac{
\widehat p_1(1-\widehat p_1)
}{n_1}
+
\frac{
\widehat p_2(1-\widehat p_2)
}{n_2}
}.
$$

This leads to an approximate interval for the risk difference.
$stat102_m05_l27_s9$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s10-rate-ratio',
  'derivation',
  'Log-scale interval for a rate ratio',
  $stat102_m05_l27_s10$
For positive rate estimators $\widehat\lambda_1$ and $\widehat\lambda_2$, consider

$$
R=
\frac{\lambda_1}{\lambda_2}.
$$

Inference is often easier on the log scale:

$$
\log R
=
\log\lambda_1-\log\lambda_2.
$$

After constructing an interval

$$
[L,U]
$$

for $\log R$, exponentiate:

$$
[e^L,e^U].
$$

This automatically respects positivity.
$stat102_m05_l27_s10$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s11-linear-contrast',
  'theory',
  'Confidence intervals for linear contrasts',
  $stat102_m05_l27_s11$
Suppose

$$
\widehat\beta
\approx
N_p(
\beta,\Sigma
).
$$

For a contrast vector $c$, the target is

$$
\psi=c^T\beta.
$$

Then

$$
\widehat\psi
=
c^T\widehat\beta
$$

has approximate variance

$$
c^T\Sigma c.
$$

Thus an approximate interval is

$$
c^T\widehat\beta
\pm
z_{1-\alpha/2}
\sqrt{
c^T\widehat\Sigma c
}.
$$
$stat102_m05_l27_s11$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s12-mean-diff',
  'derivation',
  'Difference of two independent means',
  $stat102_m05_l27_s12$
For independent samples,

$$
\widehat\Delta
=
\bar X_1-\bar X_2
$$

estimates

$$
\Delta=\mu_1-\mu_2.
$$

With large samples,

$$
\widehat{\operatorname{SE}}(
\widehat\Delta
)
=
\sqrt{
\frac{S_1^2}{n_1}
+
\frac{S_2^2}{n_2}
}.
$$

A Welch-type $t$ interval uses an approximate degrees-of-freedom correction rather than assuming equal variances.
$stat102_m05_l27_s12$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s13-paired',
  'theory',
  'Paired-data confidence intervals reduce to one-sample inference',
  $stat102_m05_l27_s13$
For paired observations

$$
(X_i,Y_i),
$$

define

$$
D_i=X_i-Y_i.
$$

The target difference is

$$
E[D_i].
$$

The confidence interval is therefore based on the one-sample distribution of the differences, not on treating the two samples as independent.
$stat102_m05_l27_s13$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s14-positive',
  'theory',
  'Transformation can respect parameter constraints',
  $stat102_m05_l27_s14$
For positive parameters such as:

- rates;
- risk ratios;
- odds ratios;
- hazard ratios,

a log-scale interval is often preferable.

If

$$
\log\widehat\theta
\approx
N(
\log\theta,s^2
),
$$

then

$$
\exp(
\log\widehat\theta
\pm
zs
)
$$

produces a positive asymmetric interval.
$stat102_m05_l27_s14$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s15-odds-ratio',
  'derivation',
  'Approximate interval for an odds ratio',
  $stat102_m05_l27_s15$
For a $2\times2$ table with cell counts $a,b,c,d$, the sample odds ratio is

$$
\widehat{\operatorname{OR}}
=
\frac{ad}{bc}.
$$

Under large-sample conditions,

$$
\operatorname{SE}
[
\log(
\widehat{\operatorname{OR}}
)
]
\approx
\sqrt{
\frac1a+\frac1b+\frac1c+\frac1d
}.
$$

Construct a normal interval on the log scale and exponentiate the endpoints.
$stat102_m05_l27_s15$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s16-sample-size',
  'derivation',
  'Approximate sample size for estimating a proportion',
  $stat102_m05_l27_s16$
For a target half-width $d$, the Wald approximation suggests

$$
d
\approx
z_{1-\alpha/2}
\sqrt{
\frac{
p(1-p)
}{n}
}.
$$

Hence

$$
n
\approx
\frac{
z_{1-\alpha/2}^2p(1-p)
}{
d^2
}.
$$

If $p$ is unknown, $p=1/2$ gives the largest variance and therefore a conservative design value.
$stat102_m05_l27_s16$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s17-simultaneous',
  'theory',
  'Simultaneous intervals for multiple contrasts',
  $stat102_m05_l27_s17$
If many contrasts are reported, separate 95% intervals do not provide 95% joint coverage.

Bonferroni construction replaces $\alpha$ by

$$
\alpha/m
$$

across $m$ intervals.

More specialised procedures can exploit dependence and model structure to obtain shorter simultaneous intervals.
$stat102_m05_l27_s17$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s18-workflow',
  'application',
  'Choosing an interval for proportions, rates and contrasts',
  $stat102_m05_l27_s18$
A disciplined choice asks:

1. what is the sampling model?
2. is the parameter bounded or positive?
3. is an exact method available?
4. is the sample large enough for asymptotics?
5. would transformation improve geometry?
6. is inference marginal or simultaneous?
7. is coverage known to be poor near boundaries?
$stat102_m05_l27_s18$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s19-misconception',
  'misconception',
  'Proportion, rate and contrast misconceptions',
  $stat102_m05_l27_s19$
Common errors include:

- using the naive Wald proportion interval automatically;
- allowing impossible negative rates without considering transformation;
- treating paired observations as independent;
- pooling standard errors incorrectly;
- using marginal intervals for simultaneous claims;
- ignoring exposure when estimating rates.
$stat102_m05_l27_s19$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'stat-ug-102-l27-s20-mastery',
  'mastery_check',
  'Lesson 27 mastery synthesis',
  $stat102_m05_l27_s20$
A learner has mastered this lesson when they can construct and critique intervals for proportions, Poisson rates, differences, ratios and linear contrasts; choose suitable transformations; and recognise when exact, score-based or large-sample procedures are appropriate.
$stat102_m05_l27_s20$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s01-orientation',
  'orientation',
  'Confidence sets and hypothesis tests are dual procedures',
  $stat102_m05_l28_s1$
A family of level-$\alpha$ hypothesis tests can be inverted to create a $1-\alpha$ confidence set.

For each candidate parameter value $\theta_0$, test

$$
H_0:\theta=\theta_0.
$$

The confidence set consists of all values not rejected:

$$
C(X)
=
\{
\theta_0:
\text{test does not reject }H_0
\}.
$$
$stat102_m05_l28_s1$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s02-acceptance',
  'theory',
  'Acceptance regions indexed by the null parameter',
  $stat102_m05_l28_s2$
For each $\theta_0$, suppose a test has acceptance region

$$
A(\theta_0)
$$

satisfying

$$
P_{\theta_0}\{
X\in A(\theta_0)
\}
\ge
1-\alpha.
$$

Define

$$
C(X)
=
\{
\theta_0:
X\in A(\theta_0)
\}.
$$

This random set is the inverted family of acceptance regions.
$stat102_m05_l28_s2$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s03-duality',
  'proof',
  'Proof of test–confidence-set duality',
  $stat102_m05_l28_s3$
The event

$$
\theta\in C(X)
$$

means exactly that

$$
X\in A(\theta).
$$

Therefore

$$
P_\theta\{
\theta\in C(X)
\}
=
P_\theta\{
X\in A(\theta)
\}.
$$

If the test has size at most $\alpha$,

$$
P_\theta\{
X\in A(\theta)
\}
\ge
1-\alpha.
$$

Hence the inverted confidence set has coverage at least $1-\alpha$.
$stat102_m05_l28_s3$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s04-pvalue',
  'theory',
  'Confidence sets from p-values',
  $stat102_m05_l28_s4$
Let

$$
p(\theta_0)
$$

be the p-value for testing

$$
H_0:\theta=\theta_0.
$$

Then the inverted $1-\alpha$ confidence set is

$$
C(X)
=
\{
\theta_0:
p(\theta_0)>\alpha
\}
$$

under the chosen rejection convention.

Thus confidence sets can be viewed as collections of parameter values compatible with the data at a given test level.
$stat102_m05_l28_s4$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s05-z-invert',
  'worked_example',
  'Inverting the z test reproduces the normal confidence interval',
  $stat102_m05_l28_s5$
For known $\sigma$, test

$$
H_0:\mu=\mu_0
$$

using

$$
Z(\mu_0)
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}.
$$

Do not reject when

$$
|Z(\mu_0)|
\le
z_{1-\alpha/2}.
$$

Solving this inequality for $\mu_0$ gives

$$
\bar X
\pm
z_{1-\alpha/2}
\frac{\sigma}{\sqrt n}.
$$
$stat102_m05_l28_s5$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s06-t-invert',
  'worked_example',
  'Inverting the one-sample t test',
  $stat102_m05_l28_s6$
For normal data with unknown variance, do not reject

$$
H_0:\mu=\mu_0
$$

when

$$
\left|
\frac{
\bar X-\mu_0
}{
S/\sqrt n
}
\right|
\le
t_{n-1,1-\alpha/2}.
$$

The set of non-rejected values is exactly

$$
\bar X
\pm
t_{n-1,1-\alpha/2}
\frac S{\sqrt n}.
$$
$stat102_m05_l28_s6$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s07-binomial-invert',
  'theory',
  'Exact binomial intervals arise from exact-test inversion',
  $stat102_m05_l28_s7$
For each candidate $p_0$, an exact binomial test evaluates the tail probability of the observed count under

$$
X\sim\operatorname{Binomial}(n,p_0).
$$

The confidence set contains those $p_0$ values not rejected.

Because the sample space is discrete, the resulting confidence interval usually has coverage at least the nominal level rather than exactly equal to it.
$stat102_m05_l28_s7$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s08-lr-set',
  'theory',
  'Likelihood-ratio confidence sets',
  $stat102_m05_l28_s8$
Let

$$
\widehat\theta
$$

be the unrestricted MLE.

Define the likelihood-ratio statistic

$$
W(\theta)
=
2[
\ell(\widehat\theta)-\ell(\theta)
].
$$

A likelihood-ratio confidence set has the form

$$
C(X)
=
\{
\theta:
W(\theta)\le c
\}.
$$

The threshold $c$ is chosen from an exact or asymptotic reference distribution.
$stat102_m05_l28_s8$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s09-wilks',
  'theory',
  'Wilks-based likelihood confidence sets',
  $stat102_m05_l28_s9$
Under regularity,

$$
2[
\ell(\widehat\theta)
-
\ell(\theta_0)
]
\xrightarrow{d}
\chi^2_q
$$

when testing $q$ restrictions.

Therefore an approximate $1-\alpha$ confidence region is

$$
\left\{
\theta:
2[
\ell(\widehat\theta)-\ell(\theta)
]
\le
\chi^2_{q,1-\alpha}
\right\}.
$$
$stat102_m05_l28_s9$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s10-profile',
  'theory',
  'Profile-likelihood confidence intervals',
  $stat102_m05_l28_s10$
Suppose

$$
\theta=(\psi,\lambda),
$$

where $\psi$ is the parameter of interest.

Define

$$
\ell_p(\psi)
=
\max_\lambda
\ell(\psi,\lambda).
$$

Then

$$
2[
\ell_p(\widehat\psi)
-
\ell_p(\psi)
]
$$

can be compared with a chi-square reference distribution under regularity.

This accounts for nuisance parameters through optimisation rather than fixing them.
$stat102_m05_l28_s10$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s11-wald-lr',
  'theory',
  'Likelihood-ratio and Wald intervals need not have the same shape',
  $stat102_m05_l28_s11$
A Wald interval uses local quadratic approximation through

$$
\widehat\theta
\pm
z\,\widehat{\operatorname{SE}}.
$$

A likelihood-ratio interval uses actual changes in log-likelihood.

For asymmetric or constrained likelihoods, the likelihood interval can be asymmetric even when the Wald interval is symmetric.
$stat102_m05_l28_s11$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s12-score',
  'theory',
  'Score-test inversion',
  $stat102_m05_l28_s12$
The score statistic evaluates the slope of the log-likelihood under the null parameter.

Inverting the family of score tests produces score confidence intervals.

The Wilson interval for a binomial proportion is a major example of score-test inversion.
$stat102_m05_l28_s12$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s13-nuisance',
  'theory',
  'Nuisance parameters and profile inversion',
  $stat102_m05_l28_s13$
When testing

$$
H_0:\psi=\psi_0
$$

with nuisance parameter $\lambda$, one often compares:

- the unrestricted likelihood maximum;
- the maximum subject to $\psi=\psi_0$.

The resulting profile likelihood-ratio statistic incorporates the best-fitting nuisance value under each candidate $\psi_0$.
$stat102_m05_l28_s13$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s14-disconnected',
  'theory',
  'Confidence sets need not be connected intervals',
  $stat102_m05_l28_s14$
If the likelihood or test statistic is non-monotone in the parameter, the set of values satisfying

$$
W(\theta)\le c
$$

may consist of several disjoint regions.

A confidence set is mathematically a set.

Connectedness is not part of the definition.
$stat102_m05_l28_s14$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s15-boundary',
  'theory',
  'Boundaries can distort likelihood-based confidence approximations',
  $stat102_m05_l28_s15$
If the true parameter lies on or near a boundary, the usual Wilks

$$
\chi^2
$$

reference distribution may fail.

Likelihood confidence sets can become strongly asymmetric or one-sided.

Boundary problems require model-specific asymptotic theory, exact methods or simulation calibration.
$stat102_m05_l28_s15$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s16-numerical',
  'application',
  'Numerical inversion of a test statistic',
  $stat102_m05_l28_s16$
For many models there is no closed-form interval endpoint.

One can solve

$$
W(\theta)=c
$$

numerically on each side of the optimum.

A reliable procedure should:

1. bracket each root;
2. respect parameter constraints;
3. check monotonicity locally;
4. verify the endpoint statistic equals the target threshold;
5. inspect for additional disconnected regions.
$stat102_m05_l28_s16$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s17-constraints',
  'theory',
  'Confidence sets should respect the parameter space',
  $stat102_m05_l28_s17$
If

$$
\theta>0,
$$

a confidence procedure that reports substantial negative values may be geometrically inappropriate even if asymptotically motivated.

Likelihood inversion naturally respects many constraints because the likelihood is defined only over the admissible parameter space.

Transformation is another route to constraint-respecting intervals.
$stat102_m05_l28_s17$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s18-workflow',
  'application',
  'Test-inversion workflow',
  $stat102_m05_l28_s18$
To construct a confidence set by inversion:

1. specify a level-$\alpha$ test for each candidate parameter;
2. define its acceptance rule;
3. treat the candidate parameter as variable;
4. solve the acceptance inequality;
5. account for nuisance parameters;
6. inspect boundaries and disconnected regions;
7. verify finite-sample or asymptotic coverage assumptions.
$stat102_m05_l28_s18$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s19-misconception',
  'misconception',
  'Test-inversion and likelihood-interval misconceptions',
  $stat102_m05_l28_s19$
Common errors include:

- believing confidence intervals and tests are unrelated procedures;
- using a Wald interval as though it were identical to a likelihood interval;
- forgetting nuisance optimisation;
- assuming confidence sets must be symmetric or connected;
- using Wilks theory automatically at boundaries;
- failing to search for multiple roots during numerical inversion.
$stat102_m05_l28_s19$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'stat-ug-102-l28-s20-mastery',
  'mastery_check',
  'Lesson 28 mastery synthesis',
  $stat102_m05_l28_s20$
A learner has mastered this lesson when they can prove test–confidence-set duality, obtain z, t and exact discrete intervals by inversion, construct likelihood-ratio and profile-likelihood confidence sets and recognise boundary, nuisance and numerical complications.
$stat102_m05_l28_s20$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s01-orientation',
  'orientation',
  'Bootstrap inference approximates sampling distributions computationally',
  $stat102_m05_l29_s1$
When analytic sampling theory is unavailable or inconvenient, bootstrap methods approximate the distribution of an estimator by repeated resampling.

Given observed data

$$
X_1,\ldots,X_n,
$$

the empirical distribution places probability

$$
1/n
$$

on each observed value.

Resampling from this empirical distribution mimics repeated sampling from an estimated population.
$stat102_m05_l29_s1$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s02-empirical',
  'theory',
  'The empirical distribution',
  $stat102_m05_l29_s2$
The empirical CDF is

$$
\widehat F_n(x)
=
\frac1n
\sum_{i=1}^n
\mathbf 1(X_i\le x).
$$

The nonparametric bootstrap treats

$$
\widehat F_n
$$

as an estimate of the unknown population distribution $F$.

A bootstrap sample is drawn iid from $\widehat F_n$.
$stat102_m05_l29_s2$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s03-principle',
  'theory',
  'Bootstrap plug-in principle',
  $stat102_m05_l29_s3$
Suppose

$$
\widehat\theta
=
T(F_n)
$$

estimates

$$
\theta=T(F).
$$

The bootstrap approximates the unknown sampling distribution of

$$
T(F_n)-T(F)
$$

using the conditional distribution of

$$
T(F_n^*)-T(F_n),
$$

where $F_n^*$ is a resampled empirical distribution.

The unknown population law is replaced by its empirical estimate.
$stat102_m05_l29_s3$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s04-algorithm',
  'application',
  'Nonparametric bootstrap algorithm',
  $stat102_m05_l29_s4$
Given observed data:

1. sample $n$ observations with replacement;
2. compute the bootstrap estimate $\widehat\theta^{*(b)}$;
3. repeat for $b=1,\ldots,B$;
4. use the empirical distribution of the bootstrap estimates to approximate uncertainty.

The resampling must reproduce the sampling structure of the original design.
$stat102_m05_l29_s4$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s05-se',
  'derivation',
  'Bootstrap standard error',
  $stat102_m05_l29_s5$
Let

$$
\widehat\theta^{*(1)},\ldots,
\widehat\theta^{*(B)}
$$

be bootstrap estimates.

Define

$$
\bar\theta^*
=
\frac1B
\sum_{b=1}^B
\widehat\theta^{*(b)}.
$$

The bootstrap standard error is

$$
\widehat{\operatorname{SE}}_{\mathrm{boot}}
=
\sqrt{
\frac1{B-1}
\sum_{b=1}^B
(
\widehat\theta^{*(b)}
-
\bar\theta^*
)^2
}.
$$
$stat102_m05_l29_s5$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s06-percentile',
  'theory',
  'Percentile bootstrap interval',
  $stat102_m05_l29_s6$
Let

$$
q^*_{\alpha/2}
$$

and

$$
q^*_{1-\alpha/2}
$$

be empirical quantiles of the bootstrap estimates.

The percentile interval is

$$
[
q^*_{\alpha/2},
q^*_{1-\alpha/2}
].
$$

It is simple and transformation-respecting under monotone transformations, but its coverage can be poor when bias or skewness is substantial.
$stat102_m05_l29_s6$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s07-basic',
  'derivation',
  'Basic bootstrap interval',
  $stat102_m05_l29_s7$
Approximate the distribution of

$$
\widehat\theta-\theta
$$

using

$$
\widehat\theta^*-\widehat\theta.
$$

If bootstrap error quantiles are

$$
q^e_{\alpha/2},
\qquad
q^e_{1-\alpha/2},
$$

then invert:

$$
[
\widehat\theta-q^e_{1-\alpha/2},
\;
\widehat\theta-q^e_{\alpha/2}
].
$$

Equivalently,

$$
[
2\widehat\theta-q^*_{1-\alpha/2},
\;
2\widehat\theta-q^*_{\alpha/2}
].
$$
$stat102_m05_l29_s7$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s08-studentized',
  'theory',
  'Studentised bootstrap interval',
  $stat102_m05_l29_s8$
Define a studentised statistic

$$
T
=
\frac{
\widehat\theta-\theta
}{
\widehat{\operatorname{SE}}(
\widehat\theta
)
}.
$$

For each bootstrap sample compute

$$
T^*
=
\frac{
\widehat\theta^*-\widehat\theta
}{
\widehat{\operatorname{SE}}^*
}.
$$

Bootstrap quantiles of $T^*$ can then be inverted to produce a bootstrap-$t$ confidence interval.
$stat102_m05_l29_s8$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s09-bootstrap-t',
  'derivation',
  'Bootstrap-t inversion',
  $stat102_m05_l29_s9$
Let

$$
q_L^*,q_U^*
$$

be lower and upper quantiles of the bootstrap studentised statistic.

Approximate

$$
P(
q_L^*
\le
T
\le
q_U^*
)
\approx
1-\alpha.
$$

Solving for $\theta$ gives

$$
\left[
\widehat\theta
-
q_U^*
\widehat{\operatorname{SE}},
\;
\widehat\theta
-
q_L^*
\widehat{\operatorname{SE}}
\right].
$$
$stat102_m05_l29_s9$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s10-bca',
  'theory',
  'Bias-corrected and accelerated intervals',
  $stat102_m05_l29_s10$
The BCa interval modifies percentile levels to account for:

- median bias;
- acceleration related to how standard error changes with the parameter.

It can provide higher-order coverage improvements in smooth problems.

Its construction is more computationally intensive because the acceleration term is typically estimated using jackknife calculations.
$stat102_m05_l29_s10$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s11-parametric',
  'theory',
  'Parametric bootstrap',
  $stat102_m05_l29_s11$
If a parametric model

$$
F_\theta
$$

is trusted, estimate $\theta$ by $\widehat\theta$ and generate bootstrap samples from

$$
F_{\widehat\theta}.
$$

This is the parametric bootstrap.

It can be more efficient than nonparametric resampling when the model is correct, but its validity depends more strongly on the model specification.
$stat102_m05_l29_s11$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s12-paired',
  'application',
  'Paired-data bootstrap',
  $stat102_m05_l29_s12$
For paired observations

$$
(X_i,Y_i),
$$

the resampling unit is the pair.

Resampling $X$ values and $Y$ values independently would destroy within-pair dependence.

Bootstrap design must preserve the dependence structure relevant to the original sampling process.
$stat102_m05_l29_s12$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s13-cluster',
  'application',
  'Clustered and dependent data require structured resampling',
  $stat102_m05_l29_s13$
For clustered data, observations within a cluster are not independent.

A naive observation-level bootstrap may underestimate uncertainty.

Possible approaches include:

- cluster bootstrap;
- block bootstrap for serial dependence;
- stratified bootstrap;
- model-based resampling.

The resampling unit must reflect the data-generating structure.
$stat102_m05_l29_s13$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s14-consistency',
  'theory',
  'Why the bootstrap can work',
  $stat102_m05_l29_s14$
The bootstrap succeeds when the empirical distribution approximates the relevant features of the population well enough that the resampled estimator reproduces the estimator's sampling behaviour.

Informally,

$$
\mathcal L^*(
\widehat\theta^*-\widehat\theta
)
$$

should approximate

$$
\mathcal L(
\widehat\theta-\theta
).
$$

Formal bootstrap consistency depends on the estimator and model.
$stat102_m05_l29_s14$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s15-failure',
  'theory',
  'Bootstrap failure modes',
  $stat102_m05_l29_s15$
Bootstrap methods are not universally reliable.

Problems can arise with:

- parameter boundaries;
- very small samples;
- extreme tail parameters;
- non-smooth estimators;
- sample maxima;
- weak identification;
- dependent data resampled incorrectly.

For some statistics, alternative resampling schemes such as the $m$-out-of-$n$ bootstrap may be required.
$stat102_m05_l29_s15$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s16-mc-error',
  'derivation',
  'Monte Carlo error from finite bootstrap replication',
  $stat102_m05_l29_s16$
Bootstrap inference itself is simulated using a finite number $B$ of replicates.

Therefore estimated quantiles and standard errors have Monte Carlo error.

Increasing $B$ reduces simulation noise.

For final interval estimation, thousands or tens of thousands of replicates may be appropriate depending on required tail accuracy and computational cost.
$stat102_m05_l29_s16$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s17-coverage-sim',
  'application',
  'Simulation study for comparing interval coverage',
  $stat102_m05_l29_s17$
To compare competing confidence procedures:

1. choose parameter values;
2. simulate many original datasets;
3. construct each interval method;
4. record coverage;
5. record interval width;
6. summarise failure or non-convergence rates;
7. repeat across sample sizes and distributional regimes.

Coverage and expected length should be considered together.
$stat102_m05_l29_s17$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s18-workflow',
  'application',
  'Computational confidence-interval workflow',
  $stat102_m05_l29_s18$
A defensible computational workflow should:

1. specify the estimand precisely;
2. preserve the sampling structure during resampling;
3. choose a bootstrap method appropriate to the estimator;
4. use enough replicates;
5. report the method, random seed and replication count;
6. inspect bootstrap distributions;
7. assess coverage through simulation when stakes justify it.
$stat102_m05_l29_s18$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s19-misconception',
  'misconception',
  'Bootstrap misconceptions',
  $stat102_m05_l29_s19$
Common errors include:

- thinking bootstrap resampling creates new independent information;
- forgetting to sample with replacement in the ordinary nonparametric bootstrap;
- resampling individual observations when clusters or pairs are the sampling units;
- assuming percentile intervals are always superior;
- ignoring Monte Carlo error;
- assuming bootstrap automatically fixes model bias or non-identifiability.
$stat102_m05_l29_s19$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'stat-ug-102-l29-s20-mastery',
  'mastery_check',
  'Lesson 29 mastery synthesis',
  $stat102_m05_l29_s20$
A learner has mastered this lesson when they can explain the empirical-distribution bootstrap principle, implement bootstrap standard errors and percentile, basic and studentised intervals, distinguish parametric from nonparametric bootstrap and diagnose resampling structures and failure modes.
$stat102_m05_l29_s20$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'teaching_strategy',
  'M05 · L24 · Teaching progression',
  $stat102_m05_l24_ti1$
Begin with the random-set interpretation before presenting any interval formula.
$stat102_m05_l24_ti1$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'explanation_variant',
  'M05 · L24 · Alternative explanation',
  $stat102_m05_l24_ti2$
Use repeated samples to show that parameters are fixed while interval endpoints move.
$stat102_m05_l24_ti2$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'misconception',
  'M05 · L24 · Misconception diagnostic',
  $stat102_m05_l24_ti3$
Ask whether a realised 95% confidence interval contains the parameter with probability 0.95.
$stat102_m05_l24_ti3$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'diagnostic_question',
  'M05 · L24 · Mathematical diagnostic',
  $stat102_m05_l24_ti4$
Prove exact coverage of the known-variance normal interval.
$stat102_m05_l24_ti4$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'intervention_strategy',
  'M05 · L24 · Intervention strategy',
  $stat102_m05_l24_ti5$
Require every confidence statement to identify the repeated-sampling procedure and target parameter.
$stat102_m05_l24_ti5$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'socratic_sequence',
  'M05 · L24 · Socratic sequence',
  $stat102_m05_l24_ti6$
Before observing data what is random, after observing data what is fixed, and where does 95% enter?
$stat102_m05_l24_ti6$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'diagnostic_question',
  'M05 · L24 · Coverage diagnostic',
  $stat102_m05_l24_ti7$
Distinguish nominal level, actual coverage and the coverage function.
$stat102_m05_l24_ti7$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'explanation_variant',
  'M05 · L24 · Width explanation',
  $stat102_m05_l24_ti8$
Compare two intervals with equal coverage but different expected lengths.
$stat102_m05_l24_ti8$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'teaching_strategy',
  'M05 · L24 · Simulation bridge',
  $stat102_m05_l24_ti9$
Use empirical coverage simulation to connect the definition to observable long-run behaviour.
$stat102_m05_l24_ti9$,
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
  and m.module_key='M05'
  and l.lesson_number=24
limit 1
),
  'mastery_criterion',
  'M05 · L24 · Mastery criterion',
  $stat102_m05_l24_ti10$
Learner interprets confidence procedures through coverage rather than posterior probability.
$stat102_m05_l24_ti10$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'teaching_strategy',
  'M05 · L25 · Teaching progression',
  $stat102_m05_l25_ti1$
Define pivots abstractly, then derive exact intervals by inversion in several model families.
$stat102_m05_l25_ti1$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'explanation_variant',
  'M05 · L25 · Alternative explanation',
  $stat102_m05_l25_ti2$
Treat a pivot as a parameter-dependent transformation whose distribution is parameter-free.
$stat102_m05_l25_ti2$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'misconception',
  'M05 · L25 · Misconception diagnostic',
  $stat102_m05_l25_ti3$
Ask whether a statistic with an approximately Normal distribution is automatically an exact pivot.
$stat102_m05_l25_ti3$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'diagnostic_question',
  'M05 · L25 · Mathematical diagnostic',
  $stat102_m05_l25_ti4$
Derive normal, exponential and Uniform pivots and invert each.
$stat102_m05_l25_ti4$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'intervention_strategy',
  'M05 · L25 · Intervention strategy',
  $stat102_m05_l25_ti5$
Require explicit verification that every unknown parameter disappears from the pivot distribution.
$stat102_m05_l25_ti5$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'socratic_sequence',
  'M05 · L25 · Socratic sequence',
  $stat102_m05_l25_ti6$
Which unknowns remain in the distribution, and can the inequalities be solved for the target?
$stat102_m05_l25_ti6$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'diagnostic_question',
  'M05 · L25 · Discrete diagnostic',
  $stat102_m05_l25_ti7$
Explain why exact binomial procedures can be conservative.
$stat102_m05_l25_ti7$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'explanation_variant',
  'M05 · L25 · Transformation explanation',
  $stat102_m05_l25_ti8$
Transform an exact interval through a monotone function and prove coverage is preserved.
$stat102_m05_l25_ti8$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'teaching_strategy',
  'M05 · L25 · Algebra discipline',
  $stat102_m05_l25_ti9$
Check inequality reversal whenever the parameter appears in a denominator or decreasing transformation.
$stat102_m05_l25_ti9$,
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
  and m.module_key='M05'
  and l.lesson_number=25
limit 1
),
  'mastery_criterion',
  'M05 · L25 · Mastery criterion',
  $stat102_m05_l25_ti10$
Learner constructs exact confidence intervals by rigorous pivot inversion.
$stat102_m05_l25_ti10$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'teaching_strategy',
  'M05 · L26 · Teaching progression',
  $stat102_m05_l26_ti1$
Derive chi-square variance theory and independence before constructing Student t.
$stat102_m05_l26_ti1$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'explanation_variant',
  'M05 · L26 · Alternative explanation',
  $stat102_m05_l26_ti2$
Explain t as Normal uncertainty divided by independent estimated-scale uncertainty.
$stat102_m05_l26_ti2$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'misconception',
  'M05 · L26 · Misconception diagnostic',
  $stat102_m05_l26_ti3$
Ask why replacing sigma by S does not leave a standard Normal statistic.
$stat102_m05_l26_ti3$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'diagnostic_question',
  'M05 · L26 · Mathematical diagnostic',
  $stat102_m05_l26_ti4$
Derive the t statistic and exact intervals for mu and sigma squared.
$stat102_m05_l26_ti4$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'intervention_strategy',
  'M05 · L26 · Intervention strategy',
  $stat102_m05_l26_ti5$
Require correct degrees of freedom and quantile ordering in every derivation.
$stat102_m05_l26_ti5$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'socratic_sequence',
  'M05 · L26 · Socratic sequence',
  $stat102_m05_l26_ti6$
What is the distribution of the numerator, the denominator, and why must they be independent?
$stat102_m05_l26_ti6$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'diagnostic_question',
  'M05 · L26 · Variance diagnostic',
  $stat102_m05_l26_ti7$
Derive the chi-square variance interval without memorising the endpoint order.
$stat102_m05_l26_ti7$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'explanation_variant',
  'M05 · L26 · Tail explanation',
  $stat102_m05_l26_ti8$
Use random denominator variability to explain the heavier t tails.
$stat102_m05_l26_ti8$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'teaching_strategy',
  'M05 · L26 · Robustness separation',
  $stat102_m05_l26_ti9$
Separate exact normal theory from empirical robustness under non-normal populations.
$stat102_m05_l26_ti9$,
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
  and m.module_key='M05'
  and l.lesson_number=26
limit 1
),
  'mastery_criterion',
  'M05 · L26 · Mastery criterion',
  $stat102_m05_l26_ti10$
Learner derives Student t and normal variance confidence intervals from first principles.
$stat102_m05_l26_ti10$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'teaching_strategy',
  'M05 · L27 · Teaching progression',
  $stat102_m05_l27_ti1$
Organise intervals by parameter geometry: bounded proportions, positive rates and unrestricted contrasts.
$stat102_m05_l27_ti1$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'explanation_variant',
  'M05 · L27 · Alternative explanation',
  $stat102_m05_l27_ti2$
Compare interval methods through coverage, constraints and transformation rather than formula memorisation.
$stat102_m05_l27_ti2$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'misconception',
  'M05 · L27 · Misconception diagnostic',
  $stat102_m05_l27_ti3$
Ask why the naive Wald proportion interval can produce impossible endpoints.
$stat102_m05_l27_ti3$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'diagnostic_question',
  'M05 · L27 · Mathematical diagnostic',
  $stat102_m05_l27_ti4$
Derive Wilson, rate-ratio and linear-contrast intervals.
$stat102_m05_l27_ti4$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'intervention_strategy',
  'M05 · L27 · Intervention strategy',
  $stat102_m05_l27_ti5$
Require the sampling model and parameter space to be written before choosing an interval.
$stat102_m05_l27_ti5$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'socratic_sequence',
  'M05 · L27 · Socratic sequence',
  $stat102_m05_l27_ti6$
Is the parameter bounded, positive or unrestricted, and what scale gives sensible uncertainty geometry?
$stat102_m05_l27_ti6$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'diagnostic_question',
  'M05 · L27 · Dependence diagnostic',
  $stat102_m05_l27_ti7$
Distinguish independent two-sample inference from paired-data inference.
$stat102_m05_l27_ti7$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'explanation_variant',
  'M05 · L27 · Transformation explanation',
  $stat102_m05_l27_ti8$
Construct intervals for ratios on the log scale and interpret after exponentiation.
$stat102_m05_l27_ti8$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'teaching_strategy',
  'M05 · L27 · Multiplicity awareness',
  $stat102_m05_l27_ti9$
Separate marginal from simultaneous confidence statements.
$stat102_m05_l27_ti9$,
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
  and m.module_key='M05'
  and l.lesson_number=27
limit 1
),
  'mastery_criterion',
  'M05 · L27 · Mastery criterion',
  $stat102_m05_l27_ti10$
Learner selects and justifies confidence procedures for proportions, rates and contrasts.
$stat102_m05_l27_ti10$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'teaching_strategy',
  'M05 · L28 · Teaching progression',
  $stat102_m05_l28_ti1$
Prove test-confidence duality first, then compare z, t, exact, score and likelihood inversion.
$stat102_m05_l28_ti1$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'explanation_variant',
  'M05 · L28 · Alternative explanation',
  $stat102_m05_l28_ti2$
Describe a confidence set as all parameter values that survive a specified level-alpha test.
$stat102_m05_l28_ti2$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'misconception',
  'M05 · L28 · Misconception diagnostic',
  $stat102_m05_l28_ti3$
Ask whether a Wald interval and likelihood-ratio interval must have identical endpoints.
$stat102_m05_l28_ti3$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'diagnostic_question',
  'M05 · L28 · Mathematical diagnostic',
  $stat102_m05_l28_ti4$
Invert z and t tests and derive the general likelihood-ratio confidence set.
$stat102_m05_l28_ti4$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'intervention_strategy',
  'M05 · L28 · Intervention strategy',
  $stat102_m05_l28_ti5$
Require explicit handling of nuisance parameters and parameter boundaries.
$stat102_m05_l28_ti5$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'socratic_sequence',
  'M05 · L28 · Socratic sequence',
  $stat102_m05_l28_ti6$
For a candidate parameter, would the data reject it, and what set of candidates survives?
$stat102_m05_l28_ti6$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'diagnostic_question',
  'M05 · L28 · Geometry diagnostic',
  $stat102_m05_l28_ti7$
Give a non-concave likelihood and ask whether the confidence set must be connected.
$stat102_m05_l28_ti7$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'explanation_variant',
  'M05 · L28 · Profile explanation',
  $stat102_m05_l28_ti8$
Visualise profile likelihood as maximising over nuisance dimensions for each candidate target.
$stat102_m05_l28_ti8$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'teaching_strategy',
  'M05 · L28 · Numerical discipline',
  $stat102_m05_l28_ti9$
Verify numerical roots by evaluating the test statistic at every reported endpoint.
$stat102_m05_l28_ti9$,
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
  and m.module_key='M05'
  and l.lesson_number=28
limit 1
),
  'mastery_criterion',
  'M05 · L28 · Mastery criterion',
  $stat102_m05_l28_ti10$
Learner constructs confidence sets by exact or asymptotic test inversion and likelihood methods.
$stat102_m05_l28_ti10$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'teaching_strategy',
  'M05 · L29 · Teaching progression',
  $stat102_m05_l29_ti1$
Move from empirical distribution to resampling distribution, standard errors and progressively refined intervals.
$stat102_m05_l29_ti1$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'explanation_variant',
  'M05 · L29 · Alternative explanation',
  $stat102_m05_l29_ti2$
Explain bootstrap as replacing the unknown population with the empirical distribution and repeating the sampling experiment.
$stat102_m05_l29_ti2$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'misconception',
  'M05 · L29 · Misconception diagnostic',
  $stat102_m05_l29_ti3$
Ask whether bootstrap samples create additional independent observations.
$stat102_m05_l29_ti3$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'diagnostic_question',
  'M05 · L29 · Mathematical diagnostic',
  $stat102_m05_l29_ti4$
Derive percentile, basic and bootstrap-t interval formulas.
$stat102_m05_l29_ti4$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'intervention_strategy',
  'M05 · L29 · Intervention strategy',
  $stat102_m05_l29_ti5$
Require resampling units to match the original dependence and sampling design.
$stat102_m05_l29_ti5$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'socratic_sequence',
  'M05 · L29 · Socratic sequence',
  $stat102_m05_l29_ti6$
What population is being resampled, what statistic is recomputed, and what sampling distribution is being approximated?
$stat102_m05_l29_ti6$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'diagnostic_question',
  'M05 · L29 · Failure diagnostic',
  $stat102_m05_l29_ti7$
Identify why naive bootstrap fails for clusters, boundaries or sample maxima.
$stat102_m05_l29_ti7$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'explanation_variant',
  'M05 · L29 · Simulation explanation',
  $stat102_m05_l29_ti8$
Compare coverage and expected width of several bootstrap intervals in repeated simulations.
$stat102_m05_l29_ti8$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'teaching_strategy',
  'M05 · L29 · Reproducibility',
  $stat102_m05_l29_ti9$
Require bootstrap replication count, seed, resampling scheme and interval type to be reported.
$stat102_m05_l29_ti9$,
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
  and m.module_key='M05'
  and l.lesson_number=29
limit 1
),
  'mastery_criterion',
  'M05 · L29 · Mastery criterion',
  $stat102_m05_l29_ti10$
Learner implements and critiques bootstrap confidence procedures rather than treating resampling as a black box.
$stat102_m05_l29_ti10$,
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
    and m.module_key='M05';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M05';

  select min(n),max(n)
  into v_min_sections,v_max_sections
  from (
    select
      l.id,
      count(s.id) n
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id=l.module_id
    left join public.academic_lesson_sections s
      on s.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M05'
    group by l.id
  ) q;

  select min(n),max(n)
  into v_min_ti,v_max_ti
  from (
    select
      l.id,
      count(ti.id) n
    from public.academic_lessons l
    join public.academic_course_modules m
      on m.id=l.module_id
    left join public.academic_teaching_intelligence ti
      on ti.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M05'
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
    and m.module_key='M05'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M05'
    and ti.lifecycle_status <> 'draft';

  if v_sections <> 120 then
    raise exception
      'M05 expected 120 sections, found %',
      v_sections;
  end if;

  if v_ti <> 60 then
    raise exception
      'M05 expected 60 TI records, found %',
      v_ti;
  end if;

  if v_min_sections <> 20
     or v_max_sections <> 20
  then
    raise exception
      'M05 expected 20 sections per lesson. min=%, max=%',
      v_min_sections,
      v_max_sections;
  end if;

  if v_min_ti <> 10
     or v_max_ti <> 10
  then
    raise exception
      'M05 expected 10 TI per lesson. min=%, max=%',
      v_min_ti,
      v_max_ti;
  end if;

  if v_bad_sections <> 0
     or v_bad_ti <> 0
  then
    raise exception
      'M05 expected all draft. bad sections=%, bad TI=%',
      v_bad_sections,
      v_bad_ti;
  end if;

end;
$verify$;

commit;
