
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M08 · Asymptotic Statistical Inference
-- Scholarly Teaching Pack v1
--
-- L41-L45
-- 5 lessons
-- 100 scholarly sections
-- 50 teaching-intelligence records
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
    and m.module_key='M08'
    and l.lesson_number between 41 and 45
    and l.lifecycle_status='draft';

  if v_lessons <> 5 then
    raise exception
      'STAT-UG-102 M08 expected 5 draft lessons, found %',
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
    and m.module_key='M08';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'STAT-UG-102 M08 requires empty shells. sections=%, TI=%',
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s01-orientation',
  'orientation',
  'Why asymptotic inference begins with convergence',
  $stat102_m08_l41_s1$
Statistical procedures depend on random quantities whose distributions change with sample size.

If

$$
T_n=T_n(X_1,\ldots,X_n),
$$

then asymptotic inference asks what happens to $T_n$ as

$$
n\to\infty.
$$

The central problem is therefore not merely to calculate a finite-sample distribution, but to understand a sequence of random variables.

Convergence concepts provide the mathematical language connecting estimators, limiting distributions, standard errors, confidence intervals and hypothesis tests.
$stat102_m08_l41_s1$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s02-modes',
  'theory',
  'Four major modes of stochastic convergence',
  $stat102_m08_l41_s2$
For random variables $X_n$ and $X$, the principal convergence concepts are:

1. almost-sure convergence,

$$
X_n\xrightarrow{a.s.}X;
$$

2. convergence in probability,

$$
X_n\xrightarrow{p}X;
$$

3. convergence in distribution,

$$
X_n\xrightarrow{d}X;
$$

4. convergence in mean square,

$$
E[(X_n-X)^2]\to0.
$$

Each mode controls a different aspect of stochastic behaviour.

Asymptotic statistical theory most frequently uses convergence in probability and convergence in distribution.
$stat102_m08_l41_s2$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s03-probability',
  'theory',
  'Convergence in probability',
  $stat102_m08_l41_s3$
We say

$$
X_n\xrightarrow{p}X
$$

if for every $\varepsilon>0$,

$$
P(|X_n-X|>\varepsilon)\to0.
$$

Thus the probability that $X_n$ differs materially from $X$ becomes arbitrarily small.

Consistency of an estimator is normally formulated through convergence in probability:

$$
\widehat\theta_n\xrightarrow{p}\theta.
$$

The definition is deliberately stronger than a statement about expectations and weaker than almost-sure pathwise convergence.
$stat102_m08_l41_s3$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s04-distribution',
  'theory',
  'Convergence in distribution',
  $stat102_m08_l41_s4$
We say

$$
X_n\xrightarrow{d}X
$$

if

$$
F_{X_n}(x)\to F_X(x)
$$

at every continuity point of $F_X$.

This mode concerns distributions rather than direct closeness of random variables.

It is the natural language of central-limit approximations.

For example,

$$
\sqrt n(\bar X-\mu)
\xrightarrow{d}
N(0,\sigma^2)
$$

does not imply that the centred and scaled statistic converges to a fixed number.
$stat102_m08_l41_s4$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s05-almost-sure',
  'theory',
  'Almost-sure convergence',
  $stat102_m08_l41_s5$
Almost-sure convergence requires

$$
P\left(
\lim_{n\to\infty}X_n=X
\right)=1.
$$

The convergence therefore occurs along almost every realised sample path.

This is stronger than convergence in probability:

$$
X_n\xrightarrow{a.s.}X
\quad\Longrightarrow\quad
X_n\xrightarrow{p}X.
$$

Strong laws of large numbers are formulated using almost-sure convergence.
$stat102_m08_l41_s5$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s06-mean-square',
  'theory',
  'Mean-square convergence and its statistical relevance',
  $stat102_m08_l41_s6$
Mean-square convergence means

$$
E[(X_n-X)^2]\to0.
$$

By Markov's inequality,

$$
P(|X_n-X|>\varepsilon)
\le
\frac{E[(X_n-X)^2]}{\varepsilon^2}.
$$

Hence

$$
X_n\xrightarrow{L^2}X
\Longrightarrow
X_n\xrightarrow{p}X.
$$

For estimators, mean-square convergence is closely connected with mean-squared error, bias and variance.
$stat102_m08_l41_s6$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s07-hierarchy',
  'theory',
  'The hierarchy of convergence modes',
  $stat102_m08_l41_s7$
The standard implication structure includes

$$
X_n\xrightarrow{a.s.}X
\Longrightarrow
X_n\xrightarrow{p}X
\Longrightarrow
X_n\xrightarrow{d}X.
$$

Also,

$$
X_n\xrightarrow{L^2}X
\Longrightarrow
X_n\xrightarrow{p}X.
$$

The converse implications generally fail.

An important exception occurs when the distributional limit is a constant:

$$
X_n\xrightarrow{d}c
\quad\Longrightarrow\quad
X_n\xrightarrow{p}c.
$$

This fact is repeatedly used in asymptotic estimation.
$stat102_m08_l41_s7$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s08-consistency',
  'theory',
  'Consistency as probabilistic convergence',
  $stat102_m08_l41_s8$
An estimator $\widehat\theta_n$ is consistent for $\theta$ if

$$
\widehat\theta_n\xrightarrow{p}\theta.
$$

Equivalently, for every $\varepsilon>0$,

$$
P_\theta(
|\widehat\theta_n-\theta|>\varepsilon
)
\to0.
$$

Consistency is a large-sample property.

It does not by itself describe the rate of convergence, finite-sample bias or limiting distribution.

Two consistent estimators may have very different asymptotic efficiencies.
$stat102_m08_l41_s8$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s09-sample-mean',
  'worked_example',
  'Sample-mean consistency',
  $stat102_m08_l41_s9$
Suppose

$$
X_1,\ldots,X_n
$$

are iid with

$$
E[X_i]=\mu,
\qquad
\operatorname{Var}(X_i)=\sigma^2<\infty.
$$

Then

$$
E[\bar X]=\mu
$$

and

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}.
$$

Chebyshev's inequality gives

$$
P(|\bar X-\mu|>\varepsilon)
\le
\frac{\sigma^2}{n\varepsilon^2}
\to0.
$$

Therefore

$$
\bar X\xrightarrow{p}\mu.
$$
$stat102_m08_l41_s9$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s10-lln',
  'theory',
  'Law of large numbers as an inferential engine',
  $stat102_m08_l41_s10$
The weak law of large numbers gives, under suitable assumptions,

$$
\frac1n\sum_{i=1}^nX_i
\xrightarrow{p}
E[X].
$$

This result explains why empirical averages estimate population expectations.

Many estimators can be written as solutions to empirical averages.

Consequently, the law of large numbers underpins consistency of sample moments, estimating equations, likelihood averages and empirical risk functions.
$stat102_m08_l41_s10$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s11-clt',
  'theory',
  'Central limit theorem as a distributional refinement',
  $stat102_m08_l41_s11$
The law of large numbers identifies the probability limit.

The central limit theorem describes fluctuation around that limit.

If

$$
E[X_i]=\mu,
\qquad
\operatorname{Var}(X_i)=\sigma^2,
$$

then under classical conditions,

$$
\sqrt n(\bar X-\mu)
\xrightarrow{d}
N(0,\sigma^2).
$$

Thus the estimation error is typically of order

$$
n^{-1/2}.
$$

This rate becomes fundamental throughout regular parametric inference.
$stat102_m08_l41_s11$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s12-op',
  'theory',
  'Stochastic order: O_p notation',
  $stat102_m08_l41_s12$
We write

$$
X_n=O_p(a_n)
$$

if the sequence

$$
X_n/a_n
$$

is bounded in probability.

Formally, for every $\varepsilon>0$, there exist finite $M$ and $N$ such that

$$
P(
|X_n/a_n|>M
)<\varepsilon
$$

for all $n>N$.

For example, the central limit theorem implies

$$
\bar X-\mu=O_p(n^{-1/2}).
$$
$stat102_m08_l41_s12$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s13-op-small',
  'theory',
  'Stochastic negligibility: o_p notation',
  $stat102_m08_l41_s13$
We write

$$
X_n=o_p(a_n)
$$

when

$$
\frac{X_n}{a_n}
\xrightarrow{p}0.
$$

Thus $X_n$ is asymptotically negligible relative to $a_n$.

For example,

$$
R_n=o_p(n^{-1/2})
$$

means that after multiplication by $\sqrt n$,

$$
\sqrt n R_n\xrightarrow{p}0.
$$

Such remainder terms are central to asymptotic expansions.
$stat102_m08_l41_s13$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s14-algebra',
  'derivation',
  'Algebra of stochastic orders',
  $stat102_m08_l41_s14$
Useful stochastic-order rules include

$$
O_p(a_n)+O_p(b_n)
=
O_p(\max\{a_n,b_n\}),
$$

and

$$
O_p(a_n)O_p(b_n)
=
O_p(a_nb_n).
$$

Similarly,

$$
o_p(a_n)O_p(b_n)
=
o_p(a_nb_n).
$$

These statements allow complicated estimator expansions to be simplified systematically.

They play the same role that ordinary order notation plays in deterministic approximation theory.
$stat102_m08_l41_s14$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s15-asymptotic-linear',
  'theory',
  'Asymptotic linear representations',
  $stat102_m08_l41_s15$
A particularly important representation is

$$
\widehat\theta_n-\theta
=
\frac1n
\sum_{i=1}^n
\psi(X_i)
+
o_p(n^{-1/2}),
$$

where

$$
E[\psi(X)]=0.
$$

Multiplying by $\sqrt n$ gives

$$
\sqrt n(
\widehat\theta_n-\theta
)
=
\frac1{\sqrt n}
\sum_{i=1}^n
\psi(X_i)
+
o_p(1).
$$

A central limit theorem can then deliver asymptotic normality.
$stat102_m08_l41_s15$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s16-tightness',
  'theory',
  'Boundedness in probability and tightness',
  $stat102_m08_l41_s16$
A sequence $X_n$ is bounded in probability when

$$
X_n=O_p(1).
$$

This prevents probability mass from escaping arbitrarily far as $n$ grows.

For every $\varepsilon>0$, there exists finite $M$ such that

$$
\sup_{n\ge N}
P(|X_n|>M)
<\varepsilon
$$

for sufficiently large $N$.

Tightness is a fundamental ingredient in weak-convergence theory.
$stat102_m08_l41_s16$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s17-counterexample',
  'worked_example',
  'A sequence that converges in distribution but not in probability',
  $stat102_m08_l41_s17$
Let

$$
X_n\sim N(0,1)
$$

for every $n$, with the variables independent across $n$.

Then trivially,

$$
X_n\xrightarrow{d}Z,
\qquad
Z\sim N(0,1),
$$

because every marginal distribution is already standard normal.

But $X_n$ does not converge in probability to a common random variable merely because the marginal distributions are stable.

Distributional convergence therefore does not imply samplewise closeness.
$stat102_m08_l41_s17$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s18-rates',
  'application',
  'Why convergence rates matter for inference',
  $stat102_m08_l41_s18$
Suppose both $\widehat\theta_n$ and $\widetilde\theta_n$ are consistent.

If

$$
\widehat\theta_n-\theta
=
O_p(n^{-1/2})
$$

while

$$
\widetilde\theta_n-\theta
=
O_p(n^{-1/3}),
$$

the first estimator concentrates more rapidly.

Rates determine:

- scaling in limiting distributions;
- width of confidence intervals;
- local alternatives;
- asymptotic efficiency;
- which remainder terms can be ignored.

Consistency alone is therefore insufficient for refined inference.
$stat102_m08_l41_s18$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s19-misconception',
  'misconception',
  'Convergence misconceptions',
  $stat102_m08_l41_s19$
Common errors include:

- assuming convergence in distribution implies convergence in probability;
- interpreting $O_p(1)$ as ordinary deterministic boundedness;
- assuming consistency implies unbiasedness;
- treating a central-limit theorem as a law of large numbers;
- ignoring the scaling required for a non-degenerate limit;
- treating an $o_p(1)$ term as exactly zero.

Asymptotic arguments require careful distinction between deterministic limits and stochastic approximation.
$stat102_m08_l41_s19$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'stat-ug-102-l41-s20-mastery',
  'mastery_check',
  'Lesson 41 mastery synthesis',
  $stat102_m08_l41_s20$
A learner has mastered this lesson when they can distinguish major stochastic convergence modes, prove sample-mean consistency, connect LLN and CLT arguments to estimation, manipulate $O_p$ and $o_p$ notation and identify the convergence rate required for asymptotic inference.
$stat102_m08_l41_s20$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s01-orientation',
  'orientation',
  'Transforming convergent statistics without re-deriving every limit',
  $stat102_m08_l42_s1$
Asymptotic inference repeatedly combines statistics whose limiting behaviour is already known.

Rather than derive a new distribution from first principles each time, two results become indispensable:

- the continuous mapping theorem;
- Slutsky's theorem.

Together they allow convergence statements to pass through transformations, sums, products, ratios and estimated standard errors.

They provide the algebraic machinery behind most large-sample confidence intervals and test statistics.
$stat102_m08_l42_s1$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s02-cmt',
  'theory',
  'Continuous mapping theorem',
  $stat102_m08_l42_s2$
Suppose

$$
X_n\xrightarrow{d}X
$$

and $g$ is continuous at every point in a set having probability one under $X$.

Then

$$
g(X_n)\xrightarrow{d}g(X).
$$

Corresponding versions hold for convergence in probability.

Thus continuity allows limiting behaviour to pass through transformations.

Examples include exponentiation, logarithms on positive domains and polynomial transformations.
$stat102_m08_l42_s2$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s03-cmt-proof',
  'proof',
  'Why continuity preserves convergence',
  $stat102_m08_l42_s3$
If

$$
X_n\xrightarrow{p}X,
$$

then for every neighbourhood of $X$, the statistic $X_n$ eventually lies nearby with high probability.

Continuity means that closeness of $X_n$ to $X$ implies closeness of

$$
g(X_n)
$$

to

$$
g(X).
$$

The theorem formalises this intuitive transfer.

For convergence in distribution, the proof is framed using inverse images of continuity sets or equivalent weak-convergence arguments.
$stat102_m08_l42_s3$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s04-prob-version',
  'theory',
  'Continuous mapping under convergence in probability',
  $stat102_m08_l42_s4$
If

$$
X_n\xrightarrow{p}X
$$

and $g$ is continuous, then

$$
g(X_n)\xrightarrow{p}g(X).
$$

In particular, if

$$
\widehat\theta_n\xrightarrow{p}\theta,
$$

then for continuous $g$,

$$
g(\widehat\theta_n)
\xrightarrow{p}
g(\theta).
$$

This immediately establishes consistency of many transformed estimators.
$stat102_m08_l42_s4$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s05-vector',
  'theory',
  'Multivariate continuous mapping',
  $stat102_m08_l42_s5$
Suppose

$$
X_n\xrightarrow{d}X
$$

in $\mathbb R^k$ and

$$
g:\mathbb R^k\to\mathbb R^m
$$

is continuous.

Then

$$
g(X_n)\xrightarrow{d}g(X).
$$

This vector form is essential because statistics are frequently constructed from several jointly convergent components.

Examples include ratios, quadratic forms and regression estimators.
$stat102_m08_l42_s5$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s06-slutsky',
  'theory',
  'Slutsky theorem',
  $stat102_m08_l42_s6$
Suppose

$$
X_n\xrightarrow{d}X
$$

and

$$
Y_n\xrightarrow{p}c,
$$

where $c$ is constant.

Then

$$
X_n+Y_n\xrightarrow{d}X+c,
$$

$$
X_nY_n\xrightarrow{d}cX,
$$

and if $c\ne0$,

$$
\frac{X_n}{Y_n}
\xrightarrow{d}
\frac{X}{c}.
$$

This theorem allows unknown constants to be replaced by consistent estimators.
$stat102_m08_l42_s6$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s07-joint',
  'proof',
  'Joint convergence underlying Slutsky''s theorem',
  $stat102_m08_l42_s7$
A key result is that

$$
X_n\xrightarrow{d}X
$$

and

$$
Y_n\xrightarrow{p}c
$$

imply

$$
(X_n,Y_n)
\xrightarrow{d}
(X,c).
$$

Applying the multivariate continuous mapping theorem to

$$
g(x,y)=x+y,
\quad
xy,
\quad
x/y
$$

then yields Slutsky's theorem.

Thus Slutsky is fundamentally a consequence of joint convergence plus continuity.
$stat102_m08_l42_s7$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s08-studentization',
  'derivation',
  'Studentisation through Slutsky''s theorem',
  $stat102_m08_l42_s8$
Suppose

$$
\sqrt n(\bar X-\mu)
\xrightarrow{d}
N(0,\sigma^2)
$$

and

$$
S^2\xrightarrow{p}\sigma^2.
$$

Then

$$
S\xrightarrow{p}\sigma.
$$

Therefore,

$$
\frac{
\sqrt n(\bar X-\mu)
}{
S
}
\xrightarrow{d}
N(0,1).
$$

This is the asymptotic justification for replacing an unknown population standard deviation by a consistent sample estimate.
$stat102_m08_l42_s8$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s09-plug-in',
  'theory',
  'Consistent plug-in estimation',
  $stat102_m08_l42_s9$
Suppose

$$
\widehat\theta_n\xrightarrow{p}\theta
$$

and an asymptotic variance depends continuously on $\theta$:

$$
V(\theta).
$$

Then

$$
V(\widehat\theta_n)
\xrightarrow{p}
V(\theta).
$$

Thus unknown variance components can often be replaced by plug-in estimates without altering the first-order limiting distribution.

This principle underlies estimated standard errors across parametric statistics.
$stat102_m08_l42_s9$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s10-ratio',
  'worked_example',
  'Ratio of two consistent estimators',
  $stat102_m08_l42_s10$
Suppose

$$
\widehat\mu_n\xrightarrow{p}\mu
$$

and

$$
\widehat\nu_n\xrightarrow{p}\nu,
\qquad
\nu\ne0.
$$

Then by the continuous mapping theorem,

$$
\frac{
\widehat\mu_n
}{
\widehat\nu_n
}
\xrightarrow{p}
\frac{\mu}{\nu}.
$$

Hence the ratio estimator is consistent provided the denominator limit is nonzero.
$stat102_m08_l42_s10$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s11-standardised-mean',
  'worked_example',
  'Asymptotic standardisation of a sample mean',
  $stat102_m08_l42_s11$
For iid data with finite nonzero variance,

$$
\frac{
\sqrt n(\bar X-\mu)
}{
\sigma
}
\xrightarrow{d}
N(0,1).
$$

If

$$
S\xrightarrow{p}\sigma,
$$

then Slutsky gives

$$
\frac{
\sqrt n(\bar X-\mu)
}{
S
}
\xrightarrow{d}
N(0,1).
$$

The estimated standard error therefore produces the same first-order limiting law.
$stat102_m08_l42_s11$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s12-random-denominator',
  'theory',
  'Why random denominators require care',
  $stat102_m08_l42_s12$
A ratio

$$
X_n/Y_n
$$

is well behaved under Slutsky only when the denominator converges to a nonzero constant.

If

$$
Y_n\xrightarrow{p}0,
$$

the ratio map is not continuous at the limiting point.

The resulting statistic may diverge or require a different scaling.

Checking the denominator limit is therefore a necessary step, not a technical formality.
$stat102_m08_l42_s12$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s13-discontinuity',
  'theory',
  'Failure of continuous mapping at discontinuities',
  $stat102_m08_l42_s13$
The continuous mapping theorem requires continuity at the limiting values with probability one.

Consider

$$
g(x)=1\{x>0\}.
$$

This function is discontinuous at zero.

If

$$
X_n\xrightarrow{p}0,
$$

one cannot automatically conclude

$$
1\{X_n>0\}
\xrightarrow{p}
0.
$$

The behaviour may depend on how probability is distributed around zero.
$stat102_m08_l42_s13$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s14-indicator-example',
  'worked_example',
  'Indicator transformation at a discontinuity',
  $stat102_m08_l42_s14$
Let

$$
X_n=\frac{Z}{n},
$$

where

$$
P(Z=1)=P(Z=-1)=1/2.
$$

Then

$$
X_n\xrightarrow{p}0.
$$

However,

$$
1\{X_n>0\}
=
1\{Z>0\}
$$

has a Bernoulli$(1/2)$ distribution for every $n$.

Therefore it does not converge in probability to

$$
1\{0>0\}=0.
$$

This illustrates why continuity conditions matter.
$stat102_m08_l42_s14$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s15-op-algebra',
  'derivation',
  'Slutsky expressed through stochastic orders',
  $stat102_m08_l42_s15$
Suppose

$$
X_n=X+o_p(1)
$$

and

$$
Y_n=c+o_p(1).
$$

Then

$$
X_n+Y_n
=
X+c+o_p(1),
$$

and

$$
X_nY_n
=
cX+o_p(1)
$$

under suitable stochastic boundedness.

Such expansions provide a compact language for asymptotic manipulations.
$stat102_m08_l42_s15$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s16-variance-estimation',
  'application',
  'Estimated asymptotic variance in practice',
  $stat102_m08_l42_s16$
Suppose

$$
\sqrt n(
\widehat\theta_n-\theta
)
\xrightarrow{d}
N(0,V(\theta))
$$

and

$$
\widehat V_n\xrightarrow{p}V(\theta).
$$

Then

$$
\frac{
\sqrt n(
\widehat\theta_n-\theta
)
}{
\sqrt{\widehat V_n}
}
\xrightarrow{d}
N(0,1).
$$

This yields the generic large-sample confidence interval

$$
\widehat\theta_n
\pm
z_{1-\alpha/2}
\sqrt{
\frac{\widehat V_n}{n}
}.
$$
$stat102_m08_l42_s16$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s17-vector-slutsky',
  'theory',
  'Vector Slutsky arguments',
  $stat102_m08_l42_s17$
Suppose

$$
X_n\xrightarrow{d}N_k(0,\Sigma)
$$

and

$$
\widehat\Sigma_n\xrightarrow{p}\Sigma.
$$

Then smooth functions combining $X_n$ and $\widehat\Sigma_n$ may be handled through joint convergence and continuous mapping.

For example, under nonsingularity,

$$
X_n^T
\widehat\Sigma_n^{-1}
X_n
\xrightarrow{d}
\chi_k^2.
$$

This structure appears in multivariate Wald statistics.
$stat102_m08_l42_s17$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s18-workflow',
  'application',
  'A systematic workflow for asymptotic transformations',
  $stat102_m08_l42_s18$
For a transformed statistic:

1. establish the primitive convergence result;
2. identify deterministic probability limits;
3. form the required joint vector;
4. check continuity of the transformation;
5. apply continuous mapping or Slutsky;
6. simplify the resulting limit;
7. verify denominators remain away from zero;
8. interpret the limiting distribution statistically.

This workflow prevents many informal asymptotic errors.
$stat102_m08_l42_s18$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s19-misconception',
  'misconception',
  'Slutsky and continuous-mapping misconceptions',
  $stat102_m08_l42_s19$
Common errors include:

- applying continuous mapping through a discontinuity;
- dividing by a sequence converging to zero;
- assuming separate distributional convergence automatically gives joint convergence;
- replacing an unknown quantity by an inconsistent estimator;
- treating Slutsky as an exact finite-sample identity;
- ignoring parameter-space restrictions.

These theorems justify first-order limits, not arbitrary algebra.
$stat102_m08_l42_s19$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'stat-ug-102-l42-s20-mastery',
  'mastery_check',
  'Lesson 42 mastery synthesis',
  $stat102_m08_l42_s20$
A learner has mastered this lesson when they can state and apply the continuous mapping and Slutsky theorems, construct joint convergence arguments, justify studentisation and plug-in variance estimation and recognise transformations for which continuity or denominator conditions fail.
$stat102_m08_l42_s20$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s01-orientation',
  'orientation',
  'From asymptotic normality of an estimator to asymptotic normality of a transformation',
  $stat102_m08_l43_s1$
Statistical interest often concerns a transformation

$$
g(\theta)
$$

rather than $\theta$ itself.

If

$$
\widehat\theta_n
$$

is asymptotically normal, directly deriving the distribution of

$$
g(\widehat\theta_n)
$$

may be difficult.

The delta method converts local smoothness of $g$ into a large-sample approximation using Taylor expansion.
$stat102_m08_l43_s1$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s02-scalar',
  'theory',
  'Scalar delta method',
  $stat102_m08_l43_s2$
Suppose

$$
\sqrt n(
\widehat\theta_n-\theta
)
\xrightarrow{d}
N(0,V)
$$

and $g$ is differentiable at $\theta$ with

$$
g'(\theta)\ne0.
$$

Then

$$
\sqrt n
\left[
g(\widehat\theta_n)-g(\theta)
\right]
\xrightarrow{d}
N\left(
0,
[g'(\theta)]^2V
\right).
$$
$stat102_m08_l43_s2$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s03-taylor',
  'derivation',
  'Taylor expansion underlying the delta method',
  $stat102_m08_l43_s3$
Expand $g$ around $\theta$:

$$
g(\widehat\theta_n)
=
g(\theta)
+
g'(\theta)
(
\widehat\theta_n-\theta
)
+
R_n.
$$

If the remainder satisfies

$$
R_n=o_p(n^{-1/2}),
$$

then multiplying by $\sqrt n$ gives

$$
\sqrt n[
g(\widehat\theta_n)-g(\theta)
]
=
g'(\theta)
\sqrt n(
\widehat\theta_n-\theta
)
+
o_p(1).
$$

Slutsky then delivers the limiting normal distribution.
$stat102_m08_l43_s3$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s04-proof',
  'proof',
  'Proof of the scalar delta method',
  $stat102_m08_l43_s4$
By differentiability,

$$
g(x)-g(\theta)
=
g'(\theta)(x-\theta)
+
r(x)(x-\theta),
$$

where

$$
r(x)\to0
$$

as $x\to\theta$.

Since

$$
\widehat\theta_n\xrightarrow{p}\theta,
$$

we have

$$
r(\widehat\theta_n)\xrightarrow{p}0.
$$

Therefore

$$
\sqrt n[
g(\widehat\theta_n)-g(\theta)
]
=
g'(\theta)
\sqrt n(
\widehat\theta_n-\theta
)
+
o_p(1).
$$
$stat102_m08_l43_s4$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s05-variance',
  'theory',
  'Delta-method variance approximation',
  $stat102_m08_l43_s5$
If approximately

$$
\widehat\theta_n
\sim
N\left(
\theta,
\frac{V}{n}
\right),
$$

then

$$
g(\widehat\theta_n)
$$

has approximate variance

$$
\frac{
[g'(\theta)]^2V
}{n}.
$$

Replacing unknown $\theta$ by $\widehat\theta_n$ gives the plug-in standard error

$$
\widehat{\operatorname{se}}
\{
g(\widehat\theta_n)
\}
=
|g'(\widehat\theta_n)|
\widehat{\operatorname{se}}
(
\widehat\theta_n
).
$$
$stat102_m08_l43_s5$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s06-log',
  'worked_example',
  'Log transformation',
  $stat102_m08_l43_s6$
Suppose

$$
\sqrt n(
\widehat\theta_n-\theta
)
\xrightarrow{d}
N(0,V),
\qquad
\theta>0.
$$

For

$$
g(\theta)=\log\theta,
$$

$$
g'(\theta)=1/\theta.
$$

Therefore,

$$
\sqrt n
[
\log\widehat\theta_n-\log\theta
]
\xrightarrow{d}
N\left(
0,
\frac{V}{\theta^2}
\right).
$$

Log scales are especially useful for positive parameters and multiplicative effects.
$stat102_m08_l43_s6$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s07-exp',
  'worked_example',
  'Exponential transformation',
  $stat102_m08_l43_s7$
Let

$$
g(\theta)=e^\theta.
$$

Then

$$
g'(\theta)=e^\theta.
$$

If

$$
\sqrt n(
\widehat\theta_n-\theta
)
\xrightarrow{d}
N(0,V),
$$

then

$$
\sqrt n
[
e^{\widehat\theta_n}-e^\theta
]
\xrightarrow{d}
N(
0,
e^{2\theta}V
).
$$

This is relevant when regression coefficients are exponentiated to produce odds ratios, rate ratios or hazard ratios.
$stat102_m08_l43_s7$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s08-inverse',
  'worked_example',
  'Reciprocal transformation',
  $stat102_m08_l43_s8$
For

$$
g(\theta)=1/\theta,
\qquad
\theta\ne0,
$$

$$
g'(\theta)=-1/\theta^2.
$$

Hence

$$
\sqrt n
\left[
\frac1{\widehat\theta_n}
-
\frac1\theta
\right]
\xrightarrow{d}
N\left(
0,
\frac{V}{\theta^4}
\right).
$$

The variance can grow rapidly when $\theta$ is close to zero.
$stat102_m08_l43_s8$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s09-vector',
  'theory',
  'Multivariate delta method',
  $stat102_m08_l43_s9$
Suppose

$$
\sqrt n(
\widehat\theta_n-\theta
)
\xrightarrow{d}
N_p(0,\Sigma)
$$

and

$$
g:\mathbb R^p\to\mathbb R^q
$$

is differentiable.

Let

$$
G(\theta)
=
\frac{\partial g(\theta)}
{\partial\theta^T}
$$

be the Jacobian.

Then

$$
\sqrt n[
g(\widehat\theta_n)-g(\theta)
]
\xrightarrow{d}
N_q(
0,
G\Sigma G^T
).
$$
$stat102_m08_l43_s9$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s10-gradient',
  'derivation',
  'Scalar function of a vector parameter',
  $stat102_m08_l43_s10$
If

$$
g:\mathbb R^p\to\mathbb R,
$$

the gradient is

$$
\nabla g(\theta)
=
\begin{pmatrix}
\partial g/\partial\theta_1\\
\vdots\\
\partial g/\partial\theta_p
\end{pmatrix}.
$$

Then

$$
\operatorname{Avar}
\{
g(\widehat\theta)
\}
=
\nabla g(\theta)^T
\Sigma
\nabla g(\theta).
$$

This quadratic form propagates covariance through the transformation.
$stat102_m08_l43_s10$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s11-ratio',
  'worked_example',
  'Delta method for a ratio',
  $stat102_m08_l43_s11$
Let

$$
g(\mu,\nu)=\frac{\mu}{\nu},
\qquad
\nu\ne0.
$$

The gradient is

$$
\nabla g
=
\begin{pmatrix}
1/\nu\\
-\mu/\nu^2
\end{pmatrix}.
$$

If

$$
\sqrt n
\left[
\begin{pmatrix}
\widehat\mu\\
\widehat\nu
\end{pmatrix}
-
\begin{pmatrix}
\mu\\
\nu
\end{pmatrix}
\right]
\xrightarrow{d}
N_2(0,\Sigma),
$$

then the ratio variance follows from the gradient quadratic form.
$stat102_m08_l43_s11$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s12-risk',
  'worked_example',
  'Difference, ratio and log-ratio effect measures',
  $stat102_m08_l43_s12$
Suppose two probabilities are estimated jointly:

$$
\widehat p_1,
\qquad
\widehat p_0.
$$

Common targets include

$$
p_1-p_0,
$$

$$
p_1/p_0,
$$

and

$$
\log(p_1/p_0).
$$

Each has a different gradient and therefore a different asymptotic variance.

The delta method provides a unified framework for all three effect measures.
$stat102_m08_l43_s12$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s13-second-order',
  'theory',
  'When the first derivative vanishes',
  $stat102_m08_l43_s13$
The standard delta method becomes degenerate when

$$
g'(\theta)=0.
$$

Then the first-order Taylor term disappears.

A second-order expansion may be required:

$$
g(\widehat\theta)
-
g(\theta)
\approx
\frac12
g''(\theta)
(
\widehat\theta-\theta
)^2.
$$

The appropriate scaling may then be $n$ rather than $\sqrt n$, and the limit need not be normal.
$stat102_m08_l43_s13$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s14-second-example',
  'worked_example',
  'Second-order delta method for a squared estimator',
  $stat102_m08_l43_s14$
Suppose

$$
\sqrt n\widehat\theta_n
\xrightarrow{d}
N(0,\sigma^2)
$$

with true

$$
\theta=0.
$$

Let

$$
g(\theta)=\theta^2.
$$

Since

$$
g'(0)=0,
$$

the first-order delta method gives no useful limit.

Instead,

$$
n\widehat\theta_n^2
=
(
\sqrt n\widehat\theta_n
)^2
\xrightarrow{d}
\sigma^2\chi_1^2.
$$
$stat102_m08_l43_s14$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s15-bias',
  'theory',
  'Second-order approximation to transformation bias',
  $stat102_m08_l43_s15$
Taylor expansion also helps approximate bias.

For a scalar estimator with small variance,

$$
E[g(\widehat\theta)]
\approx
g(\theta)
+
\frac12
g''(\theta)
\operatorname{Var}(\widehat\theta).
$$

Thus nonlinear transformations can create bias even when $\widehat\theta$ itself is unbiased.

This is distinct from the first-order variance result.
$stat102_m08_l43_s15$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s16-ci',
  'application',
  'Delta-method confidence intervals',
  $stat102_m08_l43_s16$
If

$$
g(\widehat\theta)
$$

is asymptotically normal with estimated standard error

$$
\widehat{\operatorname{se}}_g,
$$

a large-sample interval is

$$
g(\widehat\theta)
\pm
z_{1-\alpha/2}
\widehat{\operatorname{se}}_g.
$$

When the transformed parameter has natural constraints, constructing an interval on a more stable scale and transforming the endpoints back may be preferable.
$stat102_m08_l43_s16$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s17-automatic',
  'application',
  'Delta method and automatic differentiation',
  $stat102_m08_l43_s17$
In high-dimensional models, the gradient

$$
\nabla g(\widehat\theta)
$$

may be obtained numerically or through automatic differentiation.

The asymptotic covariance estimate

$$
\widehat\Sigma
$$

is then propagated as

$$
\nabla g(\widehat\theta)^T
\widehat\Sigma
\nabla g(\widehat\theta).
$$

This general computational recipe is widely used in modern statistical software.
$stat102_m08_l43_s17$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s18-failure',
  'theory',
  'When delta approximations become unreliable',
  $stat102_m08_l43_s18$
Delta-method approximations may perform poorly when:

- sample sizes are small;
- the estimator is near a boundary;
- the derivative is extremely large;
- the transformation is highly nonlinear;
- the first derivative vanishes;
- the underlying estimator has a strongly non-normal finite-sample distribution.

Bootstrap, profile-likelihood or exact methods may then be preferable.
$stat102_m08_l43_s18$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s19-misconception',
  'misconception',
  'Delta-method misconceptions',
  $stat102_m08_l43_s19$
Common errors include:

- forgetting the covariance terms in a multivariate transformation;
- evaluating derivatives at the wrong parameter value;
- using the first-order method when the derivative is zero;
- assuming a nonlinear transformation preserves symmetry;
- treating the delta approximation as exact;
- ignoring parameter boundaries.

The method is a local approximation derived from differentiability.
$stat102_m08_l43_s19$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'stat-ug-102-l43-s20-mastery',
  'mastery_check',
  'Lesson 43 mastery synthesis',
  $stat102_m08_l43_s20$
A learner has mastered this lesson when they can derive the scalar and multivariate delta methods from Taylor expansion, calculate transformed asymptotic variances, handle ratios and log transformations, recognise second-order cases and judge when delta approximations are unreliable.
$stat102_m08_l43_s20$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s01-orientation',
  'orientation',
  'Why maximum likelihood often becomes normal in large samples',
  $stat102_m08_l44_s1$
Maximum-likelihood estimators may have complicated finite-sample distributions.

Under regularity, however, the likelihood becomes locally quadratic around the true parameter.

This yields

$$
\sqrt n(
\widehat\theta-\theta_0
)
\xrightarrow{d}
N(
0,
I_1(\theta_0)^{-1}
).
$$

The result explains the central role of Fisher information in standard errors, confidence intervals and likelihood-based tests.
$stat102_m08_l44_s1$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s02-setup',
  'theory',
  'Regular iid likelihood setup',
  $stat102_m08_l44_s2$
Suppose

$$
X_1,\ldots,X_n
\overset{iid}{\sim}
f(x;\theta),
$$

with true parameter

$$
\theta_0.
$$

The log-likelihood is

$$
\ell_n(\theta)
=
\sum_{i=1}^n
\log f(X_i;\theta).
$$

The MLE satisfies, when interior and differentiable,

$$
U_n(\widehat\theta)=0,
$$

where

$$
U_n(\theta)
=
\ell_n'(\theta).
$$
$stat102_m08_l44_s2$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s03-score-clt',
  'theory',
  'Central limit theorem for the score',
  $stat102_m08_l44_s3$
Under regularity,

$$
E_{\theta_0}
[
U_i(\theta_0)
]
=
0
$$

and

$$
\operatorname{Var}_{\theta_0}
[
U_i(\theta_0)
]
=
I_1(\theta_0).
$$

Therefore,

$$
\frac{
U_n(\theta_0)
}{
\sqrt n
}
\xrightarrow{d}
N(
0,
I_1(\theta_0)
).
$$

This stochastic score term drives the limiting distribution of the MLE.
$stat102_m08_l44_s3$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s04-information-lln',
  'theory',
  'Law of large numbers for observed curvature',
  $stat102_m08_l44_s4$
The observed information is

$$
J_n(\theta)
=
-\ell_n''(\theta).
$$

Under regularity,

$$
\frac1n
J_n(\theta_0)
\xrightarrow{p}
I_1(\theta_0).
$$

Thus local likelihood curvature stabilises around the Fisher information.

This law-of-large-numbers result combines with the score central limit theorem to produce asymptotic normality.
$stat102_m08_l44_s4$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s05-taylor-score',
  'derivation',
  'Taylor expansion of the likelihood equation',
  $stat102_m08_l44_s5$
Expand the score around $\theta_0$:

$$
0
=
U_n(\widehat\theta)
=
U_n(\theta_0)
+
U_n'(\widetilde\theta)
(
\widehat\theta-\theta_0
),
$$

for an intermediate value $\widetilde\theta$.

Since

$$
U_n'(\theta)
=
-J_n(\theta),
$$

we obtain

$$
\sqrt n(
\widehat\theta-\theta_0
)
=
\left[
\frac{
J_n(\widetilde\theta)
}{n}
\right]^{-1}
\frac{
U_n(\theta_0)
}{
\sqrt n
}.
$$
$stat102_m08_l44_s5$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s06-proof',
  'proof',
  'Asymptotic normality via Slutsky',
  $stat102_m08_l44_s6$
If consistency gives

$$
\widetilde\theta\xrightarrow{p}\theta_0
$$

and information convergence gives

$$
\frac{
J_n(\widetilde\theta)
}{n}
\xrightarrow{p}
I_1(\theta_0),
$$

while

$$
\frac{
U_n(\theta_0)
}{
\sqrt n
}
\xrightarrow{d}
N(
0,
I_1(\theta_0)
),
$$

then Slutsky's theorem yields

$$
\sqrt n(
\widehat\theta-\theta_0
)
\xrightarrow{d}
N(
0,
I_1(\theta_0)^{-1}
).
$$
$stat102_m08_l44_s6$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s07-regularity',
  'theory',
  'Regularity conditions behind the theorem',
  $stat102_m08_l44_s7$
Typical assumptions include:

- identifiability;
- an interior true parameter;
- differentiability of the log-likelihood;
- interchange of differentiation and integration;
- finite nonsingular Fisher information;
- consistency of the MLE;
- appropriate uniform laws of large numbers;
- sufficient control of higher derivatives.

These assumptions ensure that the likelihood is locally smooth and approximately quadratic.
$stat102_m08_l44_s7$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s08-information-equality',
  'theory',
  'Information equality',
  $stat102_m08_l44_s8$
Under suitable regularity,

$$
I_1(\theta)
=
E_\theta[
U_i(\theta)^2
]
=
-
E_\theta[
\ell_i''(\theta)
].
$$

This equality connects score variability with expected curvature.

It follows from differentiating

$$
\int f(x;\theta)\,dx=1
$$

under the integral sign.

When regularity fails, the identity may also fail.
$stat102_m08_l44_s8$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s09-variance',
  'theory',
  'Asymptotic covariance and standard errors',
  $stat102_m08_l44_s9$
The asymptotic variance of the scalar MLE is

$$
\operatorname{Avar}(
\widehat\theta
)
=
\frac{
1
}{
nI_1(\theta_0)
}.
$$

A practical estimated standard error is

$$
\widehat{\operatorname{se}}
(
\widehat\theta
)
=
\left[
J_n(\widehat\theta)
\right]^{-1/2}.
$$

Expected information may also be used when available.
$stat102_m08_l44_s9$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s10-vector',
  'theory',
  'Vector-parameter asymptotic normality',
  $stat102_m08_l44_s10$
For

$$
\theta\in\mathbb R^p,
$$

under regularity,

$$
\sqrt n(
\widehat\theta-\theta_0
)
\xrightarrow{d}
N_p(
0,
I_1(\theta_0)^{-1}
).
$$

The information is now a matrix:

$$
I_1(\theta)
=
E[
U_i(\theta)
U_i(\theta)^T
].
$$

Nonsingularity is essential for ordinary regular inference.
$stat102_m08_l44_s10$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s11-normal',
  'worked_example',
  'Normal mean with known variance',
  $stat102_m08_l44_s11$
Let

$$
X_i\sim N(\mu,\sigma^2),
$$

with known $\sigma^2$.

The MLE is

$$
\widehat\mu=\bar X.
$$

The per-observation information is

$$
I_1(\mu)=1/\sigma^2.
$$

Therefore,

$$
\sqrt n(
\widehat\mu-\mu
)
\xrightarrow{d}
N(
0,\sigma^2
).
$$

In this model the normal result is exact, not merely asymptotic.
$stat102_m08_l44_s11$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s12-bernoulli',
  'worked_example',
  'Bernoulli MLE',
  $stat102_m08_l44_s12$
For iid

$$
X_i\sim\operatorname{Bernoulli}(p),
$$

the MLE is

$$
\widehat p=\bar X.
$$

The per-observation Fisher information is

$$
I_1(p)
=
\frac1{p(1-p)}.
$$

Hence

$$
\sqrt n(
\widehat p-p
)
\xrightarrow{d}
N(
0,
p(1-p)
).
$$

The approximation deteriorates as $p$ approaches the parameter boundaries.
$stat102_m08_l44_s12$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s13-poisson',
  'worked_example',
  'Poisson rate MLE',
  $stat102_m08_l44_s13$
For

$$
X_i\sim\operatorname{Poisson}(\lambda),
$$

the MLE is

$$
\widehat\lambda=\bar X.
$$

The information per observation is

$$
I_1(\lambda)=1/\lambda.
$$

Thus

$$
\sqrt n(
\widehat\lambda-\lambda
)
\xrightarrow{d}
N(
0,\lambda
).
$$

An estimated standard error is

$$
\sqrt{
\widehat\lambda/n
}.
$$
$stat102_m08_l44_s13$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s14-efficiency',
  'theory',
  'Asymptotic efficiency of regular MLEs',
  $stat102_m08_l44_s14$
In regular parametric models, the MLE often attains the inverse Fisher-information bound asymptotically.

Thus

$$
\operatorname{Avar}(
\widehat\theta_{\mathrm{MLE}}
)
=
I(\theta)^{-1}.
$$

This gives the MLE a central efficiency property among regular estimators.

The statement is asymptotic and depends on the model being correctly specified and regular.
$stat102_m08_l44_s14$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s15-influence',
  'theory',
  'Asymptotic linear representation of the MLE',
  $stat102_m08_l44_s15$
The MLE admits the expansion

$$
\widehat\theta-\theta_0
=
I_1(\theta_0)^{-1}
\frac1n
\sum_{i=1}^n
U_i(\theta_0)
+
o_p(n^{-1/2}).
$$

The corresponding influence contribution is

$$
I_1(\theta_0)^{-1}
U_i(\theta_0).
$$

This representation exposes the connection between likelihood theory and general asymptotically linear estimators.
$stat102_m08_l44_s15$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s16-misspecification',
  'theory',
  'What changes under model misspecification',
  $stat102_m08_l44_s16$
If the likelihood model is misspecified, the estimator may converge to a pseudo-true parameter rather than the data-generating parameter.

The asymptotic covariance generally becomes a sandwich form:

$$
A^{-1}BA^{-1},
$$

where

$$
A
=
-
E[
\ell_i''(\theta^*)
]
$$

and

$$
B
=
E[
U_i(\theta^*)U_i(\theta^*)^T
].
$$

Under correct specification, $A=B$ and ordinary Fisher-information theory is recovered.
$stat102_m08_l44_s16$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s17-boundary',
  'theory',
  'Boundary parameters invalidate ordinary MLE normality',
  $stat102_m08_l44_s17$
If the true parameter lies on the boundary, the local parameter space is no longer an unrestricted Euclidean neighbourhood.

For example,

$$
\theta\ge0,
\qquad
\theta_0=0.
$$

The MLE may be truncated at zero and have a non-normal limiting distribution.

Standard symmetric Wald intervals can then perform particularly poorly.
$stat102_m08_l44_s17$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s18-nonidentification',
  'theory',
  'Non-identification and singular information',
  $stat102_m08_l44_s18$
If distinct parameter values generate the same distribution, the model is not identifiable.

If

$$
I(\theta_0)
$$

is singular, some parameter directions contain no first-order information.

The inverse information matrix does not exist, and the regular asymptotic-normality theorem cannot be applied.

Mixture models and weakly identified models provide important examples.
$stat102_m08_l44_s18$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s19-misconception',
  'misconception',
  'MLE asymptotic-normality misconceptions',
  $stat102_m08_l44_s19$
Common errors include:

- assuming every MLE is asymptotically normal;
- skipping consistency before applying the score expansion;
- using inverse information at a singular point;
- ignoring boundary parameters;
- confusing observed and expected information;
- assuming correct-specification covariance under misspecification;
- treating asymptotic efficiency as finite-sample optimality.
$stat102_m08_l44_s19$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'stat-ug-102-l44-s20-mastery',
  'mastery_check',
  'Lesson 44 mastery synthesis',
  $stat102_m08_l44_s20$
A learner has mastered this lesson when they can derive MLE asymptotic normality from the score equation, CLT, information convergence and Slutsky; calculate scalar and vector asymptotic covariance; explain efficiency and identify misspecification, boundary and identification failures.
$stat102_m08_l44_s20$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s01-orientation',
  'orientation',
  'Why many likelihood-ratio statistics become chi-square',
  $stat102_m08_l45_s1$
A remarkable phenomenon in regular likelihood theory is that nuisance parameters often disappear from the limiting null distribution of a likelihood-ratio statistic.

For nested models,

$$
W_n
=
2[
\ell_n(\widehat\theta)
-
\ell_n(\widetilde\theta)
]
$$

frequently satisfies

$$
W_n\xrightarrow{d}\chi_q^2.
$$

This result is known as the Wilks phenomenon.
$stat102_m08_l45_s1$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s02-nested',
  'theory',
  'Nested null and full parameter spaces',
  $stat102_m08_l45_s2$
Suppose

$$
\Theta_0\subseteq\Theta.
$$

The unrestricted MLE is

$$
\widehat\theta
=
\arg\max_{\theta\in\Theta}
\ell_n(\theta),
$$

while the constrained MLE is

$$
\widetilde\theta
=
\arg\max_{\theta\in\Theta_0}
\ell_n(\theta).
$$

The likelihood-ratio statistic measures the gain in fit obtained by relaxing the null restrictions.
$stat102_m08_l45_s2$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s03-wilks',
  'theory',
  'Wilks theorem',
  $stat102_m08_l45_s3$
Under regularity and under the null,

$$
-2\log\Lambda_n
=
2[
\ell_n(\widehat\theta)
-
\ell_n(\widetilde\theta)
]
\xrightarrow{d}
\chi_q^2,
$$

where

$$
q
=
\dim(\Theta)
-
\dim(\Theta_0).
$$

The limiting law depends primarily on the number of independent restrictions rather than unknown nuisance values.
$stat102_m08_l45_s3$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s04-quadratic',
  'derivation',
  'Local quadratic likelihood expansion',
  $stat102_m08_l45_s4$
Near the true parameter,

$$
\ell_n(\theta)
\approx
\ell_n(\theta_0)
+
U_n(\theta_0)^T
(\theta-\theta_0)
-
\frac12
(\theta-\theta_0)^T
J_n(\theta_0)
(\theta-\theta_0).
$$

After scaling by $\sqrt n$, the local likelihood behaves like a random quadratic form.

The LR statistic becomes the difference between unrestricted and constrained quadratic maxima.
$stat102_m08_l45_s4$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s05-geometry',
  'theory',
  'Geometric interpretation of Wilks theory',
  $stat102_m08_l45_s5$
Under regularity, the local parameter space behaves approximately like Euclidean space.

The null imposes a lower-dimensional tangent subspace.

The likelihood-ratio statistic measures the squared information-metric distance between the unrestricted local estimate and the null tangent space.

Projection of a Gaussian score vector onto the $q$ restricted directions produces a chi-square distribution with $q$ degrees of freedom.
$stat102_m08_l45_s5$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s06-wald-score-lr',
  'theory',
  'Wilks, Wald and score tests share the same first-order limit',
  $stat102_m08_l45_s6$
For $q$ regular restrictions, likelihood-ratio, Wald and score statistics satisfy

$$
W_{\mathrm{LR}}
-
W_{\mathrm{Wald}}
=
o_p(1),
$$

and

$$
W_{\mathrm{LR}}
-
W_{\mathrm{Score}}
=
o_p(1).
$$

Under $H_0$, all converge to

$$
\chi_q^2.
$$

Their finite-sample behaviour can nevertheless differ substantially.
$stat102_m08_l45_s6$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s07-local-alt',
  'theory',
  'Local alternatives',
  $stat102_m08_l45_s7$
Consider a sequence of alternatives

$$
\theta_n
=
\theta_0
+
\frac{h}{\sqrt n}.
$$

These alternatives approach the null at the same rate as regular estimation error.

Under such local alternatives, classical test statistics often converge to noncentral chi-square distributions.

This framework captures asymptotic power against scientifically small but statistically detectable departures.
$stat102_m08_l45_s7$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s08-noncentral',
  'derivation',
  'Noncentral chi-square limits',
  $stat102_m08_l45_s8$
Under a regular local alternative,

$$
W_n
\xrightarrow{d}
\chi_q^2(\lambda),
$$

where the noncentrality parameter takes the schematic form

$$
\lambda
=
h^T
I_{\mathrm{eff}}
h.
$$

Larger information or a larger local departure produces greater noncentrality and therefore greater asymptotic power.
$stat102_m08_l45_s8$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s09-power',
  'application',
  'Asymptotic power from a noncentral chi-square law',
  $stat102_m08_l45_s9$
If the level-$\alpha$ critical value is

$$
c_\alpha
=
\chi^2_{q,1-\alpha},
$$

and under a local alternative

$$
W_n
\Rightarrow
\chi_q^2(\lambda),
$$

then asymptotic power is

$$
P\{
\chi_q^2(\lambda)
>
c_\alpha
\}.
$$

This gives a principled route to large-sample power and sample-size calculations.
$stat102_m08_l45_s9$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s10-boundary',
  'theory',
  'Boundary null hypotheses',
  $stat102_m08_l45_s10$
Suppose

$$
\theta\ge0
$$

and test

$$
H_0:\theta=0.
$$

The null lies on the boundary of the parameter space.

The local geometry is one-sided rather than Euclidean.

Consequently, the LR statistic may converge to a mixture such as

$$
\frac12\chi_0^2
+
\frac12\chi_1^2
$$

rather than an ordinary chi-square distribution.
$stat102_m08_l45_s10$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s11-variance-component',
  'worked_example',
  'Variance-component testing',
  $stat102_m08_l45_s11$
Variance components satisfy

$$
\tau^2\ge0.
$$

Testing

$$
H_0:\tau^2=0
$$

places the null at a boundary.

Ordinary Wilks calibration using

$$
\chi_1^2
$$

can therefore be incorrect.

Mixed-model and random-effects inference often requires specialised mixture distributions or simulation-based calibration.
$stat102_m08_l45_s11$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s12-unidentified',
  'theory',
  'Nuisance parameters unidentified under the null',
  $stat102_m08_l45_s12$
In some problems, parameters exist only under the alternative.

For example, adding a mixture component introduces its own location and scale parameters.

If the component weight is zero under the null, those component-specific parameters are not identified.

Standard quadratic likelihood expansions fail because the local information structure is singular or undefined.
$stat102_m08_l45_s12$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s13-mixture',
  'worked_example',
  'Finite-mixture irregularity',
  $stat102_m08_l45_s13$
Suppose a model tests whether a second latent component is needed.

Under the null, its mixing proportion may equal zero.

Then the second component's mean is not identified.

The usual dimension difference

$$
q
=
\dim(\Theta)-\dim(\Theta_0)
$$

does not automatically determine a chi-square law.

Likelihood-ratio inference for mixtures therefore requires specialised asymptotic theory or resampling.
$stat102_m08_l45_s13$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s14-change-point',
  'worked_example',
  'Change-point parameters under the alternative only',
  $stat102_m08_l45_s14$
In a change-point model, the location of the change may be meaningful only if a change exists.

Under

$$
H_0:\text{no change},
$$

the change location is not identified.

The test often involves maximising a statistic over many possible locations.

The resulting null distribution is typically a supremum process rather than an ordinary chi-square variable.
$stat102_m08_l45_s14$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s15-singular',
  'theory',
  'Singular Fisher information',
  $stat102_m08_l45_s15$
Wilks theory assumes locally nonsingular information.

If

$$
I(\theta_0)
$$

is singular, the likelihood may have flat or non-quadratic directions.

The standard $\sqrt n$ scaling can fail.

Alternative rates such as

$$
n^{1/4}
$$

may arise in irregular models.

A chi-square limit should never be assumed without checking local identifiability.
$stat102_m08_l45_s15$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s16-bootstrap',
  'application',
  'Parametric bootstrap calibration',
  $stat102_m08_l45_s16$
When analytic null asymptotics are unreliable, one option is a parametric bootstrap:

1. fit the null model;
2. simulate datasets from the fitted null;
3. refit null and alternative models to each dataset;
4. calculate the LR statistic;
5. approximate the null distribution empirically;
6. compare the observed statistic with that distribution.

This approach can accommodate complex finite-sample likelihood geometry.
$stat102_m08_l45_s16$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s17-simulation',
  'application',
  'Simulation as an asymptotic diagnostic',
  $stat102_m08_l45_s17$
Before relying on a large-sample reference law, simulation can assess whether it is accurate at the actual sample size.

Useful checks include:

- empirical Type I error;
- distribution of the test statistic;
- tail calibration;
- power;
- frequency of boundary estimates;
- optimisation failures.

Asymptotic theory should guide practice, not replace diagnostic assessment.
$stat102_m08_l45_s17$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s18-workflow',
  'application',
  'Regularity-check workflow for large-sample tests',
  $stat102_m08_l45_s18$
Before using a chi-square approximation:

1. identify the null and full parameter spaces;
2. count independent restrictions;
3. verify the true null is interior;
4. check parameter identification;
5. inspect Fisher-information rank;
6. confirm nuisance parameters remain identified;
7. assess smooth differentiability;
8. investigate finite-sample behaviour;
9. use specialised theory or simulation if regularity fails.
$stat102_m08_l45_s18$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s19-misconception',
  'misconception',
  'Wilks and large-sample testing misconceptions',
  $stat102_m08_l45_s19$
Common errors include:

- using $\chi_q^2$ merely because $q$ restrictions are imposed;
- ignoring boundary parameters;
- assuming nuisance parameters always disappear asymptotically;
- applying regular theory when parameters are unidentified;
- assuming asymptotic equivalence means identical finite-sample tests;
- interpreting a large sample as a guarantee of regularity.

Geometry, not sample size alone, determines the validity of Wilks theory.
$stat102_m08_l45_s19$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'stat-ug-102-l45-s20-mastery',
  'mastery_check',
  'M08 mastery synthesis',
  $stat102_m08_l45_s20$
A learner has mastered M08 when they can manipulate stochastic convergence, apply continuous mapping and Slutsky, derive scalar and multivariate delta-method limits, prove regular MLE asymptotic normality and distinguish ordinary Wilks chi-square inference from boundary, singular and non-identified irregular cases.
$stat102_m08_l45_s20$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'teaching_strategy',
  'M08 · L41 · Teaching progression',
  $stat102_m08_l41_ti1$
Build from convergence definitions to inferential meaning, then introduce stochastic orders only after LLN and CLT intuition is secure.
$stat102_m08_l41_ti1$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'explanation_variant',
  'M08 · L41 · Alternative explanation',
  $stat102_m08_l41_ti2$
Describe convergence in probability as concentration and convergence in distribution as stabilisation of distributional shape.
$stat102_m08_l41_ti2$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'misconception',
  'M08 · L41 · Misconception diagnostic',
  $stat102_m08_l41_ti3$
Ask whether X_n converging in distribution to X implies |X_n-X| becomes small with high probability.
$stat102_m08_l41_ti3$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'diagnostic_question',
  'M08 · L41 · Mathematical diagnostic',
  $stat102_m08_l41_ti4$
Prove consistency of the sample mean using Chebyshev's inequality.
$stat102_m08_l41_ti4$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'intervention_strategy',
  'M08 · L41 · Intervention strategy',
  $stat102_m08_l41_ti5$
Require the learner to state both the scaling and the limiting object whenever presenting an asymptotic result.
$stat102_m08_l41_ti5$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'socratic_sequence',
  'M08 · L41 · Socratic sequence',
  $stat102_m08_l41_ti6$
What information is added when moving from an LLN statement to a CLT statement?
$stat102_m08_l41_ti6$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'diagnostic_question',
  'M08 · L41 · Order diagnostic',
  $stat102_m08_l41_ti7$
Classify several sequences as O_p(1), O_p(n^-1/2), o_p(1) or neither.
$stat102_m08_l41_ti7$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'explanation_variant',
  'M08 · L41 · Asymptotic expansion explanation',
  $stat102_m08_l41_ti8$
Treat o_p terms as stochastic remainder terms whose size is defined relative to a chosen rate.
$stat102_m08_l41_ti8$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'teaching_strategy',
  'M08 · L41 · Inference bridge',
  $stat102_m08_l41_ti9$
Connect consistency, rate and limiting distribution explicitly to confidence intervals and testing.
$stat102_m08_l41_ti9$,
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
  and m.module_key='M08'
  and l.lesson_number=41
limit 1
),
  'mastery_criterion',
  'M08 · L41 · Mastery criterion',
  $stat102_m08_l41_ti10$
Learner correctly relates convergence mode, stochastic rate and inferential consequence without formula lookup.
$stat102_m08_l41_ti10$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'teaching_strategy',
  'M08 · L42 · Teaching progression',
  $stat102_m08_l42_ti1$
Introduce continuous mapping first, then derive Slutsky as a joint-convergence consequence.
$stat102_m08_l42_ti1$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'explanation_variant',
  'M08 · L42 · Alternative explanation',
  $stat102_m08_l42_ti2$
Present Slutsky as the formal justification for replacing unknown constants by consistent estimates.
$stat102_m08_l42_ti2$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'misconception',
  'M08 · L42 · Misconception diagnostic',
  $stat102_m08_l42_ti3$
Ask whether a ratio remains well behaved when its denominator converges to zero.
$stat102_m08_l42_ti3$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'diagnostic_question',
  'M08 · L42 · Mathematical diagnostic',
  $stat102_m08_l42_ti4$
Derive asymptotic standard normality of a studentised sample mean using Slutsky.
$stat102_m08_l42_ti4$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'intervention_strategy',
  'M08 · L42 · Intervention strategy',
  $stat102_m08_l42_ti5$
Require explicit continuity checks before any transformed limit is accepted.
$stat102_m08_l42_ti5$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'socratic_sequence',
  'M08 · L42 · Socratic sequence',
  $stat102_m08_l42_ti6$
Which part of this statistic remains random asymptotically and which part settles to a constant?
$stat102_m08_l42_ti6$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'diagnostic_question',
  'M08 · L42 · Discontinuity diagnostic',
  $stat102_m08_l42_ti7$
Construct an example where X_n converges to zero but an indicator transformation fails to converge to the transformed limit.
$stat102_m08_l42_ti7$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'explanation_variant',
  'M08 · L42 · Joint convergence explanation',
  $stat102_m08_l42_ti8$
Use the vector (X_n,Y_n) to make sums, products and ratios consequences of one mapping theorem.
$stat102_m08_l42_ti8$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'teaching_strategy',
  'M08 · L42 · Standard-error bridge',
  $stat102_m08_l42_ti9$
Apply Slutsky repeatedly to estimated asymptotic variances and Wald statistics.
$stat102_m08_l42_ti9$,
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
  and m.module_key='M08'
  and l.lesson_number=42
limit 1
),
  'mastery_criterion',
  'M08 · L42 · Mastery criterion',
  $stat102_m08_l42_ti10$
Learner independently justifies plug-in standardisation and identifies cases where continuous mapping fails.
$stat102_m08_l42_ti10$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'teaching_strategy',
  'M08 · L43 · Teaching progression',
  $stat102_m08_l43_ti1$
Derive the scalar delta method from Taylor expansion before introducing matrix notation.
$stat102_m08_l43_ti1$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'explanation_variant',
  'M08 · L43 · Alternative explanation',
  $stat102_m08_l43_ti2$
Interpret the derivative as the local amplification factor for estimator uncertainty.
$stat102_m08_l43_ti2$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'misconception',
  'M08 · L43 · Misconception diagnostic',
  $stat102_m08_l43_ti3$
Ask what happens when g'(theta)=0 and why the ordinary first-order formula degenerates.
$stat102_m08_l43_ti3$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'diagnostic_question',
  'M08 · L43 · Mathematical diagnostic',
  $stat102_m08_l43_ti4$
Derive the delta-method variance of a ratio from the gradient and covariance matrix.
$stat102_m08_l43_ti4$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'intervention_strategy',
  'M08 · L43 · Intervention strategy',
  $stat102_m08_l43_ti5$
Require gradients to be written explicitly before substituting numerical covariance estimates.
$stat102_m08_l43_ti5$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'socratic_sequence',
  'M08 · L43 · Socratic sequence',
  $stat102_m08_l43_ti6$
How does local curvature of a transformation change the scale and symmetry of uncertainty?
$stat102_m08_l43_ti6$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'diagnostic_question',
  'M08 · L43 · Second-order diagnostic',
  $stat102_m08_l43_ti7$
Derive the limit of n times the square of a root-n estimator centred at zero.
$stat102_m08_l43_ti7$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'explanation_variant',
  'M08 · L43 · Transformation-scale explanation',
  $stat102_m08_l43_ti8$
Compare direct intervals with intervals constructed on a log scale and back-transformed.
$stat102_m08_l43_ti8$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'teaching_strategy',
  'M08 · L43 · Computational bridge',
  $stat102_m08_l43_ti9$
Connect Jacobian-based variance propagation to automatic differentiation used in modern software.
$stat102_m08_l43_ti9$,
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
  and m.module_key='M08'
  and l.lesson_number=43
limit 1
),
  'mastery_criterion',
  'M08 · L43 · Mastery criterion',
  $stat102_m08_l43_ti10$
Learner derives scalar, multivariate and second-order delta results and evaluates their limitations.
$stat102_m08_l43_ti10$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'teaching_strategy',
  'M08 · L44 · Teaching progression',
  $stat102_m08_l44_ti1$
Build MLE asymptotic normality from the likelihood equation, score CLT and curvature LLN rather than presenting the theorem as a black box.
$stat102_m08_l44_ti1$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'explanation_variant',
  'M08 · L44 · Alternative explanation',
  $stat102_m08_l44_ti2$
Interpret the MLE as the point where a random score crosses zero inside an increasingly quadratic likelihood.
$stat102_m08_l44_ti2$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'misconception',
  'M08 · L44 · Misconception diagnostic',
  $stat102_m08_l44_ti3$
Ask whether existence of an MLE alone guarantees root-n asymptotic normality.
$stat102_m08_l44_ti3$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'diagnostic_question',
  'M08 · L44 · Mathematical diagnostic',
  $stat102_m08_l44_ti4$
Derive the MLE expansion from a Taylor series of the score around the true parameter.
$stat102_m08_l44_ti4$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'intervention_strategy',
  'M08 · L44 · Intervention strategy',
  $stat102_m08_l44_ti5$
Require consistency, information nonsingularity and interiority to be checked before invoking normality.
$stat102_m08_l44_ti5$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'socratic_sequence',
  'M08 · L44 · Socratic sequence',
  $stat102_m08_l44_ti6$
Which term creates randomness in the MLE limit, and which term rescales that randomness?
$stat102_m08_l44_ti6$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'diagnostic_question',
  'M08 · L44 · Information diagnostic',
  $stat102_m08_l44_ti7$
Compute Fisher information and asymptotic variance for Bernoulli and Poisson MLEs.
$stat102_m08_l44_ti7$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'explanation_variant',
  'M08 · L44 · Misspecification explanation',
  $stat102_m08_l44_ti8$
Contrast inverse Fisher information with sandwich covariance when the likelihood is misspecified.
$stat102_m08_l44_ti8$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'teaching_strategy',
  'M08 · L44 · Regularity awareness',
  $stat102_m08_l44_ti9$
Use boundary and non-identification examples to show precisely where the proof fails.
$stat102_m08_l44_ti9$,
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
  and m.module_key='M08'
  and l.lesson_number=44
limit 1
),
  'mastery_criterion',
  'M08 · L44 · Mastery criterion',
  $stat102_m08_l44_ti10$
Learner reconstructs the MLE asymptotic-normality proof and identifies the assumptions supporting each step.
$stat102_m08_l44_ti10$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'teaching_strategy',
  'M08 · L45 · Teaching progression',
  $stat102_m08_l45_ti1$
Begin with regular Wilks geometry, then deliberately break one regularity condition at a time.
$stat102_m08_l45_ti1$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'explanation_variant',
  'M08 · L45 · Alternative explanation',
  $stat102_m08_l45_ti2$
Interpret the chi-square limit as the squared Gaussian distance from the unrestricted estimate to the null tangent space.
$stat102_m08_l45_ti2$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'misconception',
  'M08 · L45 · Misconception diagnostic',
  $stat102_m08_l45_ti3$
Ask whether q restrictions always imply a chi-square-q likelihood-ratio statistic.
$stat102_m08_l45_ti3$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'diagnostic_question',
  'M08 · L45 · Mathematical diagnostic',
  $stat102_m08_l45_ti4$
Derive the regular quadratic-form argument leading to Wilks' chi-square limit.
$stat102_m08_l45_ti4$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'intervention_strategy',
  'M08 · L45 · Intervention strategy',
  $stat102_m08_l45_ti5$
Require learners to perform an interiority-identification-information check before choosing a reference distribution.
$stat102_m08_l45_ti5$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'socratic_sequence',
  'M08 · L45 · Socratic sequence',
  $stat102_m08_l45_ti6$
What changes geometrically when the null sits on the edge rather than inside the parameter space?
$stat102_m08_l45_ti6$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'diagnostic_question',
  'M08 · L45 · Irregularity diagnostic',
  $stat102_m08_l45_ti7$
Explain why a mixture-component parameter is unidentified when its mixing weight is zero.
$stat102_m08_l45_ti7$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'explanation_variant',
  'M08 · L45 · Local-power explanation',
  $stat102_m08_l45_ti8$
Use noncentral chi-square limits to connect local alternatives, information and power.
$stat102_m08_l45_ti8$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'teaching_strategy',
  'M08 · L45 · Simulation bridge',
  $stat102_m08_l45_ti9$
Use parametric bootstrap calibration when analytic regularity is doubtful.
$stat102_m08_l45_ti9$,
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
  and m.module_key='M08'
  and l.lesson_number=45
limit 1
),
  'mastery_criterion',
  'M08 · L45 · Mastery criterion',
  $stat102_m08_l45_ti10$
Learner distinguishes regular Wilks inference from boundary, singular and unidentified cases and selects an appropriate remedy.
$stat102_m08_l45_ti10$,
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
  v_bad_rigor integer;
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id=s.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08';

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
      and m.module_key='M08'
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
      and m.module_key='M08'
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
    and m.module_key='M08'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and ti.lifecycle_status <> 'draft';

  select count(*)
  into v_bad_rigor
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M08'
    and ti.rigor_level <> 5;

  if v_sections <> 100 then
    raise exception
      'M08 expected 100 sections, found %',
      v_sections;
  end if;

  if v_ti <> 50 then
    raise exception
      'M08 expected 50 TI records, found %',
      v_ti;
  end if;

  if v_min_sections <> 20
     or v_max_sections <> 20
  then
    raise exception
      'M08 expected 20 sections per lesson. min=%, max=%',
      v_min_sections,
      v_max_sections;
  end if;

  if v_min_ti <> 10
     or v_max_ti <> 10
  then
    raise exception
      'M08 expected 10 TI per lesson. min=%, max=%',
      v_min_ti,
      v_max_ti;
  end if;

  if v_bad_sections <> 0
     or v_bad_ti <> 0
  then
    raise exception
      'M08 expected all content draft. bad sections=%, bad TI=%',
      v_bad_sections,
      v_bad_ti;
  end if;

  if v_bad_rigor <> 0 then
    raise exception
      'M08 expected rigor level 5 for all TI. bad rigor=%',
      v_bad_rigor;
  end if;

end;
$verify$;

commit;
