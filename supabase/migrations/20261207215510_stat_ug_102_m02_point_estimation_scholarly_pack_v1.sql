
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M02 · Point Estimation & Finite-Sample Properties
-- Scholarly Teaching Pack v1
--
-- 6 lessons
-- 120 sections
-- 60 teaching-intelligence records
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
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M02'
    and l.lifecycle_status='draft';

  if v_lessons<>6 then
    raise exception 'STAT-UG-102 M02 expected 6 draft lessons, found %',v_lessons;
  end if;

  select count(*)
  into v_sections
  from public.academic_lesson_sections
  where lesson_id in (
    'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
    'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
    'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
    '59868a21-0852-4aef-b586-3b254fc75275'::uuid,
    '7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
    '9d712d16-3036-424a-b29d-20ca327ec740'::uuid
  );

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence
  where lesson_id in (
    'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
    'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
    'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
    '59868a21-0852-4aef-b586-3b254fc75275'::uuid,
    '7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
    '9d712d16-3036-424a-b29d-20ca327ec740'::uuid
  );

  if v_sections<>0 or v_ti<>0 then
    raise exception
      'STAT-UG-102 M02 requires empty shell. sections=%, ti=%',
      v_sections,v_ti;
  end if;
end;
$preflight$;

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s01-orientation',
'theory',
'Bias as repeated-sampling displacement',
$stat102_m02_l6_s_1$
For an estimator $\widehat\theta$, bias at parameter value $\theta$ is

$$
\operatorname{Bias}_\theta(\widehat\theta)
=
E_\theta[\widehat\theta]-\theta.
$$

Bias is a property of the sampling distribution, not of one realised estimate.

An estimator is unbiased if

$$
E_\theta[\widehat\theta]=\theta
$$

for every $\theta$ in the parameter space.
$stat102_m02_l6_s_1$,
10,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s02-functional',
'theory',
'Bias for a general estimand',
$stat102_m02_l6_s_2$
If the target is $\tau(\theta)$ and $\widehat\tau=T(X)$, define

$$
\operatorname{Bias}_\theta(\widehat\tau)
=
E_\theta[\widehat\tau]-\tau(\theta).
$$

The target need not be the full parameter itself.

Every statement about unbiasedness must name the estimand explicitly.
$stat102_m02_l6_s_2$,
20,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s03-xbar',
'proof',
'Unbiasedness of the sample mean',
$stat102_m02_l6_s_3$
If $X_1,\ldots,X_n$ are iid with mean $\mu$, then

$$
E[\bar X]
=
E\left[
\frac1n\sum_{i=1}^nX_i
\right]
=
\frac1n\sum_{i=1}^nE[X_i]
=
\mu.
$$

Therefore $\bar X$ is unbiased for $\mu$.
$stat102_m02_l6_s_3$,
30,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s04-phat',
'proof',
'Unbiasedness of the sample proportion',
$stat102_m02_l6_s_4$
For Bernoulli data,

$$
X_i\sim\operatorname{Bernoulli}(p),
$$

and

$$
\widehat p=\bar X.
$$

Since $E[X_i]=p$,

$$
E[\widehat p]=p.
$$

Hence the sample proportion is unbiased for $p$.
$stat102_m02_l6_s_4$,
40,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s05-variance-n',
'derivation',
'Bias of the variance estimator with divisor n',
$stat102_m02_l6_s_5$
Define

$$
V_n
=
\frac1n\sum_{i=1}^n(X_i-\bar X)^2.
$$

Using

$$
E\left[
\sum_{i=1}^n(X_i-\bar X)^2
\right]
=
(n-1)\sigma^2,
$$

we obtain

$$
E[V_n]
=
\frac{n-1}{n}\sigma^2.
$$

Thus

$$
\operatorname{Bias}(V_n)
=
-\frac{\sigma^2}{n}.
$$
$stat102_m02_l6_s_5$,
50,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s06-variance-n1',
'proof',
'Why the n−1 correction removes finite-sample bias',
$stat102_m02_l6_s_6$
Define

$$
S^2
=
\frac1{n-1}
\sum_{i=1}^n(X_i-\bar X)^2.
$$

Then

$$
E[S^2]
=
\frac1{n-1}(n-1)\sigma^2
=
\sigma^2.
$$

So $S^2$ is unbiased for $\sigma^2$ whenever the second moment exists.
$stat102_m02_l6_s_6$,
60,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s07-linear-transform',
'theory',
'Bias under affine transformations',
$stat102_m02_l6_s_7$
If

$$
\widehat\tau=aT+b
$$

targets

$$
\tau(\theta)=a\theta+b,
$$

and $T$ is unbiased for $\theta$, then

$$
E[aT+b]
=
a\theta+b.
$$

Thus affine transformations preserve unbiasedness when the target transforms in the corresponding way.
$stat102_m02_l6_s_7$,
70,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s08-nonlinear',
'theory',
'Nonlinear transformations usually destroy unbiasedness',
$stat102_m02_l6_s_8$
Even if $T$ is unbiased for $\theta$, generally

$$
E[g(T)]
\ne
g(E[T]).
$$

Therefore

$$
g(T)
$$

need not be unbiased for $g(\theta)$.

This is one reason plug-in estimators must be analysed rather than assumed unbiased.
$stat102_m02_l6_s_8$,
80,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s09-jensen',
'proof',
'Jensen''s inequality and transformation bias',
$stat102_m02_l6_s_9$
If $g$ is convex,

$$
g(E[T])\le E[g(T)].
$$

Suppose $T$ is unbiased for $\theta$.

Then

$$
g(\theta)
=
g(E[T])
\le
E[g(T)].
$$

Thus convex nonlinear transformations tend to generate upward bias relative to the transformed target.
$stat102_m02_l6_s_9$,
90,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s10-square-mean',
'worked_example',
'Worked example: estimating μ²',
$stat102_m02_l6_s_10$
Suppose

$$
E[\bar X]=\mu,
\qquad
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}.
$$

Then

$$
E[\bar X^2]
=
\operatorname{Var}(\bar X)+[E(\bar X)]^2
=
\frac{\sigma^2}{n}+\mu^2.
$$

Therefore $\bar X^2$ is biased upward for $\mu^2$ by

$$
\frac{\sigma^2}{n}.
$$
$stat102_m02_l6_s_10$,
100,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s11-bias-correction',
'derivation',
'Constructing a bias-corrected estimator',
$stat102_m02_l6_s_11$
If

$$
E[T]
=
\tau(\theta)+b(\theta),
$$

and $b(\theta)$ can be estimated or algebraically removed, one may construct a corrected estimator.

For the previous example, if $\sigma^2$ were known,

$$
\bar X^2-\frac{\sigma^2}{n}
$$

would be unbiased for $\mu^2$.
$stat102_m02_l6_s_11$,
110,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s12-asymptotic-bias',
'theory',
'Asymptotic unbiasedness',
$stat102_m02_l6_s_12$
A sequence $T_n$ is asymptotically unbiased for $\theta$ if

$$
\lim_{n\to\infty}
E_\theta[T_n]
=
\theta.
$$

Finite-sample bias may therefore vanish with increasing $n$.

For example,

$$
E[V_n]
=
\frac{n-1}{n}\sigma^2
\to
\sigma^2.
$$
$stat102_m02_l6_s_12$,
120,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s13-uniform-bias',
'theory',
'Pointwise versus uniform bias control',
$stat102_m02_l6_s_13$
Pointwise asymptotic unbiasedness means

$$
\operatorname{Bias}_\theta(T_n)\to0
$$

for each fixed $\theta$.

A stronger requirement is

$$
\sup_{\theta\in\Theta}
|\operatorname{Bias}_\theta(T_n)|
\to0.
$$

Uniform control matters when the parameter space is large or boundary behaviour is important.
$stat102_m02_l6_s_13$,
130,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s14-unbiased-not-best',
'theory',
'Unbiasedness does not imply optimality',
$stat102_m02_l6_s_14$
An unbiased estimator can have extremely large variance.

A slightly biased estimator may have much lower mean squared error.

Therefore unbiasedness is only one criterion among several.

The next lesson formalises the bias–variance trade-off through MSE.
$stat102_m02_l6_s_14$,
140,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s15-zero-estimator',
'worked_example',
'Worked example: a biased estimator with small risk near zero',
$stat102_m02_l6_s_15$
Suppose the target is $\theta$ and consider

$$
T_0=0.
$$

Then

$$
\operatorname{Bias}_\theta(T_0)=-\theta.
$$

Its variance is zero, so

$$
\operatorname{MSE}_\theta(T_0)=\theta^2.
$$

Near $\theta=0$, this deliberately biased procedure can have small MSE.
$stat102_m02_l6_s_15$,
150,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s16-symmetry',
'theory',
'Symmetry can generate unbiased estimators',
$stat102_m02_l6_s_16$
Suppose the distribution of $T-\theta$ is symmetric about zero and $E|T|<\infty$.

Then

$$
E[T-\theta]=0,
$$

so

$$
E[T]=\theta.
$$

Symmetry is therefore one route to unbiasedness, though unbiasedness does not require symmetry.
$stat102_m02_l6_s_16$,
160,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s17-condition',
'theory',
'Conditional unbiasedness and iterated expectation',
$stat102_m02_l6_s_17$
If

$$
E[T\mid S]=\theta
$$

almost surely, then

$$
E[T]
=
E[E(T\mid S)]
=
\theta.
$$

This simple observation underlies later improvements such as Rao–Blackwellisation.
$stat102_m02_l6_s_17$,
170,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s18-estimating-function',
'theory',
'Unbiased estimating functions',
$stat102_m02_l6_s_18$
An estimating function $U(\theta;X)$ is called unbiased if

$$
E_\theta[U(\theta;X)]=0.
$$

Solving

$$
U(\theta;X)=0
$$

can produce estimators.

This perspective generalises moment equations and score equations.
$stat102_m02_l6_s_18$,
180,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s19-misconception',
'misconception',
'Bias misconceptions',
$stat102_m02_l6_s_19$
Common errors include:

- calculating bias from one dataset;
- checking unbiasedness at only one parameter value;
- assuming $g(T)$ is unbiased for $g(\theta)$ when $T$ is unbiased;
- declaring an unbiased estimator automatically preferable;
- confusing asymptotic unbiasedness with consistency;
- forgetting that bias depends on the chosen estimand.
$stat102_m02_l6_s_19$,
190,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'stat-ug-102-l06-s20-mastery',
'mastery_check',
'Lesson 6 mastery synthesis',
$stat102_m02_l6_s_20$
A learner has mastered this lesson when they can compute

$$
E_\theta[T],
$$

derive

$$
\operatorname{Bias}_\theta(T),
$$

construct elementary bias corrections, explain nonlinear transformation bias and distinguish finite-sample unbiasedness from asymptotic unbiasedness and broader estimator quality.
$stat102_m02_l6_s_20$,
200,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s01-orientation',
'theory',
'Precision as repeated-sampling variability',
$stat102_m02_l7_s_1$
Estimator precision is described by the spread of its sampling distribution.

For estimator $T$,

$$
\operatorname{Var}_\theta(T)
=
E_\theta[
(T-E_\theta T)^2
].
$$

Smaller variance means greater repeated-sample stability, but variance alone is not sufficient when estimators have different biases.
$stat102_m02_l7_s_1$,
10,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s02-standard-error',
'theory',
'Standard error',
$stat102_m02_l7_s_2$
The standard error of $T$ is

$$
\operatorname{SE}_\theta(T)
=
\sqrt{
\operatorname{Var}_\theta(T)
}.
$$

Unlike variance, standard error is measured in the same units as the estimator.

For the sample mean,

$$
\operatorname{SE}(\bar X)
=
\frac{\sigma}{\sqrt n}.
$$
$stat102_m02_l7_s_2$,
20,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s03-estimated-se',
'theory',
'Estimated standard errors',
$stat102_m02_l7_s_3$
The true standard error may depend on unknown parameters.

For example,

$$
\operatorname{SE}(\bar X)
=
\frac{\sigma}{\sqrt n}.
$$

Replacing $\sigma$ by $S$ gives

$$
\widehat{\operatorname{SE}}(\bar X)
=
\frac{S}{\sqrt n}.
$$

This is an estimated standard error, not the exact unknown standard deviation itself.
$stat102_m02_l7_s_3$,
30,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s04-mse',
'theory',
'Mean squared error',
$stat102_m02_l7_s_4$
For estimator $T$ of target $\tau(\theta)$,

$$
\operatorname{MSE}_\theta(T)
=
E_\theta[
(T-\tau(\theta))^2
].
$$

MSE measures expected squared distance from the inferential target.

Unlike variance, it automatically incorporates both systematic and random error.
$stat102_m02_l7_s_4$,
40,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s05-decomposition',
'proof',
'Bias–variance decomposition',
$stat102_m02_l7_s_5$
Write

$$
T-\tau
=
(T-E[T])
+
(E[T]-\tau).
$$

Squaring and taking expectations,

$$
E[(T-\tau)^2]
=
E[(T-E[T])^2]
+
(E[T]-\tau)^2,
$$

because the cross term has expectation zero.

Therefore

$$
\operatorname{MSE}(T)
=
\operatorname{Var}(T)
+
\operatorname{Bias}(T)^2.
$$
$stat102_m02_l7_s_5$,
50,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s06-unbiased-mse',
'theory',
'MSE for unbiased estimators',
$stat102_m02_l7_s_6$
If $T$ is unbiased,

$$
\operatorname{Bias}(T)=0,
$$

so

$$
\operatorname{MSE}(T)
=
\operatorname{Var}(T).
$$

This is why variance comparisons are especially meaningful inside a class of unbiased estimators.
$stat102_m02_l7_s_6$,
60,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s07-xbar-mse',
'worked_example',
'MSE of the sample mean',
$stat102_m02_l7_s_7$
If

$$
E[\bar X]=\mu,
$$

and

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n},
$$

then

$$
\operatorname{MSE}(\bar X)
=
\frac{\sigma^2}{n}.
$$

The MSE decreases at rate $1/n$.
$stat102_m02_l7_s_7$,
70,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s08-biased-shrink',
'worked_example',
'A simple bias–variance trade-off',
$stat102_m02_l7_s_8$
Consider

$$
T_a=a\bar X
$$

for estimating $\mu$.

Then

$$
E[T_a]=a\mu,
$$

so bias is

$$
(a-1)\mu.
$$

Variance is

$$
a^2\frac{\sigma^2}{n}.
$$

Therefore

$$
\operatorname{MSE}(T_a)
=
a^2\frac{\sigma^2}{n}
+
(a-1)^2\mu^2.
$$
$stat102_m02_l7_s_8$,
80,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s09-optimal-a',
'derivation',
'MSE-optimal shrinkage coefficient at fixed μ',
$stat102_m02_l7_s_9$
For

$$
M(a)
=
a^2\frac{\sigma^2}{n}
+
(a-1)^2\mu^2,
$$

differentiate:

$$
M'(a)
=
2a\frac{\sigma^2}{n}
+
2(a-1)\mu^2.
$$

Setting $M'(a)=0$ gives

$$
a^*
=
\frac{\mu^2}
{\mu^2+\sigma^2/n}.
$$

The formal optimum depends on unknown $\mu$, illustrating why theoretical risk optimisation does not automatically produce an implementable estimator.
$stat102_m02_l7_s_9$,
90,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s10-rmse',
'theory',
'Root mean squared error',
$stat102_m02_l7_s_10$
Define

$$
\operatorname{RMSE}(T)
=
\sqrt{
\operatorname{MSE}(T)
}.
$$

RMSE has the same units as the parameter being estimated.

It is often useful when communicating predictive or estimation error, though theoretical comparisons are frequently simpler on the squared scale.
$stat102_m02_l7_s_10$,
100,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s11-scaled',
'theory',
'Scaled MSE and convergence rates',
$stat102_m02_l7_s_11$
A common asymptotic quantity is

$$
n\,\operatorname{MSE}(T_n).
$$

If

$$
\operatorname{MSE}(T_n)
\approx
\frac{C}{n},
$$

then $C$ characterises first-order asymptotic precision.

This motivates asymptotic efficiency comparisons.
$stat102_m02_l7_s_11$,
110,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s12-covariance',
'theory',
'Variance of linear combinations of estimators',
$stat102_m02_l7_s_12$
For estimators $T_1,T_2$,

$$
\operatorname{Var}(aT_1+bT_2)
=
a^2\operatorname{Var}(T_1)
+
b^2\operatorname{Var}(T_2)
+
2ab\operatorname{Cov}(T_1,T_2).
$$

Ignoring covariance can produce incorrect standard errors.
$stat102_m02_l7_s_12$,
120,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s13-weighted',
'derivation',
'Optimal combination of independent unbiased estimators',
$stat102_m02_l7_s_13$
Suppose $T_1,T_2$ are independent unbiased estimators of $\theta$ with variances $v_1,v_2$.

Consider

$$
T_w=wT_1+(1-w)T_2.
$$

Its variance is

$$
w^2v_1+(1-w)^2v_2.
$$

Differentiating gives

$$
w^*
=
\frac{v_2}{v_1+v_2}.
$$

Thus more weight is placed on the more precise estimator.
$stat102_m02_l7_s_13$,
130,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s14-inverse-var',
'theory',
'Inverse-variance weighting',
$stat102_m02_l7_s_14$
The previous result can be rewritten as

$$
T^*
=
\frac{T_1/v_1+T_2/v_2}
{1/v_1+1/v_2}.
$$

Weights are proportional to precision

$$
1/v_i.
$$

Inverse-variance weighting appears throughout meta-analysis and combined estimation.
$stat102_m02_l7_s_14$,
140,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s15-bootstrap-se',
'application',
'Bootstrap estimation of standard error',
$stat102_m02_l7_s_15$
When analytic variance formulas are difficult, the bootstrap approximates repeated sampling by resampling from the observed data.

If $T^{*(1)},\ldots,T^{*(B)}$ are bootstrap replicates, estimate standard error using their sample standard deviation.

This is computational inference, not an exact finite-sample identity.
$stat102_m02_l7_s_15$,
150,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s16-monte-carlo',
'application',
'Monte Carlo verification of MSE',
$stat102_m02_l7_s_16$
For fixed $\theta$, repeated simulation can estimate

$$
E_\theta[(T-\theta)^2].
$$

A simulation workflow is:

1. generate many samples under the same $\theta$;
2. compute $T$ for each;
3. calculate empirical bias, variance and MSE;
4. verify numerically that

$$
\widehat{\operatorname{MSE}}
\approx
\widehat{\operatorname{Var}}
+
\widehat{\operatorname{Bias}}^2.
$$
$stat102_m02_l7_s_16$,
160,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s17-finite-vs-asym',
'theory',
'Finite-sample and asymptotic precision',
$stat102_m02_l7_s_17$
An estimator can have good asymptotic variance but poor finite-sample MSE.

Conversely, finite-sample bias may vanish rapidly.

Therefore estimator evaluation should distinguish:

- exact finite-$n$ variance;
- exact finite-$n$ MSE;
- asymptotic variance;
- limiting risk.

These are related but not interchangeable.
$stat102_m02_l7_s_17$,
170,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s18-units',
'theory',
'Units matter',
$stat102_m02_l7_s_18$
If $\theta$ has units of kilograms, then

$$
\operatorname{SE}(T)
$$

also has units of kilograms,

while

$$
\operatorname{Var}(T)
$$

and

$$
\operatorname{MSE}(T)
$$

have squared units.

Dimensional analysis is a useful diagnostic for catching incorrect formulas.
$stat102_m02_l7_s_18$,
180,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s19-misconception',
'misconception',
'Variance and MSE misconceptions',
$stat102_m02_l7_s_19$
Common errors include:

- calling sample standard deviation a standard error;
- comparing estimator variances when biases differ;
- forgetting covariance in combined estimators;
- treating estimated SE as if the population SE were known;
- confusing RMSE with MSE;
- assuming low variance implies low MSE.
$stat102_m02_l7_s_19$,
190,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'stat-ug-102-l07-s20-mastery',
'mastery_check',
'Lesson 7 mastery synthesis',
$stat102_m02_l7_s_20$
A learner has mastered this lesson when they can derive

$$
\operatorname{MSE}
=
\operatorname{Var}
+
\operatorname{Bias}^2,
$$

calculate standard errors, compare biased and unbiased estimators, combine estimators through variance minimisation and distinguish exact from estimated and asymptotic precision.
$stat102_m02_l7_s_20$,
200,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s01-orientation',
'theory',
'Consistency as concentration around the target',
$stat102_m02_l8_s_1$
A sequence of estimators $T_n$ is consistent for $\theta$ if

$$
T_n\xrightarrow{P}\theta.
$$

Equivalently, for every $\varepsilon>0$,

$$
P_\theta(
|T_n-\theta|>\varepsilon
)
\to0.
$$

Consistency describes what happens as sample size grows.
$stat102_m02_l8_s_1$,
10,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s02-weak',
'theory',
'Weak consistency',
$stat102_m02_l8_s_2$
Weak consistency is convergence in probability:

$$
T_n\xrightarrow{P}\theta.
$$

It means that the estimator becomes arbitrarily likely to lie close to the target.

It does not require almost-sure convergence along every infinite sample path.
$stat102_m02_l8_s_2$,
20,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s03-strong',
'theory',
'Strong consistency',
$stat102_m02_l8_s_3$
Strong consistency means

$$
T_n\xrightarrow{a.s.}\theta.
$$

That is,

$$
P_\theta
\left(
\lim_{n\to\infty}T_n=\theta
\right)
=
1.
$$

Almost-sure convergence implies convergence in probability.
$stat102_m02_l8_s_3$,
30,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s04-xbar-cheb',
'proof',
'Consistency of the sample mean by Chebyshev',
$stat102_m02_l8_s_4$
Suppose iid observations have mean $\mu$ and finite variance $\sigma^2$.

Then

$$
E[\bar X_n]=\mu,
$$

and

$$
\operatorname{Var}(\bar X_n)=\frac{\sigma^2}{n}.
$$

By Chebyshev,

$$
P(
|\bar X_n-\mu|>\varepsilon
)
\le
\frac{\sigma^2}{n\varepsilon^2}
\to0.
$$

Hence

$$
\bar X_n\xrightarrow{P}\mu.
$$
$stat102_m02_l8_s_4$,
40,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s05-wlln',
'theory',
'Weak law of large numbers route',
$stat102_m02_l8_s_5$
The weak law of large numbers directly gives

$$
\bar X_n\xrightarrow{P}E[X_1]
$$

under suitable conditions.

Thus many consistency proofs reduce to expressing an estimator as a continuous function of sample averages.
$stat102_m02_l8_s_5$,
50,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s06-continuous-map',
'proof',
'Consistency under continuous transformations',
$stat102_m02_l8_s_6$
If

$$
T_n\xrightarrow{P}\theta
$$

and $g$ is continuous at $\theta$, then

$$
g(T_n)\xrightarrow{P}g(\theta).
$$

This is the continuous mapping theorem.

Therefore plug-in estimators often inherit consistency.
$stat102_m02_l8_s_6$,
60,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s07-phat',
'proof',
'Consistency of the sample proportion',
$stat102_m02_l8_s_7$
For Bernoulli observations,

$$
\widehat p_n=\bar X_n.
$$

Since

$$
E[X_i]=p,
$$

the law of large numbers gives

$$
\widehat p_n\xrightarrow{P}p.
$$

Thus the sample proportion is both unbiased and consistent.
$stat102_m02_l8_s_7$,
70,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s08-var-est',
'proof',
'Consistency of the sample variance',
$stat102_m02_l8_s_8$
Write

$$
S_n^2
=
\frac{n}{n-1}
\left[
\frac1n\sum X_i^2-\bar X_n^2
\right].
$$

Under a finite second moment,

$$
\frac1n\sum X_i^2\xrightarrow{P}E[X^2],
$$

and

$$
\bar X_n^2\xrightarrow{P}\mu^2.
$$

Hence

$$
S_n^2\xrightarrow{P}\sigma^2.
$$
$stat102_m02_l8_s_8$,
80,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s09-mse-route',
'proof',
'Consistency from vanishing MSE',
$stat102_m02_l8_s_9$
If

$$
\operatorname{MSE}_\theta(T_n)
=
E_\theta[
(T_n-\theta)^2
]
\to0,
$$

then Markov's inequality gives

$$
P(
|T_n-\theta|>\varepsilon
)
\le
\frac{
E[(T_n-\theta)^2]
}{
\varepsilon^2
}
\to0.
$$

Thus vanishing MSE implies consistency.
$stat102_m02_l8_s_9$,
90,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s10-bias-var-route',
'theory',
'Bias and variance conditions for consistency',
$stat102_m02_l8_s_10$
Because

$$
\operatorname{MSE}
=
\operatorname{Var}
+
\operatorname{Bias}^2,
$$

a sufficient condition for consistency is

$$
\operatorname{Bias}(T_n)\to0
$$

and

$$
\operatorname{Var}(T_n)\to0.
$$

This criterion is often easy to verify.
$stat102_m02_l8_s_10$,
100,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s11-unbiased-not-consistent',
'worked_example',
'Unbiased does not imply consistent',
$stat102_m02_l8_s_11$
Suppose

$$
T_n=X_1
$$

for estimating $\mu$ from iid data.

Then

$$
E[T_n]=\mu
$$

for every $n$.

So $T_n$ is unbiased.

But its distribution does not concentrate as $n$ increases because it ignores all observations except the first.

Thus unbiasedness does not imply consistency.
$stat102_m02_l8_s_11$,
110,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s12-consistent-biased',
'worked_example',
'Consistency does not require finite-sample unbiasedness',
$stat102_m02_l8_s_12$
Consider

$$
T_n=\frac{n}{n+1}\bar X_n.
$$

Then

$$
E[T_n]
=
\frac{n}{n+1}\mu,
$$

so finite-sample bias is

$$
-\frac{\mu}{n+1}.
$$

But

$$
T_n\xrightarrow{P}\mu.
$$

Therefore a biased estimator may still be consistent.
$stat102_m02_l8_s_12$,
120,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s13-rate',
'theory',
'Rate of convergence',
$stat102_m02_l8_s_13$
Consistency alone does not describe how quickly $T_n$ approaches $\theta$.

A common rate is

$$
\sqrt n(T_n-\theta)=O_P(1).
$$

This is the familiar parametric root-$n$ rate.

Later asymptotic normality refines the statement further.
$stat102_m02_l8_s_13$,
130,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s14-op',
'theory',
'Stochastic order notation',
$stat102_m02_l8_s_14$
Write

$$
T_n=O_P(a_n)
$$

if

$$
T_n/a_n
$$

is bounded in probability.

Write

$$
T_n=o_P(a_n)
$$

if

$$
T_n/a_n\xrightarrow{P}0.
$$

This notation simplifies asymptotic expansions.
$stat102_m02_l8_s_14$,
140,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s15-boundary',
'theory',
'Consistency near parameter boundaries',
$stat102_m02_l8_s_15$
Boundary points can complicate large-sample behaviour.

An estimator may be constrained to

$$
[0,\infty)
$$

or

$$
[0,1].
$$

Near the boundary, asymptotic distributions can be asymmetric or non-normal even when the estimator remains consistent.
$stat102_m02_l8_s_15$,
150,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s16-identifiability',
'theory',
'Identifiability is necessary for consistency',
$stat102_m02_l8_s_16$
Suppose

$$
P_{\theta_1}=P_{\theta_2}
$$

but

$$
\theta_1\ne\theta_2.
$$

No estimator can consistently distinguish both parameter values because the observable data have exactly the same distribution under each.

Thus identifiability is a prerequisite for consistent estimation of the full parameter.
$stat102_m02_l8_s_16$,
160,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s17-uniform-consistency',
'theory',
'Uniform consistency',
$stat102_m02_l8_s_17$
A stronger requirement is

$$
\sup_{\theta\in\Theta}
P_\theta(
|T_n-\theta|>\varepsilon
)
\to0.
$$

Uniform consistency controls performance across the full parameter space rather than only pointwise at each fixed $\theta$.
$stat102_m02_l8_s_17$,
170,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s18-simulation',
'application',
'Simulation of estimator concentration',
$stat102_m02_l8_s_18$
To visualise consistency:

1. select a fixed parameter value;
2. simulate samples for increasing $n$;
3. compute the estimator repeatedly;
4. plot its sampling distribution.

A consistent estimator should show increasing concentration around the target.

Simulation illustrates the concept but does not by itself prove consistency.
$stat102_m02_l8_s_18$,
180,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s19-misconception',
'misconception',
'Consistency misconceptions',
$stat102_m02_l8_s_19$
Common errors include:

- treating consistency as a finite-sample property;
- confusing unbiasedness with consistency;
- assuming convergence in expectation implies convergence in probability without conditions;
- ignoring identifiability;
- claiming consistency from one simulated sequence;
- forgetting that rate of convergence contains information beyond consistency.
$stat102_m02_l8_s_19$,
190,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'stat-ug-102-l08-s20-mastery',
'mastery_check',
'Lesson 8 mastery synthesis',
$stat102_m02_l8_s_20$
A learner has mastered this lesson when they can prove consistency using Chebyshev, the law of large numbers, vanishing MSE and continuous mapping arguments, distinguish weak from strong consistency and explain why consistency is fundamentally different from unbiasedness.
$stat102_m02_l8_s_20$,
200,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s01-orientation',
'theory',
'Efficiency as precision relative to alternatives',
$stat102_m02_l9_s_1$
Efficiency compares how much sampling variability different estimators exhibit when targeting the same quantity.

For unbiased estimators, smaller variance means better precision.

But any efficiency statement must specify:

- the competing estimators;
- the parameter value or range;
- whether the comparison is exact or asymptotic.
$stat102_m02_l9_s_1$,
10,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s02-relative',
'theory',
'Relative efficiency',
$stat102_m02_l9_s_2$
For unbiased estimators $T_1,T_2$ of the same parameter, one common definition is

$$
\operatorname{RE}(T_1,T_2)
=
\frac{
\operatorname{Var}(T_2)
}{
\operatorname{Var}(T_1)
}.
$$

If this ratio exceeds one, $T_1$ is more efficient under this convention.
$stat102_m02_l9_s_2$,
20,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s03-sample-mean',
'worked_example',
'Sample mean under normal sampling',
$stat102_m02_l9_s_3$
For

$$
X_i\sim N(\mu,\sigma^2),
$$

the sample mean has variance

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n}.
$$

Any alternative unbiased estimator of $\mu$ must be compared against this benchmark.
$stat102_m02_l9_s_3$,
30,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s04-mean-vs-single',
'worked_example',
'Mean versus a single observation',
$stat102_m02_l9_s_4$
Both

$$
X_1
$$

and

$$
\bar X
$$

are unbiased for $\mu$.

But

$$
\operatorname{Var}(X_1)=\sigma^2,
$$

whereas

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n}.
$$

Thus

$$
\operatorname{RE}(\bar X,X_1)=n.
$$
$stat102_m02_l9_s_4$,
40,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s05-median',
'theory',
'Mean versus median efficiency',
$stat102_m02_l9_s_5$
Under normal sampling, the sample median is consistent for $\mu$ but has larger asymptotic variance than the sample mean.

Its asymptotic variance is

$$
\frac{\pi\sigma^2}{2n},
$$

whereas the mean has

$$
\frac{\sigma^2}{n}.
$$

Hence the asymptotic efficiency of the median relative to the mean is

$$
\frac{2}{\pi}.
$$
$stat102_m02_l9_s_5$,
50,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s06-robustness',
'theory',
'Efficiency versus robustness',
$stat102_m02_l9_s_6$
The sample mean is highly efficient under an exact normal model but sensitive to extreme contamination.

The median sacrifices some normal-model efficiency in exchange for greater robustness.

Estimator comparison therefore depends on the assumed data-generating environment, not only on ideal-model variance.
$stat102_m02_l9_s_6$,
60,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s07-finite-eff',
'theory',
'Finite-sample efficiency',
$stat102_m02_l9_s_7$
Finite-sample efficiency compares exact variance or MSE at a given sample size.

An estimator can have favourable asymptotic efficiency while performing poorly for moderate $n$.

Exact and asymptotic comparisons should therefore be reported separately.
$stat102_m02_l9_s_7$,
70,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s08-asym-var',
'theory',
'Asymptotic variance',
$stat102_m02_l9_s_8$
If

$$
\sqrt n(T_n-\theta)
\xrightarrow{d}
N(0,V(\theta)),
$$

then

$$
V(\theta)
$$

is the asymptotic variance coefficient.

For large $n$,

$$
\operatorname{Var}(T_n)
\approx
\frac{V(\theta)}{n}.
$$
$stat102_m02_l9_s_8$,
80,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s09-asym-re',
'theory',
'Asymptotic relative efficiency',
$stat102_m02_l9_s_9$
If

$$
\sqrt n(T_n-\theta)
\to_d N(0,V_T)
$$

and

$$
\sqrt n(S_n-\theta)
\to_d N(0,V_S),
$$

then one asymptotic relative efficiency measure is

$$
\operatorname{ARE}(T,S)
=
\frac{V_S}{V_T}.
$$
$stat102_m02_l9_s_9$,
90,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s10-mse-eff',
'theory',
'Efficiency when estimators are biased',
$stat102_m02_l9_s_10$
When bias differs, variance alone is insufficient.

A more relevant comparison may use

$$
\operatorname{MSE}_\theta(T_1)
$$

and

$$
\operatorname{MSE}_\theta(T_2).
$$

The preferred estimator can then vary with $\theta$.
$stat102_m02_l9_s_10$,
100,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s11-crossing',
'worked_example',
'Crossing MSE curves',
$stat102_m02_l9_s_11$
Suppose

$$
R_1(\theta)=1
$$

and

$$
R_2(\theta)=\theta^2.
$$

Then $T_2$ is preferable under squared-error loss when

$$
|\theta|<1,
$$

while $T_1$ is preferable when

$$
|\theta|>1.
$$

No uniform dominance exists.
$stat102_m02_l9_s_11$,
110,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s12-sample-size',
'theory',
'Efficiency as sample-size saving',
$stat102_m02_l9_s_12$
If one estimator has asymptotic variance coefficient $V_1$ and another $V_2$, then relative efficiency can be interpreted approximately as the ratio of sample sizes needed to achieve comparable precision.

This connects abstract variance ratios to practical study design.
$stat102_m02_l9_s_12$,
120,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s13-information-preview',
'theory',
'Preview of information bounds',
$stat102_m02_l9_s_13$
Later we will show that under regularity conditions, unbiased estimators satisfy a lower variance bound involving Fisher information:

$$
\operatorname{Var}_\theta(T)
\ge
\frac{1}{I_n(\theta)}.
$$

An estimator attaining the bound is efficient in a stronger information-theoretic sense.
$stat102_m02_l9_s_13$,
130,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s14-uniform',
'theory',
'Uniformly better estimators',
$stat102_m02_l9_s_14$
If

$$
\operatorname{MSE}_\theta(T_1)
\le
\operatorname{MSE}_\theta(T_2)
$$

for all $\theta$, with strict inequality somewhere, then $T_1$ dominates $T_2$ under squared-error loss.

This is stronger than having smaller risk at one parameter value.
$stat102_m02_l9_s_14$,
140,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s15-pareto',
'theory',
'Multiple criteria and Pareto comparisons',
$stat102_m02_l9_s_15$
An estimator can improve variance while worsening bias, robustness or computation.

When no method is uniformly superior across criteria, a Pareto viewpoint is useful:

a procedure is attractive if no other available procedure improves one criterion without worsening another.
$stat102_m02_l9_s_15$,
150,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s16-simulation',
'application',
'Empirical efficiency comparison',
$stat102_m02_l9_s_16$
Monte Carlo simulation can compare estimators by repeatedly computing:

- empirical bias;
- empirical variance;
- empirical MSE.

For increasing sample size, one may also inspect whether estimated variance ratios approach predicted asymptotic relative efficiency.
$stat102_m02_l9_s_16$,
160,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s17-design',
'application',
'Efficiency and experimental design',
$stat102_m02_l9_s_17$
Estimator efficiency is not determined solely by the estimator formula.

Design choices affect information.

Replication, allocation, clustering and measurement precision can all change estimator variance.

Thus efficient inference often requires both good procedures and good study design.
$stat102_m02_l9_s_17$,
170,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s18-finite-v-asym',
'theory',
'When asymptotic rankings disagree with finite-sample rankings',
$stat102_m02_l9_s_18$
Suppose estimator $T_n$ has lower asymptotic variance but larger finite-sample bias.

For small $n$, its MSE may exceed that of a competitor.

As $n$ grows, the asymptotic variance advantage may eventually dominate.

This is why “asymptotically efficient” should never be translated automatically into “best at every sample size.”
$stat102_m02_l9_s_18$,
180,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s19-misconception',
'misconception',
'Efficiency misconceptions',
$stat102_m02_l9_s_19$
Common errors include:

- comparing estimators of different targets;
- using variance ratios when biases differ;
- reversing relative-efficiency ratios;
- treating asymptotic efficiency as finite-sample dominance;
- ignoring robustness and model misspecification;
- assuming a low-variance estimator is efficient without specifying a comparison class.
$stat102_m02_l9_s_19$,
190,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'stat-ug-102-l09-s20-mastery',
'mastery_check',
'Lesson 9 mastery synthesis',
$stat102_m02_l9_s_20$
A learner has mastered this lesson when they can compute finite-sample and asymptotic relative efficiency, compare estimators using variance or MSE as appropriate and explain the distinction between local superiority, uniform dominance and asymptotic optimality.
$stat102_m02_l9_s_20$,
200,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s01-orientation',
'theory',
'Constructing estimators by matching model and sample moments',
$stat102_m02_l10_s_1$
The method of moments constructs estimators by equating theoretical moments to corresponding sample moments.

If the parameter is scalar and

$$
E_\theta[X]=m_1(\theta),
$$

set

$$
\bar X=m_1(\theta)
$$

and solve for $\theta$.
$stat102_m02_l10_s_1$,
10,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s02-raw-moments',
'theory',
'Raw sample moments',
$stat102_m02_l10_s_2$
The $k$th theoretical raw moment is

$$
\mu_k'(\theta)
=
E_\theta[X^k].
$$

Its sample analogue is

$$
M_k'
=
\frac1n\sum_{i=1}^nX_i^k.
$$

For a $p$-parameter model, method of moments typically matches the first $p$ moments.
$stat102_m02_l10_s_2$,
20,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s03-system',
'theory',
'Moment equations in multiparameter models',
$stat102_m02_l10_s_3$
If

$$
\theta=(\theta_1,\ldots,\theta_p),
$$

choose moment functions

$$
m_j(\theta)
=
E_\theta[g_j(X)].
$$

Solve

$$
\frac1n\sum_{i=1}^ng_j(X_i)
=
m_j(\theta),
\qquad
j=1,\ldots,p.
$$
$stat102_m02_l10_s_3$,
30,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s04-poisson',
'worked_example',
'Poisson method-of-moments estimator',
$stat102_m02_l10_s_4$
For

$$
X_i\sim\operatorname{Poisson}(\lambda),
$$

we have

$$
E[X]=\lambda.
$$

Matching the first moment gives

$$
\bar X=\lambda,
$$

hence

$$
\widehat\lambda_{\mathrm{MOM}}
=
\bar X.
$$
$stat102_m02_l10_s_4$,
40,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s05-exponential',
'worked_example',
'Exponential rate estimation',
$stat102_m02_l10_s_5$
For an exponential model parameterised by rate $\lambda$,

$$
E[X]=\frac1\lambda.
$$

Set

$$
\bar X=\frac1\lambda.
$$

Therefore

$$
\widehat\lambda_{\mathrm{MOM}}
=
\frac1{\bar X}.
$$

The nonlinear inversion means unbiasedness is not automatic.
$stat102_m02_l10_s_5$,
50,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s06-normal',
'derivation',
'Normal mean and variance by moments',
$stat102_m02_l10_s_6$
For

$$
X\sim N(\mu,\sigma^2),
$$

the first two raw moments satisfy

$$
E[X]=\mu,
$$

and

$$
E[X^2]=\mu^2+\sigma^2.
$$

Equating with sample moments gives

$$
\widehat\mu=\bar X
$$

and

$$
\widehat{\sigma^2}
=
\frac1n\sum X_i^2-\bar X^2.
$$
$stat102_m02_l10_s_6$,
60,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s07-uniform',
'worked_example',
'Uniform upper bound by moments',
$stat102_m02_l10_s_7$
For

$$
X\sim U(0,\theta),
$$

$$
E[X]=\frac\theta2.
$$

Hence

$$
\widehat\theta_{\mathrm{MOM}}
=
2\bar X.
$$

This estimator differs from the likelihood-based estimator, which will depend on the sample maximum.
$stat102_m02_l10_s_7$,
70,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s08-estimating-eq',
'theory',
'General estimating equations',
$stat102_m02_l10_s_8$
An estimating equation has form

$$
U_n(\theta)=0.
$$

Often

$$
U_n(\theta)
=
\sum_{i=1}^n
\psi(X_i,\theta).
$$

The estimator $\widehat\theta$ is defined as a solution to

$$
U_n(\widehat\theta)=0.
$$
$stat102_m02_l10_s_8$,
80,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s09-unbiased-eq',
'theory',
'Unbiased estimating equations',
$stat102_m02_l10_s_9$
A desirable property is

$$
E_\theta[
\psi(X,\theta)
]
=
0.
$$

Then

$$
E_\theta[
U_n(\theta)
]
=
0.
$$

Moment equations and likelihood score equations fit naturally into this framework.
$stat102_m02_l10_s_9$,
90,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s10-mean-eq',
'worked_example',
'Sample mean from an estimating equation',
$stat102_m02_l10_s_10$
To estimate $\mu$, use

$$
\psi(X_i,\mu)=X_i-\mu.
$$

Then

$$
U_n(\mu)
=
\sum_{i=1}^n(X_i-\mu).
$$

Solving

$$
U_n(\mu)=0
$$

gives

$$
\widehat\mu=\bar X.
$$
$stat102_m02_l10_s_10$,
100,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s11-bernoulli-eq',
'worked_example',
'Bernoulli estimating equation',
$stat102_m02_l10_s_11$
For Bernoulli data,

$$
\psi(X_i,p)=X_i-p.
$$

The estimating equation is

$$
\sum(X_i-p)=0.
$$

Thus

$$
\widehat p=\bar X.
$$

The same estimator arises from moments and later from likelihood.
$stat102_m02_l10_s_11$,
110,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s12-weighted-eq',
'theory',
'Weighted estimating equations',
$stat102_m02_l10_s_12$
More generally,

$$
U_n(\theta)
=
\sum_{i=1}^n
w_i(\theta)
\psi(X_i,\theta).
$$

Different weighting choices can change efficiency while preserving unbiasedness of the estimating function.
$stat102_m02_l10_s_12$,
120,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s13-multiple-roots',
'theory',
'Multiple roots and estimator definition',
$stat102_m02_l10_s_13$
An estimating equation may have more than one solution.

Then the statistical procedure must specify:

- which root is chosen;
- whether it lies in the parameter space;
- what happens when no admissible root exists.

An equation alone is not always a complete estimator definition.
$stat102_m02_l10_s_13$,
130,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s14-no-root',
'theory',
'Boundary and no-solution cases',
$stat102_m02_l10_s_14$
Sample moments can fall outside the range achievable by the theoretical moment map.

Then moment equations may have no admissible solution.

This reveals an important distinction between an algebraic equation and a well-defined estimator on the entire sample space.
$stat102_m02_l10_s_14$,
140,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s15-consistency',
'proof',
'Why method of moments is often consistent',
$stat102_m02_l10_s_15$
Suppose

$$
\bar g_n
=
\frac1n\sum g(X_i)
\xrightarrow{P}
m(\theta),
$$

and $m$ is continuously invertible.

Then

$$
\widehat\theta_{\mathrm{MOM}}
=
m^{-1}(\bar g_n)
\xrightarrow{P}
m^{-1}(m(\theta))
=
\theta.
$$

This follows from the law of large numbers and continuous mapping.
$stat102_m02_l10_s_15$,
150,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s16-delta-preview',
'theory',
'Asymptotic variance preview',
$stat102_m02_l10_s_16$
If

$$
\sqrt n(\bar g_n-m(\theta))
\to_d
N(0,\Omega),
$$

then a smooth inverse map can often produce

$$
\sqrt n(
\widehat\theta-\theta
)
$$

with an asymptotically normal distribution.

The delta method will formalise this in M08.
$stat102_m02_l10_s_16$,
160,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s17-mom-v-mle',
'theory',
'Method of moments versus likelihood',
$stat102_m02_l10_s_17$
Method of moments is often algebraically simple.

Maximum likelihood can be more efficient under a correctly specified parametric model.

However, likelihood may require numerical optimisation, while moment equations may remain easy to compute.

Estimator choice depends on theoretical and computational criteria.
$stat102_m02_l10_s_17$,
170,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s18-computation',
'application',
'Numerical solution of estimating equations',
$stat102_m02_l10_s_18$
When closed forms do not exist, solve

$$
U_n(\theta)=0
$$

numerically using methods such as:

- Newton–Raphson;
- secant methods;
- bracketed root finding.

Numerical convergence must be checked independently from statistical consistency.
$stat102_m02_l10_s_18$,
180,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s19-misconception',
'misconception',
'Method-of-moments misconceptions',
$stat102_m02_l10_s_19$
Common errors include:

- using too few equations for the number of unknown parameters;
- solving for inadmissible parameter values;
- assuming moment estimators are unbiased;
- confusing numerical root convergence with statistical consistency;
- failing to check uniqueness;
- believing MOM and MLE must coincide.
$stat102_m02_l10_s_19$,
190,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'stat-ug-102-l10-s20-mastery',
'mastery_check',
'Lesson 10 mastery synthesis',
$stat102_m02_l10_s_20$
A learner has mastered this lesson when they can derive method-of-moments estimators, formulate unbiased estimating equations, analyse existence and uniqueness of solutions and prove consistency using the law of large numbers and continuous mapping.
$stat102_m02_l10_s_20$,
200,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s01-orientation',
'practice',
'Problem-class strategy',
$stat102_m02_l11_s_1$
For every finite-sample estimation problem:

1. identify the target;
2. identify the estimator;
3. compute expectation;
4. compute variance;
5. derive bias and MSE;
6. compare alternatives;
7. check parameter-space restrictions;
8. state whether conclusions are exact or asymptotic.

This workflow prevents criterion switching midway through a solution.
$stat102_m02_l11_s_1$,
10,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s02-p1',
'worked_example',
'Problem 1: compare X₁ and X̄',
$stat102_m02_l11_s_2$
Suppose iid observations have mean $\mu$ and variance $\sigma^2$.

Both

$$
T_1=X_1
$$

and

$$
T_2=\bar X
$$

are unbiased for $\mu$.

Their variances are

$$
\sigma^2
$$

and

$$
\frac{\sigma^2}{n}.
$$

Therefore $T_2$ is more efficient for $n>1$.
$stat102_m02_l11_s_2$,
20,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s03-p2',
'worked_example',
'Problem 2: bias of the naive sample variance',
$stat102_m02_l11_s_3$
Let

$$
V_n
=
\frac1n\sum(X_i-\bar X)^2.
$$

Since

$$
E\left[\sum(X_i-\bar X)^2\right]
=
(n-1)\sigma^2,
$$

we have

$$
E[V_n]
=
\frac{n-1}{n}\sigma^2.
$$

Hence bias is

$$
-\frac{\sigma^2}{n}.
$$
$stat102_m02_l11_s_3$,
30,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s04-p3',
'worked_example',
'Problem 3: MSE comparison with a biased estimator',
$stat102_m02_l11_s_4$
Suppose

$$
T_1
$$

is unbiased with variance $4$.

Suppose

$$
T_2
$$

has bias $1$ and variance $1$.

Then

$$
\operatorname{MSE}(T_1)=4,
$$

while

$$
\operatorname{MSE}(T_2)=1+1=2.
$$

Under squared-error loss, $T_2$ is preferable despite bias.
$stat102_m02_l11_s_4$,
40,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s05-p4',
'worked_example',
'Problem 4: consistency by Chebyshev',
$stat102_m02_l11_s_5$
Suppose

$$
E[T_n]=\theta
$$

and

$$
\operatorname{Var}(T_n)=\frac{C}{n}.
$$

Then

$$
P(
|T_n-\theta|>\varepsilon
)
\le
\frac{C}{n\varepsilon^2}
\to0.
$$

Hence

$$
T_n\xrightarrow{P}\theta.
$$
$stat102_m02_l11_s_5$,
50,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s06-p5',
'worked_example',
'Problem 5: biased but consistent',
$stat102_m02_l11_s_6$
Let

$$
T_n
=
\frac{n}{n+1}\bar X_n.
$$

Bias is

$$
-\frac{\mu}{n+1}
\to0.
$$

Variance is

$$
\left(\frac{n}{n+1}\right)^2\frac{\sigma^2}{n}
\to0.
$$

Thus MSE tends to zero and $T_n$ is consistent.
$stat102_m02_l11_s_6$,
60,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s07-p6',
'worked_example',
'Problem 6: nonlinear plug-in bias',
$stat102_m02_l11_s_7$
If

$$
E[\bar X]=\mu
$$

and

$$
\operatorname{Var}(\bar X)=\frac{\sigma^2}{n},
$$

then

$$
E[\bar X^2]
=
\mu^2+\frac{\sigma^2}{n}.
$$

Therefore $\bar X^2$ is biased for $\mu^2$.

If $\sigma^2$ is known, subtracting $\sigma^2/n$ removes the bias exactly.
$stat102_m02_l11_s_7$,
70,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s08-p7',
'worked_example',
'Problem 7: inverse-variance combination',
$stat102_m02_l11_s_8$
Suppose independent unbiased estimators satisfy

$$
\operatorname{Var}(T_1)=v_1,
\qquad
\operatorname{Var}(T_2)=v_2.
$$

The minimum-variance unbiased linear combination is

$$
T^*
=
\frac{T_1/v_1+T_2/v_2}
{1/v_1+1/v_2}.
$$
$stat102_m02_l11_s_8$,
80,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s09-p8',
'worked_example',
'Problem 8: method of moments for U(0,θ)',
$stat102_m02_l11_s_9$
Since

$$
E[X]=\frac\theta2,
$$

set

$$
\bar X=\frac\theta2.
$$

Then

$$
\widehat\theta_{\mathrm{MOM}}
=
2\bar X.
$$

Because $E[\bar X]=\theta/2$, this estimator is unbiased.
$stat102_m02_l11_s_9$,
90,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s10-p9',
'worked_example',
'Problem 9: MOM for exponential rate',
$stat102_m02_l11_s_10$
If

$$
E[X]=1/\lambda,
$$

then

$$
\widehat\lambda
=
1/\bar X.
$$

Although $\bar X$ is unbiased for $1/\lambda$, the nonlinear reciprocal need not be unbiased for $\lambda$.

This is a direct application of transformation-bias reasoning.
$stat102_m02_l11_s_10$,
100,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s11-p10',
'worked_example',
'Problem 10: relative efficiency',
$stat102_m02_l11_s_11$
Suppose

$$
\operatorname{Var}(T_1)=\frac{2}{n},
$$

and

$$
\operatorname{Var}(T_2)=\frac{5}{n}.
$$

Using

$$
\operatorname{RE}(T_1,T_2)
=
\frac{\operatorname{Var}(T_2)}
{\operatorname{Var}(T_1)},
$$

we obtain

$$
\operatorname{RE}(T_1,T_2)=\frac52.
$$
$stat102_m02_l11_s_11$,
110,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s12-p11',
'worked_example',
'Problem 11: risk curves that cross',
$stat102_m02_l11_s_12$
Let

$$
R_1(\theta)=1
$$

and

$$
R_2(\theta)=\theta^2.
$$

Then $R_2<R_1$ when

$$
|\theta|<1.
$$

But $R_1<R_2$ when

$$
|\theta|>1.
$$

Thus neither procedure dominates globally.
$stat102_m02_l11_s_12$,
120,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s13-p12',
'worked_example',
'Problem 12: consistent transformation',
$stat102_m02_l11_s_13$
Suppose

$$
T_n\xrightarrow{P}\theta>0.
$$

Because $g(x)=\log x$ is continuous at $\theta$,

$$
\log T_n
\xrightarrow{P}
\log\theta.
$$

Therefore $\log T_n$ is consistent for $\log\theta$.
$stat102_m02_l11_s_13$,
130,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s14-p13',
'worked_example',
'Problem 13: sample variance consistency',
$stat102_m02_l11_s_14$
Use

$$
S_n^2
=
\frac{n}{n-1}
\left[
\frac1n\sum X_i^2-\bar X_n^2
\right].
$$

By LLN,

$$
\frac1n\sum X_i^2\to_P E[X^2]
$$

and

$$
\bar X_n^2\to_P\mu^2.
$$

Hence

$$
S_n^2\to_P\sigma^2.
$$
$stat102_m02_l11_s_14$,
140,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s15-p14',
'worked_example',
'Problem 14: identify insufficient comparison criterion',
$stat102_m02_l11_s_15$
Suppose estimator $T_1$ has lower variance than $T_2$, but $T_1$ is biased while $T_2$ is unbiased.

A variance-only comparison is insufficient.

The appropriate next step is to compute

$$
\operatorname{MSE}_\theta(T_1)
$$

and

$$
\operatorname{MSE}_\theta(T_2).
$$
$stat102_m02_l11_s_15$,
150,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s16-p15',
'worked_example',
'Problem 15: estimating-equation solution',
$stat102_m02_l11_s_16$
Suppose

$$
U_n(\theta)
=
\sum_{i=1}^n(X_i-\theta).
$$

Set

$$
U_n(\theta)=0.
$$

Then

$$
n\bar X-n\theta=0,
$$

so

$$
\widehat\theta=\bar X.
$$
$stat102_m02_l11_s_16$,
160,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s17-p16',
'application',
'Problem-class computational verification',
$stat102_m02_l11_s_17$
For selected problems, verify symbolic results numerically by Monte Carlo simulation.

The required order is:

1. derive the theoretical bias, variance or MSE;
2. simulate repeatedly;
3. compare empirical results against theory.

Computation is a verification layer, not a substitute for derivation.
$stat102_m02_l11_s_17$,
170,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s18-p18',
'practice',
'Challenge: show inconsistency despite unbiasedness',
$stat102_m02_l11_s_18$
Let

$$
T_n=X_n
$$

for iid observations with mean $\mu$ and nonzero variance.

Then

$$
E[T_n]=\mu,
$$

so $T_n$ is unbiased.

But its distribution does not concentrate around $\mu$ as $n$ grows.

Hence it is not consistent.
$stat102_m02_l11_s_18$,
180,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s19-misconception',
'misconception',
'Problem-class failure modes',
$stat102_m02_l11_s_19$
Frequent failure modes include:

- comparing different estimands;
- calculating bias from observed numerical error;
- forgetting squared bias in MSE;
- claiming consistency from bias alone;
- using asymptotic variance as an exact finite-sample result;
- failing to check admissible parameter values after solving a moment equation.
$stat102_m02_l11_s_19$,
190,
'draft'
);

insert into public.academic_lesson_sections
(lesson_id,section_key,section_type,title,body,sort_order,lifecycle_status)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'stat-ug-102-l11-s20-mastery',
'mastery_check',
'M02 mastery synthesis',
$stat102_m02_l11_s_20$
A learner has mastered M02 when they can independently evaluate an estimator through

$$
\operatorname{Bias},
\quad
\operatorname{Var},
\quad
\operatorname{SE},
\quad
\operatorname{MSE},
\quad
\text{consistency},
\quad
\text{efficiency},
$$

construct estimators through moments or estimating equations and justify every comparison criterion mathematically.
$stat102_m02_l11_s_20$,
200,
'draft'
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'teaching_strategy',
'M02 · L6 · Teaching progression',
$stat102_m02_l6_ti_1$
Move from expectation to bias, then unbiasedness, nonlinear transformation bias, corrections and asymptotic bias.
$stat102_m02_l6_ti_1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'explanation_variant',
'M02 · L6 · Alternative explanation',
$stat102_m02_l6_ti_2$
Use sampling-distribution centres: unbiased means the centre equals the target across repeated samples.
$stat102_m02_l6_ti_2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'misconception',
'M02 · L6 · Misconception diagnostic',
$stat102_m02_l6_ti_3$
Ask whether one estimate above theta proves positive bias.
$stat102_m02_l6_ti_3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'diagnostic_question',
'M02 · L6 · Mathematical diagnostic',
$stat102_m02_l6_ti_4$
Derive bias of the divisor-n sample variance estimator.
$stat102_m02_l6_ti_4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'intervention_strategy',
'M02 · L6 · Intervention strategy',
$stat102_m02_l6_ti_5$
Require E_theta[T] before any claim about bias.
$stat102_m02_l6_ti_5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'socratic_sequence',
'M02 · L6 · Socratic sequence',
$stat102_m02_l6_ti_6$
What is the target? What is the estimator expectation? What is their difference?
$stat102_m02_l6_ti_6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'diagnostic_question',
'M02 · L6 · Transformation diagnostic',
$stat102_m02_l6_ti_7$
Show why Xbar² is biased for mu².
$stat102_m02_l6_ti_7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'explanation_variant',
'M02 · L6 · Counterexample protocol',
$stat102_m02_l6_ti_8$
Use an unbiased but high-variance estimator to separate unbiasedness from optimality.
$stat102_m02_l6_ti_8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'teaching_strategy',
'M02 · L6 · Proof emphasis',
$stat102_m02_l6_ti_9$
Require unbiasedness to hold for every theta, not a single convenient point.
$stat102_m02_l6_ti_9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'dcf7cfec-587c-4b5c-9ad9-7236d5124ddc'::uuid,
'mastery_criterion',
'M02 · L6 · Mastery criterion',
$stat102_m02_l6_ti_10$
Learner computes, interprets and corrects bias without confusing it with observed error.
$stat102_m02_l6_ti_10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'teaching_strategy',
'M02 · L7 · Teaching progression',
$stat102_m02_l7_ti_1$
Variance to SE to MSE, then bias-variance trade-off and estimator combinations.
$stat102_m02_l7_ti_1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'explanation_variant',
'M02 · L7 · Alternative explanation',
$stat102_m02_l7_ti_2$
Separate spread around estimator expectation from distance to the target.
$stat102_m02_l7_ti_2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'misconception',
'M02 · L7 · Misconception diagnostic',
$stat102_m02_l7_ti_3$
Ask whether lower variance always implies lower MSE.
$stat102_m02_l7_ti_3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'diagnostic_question',
'M02 · L7 · Mathematical diagnostic',
$stat102_m02_l7_ti_4$
Prove MSE = variance + bias squared.
$stat102_m02_l7_ti_4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'intervention_strategy',
'M02 · L7 · Intervention strategy',
$stat102_m02_l7_ti_5$
Use units to distinguish variance, SE and MSE.
$stat102_m02_l7_ti_5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'socratic_sequence',
'M02 · L7 · Socratic sequence',
$stat102_m02_l7_ti_6$
Where is the sampling distribution centred, how wide is it, and how far is the centre from the target?
$stat102_m02_l7_ti_6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'diagnostic_question',
'M02 · L7 · Combination diagnostic',
$stat102_m02_l7_ti_7$
Derive the optimal weight for two independent unbiased estimators.
$stat102_m02_l7_ti_7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'explanation_variant',
'M02 · L7 · Risk geometry',
$stat102_m02_l7_ti_8$
Use bias and variance as orthogonal contributors to squared-error risk.
$stat102_m02_l7_ti_8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'teaching_strategy',
'M02 · L7 · Computation protocol',
$stat102_m02_l7_ti_9$
Verify MSE decomposition empirically only after analytic derivation.
$stat102_m02_l7_ti_9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'adcf0843-caa4-4fe2-bfe0-f45aa2247f01'::uuid,
'mastery_criterion',
'M02 · L7 · Mastery criterion',
$stat102_m02_l7_ti_10$
Learner compares estimators by the correct precision/risk criterion.
$stat102_m02_l7_ti_10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'teaching_strategy',
'M02 · L8 · Teaching progression',
$stat102_m02_l8_ti_1$
Define convergence in probability, then prove consistency using Chebyshev, LLN, MSE and continuous mapping.
$stat102_m02_l8_ti_1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'explanation_variant',
'M02 · L8 · Alternative explanation',
$stat102_m02_l8_ti_2$
Describe consistency as sampling distributions collapsing around the target as n grows.
$stat102_m02_l8_ti_2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'misconception',
'M02 · L8 · Misconception diagnostic',
$stat102_m02_l8_ti_3$
Ask whether every unbiased estimator is consistent.
$stat102_m02_l8_ti_3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'diagnostic_question',
'M02 · L8 · Mathematical diagnostic',
$stat102_m02_l8_ti_4$
Prove Xbar is consistent using Chebyshev.
$stat102_m02_l8_ti_4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'intervention_strategy',
'M02 · L8 · Intervention strategy',
$stat102_m02_l8_ti_5$
Force epsilon-probability notation whenever consistency claims become vague.
$stat102_m02_l8_ti_5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'socratic_sequence',
'M02 · L8 · Socratic sequence',
$stat102_m02_l8_ti_6$
What probability must tend to zero for every epsilon?
$stat102_m02_l8_ti_6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'diagnostic_question',
'M02 · L8 · Transformation diagnostic',
$stat102_m02_l8_ti_7$
Use continuous mapping to prove a transformed estimator is consistent.
$stat102_m02_l8_ti_7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'explanation_variant',
'M02 · L8 · Counterexample protocol',
$stat102_m02_l8_ti_8$
Use T_n=X_1 to show unbiasedness without consistency.
$stat102_m02_l8_ti_8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'teaching_strategy',
'M02 · L8 · Asymptotic discipline',
$stat102_m02_l8_ti_9$
Separate consistency, rate, asymptotic distribution and finite-sample bias.
$stat102_m02_l8_ti_9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'd254db7c-7ea7-4ff5-b058-71c325cbbf65'::uuid,
'mastery_criterion',
'M02 · L8 · Mastery criterion',
$stat102_m02_l8_ti_10$
Learner proves consistency by multiple rigorous routes and distinguishes modes of convergence.
$stat102_m02_l8_ti_10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'teaching_strategy',
'M02 · L9 · Teaching progression',
$stat102_m02_l9_ti_1$
Start with unbiased variance comparison, then relative efficiency, asymptotic efficiency, MSE and robustness.
$stat102_m02_l9_ti_1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'explanation_variant',
'M02 · L9 · Alternative explanation',
$stat102_m02_l9_ti_2$
Interpret efficiency as information use per observation or sample-size saving.
$stat102_m02_l9_ti_2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'misconception',
'M02 · L9 · Misconception diagnostic',
$stat102_m02_l9_ti_3$
Ask whether asymptotically efficient means uniformly best for all n.
$stat102_m02_l9_ti_3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'diagnostic_question',
'M02 · L9 · Mathematical diagnostic',
$stat102_m02_l9_ti_4$
Compute exact relative efficiency of Xbar versus X1.
$stat102_m02_l9_ti_4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'intervention_strategy',
'M02 · L9 · Intervention strategy',
$stat102_m02_l9_ti_5$
Require same estimand and stated comparison convention before calculating efficiency.
$stat102_m02_l9_ti_5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'socratic_sequence',
'M02 · L9 · Socratic sequence',
$stat102_m02_l9_ti_6$
Are the estimators unbiased? Is the comparison finite-sample or asymptotic? Which risk is being minimised?
$stat102_m02_l9_ti_6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'diagnostic_question',
'M02 · L9 · Crossing-risk diagnostic',
$stat102_m02_l9_ti_7$
Determine regions where each of two MSE curves is smaller.
$stat102_m02_l9_ti_7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'explanation_variant',
'M02 · L9 · Robustness protocol',
$stat102_m02_l9_ti_8$
Contrast mean and median under normality and contamination.
$stat102_m02_l9_ti_8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'teaching_strategy',
'M02 · L9 · Information preview',
$stat102_m02_l9_ti_9$
Connect low variance to the later Cramer-Rao information bound without using it prematurely.
$stat102_m02_l9_ti_9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'59868a21-0852-4aef-b586-3b254fc75275'::uuid,
'mastery_criterion',
'M02 · L9 · Mastery criterion',
$stat102_m02_l9_ti_10$
Learner makes precise finite-sample and asymptotic efficiency claims with correct denominators.
$stat102_m02_l9_ti_10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'teaching_strategy',
'M02 · L10 · Teaching progression',
$stat102_m02_l10_ti_1$
Moment matching first, then multiparameter systems, estimating equations, existence, uniqueness and consistency.
$stat102_m02_l10_ti_1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'explanation_variant',
'M02 · L10 · Alternative explanation',
$stat102_m02_l10_ti_2$
Describe MOM as forcing empirical summaries to imitate their theoretical counterparts.
$stat102_m02_l10_ti_2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'misconception',
'M02 · L10 · Misconception diagnostic',
$stat102_m02_l10_ti_3$
Ask whether a moment-equation solution outside Theta is a valid estimator.
$stat102_m02_l10_ti_3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'diagnostic_question',
'M02 · L10 · Mathematical diagnostic',
$stat102_m02_l10_ti_4$
Derive MOM estimators for Poisson, exponential, normal and uniform models.
$stat102_m02_l10_ti_4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'intervention_strategy',
'M02 · L10 · Intervention strategy',
$stat102_m02_l10_ti_5$
Count unknown parameters and independent equations before solving.
$stat102_m02_l10_ti_5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'socratic_sequence',
'M02 · L10 · Socratic sequence',
$stat102_m02_l10_ti_6$
Which model moment depends on theta and what is its sample analogue?
$stat102_m02_l10_ti_6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'diagnostic_question',
'M02 · L10 · Consistency diagnostic',
$stat102_m02_l10_ti_7$
Prove MOM consistency using LLN and continuous mapping.
$stat102_m02_l10_ti_7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'explanation_variant',
'M02 · L10 · Estimating-equation protocol',
$stat102_m02_l10_ti_8$
Write U_n(theta)=0 and interpret expectation-zero structure.
$stat102_m02_l10_ti_8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'teaching_strategy',
'M02 · L10 · Numerical protocol',
$stat102_m02_l10_ti_9$
Separate root-finder convergence from statistical estimator consistency.
$stat102_m02_l10_ti_9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'7642cacb-9972-44b4-b01f-5f3306fd9000'::uuid,
'mastery_criterion',
'M02 · L10 · Mastery criterion',
$stat102_m02_l10_ti_10$
Learner constructs and analyses MOM and general estimating-equation estimators.
$stat102_m02_l10_ti_10$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
100
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'teaching_strategy',
'M02 · L11 · Problem-class progression',
$stat102_m02_l11_ti_1$
Require target → expectation → variance → bias → MSE → consistency → efficiency in that order.
$stat102_m02_l11_ti_1$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
10
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'explanation_variant',
'M02 · L11 · Alternative explanation',
$stat102_m02_l11_ti_2$
Use a decision tree for choosing the correct estimator-comparison criterion.
$stat102_m02_l11_ti_2$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
20
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'misconception',
'M02 · L11 · Misconception diagnostic',
$stat102_m02_l11_ti_3$
Present a variance-only comparison with biased estimators and ask what is missing.
$stat102_m02_l11_ti_3$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
30
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'diagnostic_question',
'M02 · L11 · Mathematical diagnostic',
$stat102_m02_l11_ti_4$
Solve an end-to-end estimator comparison without prompts.
$stat102_m02_l11_ti_4$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
40
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'intervention_strategy',
'M02 · L11 · Intervention strategy',
$stat102_m02_l11_ti_5$
When algebra begins before the estimand is named, restart the solution.
$stat102_m02_l11_ti_5$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
50
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'socratic_sequence',
'M02 · L11 · Socratic sequence',
$stat102_m02_l11_ti_6$
What is being estimated, what is random, what criterion is being evaluated, and is the result exact?
$stat102_m02_l11_ti_6$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
60
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'diagnostic_question',
'M02 · L11 · Proof diagnostic',
$stat102_m02_l11_ti_7$
Construct one unbiased-but-inconsistent and one biased-but-consistent estimator.
$stat102_m02_l11_ti_7$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
70
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'explanation_variant',
'M02 · L11 · Computation protocol',
$stat102_m02_l11_ti_8$
Use Monte Carlo as verification of exact derivations.
$stat102_m02_l11_ti_8$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
80
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'teaching_strategy',
'M02 · L11 · Exam protocol',
$stat102_m02_l11_ti_9$
Demand assumptions, derivation, conclusion and interpretation in every full solution.
$stat102_m02_l11_ti_9$,
'tutor_and_ai',
'undergraduate',
5,
'draft',
90
);

insert into public.academic_teaching_intelligence
(lesson_id,intelligence_type,title,body,intended_for,learner_level,rigor_level,lifecycle_status,sort_order)
values(
'9d712d16-3036-424a-b29d-20ca327ec740'::uuid,
'mastery_criterion',
'M02 · L11 · Mastery criterion',
$stat102_m02_l11_ti_10$
Learner solves unfamiliar finite-sample estimation problems independently and defensibly.
$stat102_m02_l11_ti_10$,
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
begin

  select count(*)
  into v_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M02';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M02';

  select min(c),max(c)
  into v_min_sections,v_max_sections
  from (
    select l.id,count(s.id)c
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    left join public.academic_lesson_sections s on s.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M02'
    group by l.id
  )q;

  select min(c),max(c)
  into v_min_ti,v_max_ti
  from (
    select l.id,count(ti.id)c
    from public.academic_lessons l
    join public.academic_course_modules m on m.id=l.module_id
    left join public.academic_teaching_intelligence ti on ti.lesson_id=l.id
    where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
      and m.module_key='M02'
    group by l.id
  )q;

  if v_sections<>120
     or v_ti<>60
     or v_min_sections<>20
     or v_max_sections<>20
     or v_min_ti<>10
     or v_max_ti<>10
  then
    raise exception
      'M02 verification failed sections=% ti=% min_sections=% max_sections=% min_ti=% max_ti=%',
      v_sections,v_ti,v_min_sections,v_max_sections,v_min_ti,v_max_ti;
  end if;

end;
$verify$;

commit;
