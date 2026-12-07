
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M07 · Optimal & Likelihood-Based Tests
-- Scholarly Teaching Pack v1
--
-- L36-L40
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
    and m.module_key='M07'
    and l.lesson_number between 36 and 40
    and l.lifecycle_status='draft';

  if v_lessons <> 5 then
    raise exception
      'STAT-UG-102 M07 expected 5 draft lessons, found %',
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
    and m.module_key='M07';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'STAT-UG-102 M07 requires empty shells. sections=%, TI=%',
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s01-orientation',
  'orientation',
  'Optimal testing begins with the simple-versus-simple problem',
  $stat102_m07_l36_s1$
The Neyman–Pearson lemma solves one of the fundamental optimisation problems in statistical inference.

Suppose

$$
H_0:\theta=\theta_0
$$

is tested against

$$
H_1:\theta=\theta_1.
$$

Among all tests whose Type I error is at most $\alpha$, the lemma identifies a test having the greatest possible power at $\theta_1$.

The solution is obtained by ordering sample outcomes through a likelihood ratio.
$stat102_m07_l36_s1$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s02-simple',
  'theory',
  'The simple-versus-simple testing problem',
  $stat102_m07_l36_s2$
Let the data have density or probability mass

$$
f(x;\theta).
$$

Under

$$
H_0:\theta=\theta_0
$$

and

$$
H_1:\theta=\theta_1,
$$

both hypotheses specify a single distribution.

A test function

$$
\phi(x)\in[0,1]
$$

must satisfy

$$
E_{\theta_0}[\phi(X)]\le\alpha.
$$

Its power is

$$
E_{\theta_1}[\phi(X)].
$$

The goal is to maximise this power subject to the Type I error constraint.
$stat102_m07_l36_s2$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s03-lr',
  'theory',
  'Likelihood-ratio ordering',
  $stat102_m07_l36_s3$
Compare the likelihoods

$$
f(x;\theta_1)
$$

and

$$
f(x;\theta_0).
$$

The ratio

$$
\frac{
f(x;\theta_1)
}{
f(x;\theta_0)
}
$$

measures how much more strongly the observation $x$ supports the alternative than the null.

Large likelihood ratios therefore represent outcomes most favourable to $H_1$ relative to $H_0$.
$stat102_m07_l36_s3$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s04-statement',
  'theory',
  'Neyman–Pearson lemma',
  $stat102_m07_l36_s4$
For testing

$$
H_0:\theta=\theta_0
$$

against

$$
H_1:\theta=\theta_1,
$$

consider a test of the form

$$
\phi^*(x)
=
\begin{cases}
1,
&
f(x;\theta_1)>k f(x;\theta_0),
\\
\gamma,
&
f(x;\theta_1)=k f(x;\theta_0),
\\
0,
&
f(x;\theta_1)<k f(x;\theta_0),
\end{cases}
$$

where $k\ge0$ and $0\le\gamma\le1$ are chosen so that

$$
E_{\theta_0}[\phi^*(X)]=\alpha.
$$

Then $\phi^*$ is most powerful among all level-$\alpha$ tests.
$stat102_m07_l36_s4$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s05-proof-setup',
  'proof',
  'Proof setup: compare an arbitrary competitor',
  $stat102_m07_l36_s5$
Let $\phi$ be any competing test satisfying

$$
E_{\theta_0}[\phi(X)]
\le
E_{\theta_0}[\phi^*(X)].
$$

We want to prove

$$
E_{\theta_1}[\phi(X)]
\le
E_{\theta_1}[\phi^*(X)].
$$

Consider

$$
[
\phi^*(x)-\phi(x)
]
[
f(x;\theta_1)-k f(x;\theta_0)
].
$$

The Neyman–Pearson rejection rule ensures this product is nonnegative pointwise.
$stat102_m07_l36_s5$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s06-pointwise',
  'proof',
  'The central pointwise inequality',
  $stat102_m07_l36_s6$
If

$$
f(x;\theta_1)>k f(x;\theta_0),
$$

then

$$
\phi^*(x)=1
$$

and therefore

$$
\phi^*(x)-\phi(x)\ge0.
$$

If

$$
f(x;\theta_1)<k f(x;\theta_0),
$$

then

$$
\phi^*(x)=0
$$

and

$$
\phi^*(x)-\phi(x)\le0.
$$

Thus in both cases,

$$
[
\phi^*-\phi
]
[
f_1-kf_0
]
\ge0.
$$
$stat102_m07_l36_s6$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s07-integrate',
  'proof',
  'Integrating the inequality proves optimality',
  $stat102_m07_l36_s7$
Integrate the pointwise inequality:

$$
\int
(\phi^*-\phi)
(f_1-kf_0)
\,d\mu
\ge0.
$$

Hence

$$
E_{\theta_1}[\phi^*]
-
E_{\theta_1}[\phi]
\ge
k
\left\{
E_{\theta_0}[\phi^*]
-
E_{\theta_0}[\phi]
\right\}.
$$

The right-hand side is nonnegative because $\phi$ has no larger Type I error.

Therefore

$$
E_{\theta_1}[\phi^*]
\ge
E_{\theta_1}[\phi].
$$

This establishes most-powerful optimality.
$stat102_m07_l36_s7$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s08-randomisation',
  'theory',
  'Why randomisation may be required',
  $stat102_m07_l36_s8$
For continuous likelihood-ratio statistics, the threshold can often be chosen so that the null rejection probability equals exactly $\alpha$.

For discrete models, however, attainable probabilities occur in jumps.

If

$$
P_{\theta_0}(
\Lambda>k
)
<
\alpha
<
P_{\theta_0}(
\Lambda\ge k
),
$$

randomisation on the boundary

$$
\Lambda=k
$$

can fill the gap exactly.
$stat102_m07_l36_s8$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s09-normal',
  'worked_example',
  'Normal mean: the likelihood ratio becomes a threshold on the sample mean',
  $stat102_m07_l36_s9$
Suppose

$$
X_i\overset{iid}{\sim}
N(\mu,\sigma^2),
$$

with known $\sigma^2$, and test

$$
H_0:\mu=\mu_0
$$

against

$$
H_1:\mu=\mu_1,
\qquad
\mu_1>\mu_0.
$$

The log likelihood ratio is

$$
\log
\frac{
L(\mu_1)
}{
L(\mu_0)
}
=
\frac{
(\mu_1-\mu_0)
}{\sigma^2}
\sum X_i
-
\frac{
n(\mu_1^2-\mu_0^2)
}{
2\sigma^2
}.
$$

Thus the ratio increases with $\sum X_i$.

The most-powerful test rejects for sufficiently large $\bar X$.
$stat102_m07_l36_s9$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s10-binomial',
  'worked_example',
  'Binomial simple-versus-simple test',
  $stat102_m07_l36_s10$
For

$$
X\sim\operatorname{Binomial}(n,p),
$$

test

$$
H_0:p=p_0
$$

against

$$
H_1:p=p_1,
\qquad p_1>p_0.
$$

The likelihood ratio is proportional to

$$
\left[
\frac{
p_1(1-p_0)
}{
p_0(1-p_1)
}
\right]^X.
$$

Because the bracketed factor exceeds one, the ratio increases with $X$.

Therefore the most-powerful test rejects for large success counts.
$stat102_m07_l36_s10$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s11-poisson',
  'worked_example',
  'Poisson likelihood-ratio ordering',
  $stat102_m07_l36_s11$
Suppose

$$
X\sim\operatorname{Poisson}(\lambda)
$$

and test

$$
H_0:\lambda=\lambda_0
$$

against

$$
H_1:\lambda=\lambda_1,
\qquad
\lambda_1>\lambda_0.
$$

Then

$$
\frac{
f_{\lambda_1}(x)
}{
f_{\lambda_0}(x)
}
=
e^{-(\lambda_1-\lambda_0)}
\left(
\frac{\lambda_1}{\lambda_0}
\right)^x.
$$

The ratio increases with $x$, so large counts form the optimal rejection region.
$stat102_m07_l36_s11$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s12-uniqueness',
  'theory',
  'Uniqueness of a most-powerful test',
  $stat102_m07_l36_s12$
When

$$
P_{\theta_0}
\left(
f(X;\theta_1)
=
k f(X;\theta_0)
\right)
=
0,
$$

the Neyman–Pearson test is unique almost surely among tests achieving the same size and power.

When positive probability lies on the likelihood-ratio boundary, different boundary randomisation schemes may produce equivalent optimal tests.
$stat102_m07_l36_s12$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s13-calibration',
  'theory',
  'The threshold is determined under the null',
  $stat102_m07_l36_s13$
Likelihood-ratio ordering identifies which observations should enter the rejection region first.

The significance level determines how much null probability may be included.

Thus the construction separates into two tasks:

1. rank observations by

$$
f_1(x)/f_0(x);
$$

2. choose the threshold so that

$$
E_{\theta_0}[\phi(X)]
=
\alpha.
$$

The alternative determines ordering; the null determines calibration.
$stat102_m07_l36_s13$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s14-geometry',
  'theory',
  'Likelihood-ratio geometry',
  $stat102_m07_l36_s14$
The Neyman–Pearson rejection region contains sample outcomes for which the alternative density is large relative to the null density.

Thus optimal testing is not based simply on where $f_1$ is large.

It is based on relative density:

$$
\frac{f_1}{f_0}.
$$

An outcome common under both hypotheses may be weak evidence even if its alternative density is numerically high.
$stat102_m07_l36_s14$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s15-loss',
  'theory',
  'Connection with constrained decision theory',
  $stat102_m07_l36_s15$
The Neyman–Pearson problem can be viewed as constrained optimisation.

Maximise

$$
E_{\theta_1}[\phi]
$$

subject to

$$
E_{\theta_0}[\phi]\le\alpha.
$$

Introducing a multiplier $k$ leads naturally to the pointwise comparison

$$
f_1-kf_0.
$$

This resembles a Lagrange-multiplier argument and explains why likelihood ratios emerge from the optimisation problem.
$stat102_m07_l36_s15$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s16-limitation',
  'theory',
  'The lemma directly solves only simple-versus-simple testing',
  $stat102_m07_l36_s16$
The classical lemma compares one null distribution with one alternative distribution.

It does not by itself solve

$$
H_0:\theta\in\Theta_0
$$

versus

$$
H_1:\theta\in\Theta_1
$$

when either set contains many parameter values.

Extensions require additional structure such as:

- monotone likelihood ratios;
- exponential-family ordering;
- invariance;
- unbiasedness;
- generalised likelihood ratios.
$stat102_m07_l36_s16$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s17-support',
  'theory',
  'Support differences can create perfect discrimination',
  $stat102_m07_l36_s17$
If there exists a region $A$ such that

$$
P_{\theta_0}(X\in A)=0
$$

but

$$
P_{\theta_1}(X\in A)>0,
$$

then observing $X\in A$ provides evidence unavailable under the null.

Such outcomes can be included in the rejection region without consuming any Type I error probability.

Support structure therefore matters directly in optimal testing.
$stat102_m07_l36_s17$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s18-computation',
  'application',
  'Computing an NP test numerically',
  $stat102_m07_l36_s18$
For a discrete model:

1. enumerate possible outcomes;
2. calculate

$$
f_1(x)/f_0(x);
$$

3. sort outcomes from largest ratio to smallest;
4. accumulate null probabilities;
5. stop when the level budget is reached;
6. randomise at the boundary if necessary;
7. calculate resulting power under $H_1$.

This provides a direct computational verification of the lemma.
$stat102_m07_l36_s18$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s19-misconception',
  'misconception',
  'Neyman–Pearson misconceptions',
  $stat102_m07_l36_s19$
Common errors include:

- treating the lemma as a general solution for all composite hypotheses;
- ranking observations only by the alternative likelihood;
- calibrating the rejection threshold using the alternative distribution;
- assuming randomisation is never mathematically needed;
- confusing the likelihood ratio $f_1/f_0$ with the GLRT statistic used for composite hypotheses.
$stat102_m07_l36_s19$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'stat-ug-102-l36-s20-mastery',
  'mastery_check',
  'Lesson 36 mastery synthesis',
  $stat102_m07_l36_s20$
A learner has mastered this lesson when they can state and prove the Neyman–Pearson lemma, derive likelihood-ratio rejection regions in Normal, Binomial and Poisson models, calibrate exact level and explain why the result provides most-powerful optimality only for simple-versus-simple testing.
$stat102_m07_l36_s20$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s01-orientation',
  'orientation',
  'Optimality over one alternative is different from optimality over every alternative',
  $stat102_m07_l37_s1$
The Neyman–Pearson lemma gives the most-powerful test against one specified alternative.

In composite problems,

$$
H_1:\theta\in\Theta_1,
$$

a stronger goal is to find a single test that is most powerful at every alternative parameter value.

Such a test is called uniformly most powerful.
$stat102_m07_l37_s1$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s02-mp',
  'theory',
  'Most-powerful tests',
  $stat102_m07_l37_s2$
A level-$\alpha$ test $\phi^*$ is most powerful against a particular alternative value $\theta_1$ if

$$
E_{\theta_1}[\phi^*(X)]
\ge
E_{\theta_1}[\phi(X)]
$$

for every competing level-$\alpha$ test $\phi$.

Most-powerful optimality is therefore tied to one specified alternative distribution.
$stat102_m07_l37_s2$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s03-ump',
  'theory',
  'Uniformly most-powerful tests',
  $stat102_m07_l37_s3$
A level-$\alpha$ test $\phi^*$ is uniformly most powerful for

$$
H_0:\theta\in\Theta_0
$$

against

$$
H_1:\theta\in\Theta_1
$$

if

$$
E_\theta[\phi^*(X)]
\ge
E_\theta[\phi(X)]
$$

for every

$$
\theta\in\Theta_1
$$

and every level-$\alpha$ competitor $\phi$.

The same test must dominate simultaneously across the entire alternative.
$stat102_m07_l37_s3$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s04-np-extension',
  'theory',
  'When NP rejection regions agree across alternatives',
  $stat102_m07_l37_s4$
Suppose for every

$$
\theta_1>\theta_0
$$

the Neyman–Pearson likelihood ratio is an increasing function of the same statistic $T(X)$.

Then every simple alternative produces a rejection rule of the form

$$
T>c.
$$

If the same threshold $c$ controls the null at level $\alpha$, the resulting test can be most powerful against every such alternative simultaneously.
$stat102_m07_l37_s4$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s05-mlr',
  'theory',
  'Monotone likelihood ratio',
  $stat102_m07_l37_s5$
A family

$$
\{f_\theta(x):\theta\in\Theta\}
$$

has monotone likelihood ratio in statistic $T(X)$ if for

$$
\theta_2>\theta_1,
$$

the ratio

$$
\frac{
f_{\theta_2}(x)
}{
f_{\theta_1}(x)
}
$$

is a nondecreasing function of $T(x)$.

This structure creates a common evidence ordering across parameter values.
$stat102_m07_l37_s5$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s06-karlin-rubin',
  'theory',
  'Karlin–Rubin theorem',
  $stat102_m07_l37_s6$
Suppose a one-parameter family has monotone likelihood ratio in $T$.

Then for testing

$$
H_0:\theta\le\theta_0
$$

against

$$
H_1:\theta>\theta_0,
$$

a level-$\alpha$ test that rejects for sufficiently large $T$ is uniformly most powerful under the usual regularity and calibration conditions.

This theorem extends Neyman–Pearson optimality from one alternative to an ordered composite alternative.
$stat102_m07_l37_s6$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s07-proof-idea',
  'proof',
  'Why monotone likelihood ratio produces UMP structure',
  $stat102_m07_l37_s7$
Fix any alternative

$$
\theta_1>\theta_0.
$$

By monotone likelihood ratio,

$$
\frac{
f_{\theta_1}(x)
}{
f_{\theta_0}(x)
}
$$

increases with $T(x)$.

Therefore the Neyman–Pearson most-powerful test against this $\theta_1$ rejects for large $T$.

Crucially, the ordering does not depend on which $\theta_1>\theta_0$ was selected.

The same upper-tail test is therefore most powerful for every alternative in the ordered region.
$stat102_m07_l37_s7$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s08-normal',
  'worked_example',
  'Normal mean UMP one-sided test',
  $stat102_m07_l37_s8$
Suppose

$$
X_i\overset{iid}{\sim}
N(\mu,\sigma^2),
$$

with known $\sigma$.

The family has monotone likelihood ratio in

$$
T=\sum X_i.
$$

Therefore the level-$\alpha$ test of

$$
H_0:\mu\le\mu_0
$$

against

$$
H_1:\mu>\mu_0
$$

that rejects when

$$
\bar X>
\mu_0+
z_{1-\alpha}
\frac{\sigma}{\sqrt n}
$$

is UMP.
$stat102_m07_l37_s8$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s09-binomial',
  'worked_example',
  'Binomial UMP test',
  $stat102_m07_l37_s9$
For

$$
X\sim\operatorname{Binomial}(n,p),
$$

the family has monotone likelihood ratio in $X$.

Thus for

$$
H_0:p\le p_0
$$

against

$$
H_1:p>p_0,
$$

a level-$\alpha$ upper-tail test

$$
X\ge c
$$

with possible boundary randomisation is UMP.
$stat102_m07_l37_s9$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s10-poisson',
  'worked_example',
  'Poisson UMP test',
  $stat102_m07_l37_s10$
For

$$
X\sim\operatorname{Poisson}(\lambda),
$$

the likelihood ratio for

$$
\lambda_2>\lambda_1
$$

is proportional to

$$
\left(
\frac{\lambda_2}{\lambda_1}
\right)^X.
$$

This is increasing in $X$.

Therefore the family has monotone likelihood ratio in $X$, yielding UMP upper-tail tests for

$$
H_0:\lambda\le\lambda_0
$$

versus

$$
H_1:\lambda>\lambda_0.
$$
$stat102_m07_l37_s10$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s11-exponential-family',
  'theory',
  'One-parameter exponential families naturally produce MLR',
  $stat102_m07_l37_s11$
Consider a canonical exponential family

$$
f_\eta(x)
=
h(x)
\exp\{
\eta T(x)-A(\eta)
\}.
$$

For

$$
\eta_2>\eta_1,
$$

$$
\frac{
f_{\eta_2}(x)
}{
f_{\eta_1}(x)
}
=
\exp\{
(\eta_2-\eta_1)T(x)
-
[A(\eta_2)-A(\eta_1)]
\}.
$$

The ratio is increasing in $T$.

Thus one-parameter exponential families provide a major source of UMP one-sided tests.
$stat102_m07_l37_s11$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s12-two-sided',
  'theory',
  'UMP tests often fail to exist for two-sided alternatives',
  $stat102_m07_l37_s12$
Suppose

$$
H_0:\theta=\theta_0
$$

against

$$
H_1:\theta\ne\theta_0.
$$

Alternatives below $\theta_0$ favour small values of an ordered statistic.

Alternatives above $\theta_0$ favour large values.

A test optimised for one direction typically sacrifices power in the other.

Therefore a single test that is most powerful for every two-sided alternative often does not exist.
$stat102_m07_l37_s12$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s13-conflict',
  'theory',
  'Conflicting alternatives explain non-existence',
  $stat102_m07_l37_s13$
For

$$
\theta_1<\theta_0,
$$

the Neyman–Pearson test may reject in the lower tail.

For

$$
\theta_2>\theta_0,
$$

the most-powerful test may reject in the upper tail.

These two rejection regions cannot both consume the full Type I error budget.

Hence the optimisation demands conflict, preventing a globally UMP two-sided test.
$stat102_m07_l37_s13$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s14-unbiased',
  'theory',
  'Unbiasedness as an additional restriction',
  $stat102_m07_l37_s14$
When unrestricted UMP tests do not exist, one may restrict attention to unbiased tests.

A level-$\alpha$ test is unbiased if

$$
\pi(\theta)
\ge\alpha
$$

for all alternatives.

Within this smaller class, uniformly most-powerful unbiased tests may exist.

This leads to UMPU theory.
$stat102_m07_l37_s14$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s15-umpu',
  'theory',
  'Uniformly most-powerful unbiased tests',
  $stat102_m07_l37_s15$
A test is UMPU if it:

1. is level $\alpha$;
2. is unbiased;
3. has power at least as large as every other level-$\alpha$ unbiased test at each alternative.

Classical two-sided tests in exponential families can often be justified through UMPU rather than unrestricted UMP optimality.
$stat102_m07_l37_s15$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s16-nuisance',
  'theory',
  'Nuisance parameters make uniform optimality harder',
  $stat102_m07_l37_s16$
Suppose

$$
\theta=(\psi,\lambda)
$$

and inference concerns $\psi$.

The test must control Type I error over all nuisance values $\lambda$ allowed under the null.

A rejection region optimal for one nuisance configuration may not remain optimal for another.

Conditional testing, invariance and likelihood methods become important in such problems.
$stat102_m07_l37_s16$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s17-power-order',
  'theory',
  'Comparing candidate tests through complete power functions',
  $stat102_m07_l37_s17$
To assess optimality, compare

$$
\pi_1(\theta)
$$

and

$$
\pi_2(\theta)
$$

over the full alternative space.

If

$$
\pi_1(\theta)\ge\pi_2(\theta)
$$

for every alternative, with strict inequality somewhere, test 1 dominates test 2.

Crossing power curves show that neither procedure uniformly dominates the other.
$stat102_m07_l37_s17$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s18-workflow',
  'application',
  'Searching for a UMP test',
  $stat102_m07_l37_s18$
A useful workflow is:

1. identify whether the alternative is one-sided or two-sided;
2. inspect likelihood ratios for ordered parameter values;
3. search for a statistic with monotone likelihood ratio;
4. apply Neyman–Pearson pointwise;
5. determine whether the same rejection region works for all alternatives;
6. verify level across the composite null;
7. if UMP fails, consider unbiasedness, invariance or likelihood methods.
$stat102_m07_l37_s18$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s19-misconception',
  'misconception',
  'MP and UMP misconceptions',
  $stat102_m07_l37_s19$
Common errors include:

- calling a test UMP because it is powerful at one chosen alternative;
- assuming the Neyman–Pearson lemma automatically gives UMP tests;
- ignoring the direction of the alternative;
- claiming a two-sided test is UMP without proof;
- confusing UMP with UMPU;
- comparing tests only at one alternative value.
$stat102_m07_l37_s19$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'stat-ug-102-l37-s20-mastery',
  'mastery_check',
  'Lesson 37 mastery synthesis',
  $stat102_m07_l37_s20$
A learner has mastered this lesson when they can define MP and UMP optimality, identify monotone likelihood ratio structure, derive UMP one-sided tests using Karlin–Rubin reasoning, explain why unrestricted UMP two-sided tests often fail to exist and motivate UMPU alternatives.
$stat102_m07_l37_s20$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s01-orientation',
  'orientation',
  'The GLRT compares the best null model with the best overall model',
  $stat102_m07_l38_s1$
When hypotheses are composite, the simple likelihood ratio

$$
\frac{
L(\theta_1)
}{
L(\theta_0)
}
$$

is no longer available.

The generalised likelihood-ratio test compares:

- the largest likelihood achievable under the null;
- the largest likelihood achievable anywhere in the parameter space.

This extends likelihood comparison to composite hypotheses.
$stat102_m07_l38_s1$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s02-definition',
  'theory',
  'Generalised likelihood-ratio statistic',
  $stat102_m07_l38_s2$
Let

$$
\Theta_0\subseteq\Theta.
$$

Define

$$
\Lambda(x)
=
\frac{
\sup_{\theta\in\Theta_0}L(\theta;x)
}{
\sup_{\theta\in\Theta}L(\theta;x)
}.
$$

Because the null parameter space is contained in the full parameter space,

$$
0\le\Lambda(x)\le1.
$$

Small values indicate that enforcing the null substantially reduces the best achievable likelihood.
$stat102_m07_l38_s2$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s03-minuslog',
  'theory',
  'The deviance-scale statistic',
  $stat102_m07_l38_s3$
Likelihood ratios are usually transformed to

$$
W
=
-2\log\Lambda.
$$

Equivalently,

$$
W
=
2
\left[
\ell(\widehat\theta)
-
\ell(\widetilde\theta)
\right],
$$

where:

- $\widehat\theta$ is the unrestricted MLE;
- $\widetilde\theta$ is the MLE under $H_0$.

Large values of $W$ provide evidence against the null.
$stat102_m07_l38_s3$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s04-simple',
  'theory',
  'Relation to the Neyman–Pearson likelihood ratio',
  $stat102_m07_l38_s4$
When both hypotheses are simple,

$$
\Theta_0=\{\theta_0\},
\qquad
\Theta_1=\{\theta_1\},
$$

the GLR framework reduces to comparison of fixed likelihoods.

But the usual GLRT for a composite full space places the unrestricted maximiser in the denominator rather than one specified alternative.

Therefore the GLRT and Neyman–Pearson constructions solve different optimisation problems.
$stat102_m07_l38_s4$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s05-constrained',
  'theory',
  'Constrained and unrestricted maximum likelihood',
  $stat102_m07_l38_s5$
The unrestricted MLE is

$$
\widehat\theta
=
\arg\max_{\theta\in\Theta}
\ell(\theta).
$$

Under the null,

$$
\widetilde\theta
=
\arg\max_{\theta\in\Theta_0}
\ell(\theta).
$$

The GLRT measures the log-likelihood loss caused by imposing the null constraints.

If the null fits nearly as well as the unrestricted model, $W$ is small.
$stat102_m07_l38_s5$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s06-normal-known',
  'worked_example',
  'Normal mean GLRT with known variance',
  $stat102_m07_l38_s6$
Suppose

$$
X_i\sim N(\mu,\sigma^2),
$$

with known $\sigma^2$, and test

$$
H_0:\mu=\mu_0.
$$

The unrestricted MLE is

$$
\widehat\mu=\bar X.
$$

The constrained MLE is

$$
\widetilde\mu=\mu_0.
$$

The GLR statistic simplifies to

$$
W
=
\frac{
n(\bar X-\mu_0)^2
}{
\sigma^2
}
=
Z^2.
$$

Thus the GLRT reproduces the familiar two-sided z test.
$stat102_m07_l38_s6$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s07-normal-unknown',
  'worked_example',
  'Normal mean GLRT with unknown variance',
  $stat102_m07_l38_s7$
For

$$
X_i\sim N(\mu,\sigma^2),
$$

testing

$$
H_0:\mu=\mu_0
$$

requires maximising over $\sigma^2$ under both the null and unrestricted model.

The resulting likelihood ratio is a monotone function of

$$
T^2
=
\frac{
(\bar X-\mu_0)^2
}{
S^2/n
}.
$$

Hence the exact normal-theory GLRT is equivalent to the usual two-sided one-sample $t$ test.
$stat102_m07_l38_s7$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s08-variance',
  'worked_example',
  'GLRT for a normal variance',
  $stat102_m07_l38_s8$
Suppose

$$
X_i\sim N(\mu,\sigma^2)
$$

with $\mu$ known and test

$$
H_0:\sigma^2=\sigma_0^2.
$$

The unrestricted variance MLE is based on the observed squared residual average.

The likelihood ratio compares the null variance with this unrestricted optimum.

The resulting statistic is a function of

$$
\frac{
\sum (X_i-\mu)^2
}{
\sigma_0^2
}.
$$

Exact calibration can be based on the chi-square distribution.
$stat102_m07_l38_s8$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s09-binomial',
  'worked_example',
  'Binomial GLRT',
  $stat102_m07_l38_s9$
For

$$
X\sim\operatorname{Binomial}(n,p),
$$

test

$$
H_0:p=p_0.
$$

The unrestricted MLE is

$$
\widehat p=X/n.
$$

Therefore

$$
W
=
2
\left[
X\log\frac{\widehat p}{p_0}
+
(n-X)
\log
\frac{1-\widehat p}{1-p_0}
\right],
$$

with the usual limiting conventions at $X=0$ or $X=n$.

This is the binomial deviance for the null model.
$stat102_m07_l38_s9$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s10-multiparameter',
  'theory',
  'GLRTs for multiple restrictions',
  $stat102_m07_l38_s10$
Suppose

$$
\theta\in\mathbb R^p
$$

and the null imposes $q$ independent restrictions.

Then

$$
\Theta_0
$$

has approximately dimension

$$
p-q.
$$

The GLRT compares the unrestricted optimum in $p$ dimensions with the best fit satisfying those $q$ restrictions.
$stat102_m07_l38_s10$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s11-wilks',
  'theory',
  'Wilks theorem',
  $stat102_m07_l38_s11$
Under regularity and when the null parameter lies in the interior,

$$
W
=
-2\log\Lambda
\xrightarrow{d}
\chi^2_q,
$$

where $q$ is the number of independent restrictions.

This result is remarkable because the limiting null distribution often does not depend on unknown nuisance parameters.
$stat102_m07_l38_s11$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s12-df',
  'theory',
  'Degrees of freedom as dimension loss',
  $stat102_m07_l38_s12$
Under regular nested models,

$$
q
=
\dim(\Theta)
-
\dim(\Theta_0).
$$

This dimension difference determines the asymptotic chi-square degrees of freedom.

For example, testing two independent restrictions typically produces

$$
W
\Rightarrow\chi^2_2.
$$

The dimension calculation must reflect identifiable independent constraints.
$stat102_m07_l38_s12$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s13-regularity',
  'theory',
  'Regularity behind Wilks theory',
  $stat102_m07_l38_s13$
Typical conditions include:

- identifiability;
- smooth differentiability;
- nonsingular Fisher information;
- true parameter in the interior;
- regular local parameter geometry;
- sufficiently well-behaved likelihood maximisation.

When these assumptions fail, the chi-square reference law may be wrong.
$stat102_m07_l38_s13$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s14-boundary',
  'theory',
  'Boundary null hypotheses can invalidate standard chi-square calibration',
  $stat102_m07_l38_s14$
Suppose a variance component satisfies

$$
\tau^2\ge0
$$

and the null is

$$
H_0:\tau^2=0.
$$

The null lies on the boundary of the parameter space.

The local likelihood geometry is no longer an unrestricted quadratic form.

The asymptotic distribution of $W$ may then be a mixture rather than an ordinary chi-square distribution.
$stat102_m07_l38_s14$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s15-nuisance',
  'theory',
  'Nuisance parameters are maximised over under both hypotheses',
  $stat102_m07_l38_s15$
Suppose

$$
\theta=(\psi,\lambda),
$$

where $\psi$ is the target and $\lambda$ is nuisance.

The unrestricted likelihood uses

$$
(\widehat\psi,\widehat\lambda).
$$

Under

$$
H_0:\psi=\psi_0,
$$

the nuisance parameter is re-estimated:

$$
\widetilde\lambda(\psi_0)
=
\arg\max_\lambda
\ell(\psi_0,\lambda).
$$

Fixing nuisance parameters at their unrestricted estimates generally does not produce the true likelihood-ratio test.
$stat102_m07_l38_s15$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s16-profile',
  'theory',
  'The GLRT is naturally expressed through profile likelihood',
  $stat102_m07_l38_s16$
Define the profile log-likelihood

$$
\ell_p(\psi)
=
\sup_\lambda
\ell(\psi,\lambda).
$$

Then for

$$
H_0:\psi=\psi_0,
$$

$$
W(\psi_0)
=
2
\left[
\ell_p(\widehat\psi)
-
\ell_p(\psi_0)
\right].
$$

This expresses the GLRT entirely in terms of the target parameter after optimising nuisance parameters away.
$stat102_m07_l38_s16$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s17-invariance',
  'theory',
  'Likelihood-ratio statistics are invariant to one-to-one reparameterisation',
  $stat102_m07_l38_s17$
Suppose

$$
\eta=g(\theta)
$$

is one-to-one.

The likelihood maximum represents the same fitted distribution regardless of whether it is indexed by $\theta$ or $\eta$.

Therefore the ratio of constrained to unconstrained maximum likelihoods is unchanged.

This invariance is an important advantage over some Wald constructions.
$stat102_m07_l38_s17$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s18-numerical',
  'application',
  'Numerical GLRT workflow',
  $stat102_m07_l38_s18$
For a model without closed-form MLEs:

1. maximise the full log-likelihood;
2. maximise again under the null constraints;
3. verify both optimisations converged;
4. calculate

$$
W=2(\ell_{\text{full}}-\ell_{\text{null}});
$$

5. choose an exact, asymptotic or simulated reference law;
6. inspect boundary and identifiability issues.
$stat102_m07_l38_s18$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s19-misconception',
  'misconception',
  'GLRT misconceptions',
  $stat102_m07_l38_s19$
Common errors include:

- placing the unrestricted likelihood in the numerator;
- forgetting to re-optimise nuisance parameters under the null;
- using Wilks' chi-square result automatically at boundaries;
- assuming the GLRT is always UMP;
- confusing the simple Neyman–Pearson likelihood ratio with the generalised likelihood ratio.
$stat102_m07_l38_s19$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'stat-ug-102-l38-s20-mastery',
  'mastery_check',
  'Lesson 38 mastery synthesis',
  $stat102_m07_l38_s20$
A learner has mastered this lesson when they can construct GLRTs from constrained and unrestricted likelihoods, derive the statistic in standard models, apply Wilks theory with correct degrees of freedom, profile nuisance parameters and recognise boundary or regularity failures.
$stat102_m07_l38_s20$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s01-orientation',
  'orientation',
  'Three classical tests arise from the same local likelihood geometry',
  $stat102_m07_l39_s1$
In regular parametric models, three major large-sample procedures are:

- Wald tests;
- score tests;
- likelihood-ratio tests.

They use different aspects of the likelihood but are asymptotically equivalent under standard regularity conditions.

In finite samples, however, they can behave quite differently.
$stat102_m07_l39_s1$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s02-overview',
  'theory',
  'The three testing philosophies',
  $stat102_m07_l39_s2$
For

$$
H_0:\theta=\theta_0,
$$

the methods ask different questions.

Wald:

> How far is the unrestricted estimate from $\theta_0$?

Score:

> How steep is the likelihood at $\theta_0$?

Likelihood ratio:

> How much likelihood is lost by enforcing $\theta_0$?

All three are based on the local curvature described by Fisher information.
$stat102_m07_l39_s2$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s03-wald',
  'theory',
  'Wald statistic',
  $stat102_m07_l39_s3$
If

$$
\widehat\theta
\approx
N\left(
\theta,
I_n(\theta)^{-1}
\right),
$$

then under the null,

$$
W_{\mathrm{Wald}}
=
\frac{
(\widehat\theta-\theta_0)^2
}{
\widehat{\operatorname{Var}}(
\widehat\theta
)
}
$$

is approximately

$$
\chi^2_1.
$$

Equivalently, its signed square root is an asymptotic standard normal statistic.
$stat102_m07_l39_s3$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s04-score',
  'theory',
  'Score statistic',
  $stat102_m07_l39_s4$
Let

$$
U(\theta)
=
\frac{\partial\ell(\theta)}
{\partial\theta}.
$$

Under

$$
H_0:\theta=\theta_0,
$$

the score statistic is

$$
W_{\mathrm{Score}}
=
\frac{
U(\theta_0)^2
}{
I(\theta_0)
}.
$$

It evaluates the likelihood slope at the null and requires estimation only under the null model.
$stat102_m07_l39_s4$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s05-lr',
  'theory',
  'Likelihood-ratio statistic',
  $stat102_m07_l39_s5$
Let

$$
\widehat\theta
$$

be the unrestricted MLE.

The likelihood-ratio statistic is

$$
W_{\mathrm{LR}}
=
2
[
\ell(\widehat\theta)
-
\ell(\theta_0)
].
$$

Under regularity,

$$
W_{\mathrm{LR}}
\xrightarrow{d}
\chi^2_1.
$$
$stat102_m07_l39_s5$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s06-quadratic',
  'derivation',
  'Quadratic likelihood expansion explains their equivalence',
  $stat102_m07_l39_s6$
Expand the log-likelihood around $\theta_0$:

$$
\ell(\theta)
\approx
\ell(\theta_0)
+
U(\theta_0)(\theta-\theta_0)
-
\frac12
I(\theta_0)
(\theta-\theta_0)^2.
$$

The quadratic approximation implies

$$
\widehat\theta-\theta_0
\approx
\frac{
U(\theta_0)
}{
I(\theta_0)
}.
$$

Substituting this relationship into the three statistics makes them asymptotically equal to first order.
$stat102_m07_l39_s6$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s07-equivalence',
  'proof',
  'First-order asymptotic equivalence',
  $stat102_m07_l39_s7$
Under regularity and $H_0$,

$$
\sqrt n(
\widehat\theta-\theta_0
)
=
I_1(\theta_0)^{-1}
\frac{
U_n(\theta_0)
}{
\sqrt n
}
+
o_p(1).
$$

Hence

$$
W_{\mathrm{Wald}}
-
W_{\mathrm{Score}}
=
o_p(1).
$$

A second-order expansion of the log-likelihood gives

$$
W_{\mathrm{LR}}
-
W_{\mathrm{Score}}
=
o_p(1).
$$

Therefore all three converge to the same chi-square law.
$stat102_m07_l39_s7$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s08-normal',
  'worked_example',
  'Normal mean: all three procedures coincide',
  $stat102_m07_l39_s8$
Suppose

$$
X_i\sim N(\mu,\sigma^2)
$$

with known $\sigma$.

For

$$
H_0:\mu=\mu_0,
$$

$$
Z
=
\frac{
\bar X-\mu_0
}{
\sigma/\sqrt n
}.
$$

The Wald statistic is

$$
Z^2.
$$

The score statistic is also

$$
Z^2.
$$

The likelihood-ratio statistic is exactly

$$
Z^2.
$$

Thus the three procedures coincide in this quadratic likelihood model.
$stat102_m07_l39_s8$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s09-binomial',
  'worked_example',
  'Binomial Wald, score and LR tests differ in finite samples',
  $stat102_m07_l39_s9$
For

$$
X\sim\operatorname{Binomial}(n,p),
$$

testing

$$
H_0:p=p_0
$$

produces different finite-sample statistics.

Wald uses standard error evaluated at $\widehat p$.

Score uses variance under $p_0$.

LR compares

$$
\ell(\widehat p)
$$

with

$$
\ell(p_0).
$$

Near $p=0$ or $1$, the numerical differences can be substantial.
$stat102_m07_l39_s9$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s10-vector-wald',
  'theory',
  'Vector Wald tests',
  $stat102_m07_l39_s10$
Suppose

$$
\theta\in\mathbb R^p
$$

and the null is

$$
H_0:R\theta=r,
$$

with $q$ independent restrictions.

The Wald statistic is

$$
W
=
(R\widehat\theta-r)^T
[
R\widehat V R^T
]^{-1}
(R\widehat\theta-r).
$$

Under regularity,

$$
W\Rightarrow\chi^2_q.
$$
$stat102_m07_l39_s10$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s11-vector-score',
  'theory',
  'Vector score test',
  $stat102_m07_l39_s11$
Let

$$
U(\theta)
$$

be the score vector and

$$
I(\theta)
$$

the Fisher information matrix.

For a simple vector null,

$$
H_0:\theta=\theta_0,
$$

the score statistic is

$$
U(\theta_0)^T
I(\theta_0)^{-1}
U(\theta_0).
$$

This compares the null score direction with the scale of its sampling covariance.
$stat102_m07_l39_s11$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s12-lr-invariance',
  'theory',
  'Likelihood-ratio tests are invariant to smooth one-to-one reparameterisation',
  $stat102_m07_l39_s12$
Because the LR statistic compares maximised likelihood values representing fitted distributions, changing from

$$
\theta
$$

to

$$
\eta=g(\theta)
$$

does not alter the likelihood ratio.

Thus the numerical LR statistic is invariant under one-to-one reparameterisation.
$stat102_m07_l39_s12$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s13-wald-noninvariance',
  'theory',
  'Wald tests are not generally parameterisation invariant',
  $stat102_m07_l39_s13$
A Wald statistic measures distance in the chosen parameter coordinates.

Suppose

$$
\eta=g(\theta)
$$

is nonlinear.

Then

$$
\widehat\eta-g(\theta_0)
$$

and its estimated standard error produce a Wald statistic that need not equal the statistic calculated on the $\theta$ scale.

This coordinate dependence can be problematic in nonlinear or boundary settings.
$stat102_m07_l39_s13$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s14-finite',
  'theory',
  'Finite-sample divergence between the three procedures',
  $stat102_m07_l39_s14$
Asymptotic equivalence does not imply numerical equality for realistic sample sizes.

Differences become larger when:

- likelihoods are asymmetric;
- estimates are near boundaries;
- sample sizes are small;
- information varies strongly with the parameter;
- nuisance parameters are difficult to estimate.

Agreement should not be assumed from asymptotic theory alone.
$stat102_m07_l39_s14$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s15-boundary',
  'theory',
  'Boundary parameters can break all standard chi-square approximations',
  $stat102_m07_l39_s15$
Suppose

$$
\theta\ge0
$$

and test

$$
H_0:\theta=0.
$$

The null lies on the boundary.

The MLE may have a truncated or non-normal limiting distribution.

The score may have one-sided geometry.

The LR statistic may converge to a mixture law.

Standard Wald, score and LR chi-square calibrations therefore require revision.
$stat102_m07_l39_s15$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s16-nuisance',
  'theory',
  'Composite nulls require nuisance-adjusted versions',
  $stat102_m07_l39_s16$
Suppose

$$
\theta=(\psi,\lambda)
$$

and test

$$
H_0:\psi=\psi_0.
$$

Then:

- Wald uses the estimated covariance of $\widehat\psi$ after fitting the full model;
- score evaluates the efficient score under the constrained null fit;
- LR compares constrained and unconstrained maxima.

The nuisance-adjusted information structure matters in all three.
$stat102_m07_l39_s16$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s17-local',
  'theory',
  'Local alternatives and asymptotic noncentral chi-square laws',
  $stat102_m07_l39_s17$
Consider alternatives approaching the null at rate

$$
\theta_n
=
\theta_0+
\frac h{\sqrt n}.
$$

Under regularity, Wald, score and LR statistics often converge to noncentral chi-square distributions.

The noncentrality parameter depends on

$$
h^T I(\theta_0) h.
$$

This local asymptotic framework explains why the three procedures have the same first-order asymptotic power.
$stat102_m07_l39_s17$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s18-workflow',
  'application',
  'Choosing among Wald, score and LR tests',
  $stat102_m07_l39_s18$
A practical comparison is:

- Wald: convenient when the unrestricted estimate and covariance are already available;
- Score: useful when fitting the alternative model is expensive or difficult;
- LR: often geometrically stable and parameterisation invariant.

In small samples, simulation or exact methods may be preferable to relying on asymptotic equivalence.
$stat102_m07_l39_s18$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s19-misconception',
  'misconception',
  'Wald–score–LR misconceptions',
  $stat102_m07_l39_s19$
Common errors include:

- assuming the three statistics are exactly equal;
- assuming asymptotic chi-square theory is reliable at boundaries;
- ignoring nuisance adjustment in score tests;
- believing Wald tests are invariant to nonlinear transformations;
- interpreting asymptotic equivalence as identical finite-sample power.
$stat102_m07_l39_s19$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'stat-ug-102-l39-s20-mastery',
  'mastery_check',
  'Lesson 39 mastery synthesis',
  $stat102_m07_l39_s20$
A learner has mastered this lesson when they can derive Wald, score and likelihood-ratio statistics, prove their first-order asymptotic equivalence using local quadratic likelihood theory, explain finite-sample differences and identify parameterisation, nuisance and boundary issues.
$stat102_m07_l39_s20$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s01-orientation',
  'orientation',
  'Most realistic likelihood problems contain parameters that are not the inferential target',
  $stat102_m07_l40_s1$
Suppose

$$
\theta=(\psi,\lambda),
$$

where:

- $\psi$ is the parameter of interest;
- $\lambda$ is a nuisance parameter.

Inference for $\psi$ must account for uncertainty in $\lambda$.

Simply pretending the nuisance parameter is known generally understates uncertainty and changes the testing problem.
$stat102_m07_l40_s1$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s02-partition',
  'theory',
  'Partitioned parameter notation',
  $stat102_m07_l40_s2$
Write

$$
\theta
=
\begin{pmatrix}
\psi\\
\lambda
\end{pmatrix}.
$$

The log-likelihood is

$$
\ell(\psi,\lambda).
$$

The unrestricted MLE satisfies

$$
(\widehat\psi,\widehat\lambda)
=
\arg\max_{\psi,\lambda}
\ell(\psi,\lambda).
$$

Testing or estimating $\psi$ requires incorporating uncertainty about $\lambda$.
$stat102_m07_l40_s2$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s03-profile',
  'theory',
  'Profile likelihood',
  $stat102_m07_l40_s3$
For each fixed candidate $\psi$, define

$$
\widehat\lambda_\psi
=
\arg\max_\lambda
\ell(\psi,\lambda).
$$

The profile log-likelihood is

$$
\ell_p(\psi)
=
\ell(
\psi,
\widehat\lambda_\psi
).
$$

Thus the nuisance parameter is re-optimised at every candidate value of $\psi$.
$stat102_m07_l40_s3$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s04-constrained',
  'theory',
  'Constrained maximum likelihood under the null',
  $stat102_m07_l40_s4$
For testing

$$
H_0:\psi=\psi_0,
$$

the constrained MLE is

$$
\widetilde\theta
=
(
\psi_0,
\widehat\lambda_{\psi_0}
).
$$

The unrestricted MLE is

$$
\widehat\theta
=
(
\widehat\psi,
\widehat\lambda
).
$$

These are generally different nuisance estimates.

The null does not merely fix $\psi$ while leaving $\lambda$ at its unrestricted estimate.
$stat102_m07_l40_s4$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s05-profile-lr',
  'derivation',
  'Profile likelihood-ratio statistic',
  $stat102_m07_l40_s5$
The likelihood-ratio statistic for $\psi_0$ is

$$
W(\psi_0)
=
2
\left[
\ell(
\widehat\psi,
\widehat\lambda
)
-
\ell(
\psi_0,
\widehat\lambda_{\psi_0}
)
\right].
$$

Equivalently,

$$
W(\psi_0)
=
2
[
\ell_p(\widehat\psi)
-
\ell_p(\psi_0)
].
$$

Under regularity and a scalar target,

$$
W(\psi_0)
\Rightarrow\chi^2_1.
$$
$stat102_m07_l40_s5$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s06-profile-score',
  'theory',
  'Profile score',
  $stat102_m07_l40_s6$
Differentiate the profile log-likelihood:

$$
U_p(\psi)
=
\frac{
d\ell_p(\psi)
}{
d\psi
}.
$$

At the profiled nuisance optimum,

$$
\frac{
\partial\ell
}{
\partial\lambda
}
=
0.
$$

Therefore the chain-rule nuisance term disappears, giving

$$
U_p(\psi)
=
\frac{
\partial\ell(
\psi,\widehat\lambda_\psi
)
}{
\partial\psi
}.
$$

This is a useful envelope-theorem result.
$stat102_m07_l40_s6$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s07-information',
  'theory',
  'Partitioned Fisher information',
  $stat102_m07_l40_s7$
Write the information matrix as

$$
I(\theta)
=
\begin{pmatrix}
I_{\psi\psi}
&
I_{\psi\lambda}
\\
I_{\lambda\psi}
&
I_{\lambda\lambda}
\end{pmatrix}.
$$

The off-diagonal blocks describe interaction between target and nuisance score directions.

When these blocks are nonzero, estimating the nuisance parameter affects the precision available for $\psi$.
$stat102_m07_l40_s7$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s08-efficient-info',
  'derivation',
  'Efficient information after nuisance adjustment',
  $stat102_m07_l40_s8$
The information for $\psi$ after accounting for nuisance estimation is

$$
I_{\psi\cdot\lambda}
=
I_{\psi\psi}
-
I_{\psi\lambda}
I_{\lambda\lambda}^{-1}
I_{\lambda\psi}.
$$

This is a Schur complement.

Because the subtracted term is positive semidefinite,

$$
I_{\psi\cdot\lambda}
\le
I_{\psi\psi}
$$

in the scalar case.

Estimating nuisance parameters therefore cannot increase information about $\psi$.
$stat102_m07_l40_s8$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s09-variance',
  'derivation',
  'Why nuisance parameters inflate variance',
  $stat102_m07_l40_s9$
For a partitioned nonsingular information matrix, the $\psi$ block of

$$
I(\theta)^{-1}
$$

is

$$
I_{\psi\cdot\lambda}^{-1}.
$$

Thus the asymptotic covariance of

$$
\widehat\psi
$$

is determined by efficient information rather than simply

$$
I_{\psi\psi}^{-1}.
$$

Ignoring nuisance coupling can therefore underestimate uncertainty.
$stat102_m07_l40_s9$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s10-normal',
  'worked_example',
  'Normal mean with unknown variance',
  $stat102_m07_l40_s10$
Suppose

$$
X_i\sim N(\mu,\sigma^2),
$$

with interest in $\mu$ and nuisance parameter $\sigma^2$.

For each fixed $\mu$,

$$
\widehat{\sigma^2}_\mu
=
\frac1n
\sum
(X_i-\mu)^2.
$$

Substituting this into the likelihood yields the profile likelihood for $\mu$.

The exact one-sample $t$ test provides a stronger finite-sample result, while profile likelihood gives the general likelihood framework.
$stat102_m07_l40_s10$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s11-regression',
  'worked_example',
  'Regression coefficients with nuisance parameters',
  $stat102_m07_l40_s11$
In a regression model, interest may focus on one coefficient

$$
\beta_j,
$$

while all other coefficients and possibly a dispersion parameter are nuisance quantities.

For each candidate $\beta_j$, profile likelihood re-estimates all remaining parameters.

The resulting profile likelihood captures the best model fit compatible with that candidate target value.
$stat102_m07_l40_s11$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s12-orthogonal',
  'theory',
  'Orthogonal parameters',
  $stat102_m07_l40_s12$
Parameters are locally orthogonal when

$$
I_{\psi\lambda}=0.
$$

Then

$$
I_{\psi\cdot\lambda}
=
I_{\psi\psi}.
$$

To first order, estimation of $\lambda$ does not reduce information about $\psi$.

Orthogonal reparameterisation can therefore simplify inference and improve numerical behaviour.
$stat102_m07_l40_s12$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s13-conditioning',
  'theory',
  'Conditioning and profiling solve nuisance problems differently',
  $stat102_m07_l40_s13$
Conditioning attempts to remove nuisance dependence from the sampling distribution.

Profiling instead maximises the likelihood over nuisance values.

Conditional methods can provide exact finite-sample inference in special problems.

Profile likelihood is more broadly applicable but generally relies on asymptotic calibration.
$stat102_m07_l40_s13$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s14-plugin',
  'theory',
  'Why naive plug-in testing is not the same as profiling',
  $stat102_m07_l40_s14$
Suppose the unrestricted nuisance estimate is

$$
\widehat\lambda.
$$

A naive plug-in statistic may evaluate

$$
\ell(\psi_0,\widehat\lambda).
$$

But the correct constrained likelihood uses

$$
\widehat\lambda_{\psi_0},
$$

the nuisance estimate that maximises likelihood subject to the null.

Unless these values coincide, the plug-in construction is not the likelihood-ratio test.
$stat102_m07_l40_s14$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s15-boundary',
  'theory',
  'Nuisance parameters can become unidentified under the null',
  $stat102_m07_l40_s15$
In some models, a nuisance parameter exists only under the alternative.

For example, testing for an additional mixture component can make component-specific parameters unidentified under the null.

Standard Fisher-information and Wilks arguments then fail.

These problems require specialised asymptotic theory, simulation or resampling.
$stat102_m07_l40_s15$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s16-numerical',
  'application',
  'Numerically constructing a profile likelihood',
  $stat102_m07_l40_s16$
A practical profiling algorithm is:

1. fit the unrestricted model;
2. choose a grid of target values $\psi$;
3. for each value, optimise over $\lambda$;
4. store

$$
\ell_p(\psi);
$$

5. calculate

$$
2[
\ell_p(\widehat\psi)-\ell_p(\psi)
];
$$

6. locate confidence-set or test thresholds;
7. refine endpoints numerically.
$stat102_m07_l40_s16$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s17-ci',
  'theory',
  'Profile likelihood confidence intervals',
  $stat102_m07_l40_s17$
For scalar $\psi$, a large-sample

$$
100(1-\alpha)\%
$$

profile likelihood interval is

$$
\left\{
\psi:
2[
\ell_p(\widehat\psi)
-
\ell_p(\psi)
]
\le
\chi^2_{1,1-\alpha}
\right\}.
$$

The interval can be asymmetric and naturally respects many parameter constraints.
$stat102_m07_l40_s17$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s18-report',
  'application',
  'Reporting nuisance-adjusted likelihood inference',
  $stat102_m07_l40_s18$
A defensible report should identify:

- the target parameter;
- nuisance parameters;
- constrained and unrestricted fits;
- the likelihood-ratio statistic;
- reference distribution;
- regularity assumptions;
- profile confidence interval;
- any boundary or convergence issues.

This makes the inferential geometry transparent.
$stat102_m07_l40_s18$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s19-misconception',
  'misconception',
  'Nuisance and profile-likelihood misconceptions',
  $stat102_m07_l40_s19$
Common errors include:

- treating nuisance parameters as though they were known;
- fixing nuisance estimates at unrestricted values under the null;
- assuming profile likelihood is obtained by marginalising over nuisance parameters;
- using Wilks theory when nuisance parameters are unidentified;
- confusing conditional elimination with numerical profiling.
$stat102_m07_l40_s19$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'stat-ug-102-l40-s20-mastery',
  'mastery_check',
  'M07 mastery synthesis',
  $stat102_m07_l40_s20$
A learner has mastered M07 when they can prove Neyman–Pearson optimality, identify MP and UMP structure through monotone likelihood ratios, construct GLRTs, derive Wald–score–LR equivalence and perform nuisance-adjusted inference using profile likelihood and efficient information.
$stat102_m07_l40_s20$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'teaching_strategy',
  'M07 · L36 · Teaching progression',
  $stat102_m07_l36_ti1$
Build Neyman–Pearson from a constrained optimisation problem rather than presenting the rejection rule as a memorised formula.
$stat102_m07_l36_ti1$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'explanation_variant',
  'M07 · L36 · Alternative explanation',
  $stat102_m07_l36_ti2$
Interpret the likelihood ratio as ranking observations by relative support for the alternative versus the null.
$stat102_m07_l36_ti2$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'misconception',
  'M07 · L36 · Misconception diagnostic',
  $stat102_m07_l36_ti3$
Ask whether the region with the largest alternative density must be the most-powerful rejection region.
$stat102_m07_l36_ti3$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'diagnostic_question',
  'M07 · L36 · Mathematical diagnostic',
  $stat102_m07_l36_ti4$
Prove the pointwise sign inequality and integrate it to obtain the NP optimality result.
$stat102_m07_l36_ti4$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'intervention_strategy',
  'M07 · L36 · Intervention strategy',
  $stat102_m07_l36_ti5$
Separate likelihood-ratio ordering from null calibration of the size.
$stat102_m07_l36_ti5$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'socratic_sequence',
  'M07 · L36 · Socratic sequence',
  $stat102_m07_l36_ti6$
Which observations buy the greatest alternative probability per unit of null probability?
$stat102_m07_l36_ti6$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'diagnostic_question',
  'M07 · L36 · Discrete diagnostic',
  $stat102_m07_l36_ti7$
Construct a randomised NP test when exact α cannot be achieved with a deterministic region.
$stat102_m07_l36_ti7$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'explanation_variant',
  'M07 · L36 · Optimisation explanation',
  $stat102_m07_l36_ti8$
Present k as a Lagrange multiplier controlling the Type I error budget.
$stat102_m07_l36_ti8$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'teaching_strategy',
  'M07 · L36 · Model comparison',
  $stat102_m07_l36_ti9$
Derive NP tests in Normal, Binomial and Poisson models to expose the common structure.
$stat102_m07_l36_ti9$,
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
  and m.module_key='M07'
  and l.lesson_number=36
limit 1
),
  'mastery_criterion',
  'M07 · L36 · Mastery criterion',
  $stat102_m07_l36_ti10$
Learner reproduces the NP proof and derives an MP test from likelihood ratios without formula lookup.
$stat102_m07_l36_ti10$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'teaching_strategy',
  'M07 · L37 · Teaching progression',
  $stat102_m07_l37_ti1$
Move from MP at one alternative to UMP across a composite ordered alternative.
$stat102_m07_l37_ti1$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'explanation_variant',
  'M07 · L37 · Alternative explanation',
  $stat102_m07_l37_ti2$
Use power curves to distinguish pointwise optimality from uniform dominance.
$stat102_m07_l37_ti2$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'misconception',
  'M07 · L37 · Misconception diagnostic',
  $stat102_m07_l37_ti3$
Ask whether a test that is MP at θ1 must also be MP at θ2.
$stat102_m07_l37_ti3$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'diagnostic_question',
  'M07 · L37 · Mathematical diagnostic',
  $stat102_m07_l37_ti4$
Establish monotone likelihood ratio and derive a one-sided UMP test.
$stat102_m07_l37_ti4$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'intervention_strategy',
  'M07 · L37 · Intervention strategy',
  $stat102_m07_l37_ti5$
Require learners to check whether the same NP rejection ordering holds for every alternative.
$stat102_m07_l37_ti5$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'socratic_sequence',
  'M07 · L37 · Socratic sequence',
  $stat102_m07_l37_ti6$
Do all alternatives push the evidence statistic in the same direction?
$stat102_m07_l37_ti6$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'diagnostic_question',
  'M07 · L37 · Two-sided diagnostic',
  $stat102_m07_l37_ti7$
Explain why UMP tests often fail for θ≠θ0 alternatives.
$stat102_m07_l37_ti7$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'explanation_variant',
  'M07 · L37 · Exponential-family explanation',
  $stat102_m07_l37_ti8$
Derive MLR directly from canonical exponential-family likelihood ratios.
$stat102_m07_l37_ti8$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'teaching_strategy',
  'M07 · L37 · Optimality hierarchy',
  $stat102_m07_l37_ti9$
Distinguish MP, UMP, unbiased and UMPU claims explicitly.
$stat102_m07_l37_ti9$,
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
  and m.module_key='M07'
  and l.lesson_number=37
limit 1
),
  'mastery_criterion',
  'M07 · L37 · Mastery criterion',
  $stat102_m07_l37_ti10$
Learner proves UMP one-sided optimality and identifies when unrestricted UMP testing is impossible.
$stat102_m07_l37_ti10$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'teaching_strategy',
  'M07 · L38 · Teaching progression',
  $stat102_m07_l38_ti1$
Construct the GLRT from constrained and unrestricted MLEs before introducing Wilks theory.
$stat102_m07_l38_ti1$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'explanation_variant',
  'M07 · L38 · Alternative explanation',
  $stat102_m07_l38_ti2$
Interpret -2 log Lambda as the likelihood price paid for imposing the null.
$stat102_m07_l38_ti2$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'misconception',
  'M07 · L38 · Misconception diagnostic',
  $stat102_m07_l38_ti3$
Ask whether nuisance parameters should remain fixed at their unrestricted estimates under H0.
$stat102_m07_l38_ti3$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'diagnostic_question',
  'M07 · L38 · Mathematical diagnostic',
  $stat102_m07_l38_ti4$
Derive GLRT statistics for Normal and Binomial examples.
$stat102_m07_l38_ti4$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'intervention_strategy',
  'M07 · L38 · Intervention strategy',
  $stat102_m07_l38_ti5$
Require explicit identification of Θ, Θ0, θ-hat and constrained θ-tilde.
$stat102_m07_l38_ti5$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'socratic_sequence',
  'M07 · L38 · Socratic sequence',
  $stat102_m07_l38_ti6$
How much better can the model fit when the null restriction is removed?
$stat102_m07_l38_ti6$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'diagnostic_question',
  'M07 · L38 · Wilks diagnostic',
  $stat102_m07_l38_ti7$
Calculate the correct chi-square degrees of freedom from model dimension loss.
$stat102_m07_l38_ti7$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'explanation_variant',
  'M07 · L38 · Boundary explanation',
  $stat102_m07_l38_ti8$
Contrast interior quadratic likelihood geometry with a boundary null.
$stat102_m07_l38_ti8$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'teaching_strategy',
  'M07 · L38 · Numerical verification',
  $stat102_m07_l38_ti9$
Fit constrained and unconstrained models numerically and verify the log-likelihood difference.
$stat102_m07_l38_ti9$,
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
  and m.module_key='M07'
  and l.lesson_number=38
limit 1
),
  'mastery_criterion',
  'M07 · L38 · Mastery criterion',
  $stat102_m07_l38_ti10$
Learner constructs GLRTs and judges when Wilks calibration is or is not justified.
$stat102_m07_l38_ti10$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'teaching_strategy',
  'M07 · L39 · Teaching progression',
  $stat102_m07_l39_ti1$
Derive Wald, score and LR tests separately, then unify them through a quadratic likelihood expansion.
$stat102_m07_l39_ti1$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'explanation_variant',
  'M07 · L39 · Alternative explanation',
  $stat102_m07_l39_ti2$
Describe Wald as distance, score as slope and LR as height loss.
$stat102_m07_l39_ti2$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'misconception',
  'M07 · L39 · Misconception diagnostic',
  $stat102_m07_l39_ti3$
Ask whether asymptotic equivalence means the three statistics are numerically identical.
$stat102_m07_l39_ti3$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'diagnostic_question',
  'M07 · L39 · Mathematical diagnostic',
  $stat102_m07_l39_ti4$
Use Taylor expansion to prove first-order equivalence of the three procedures.
$stat102_m07_l39_ti4$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'intervention_strategy',
  'M07 · L39 · Intervention strategy',
  $stat102_m07_l39_ti5$
Require learners to state where information is evaluated for each test.
$stat102_m07_l39_ti5$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'socratic_sequence',
  'M07 · L39 · Socratic sequence',
  $stat102_m07_l39_ti6$
What does the likelihood look like locally around the null, and which feature does each test measure?
$stat102_m07_l39_ti6$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'diagnostic_question',
  'M07 · L39 · Parameterisation diagnostic',
  $stat102_m07_l39_ti7$
Compare a Wald test before and after a nonlinear one-to-one transformation.
$stat102_m07_l39_ti7$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'explanation_variant',
  'M07 · L39 · Finite-sample explanation',
  $stat102_m07_l39_ti8$
Use a binomial boundary example to show why the methods diverge.
$stat102_m07_l39_ti8$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'teaching_strategy',
  'M07 · L39 · Local-alternative bridge',
  $stat102_m07_l39_ti9$
Connect noncentral chi-square limits to asymptotic power.
$stat102_m07_l39_ti9$,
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
  and m.module_key='M07'
  and l.lesson_number=39
limit 1
),
  'mastery_criterion',
  'M07 · L39 · Mastery criterion',
  $stat102_m07_l39_ti10$
Learner derives all three tests and explains both their equivalence and practical differences.
$stat102_m07_l39_ti10$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'teaching_strategy',
  'M07 · L40 · Teaching progression',
  $stat102_m07_l40_ti1$
Start by partitioning target and nuisance parameters, then derive profiling and efficient information.
$stat102_m07_l40_ti1$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'explanation_variant',
  'M07 · L40 · Alternative explanation',
  $stat102_m07_l40_ti2$
Treat profile likelihood as the best possible likelihood achievable for each fixed target value.
$stat102_m07_l40_ti2$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'misconception',
  'M07 · L40 · Misconception diagnostic',
  $stat102_m07_l40_ti3$
Ask whether profiling means integrating nuisance parameters out.
$stat102_m07_l40_ti3$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'diagnostic_question',
  'M07 · L40 · Mathematical diagnostic',
  $stat102_m07_l40_ti4$
Derive the Schur-complement efficient information formula.
$stat102_m07_l40_ti4$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'intervention_strategy',
  'M07 · L40 · Intervention strategy',
  $stat102_m07_l40_ti5$
Require nuisance parameters to be re-estimated separately at every constrained target value.
$stat102_m07_l40_ti5$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'socratic_sequence',
  'M07 · L40 · Socratic sequence',
  $stat102_m07_l40_ti6$
For this candidate ψ, what nuisance value makes the model fit as well as possible?
$stat102_m07_l40_ti6$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'diagnostic_question',
  'M07 · L40 · Numerical diagnostic',
  $stat102_m07_l40_ti7$
Construct a profile-likelihood curve and recover an LR confidence interval from it.
$stat102_m07_l40_ti7$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'explanation_variant',
  'M07 · L40 · Information explanation',
  $stat102_m07_l40_ti8$
Show how off-diagonal information blocks quantify nuisance coupling.
$stat102_m07_l40_ti8$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'teaching_strategy',
  'M07 · L40 · Irregularity awareness',
  $stat102_m07_l40_ti9$
Identify cases where nuisance parameters are unidentified under H0 before applying Wilks theory.
$stat102_m07_l40_ti9$,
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
  and m.module_key='M07'
  and l.lesson_number=40
limit 1
),
  'mastery_criterion',
  'M07 · L40 · Mastery criterion',
  $stat102_m07_l40_ti10$
Learner performs nuisance-adjusted likelihood inference analytically and numerically.
$stat102_m07_l40_ti10$,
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
    and m.module_key='M07';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07';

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
      and m.module_key='M07'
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
      and m.module_key='M07'
    group by l.id
  ) q;

  select count(*)
  into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M07'
    and ti.lifecycle_status <> 'draft';

  if v_sections <> 100 then
    raise exception
      'M07 expected 100 sections, found %',
      v_sections;
  end if;

  if v_ti <> 50 then
    raise exception
      'M07 expected 50 TI records, found %',
      v_ti;
  end if;

  if v_min_sections <> 20
     or v_max_sections <> 20
  then
    raise exception
      'M07 expected 20 sections per lesson. min=%, max=%',
      v_min_sections,
      v_max_sections;
  end if;

  if v_min_ti <> 10
     or v_max_ti <> 10
  then
    raise exception
      'M07 expected 10 TI per lesson. min=%, max=%',
      v_min_ti,
      v_max_ti;
  end if;

  if v_bad_sections <> 0
     or v_bad_ti <> 0
  then
    raise exception
      'M07 expected all content draft. bad sections=%, bad TI=%',
      v_bad_sections,
      v_bad_ti;
  end if;

end;
$verify$;

commit;
