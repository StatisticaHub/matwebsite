
-- ============================================================
-- STAT-UG-102 · Statistical Inference
-- M04 · Information, Sufficiency & Optimal Estimation
-- Scholarly Teaching Pack v1
--
-- L18-L23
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
    and m.module_key='M04'
    and l.lesson_number between 18 and 23
    and l.lifecycle_status='draft';

  if v_lessons <> 6 then
    raise exception
      'STAT-UG-102 M04 expected 6 draft lessons, found %',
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
    and m.module_key='M04';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04';

  if v_sections <> 0 or v_ti <> 0 then
    raise exception
      'STAT-UG-102 M04 requires empty content shells. sections=%, TI=%',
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s01-orientation',
  'orientation',
  'Why information places a lower bound on variance',
  $stat102_m04_l18_s1$
Suppose an estimator $T$ is unbiased for a target $\tau(\theta)$.

It is natural to ask whether its variance can be made arbitrarily small.

Under regularity conditions, the answer is no.

The Cramér–Rao information inequality states that

$$
\operatorname{Var}_\theta(T)
\ge
\frac{[\tau'(\theta)]^2}{I_n(\theta)},
$$

where $I_n(\theta)$ is the Fisher information in the sample.

The result converts information about the likelihood into a fundamental lower bound on estimation uncertainty.
$stat102_m04_l18_s1$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s02-setup',
  'theory',
  'Regular one-parameter setup',
  $stat102_m04_l18_s2$
Let

$$
X\sim f(x;\theta),
\qquad
\theta\in\Theta\subset\mathbb R,
$$

and let $T=T(X)$ estimate $\tau(\theta)$.

Assume enough regularity that differentiation can pass through integration and that the support does not vary problematically with $\theta$.

Define the score

$$
U(\theta)
=
\frac{\partial}{\partial\theta}
\log f(X;\theta).
$$

Under regularity,

$$
E_\theta[U(\theta)]=0
$$

and

$$
I(\theta)=E_\theta[U(\theta)^2].
$$
$stat102_m04_l18_s2$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s03-regularity',
  'theory',
  'Regularity assumptions behind the inequality',
  $stat102_m04_l18_s3$
The classical Cramér–Rao inequality is not assumption-free.

Typical requirements include:

- differentiability of $f(x;\theta)$ in $\theta$;
- parameter-independent support, or conditions controlling moving support;
- finite Fisher information;
- justified interchange of differentiation and integration;
- existence of the moments being used.

Irregular models can violate the classical bound or require a modified form.
$stat102_m04_l18_s3$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s04-score-mean',
  'proof',
  'The score has mean zero',
  $stat102_m04_l18_s4$
Because

$$
\int f(x;\theta)\,dx=1,
$$

differentiate with respect to $\theta$:

$$
\int
\frac{\partial f(x;\theta)}{\partial\theta}
\,dx
=
0.
$$

Now

$$
\frac{\partial f}{\partial\theta}
=
f(x;\theta)
\frac{\partial}{\partial\theta}
\log f(x;\theta).
$$

Therefore

$$
E_\theta[U(\theta)]
=
0.
$$
$stat102_m04_l18_s4$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s05-cov-identity',
  'proof',
  'The key covariance identity',
  $stat102_m04_l18_s5$
Suppose

$$
E_\theta[T]=\tau(\theta).
$$

Differentiate:

$$
\frac{d}{d\theta}
E_\theta[T]
=
\tau'(\theta).
$$

Under regularity,

$$
\tau'(\theta)
=
\int
T(x)
\frac{\partial f(x;\theta)}
{\partial\theta}
dx.
$$

Using

$$
\frac{\partial f}{\partial\theta}
=
fU,
$$

we obtain

$$
\tau'(\theta)
=
E_\theta[TU].
$$

Since $E[U]=0$,

$$
E[TU]
=
\operatorname{Cov}(T,U).
$$

Thus

$$
\operatorname{Cov}_\theta(T,U)
=
\tau'(\theta).
$$
$stat102_m04_l18_s5$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s06-cr-proof',
  'proof',
  'Proof of the scalar Cramér–Rao inequality',
  $stat102_m04_l18_s6$
By Cauchy–Schwarz,

$$
\operatorname{Cov}(T,U)^2
\le
\operatorname{Var}(T)
\operatorname{Var}(U).
$$

From the previous identity,

$$
\operatorname{Cov}(T,U)
=
\tau'(\theta).
$$

Under regularity,

$$
\operatorname{Var}(U)
=
I(\theta).
$$

Therefore

$$
[\tau'(\theta)]^2
\le
\operatorname{Var}(T)I(\theta).
$$

Rearranging,

$$
\boxed{
\operatorname{Var}_\theta(T)
\ge
\frac{[\tau'(\theta)]^2}
{I(\theta)}
}.
$$
$stat102_m04_l18_s6$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s07-identity-target',
  'theory',
  'Estimating the parameter itself',
  $stat102_m04_l18_s7$
For the identity target

$$
\tau(\theta)=\theta,
$$

we have

$$
\tau'(\theta)=1.
$$

Hence every unbiased estimator satisfying the regularity assumptions obeys

$$
\operatorname{Var}_\theta(T)
\ge
\frac1{I(\theta)}.
$$

For $n$ iid observations,

$$
I_n(\theta)
=
nI_1(\theta),
$$

so

$$
\operatorname{Var}_\theta(T)
\ge
\frac1{nI_1(\theta)}.
$$
$stat102_m04_l18_s7$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s08-iid-info',
  'derivation',
  'Why the bound improves at rate 1/n',
  $stat102_m04_l18_s8$
For iid observations,

$$
U_n(\theta)
=
\sum_{i=1}^n U_i(\theta).
$$

Independence and $E[U_i]=0$ give

$$
I_n(\theta)
=
\operatorname{Var}
\left(
\sum_{i=1}^n U_i
\right)
=
nI_1(\theta).
$$

Thus the information bound becomes

$$
\frac1{I_n(\theta)}
=
\frac1{nI_1(\theta)}.
$$

The associated standard-deviation scale is therefore of order

$$
n^{-1/2}.
$$
$stat102_m04_l18_s8$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s09-bernoulli',
  'worked_example',
  'Bernoulli information bound',
  $stat102_m04_l18_s9$
For one Bernoulli observation,

$$
I_1(p)
=
\frac1{p(1-p)}.
$$

For $n$ observations,

$$
I_n(p)
=
\frac n{p(1-p)}.
$$

Hence any unbiased estimator $T$ of $p$ satisfies

$$
\operatorname{Var}(T)
\ge
\frac{p(1-p)}n.
$$

The sample proportion has exactly this variance:

$$
\operatorname{Var}(\bar X)
=
\frac{p(1-p)}n.
$$

So the bound is attained.
$stat102_m04_l18_s9$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s10-poisson',
  'worked_example',
  'Poisson information bound',
  $stat102_m04_l18_s10$
For

$$
X_i\sim\operatorname{Poisson}(\lambda),
$$

the information in one observation is

$$
I_1(\lambda)=\frac1\lambda.
$$

Therefore

$$
I_n(\lambda)=\frac n\lambda.
$$

Any unbiased estimator of $\lambda$ must satisfy

$$
\operatorname{Var}(T)
\ge
\frac{\lambda}{n}.
$$

Since

$$
\operatorname{Var}(\bar X)
=
\frac{\lambda}{n},
$$

the sample mean attains the bound.
$stat102_m04_l18_s10$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s11-normal-mean',
  'worked_example',
  'Normal mean information bound',
  $stat102_m04_l18_s11$
Suppose

$$
X_i\sim N(\mu,\sigma^2),
$$

with known $\sigma^2$.

Then

$$
I_n(\mu)
=
\frac n{\sigma^2}.
$$

Hence

$$
\operatorname{Var}(T)
\ge
\frac{\sigma^2}{n}
$$

for every unbiased estimator of $\mu$ satisfying the assumptions.

Because

$$
\operatorname{Var}(\bar X)
=
\frac{\sigma^2}{n},
$$

the sample mean is efficient in the Cramér–Rao sense.
$stat102_m04_l18_s11$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s12-exponential',
  'worked_example',
  'Exponential rate bound',
  $stat102_m04_l18_s12$
For rate $\lambda$,

$$
I_n(\lambda)
=
\frac n{\lambda^2}.
$$

Therefore an unbiased estimator $T$ of $\lambda$ must satisfy

$$
\operatorname{Var}(T)
\ge
\frac{\lambda^2}{n}.
$$

The usual MLE

$$
\widehat\lambda_{\mathrm{MLE}}
=
\frac1{\bar X}
$$

is not finite-sample unbiased, so the elementary unbiased-estimator form of the bound cannot be applied to it directly.
$stat102_m04_l18_s12$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s13-transformed-target',
  'derivation',
  'Bounds for transformed targets',
  $stat102_m04_l18_s13$
Suppose the target is

$$
\tau(\theta)=g(\theta).
$$

Then

$$
\tau'(\theta)=g'(\theta).
$$

The Cramér–Rao inequality becomes

$$
\operatorname{Var}(T)
\ge
\frac{
[g'(\theta)]^2
}{
I(\theta)
}.
$$

Thus the lower bound changes with the target scale.

Information alone is not enough; the derivative of the estimand matters.
$stat102_m04_l18_s13$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s14-reparam',
  'theory',
  'Consistency under reparameterisation',
  $stat102_m04_l18_s14$
Suppose

$$
\eta=g(\theta)
$$

is one-to-one.

Fisher information transforms as

$$
I_\eta(\eta)
=
I_\theta(\theta)
\left(
\frac{d\theta}{d\eta}
\right)^2.
$$

Meanwhile

$$
\frac{d\tau}{d\eta}
=
\frac{d\tau}{d\theta}
\frac{d\theta}{d\eta}.
$$

Therefore the Cramér–Rao lower bound transforms consistently across smooth parameterisations.
$stat102_m04_l18_s14$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s15-equality-preview',
  'theory',
  'When can the bound be attained?',
  $stat102_m04_l18_s15$
The proof uses Cauchy–Schwarz.

Equality therefore requires equality in Cauchy–Schwarz.

For scalar variables this occurs when, almost surely,

$$
T-\tau(\theta)
=
a(\theta)U(\theta)
$$

for some function $a(\theta)$.

This strong structural requirement explains why the information bound is not automatically attainable.

Lesson 19 develops the equality condition in detail.
$stat102_m04_l18_s15$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s16-biased-bound',
  'derivation',
  'A biased-estimator version of the bound',
  $stat102_m04_l18_s16$
Suppose $T$ estimates $\theta$ with bias

$$
b(\theta)
=
E_\theta[T]-\theta.
$$

Then

$$
E_\theta[T]
=
\theta+b(\theta).
$$

Differentiating gives

$$
\frac{d}{d\theta}E_\theta[T]
=
1+b'(\theta).
$$

The same covariance argument yields

$$
\operatorname{Var}_\theta(T)
\ge
\frac{
[1+b'(\theta)]^2
}{
I(\theta)
}.
$$

This does not imply unbiased estimators are always preferable; MSE must still account for squared bias.
$stat102_m04_l18_s16$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s17-uniform-failure',
  'worked_example',
  'Why Uniform(0,θ) is irregular',
  $stat102_m04_l18_s17$
For

$$
X\sim U(0,\theta),
$$

the support is

$$
0\le X\le\theta.
$$

The boundary depends on $\theta$.

The usual argument

$$
\frac{\partial}{\partial\theta}
\int f(x;\theta)\,dx
=
\int
\frac{\partial f}{\partial\theta}
dx
$$

cannot be applied by differentiating only the smooth factor $1/\theta$ while ignoring the moving boundary.

Thus the standard regular Cramér–Rao derivation is not valid in its naive form.
$stat102_m04_l18_s17$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s18-interpretation',
  'theory',
  'What the information bound does and does not say',
  $stat102_m04_l18_s18$
The Cramér–Rao lower bound is:

- a lower bound on variance under stated conditions;
- target- and parameter-dependent;
- often useful for establishing optimality.

It is not:

- a universal lower bound for every estimator;
- automatically attainable;
- an MSE bound for arbitrary biased estimators;
- valid without regularity;
- proof that an estimator with larger variance is poor under every loss.
$stat102_m04_l18_s18$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s19-misconception',
  'misconception',
  'Cramér–Rao misconceptions',
  $stat102_m04_l18_s19$
Common errors include:

- forgetting the square on $\tau'(\theta)$;
- using $I_1$ where $I_n$ is required;
- applying the unbiased form to biased estimators;
- assuming the lower bound must be attainable;
- ignoring support dependence;
- treating inverse information as an exact variance for every estimator;
- forgetting regularity conditions.
$stat102_m04_l18_s19$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'stat-ug-102-l18-s20-mastery',
  'mastery_check',
  'Lesson 18 mastery synthesis',
  $stat102_m04_l18_s20$
A learner has mastered this lesson when they can derive the Cramér–Rao information inequality from the score covariance identity and Cauchy–Schwarz, compute the bound in standard models, extend it to transformed targets and explain precisely why irregular models can invalidate the classical proof.
$stat102_m04_l18_s20$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s01-orientation',
  'orientation',
  'Efficiency as attainment of an information bound',
  $stat102_m04_l19_s1$
An unbiased estimator $T$ of $\tau(\theta)$ is Cramér–Rao efficient at $\theta$ if

$$
\operatorname{Var}_\theta(T)
=
\frac{
[\tau'(\theta)]^2
}{
I(\theta)
}.
$$

Efficiency in this sense is stronger than merely having lower variance than one competitor.

The estimator reaches the theoretical lower bound allowed by the information inequality.
$stat102_m04_l19_s1$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s02-equality-cs',
  'proof',
  'Equality condition from Cauchy–Schwarz',
  $stat102_m04_l19_s2$
The Cramér–Rao proof uses

$$
\operatorname{Cov}(T,U)^2
\le
\operatorname{Var}(T)
\operatorname{Var}(U).
$$

Equality in Cauchy–Schwarz holds if and only if the centred variables are linearly dependent almost surely.

Therefore efficiency requires

$$
T-E_\theta[T]
=
a(\theta)U(\theta)
$$

almost surely for some nonzero $a(\theta)$.
$stat102_m04_l19_s2$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s03-a-function',
  'derivation',
  'Determining the proportionality constant',
  $stat102_m04_l19_s3$
For an unbiased estimator of $\tau(\theta)$,

$$
E[T]=\tau(\theta).
$$

Suppose

$$
T-\tau(\theta)
=
a(\theta)U(\theta).
$$

Take covariance with $U$:

$$
\operatorname{Cov}(T,U)
=
a(\theta)E[U^2].
$$

Using

$$
\operatorname{Cov}(T,U)=\tau'(\theta)
$$

and

$$
E[U^2]=I(\theta),
$$

we obtain

$$
a(\theta)
=
\frac{\tau'(\theta)}
{I(\theta)}.
$$
$stat102_m04_l19_s3$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s04-efficient-form',
  'theory',
  'Structural form of an efficient estimator',
  $stat102_m04_l19_s4$
An efficient unbiased estimator must satisfy

$$
T
=
\tau(\theta)
+
\frac{\tau'(\theta)}
{I(\theta)}
U(\theta)
$$

almost surely.

This is restrictive because the left-hand side must be a statistic: it cannot depend on the unknown parameter after simplification.

Hence many models have no unbiased estimator that attains the bound.
$stat102_m04_l19_s4$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s05-bernoulli',
  'proof',
  'Sample proportion attains the Bernoulli bound',
  $stat102_m04_l19_s5$
For Bernoulli data,

$$
U_n(p)
=
\frac{
n(\bar X-p)
}{
p(1-p)
}.
$$

Also,

$$
I_n(p)
=
\frac n{p(1-p)}.
$$

Thus

$$
\frac{U_n(p)}{I_n(p)}
=
\bar X-p.
$$

Hence

$$
\bar X
=
p+
\frac{U_n(p)}
{I_n(p)}.
$$

The equality condition holds, so $\bar X$ is efficient for $p$.
$stat102_m04_l19_s5$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s06-poisson',
  'proof',
  'Sample mean attains the Poisson bound',
  $stat102_m04_l19_s6$
For Poisson data,

$$
U_n(\lambda)
=
\frac{
n(\bar X-\lambda)
}{
\lambda
}.
$$

Since

$$
I_n(\lambda)
=
\frac n\lambda,
$$

we obtain

$$
\frac{U_n(\lambda)}
{I_n(\lambda)}
=
\bar X-\lambda.
$$

Therefore

$$
\bar X
=
\lambda+
\frac{U_n(\lambda)}
{I_n(\lambda)},
$$

so the sample mean attains the information bound.
$stat102_m04_l19_s6$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s07-normal',
  'proof',
  'Normal sample mean is information-efficient',
  $stat102_m04_l19_s7$
For known $\sigma^2$,

$$
U_n(\mu)
=
\frac n{\sigma^2}
(\bar X-\mu)
$$

and

$$
I_n(\mu)
=
\frac n{\sigma^2}.
$$

Hence

$$
\frac{U_n(\mu)}
{I_n(\mu)}
=
\bar X-\mu.
$$

Thus

$$
\bar X
=
\mu+
\frac{U_n(\mu)}
{I_n(\mu)}.
$$

The sample mean is efficient for $\mu$.
$stat102_m04_l19_s7$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s08-nonattainment',
  'theory',
  'The information bound need not be attainable',
  $stat102_m04_l19_s8$
The Cramér–Rao inequality establishes a lower bound.

It does not guarantee the existence of an unbiased estimator whose variance equals that bound.

Attainment requires the score to have exactly the right linear relationship with a statistic estimating the target.

If this relationship cannot be rearranged into a parameter-free statistic, the bound cannot be attained by an unbiased estimator.
$stat102_m04_l19_s8$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s09-pointwise',
  'theory',
  'Pointwise efficiency versus uniform efficiency',
  $stat102_m04_l19_s9$
An estimator could, in principle, attain a bound at one particular parameter value without attaining it elsewhere.

Stronger efficiency requires

$$
\operatorname{Var}_\theta(T)
=
\mathrm{CRLB}_\theta
$$

for every

$$
\theta\in\Theta.
$$

Whenever efficiency is claimed, the range of parameter values over which the claim holds should be explicit.
$stat102_m04_l19_s9$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s10-relative-eff',
  'theory',
  'Information efficiency ratio',
  $stat102_m04_l19_s10$
For an unbiased estimator $T$, one may define

$$
e_\theta(T)
=
\frac{
\mathrm{CRLB}_\theta
}{
\operatorname{Var}_\theta(T)
}.
$$

Under the Cramér–Rao assumptions,

$$
0<e_\theta(T)\le1.
$$

An estimator with

$$
e_\theta(T)=1
$$

attains the bound.
$stat102_m04_l19_s10$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s11-asym-eff',
  'theory',
  'Asymptotic efficiency',
  $stat102_m04_l19_s11$
A sequence of estimators may fail to attain the finite-sample Cramér–Rao bound yet become asymptotically efficient.

If

$$
\sqrt n(
T_n-\theta
)
\xrightarrow{d}
N\left(
0,
I_1(\theta)^{-1}
\right),
$$

then its limiting variance coefficient equals the inverse information per observation.

Regular maximum-likelihood estimators often have this property.
$stat102_m04_l19_s11$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s12-mle-eff',
  'theory',
  'MLE efficiency is usually asymptotic, not exact',
  $stat102_m04_l19_s12$
In regular parametric models,

$$
\sqrt n(
\widehat\theta_{\mathrm{MLE}}-\theta
)
\xrightarrow{d}
N(
0,I_1(\theta)^{-1}
).
$$

This gives first-order asymptotic efficiency.

It does not imply that the finite-sample MLE:

- is unbiased;
- attains the exact Cramér–Rao bound;
- has exact variance $I_n(\theta)^{-1}$.
$stat102_m04_l19_s12$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s13-matrix-bound',
  'theory',
  'Vector-parameter information inequality',
  $stat102_m04_l19_s13$
For a vector parameter $\theta$ and unbiased estimator vector $T$,

$$
\operatorname{Cov}_\theta(T)
\succeq
I(\theta)^{-1},
$$

under suitable regularity and when the target is $\theta$ itself.

The notation

$$
A\succeq B
$$

means that

$$
A-B
$$

is positive semidefinite.
$stat102_m04_l19_s13$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s14-scalar-target-vector',
  'derivation',
  'Scalar target with nuisance parameters',
  $stat102_m04_l19_s14$
Suppose

$$
\theta\in\mathbb R^p
$$

and the target is scalar

$$
\tau(\theta).
$$

Then a multivariate information bound takes the form

$$
\operatorname{Var}(T)
\ge
\nabla\tau(\theta)^T
I(\theta)^{-1}
\nabla\tau(\theta).
$$

Nuisance parameters therefore affect the attainable precision through the full inverse information matrix.
$stat102_m04_l19_s14$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s15-nuisance-cost',
  'theory',
  'Nuisance parameters can reduce effective information',
  $stat102_m04_l19_s15$
If one parameter is estimated while another is unknown, the relevant variance is not usually obtained by simply taking the reciprocal of one diagonal information entry.

The full inverse matrix matters.

Correlation among score components can inflate uncertainty after nuisance parameters are estimated.

This is one reason joint likelihood geometry matters.
$stat102_m04_l19_s15$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s16-reparam',
  'theory',
  'Efficiency survives smooth one-to-one reparameterisation',
  $stat102_m04_l19_s16$
If $\widehat\theta$ is efficient and

$$
\eta=g(\theta)
$$

is smooth and one-to-one, then the transformed estimator

$$
g(\widehat\theta)
$$

inherits the corresponding first-order information efficiency under regularity.

Both the target derivative and Fisher information transform coherently.
$stat102_m04_l19_s16$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s17-umvu-preview',
  'theory',
  'Efficiency and minimum-variance unbiased estimation',
  $stat102_m04_l19_s17$
Cramér–Rao efficiency is one route to proving optimality among unbiased estimators.

Another route is structural:

- identify a sufficient statistic;
- improve an unbiased estimator by Rao–Blackwellisation;
- use completeness to establish uniqueness.

This leads to the Lehmann–Scheffé theorem in Lesson 22.
$stat102_m04_l19_s17$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s18-model-dependence',
  'theory',
  'Efficiency is model-dependent',
  $stat102_m04_l19_s18$
An estimator may be highly efficient under one parametric model but perform poorly under misspecification.

For example, the sample mean is information-efficient for a normal mean with known variance.

Yet contamination or heavy tails can make robust alternatives attractive.

Optimality always refers to a stated model and criterion.
$stat102_m04_l19_s18$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s19-misconception',
  'misconception',
  'Efficiency misconceptions',
  $stat102_m04_l19_s19$
Common errors include:

- calling the lowest-variance observed estimate efficient;
- forgetting that the classical bound concerns unbiased estimators;
- assuming every MLE is exactly efficient;
- treating pointwise equality as uniform equality;
- ignoring nuisance parameters;
- equating Cramér–Rao efficiency with robustness.
$stat102_m04_l19_s19$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'stat-ug-102-l19-s20-mastery',
  'mastery_check',
  'Lesson 19 mastery synthesis',
  $stat102_m04_l19_s20$
A learner has mastered this lesson when they can derive the equality condition for Cramér–Rao efficiency, prove efficiency in Bernoulli, Poisson and Normal examples, distinguish finite-sample from asymptotic efficiency and extend information bounds to vector parameters and nuisance-parameter settings.
$stat102_m04_l19_s20$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s01-orientation',
  'orientation',
  'Sufficiency as lossless data reduction for a parameter',
  $stat102_m04_l20_s1$
A statistic $T(X)$ is sufficient for $\theta$ if, once $T$ is known, the remaining variation in the full data contains no additional information about $\theta$.

Formally, the conditional distribution of $X$ given $T(X)$ does not depend on $\theta$.

Sufficiency therefore formalises the idea of parameter-relevant data compression.
$stat102_m04_l20_s1$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s02-definition',
  'theory',
  'Conditional-distribution definition',
  $stat102_m04_l20_s2$
A statistic $T=T(X)$ is sufficient for $\theta$ if

$$
\mathcal L_\theta(X\mid T=t)
$$

is independent of $\theta$ whenever the conditional distribution is defined.

The statistic need not reconstruct the original sample.

It must preserve all information in the sample relevant to $\theta$ under the assumed model.
$stat102_m04_l20_s2$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s03-bernoulli',
  'worked_example',
  'Bernoulli sample sum is sufficient',
  $stat102_m04_l20_s3$
For iid Bernoulli data,

$$
L(p;x)
=
p^{\sum x_i}
(1-p)^{n-\sum x_i}.
$$

The sample enters through

$$
T(X)=\sum_{i=1}^nX_i.
$$

Conditional on $T=t$, all binary sequences with $t$ successes have equal probability.

That conditional distribution does not depend on $p$.

Thus $T$ is sufficient for $p$.
$stat102_m04_l20_s3$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s04-factor-theorem',
  'theory',
  'Neyman–Fisher factorisation theorem',
  $stat102_m04_l20_s4$
For a dominated model, a statistic $T(X)$ is sufficient for $\theta$ if the joint density or mass can be written as

$$
f_\theta(x)
=
g_\theta(T(x))h(x),
$$

where:

- $g_\theta$ may depend on $\theta$ and on $x$ only through $T(x)$;
- $h(x)$ does not depend on $\theta$.

This is the standard practical tool for establishing sufficiency.
$stat102_m04_l20_s4$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s05-factor-proof-forward',
  'proof',
  'Why factorisation implies sufficiency',
  $stat102_m04_l20_s5$
Suppose

$$
f_\theta(x)
=
g_\theta(T(x))h(x).
$$

For observations satisfying $T(x)=t$, the factor

$$
g_\theta(t)
$$

is common to all such observations.

When forming the conditional distribution of $X$ given $T=t$, this common parameter-dependent factor cancels.

The remaining conditional probabilities are determined by $h(x)$ and therefore do not depend on $\theta$.

Hence $T$ is sufficient.
$stat102_m04_l20_s5$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s06-factor-converse',
  'theory',
  'The converse direction',
  $stat102_m04_l20_s6$
Under the usual dominated-model framework, sufficiency also implies an appropriate factorisation.

Thus the conditional-distribution definition and factorisation theorem describe the same structural property from different directions.

In practical parametric work, the factorisation criterion is usually easier to apply than computing conditional distributions directly.
$stat102_m04_l20_s6$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s07-poisson',
  'worked_example',
  'Poisson sufficiency',
  $stat102_m04_l20_s7$
For iid Poisson data,

$$
f_\lambda(x)
=
\exp(-n\lambda)
\lambda^{\sum x_i}
\prod_i\frac1{x_i!}.
$$

Write

$$
g_\lambda(T)
=
\exp(-n\lambda)\lambda^T,
\qquad
T=\sum X_i,
$$

and

$$
h(x)
=
\prod_i\frac1{x_i!}.
$$

Therefore

$$
\sum X_i
$$

is sufficient for $\lambda$.
$stat102_m04_l20_s7$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s08-exponential',
  'worked_example',
  'Exponential sufficiency',
  $stat102_m04_l20_s8$
For iid exponential data with rate $\lambda$,

$$
f_\lambda(x)
=
\lambda^n
\exp\left(
-\lambda\sum x_i
\right)
\prod_i\mathbf 1(x_i\ge0).
$$

The parameter-dependent part uses the sample only through

$$
T=\sum X_i.
$$

Hence $T$ is sufficient for $\lambda$.
$stat102_m04_l20_s8$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s09-normal-mean',
  'worked_example',
  'Normal mean with known variance',
  $stat102_m04_l20_s9$
Suppose

$$
X_i\sim N(\mu,\sigma^2)
$$

with known $\sigma^2$.

Expand

$$
\sum(x_i-\mu)^2
=
\sum x_i^2
-
2\mu\sum x_i
+
n\mu^2.
$$

The $\mu$-dependent part of the likelihood depends on the data only through

$$
\sum x_i.
$$

Hence $\sum X_i$, or equivalently $\bar X$, is sufficient for $\mu$.
$stat102_m04_l20_s9$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s10-normal-both',
  'worked_example',
  'Normal mean and variance both unknown',
  $stat102_m04_l20_s10$
For

$$
X_i\sim N(\mu,\sigma^2),
$$

with both parameters unknown,

$$
\ell(\mu,\sigma^2)
=
-\frac n2\log\sigma^2
-
\frac1{2\sigma^2}
\left[
\sum x_i^2
-
2\mu\sum x_i
+
n\mu^2
\right]
+
C.
$$

The sample enters the parameter-dependent part through

$$
\left(
\sum X_i,\sum X_i^2
\right).
$$

Thus this two-dimensional statistic is sufficient for $(\mu,\sigma^2)$.
$stat102_m04_l20_s10$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s11-uniform',
  'worked_example',
  'Uniform upper endpoint sufficiency',
  $stat102_m04_l20_s11$
For iid

$$
X_i\sim U(0,\theta),
$$

the likelihood is

$$
L(\theta)
=
\theta^{-n}
\mathbf 1(
X_{(n)}\le\theta
)
\mathbf 1(
X_{(1)}\ge0
).
$$

The $\theta$-dependent part uses the data only through

$$
X_{(n)}=\max_iX_i.
$$

Thus $X_{(n)}$ is sufficient for $\theta$.
$stat102_m04_l20_s11$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s12-one-to-one',
  'theory',
  'One-to-one transformations preserve sufficiency',
  $stat102_m04_l20_s12$
If $T$ is sufficient and

$$
S=g(T)
$$

where $g$ is one-to-one, then $S$ is also sufficient.

Knowing $S$ is equivalent to knowing $T$.

For example,

$$
\sum X_i
$$

and

$$
\bar X
$$

carry the same information for fixed $n$.
$stat102_m04_l20_s12$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s13-nonunique',
  'theory',
  'Sufficient statistics are not unique',
  $stat102_m04_l20_s13$
If $T$ is sufficient, then

$$
(T,A)
$$

is also sufficient for any additional statistic $A$.

But the larger statistic may carry unnecessary information.

This motivates the search for minimal sufficient statistics: sufficient statistics that remove all avoidable redundancy.
$stat102_m04_l20_s13$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s14-likelihood',
  'theory',
  'Sufficiency and likelihood compression',
  $stat102_m04_l20_s14$
If

$$
f_\theta(x)
=
g_\theta(T(x))h(x),
$$

then as a function of $\theta$,

$$
L(\theta;x)
\propto
g_\theta(T(x)).
$$

Thus two datasets with the same sufficient statistic generate proportional likelihood functions.

Sufficiency can therefore be understood as preservation of the likelihood shape.
$stat102_m04_l20_s14$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s15-ancillary',
  'theory',
  'Sufficient and ancillary statistics play different roles',
  $stat102_m04_l20_s15$
A sufficient statistic captures all sample information about $\theta$.

An ancillary statistic has a distribution that does not depend on $\theta$.

The concepts are almost opposite:

- sufficient: maximally parameter-relevant;
- ancillary: parameter-free in distribution.

Their interaction becomes important in deeper inference theory.
$stat102_m04_l20_s15$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s16-dimension',
  'theory',
  'Dimension reduction can be dramatic',
  $stat102_m04_l20_s16$
A sample

$$
(X_1,\ldots,X_n)
$$

may be $n$-dimensional.

Yet in a one-parameter exponential family, a one-dimensional statistic such as

$$
\sum X_i
$$

may be sufficient.

This reduction is exact relative to the model; it is not an approximation.
$stat102_m04_l20_s16$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s17-checklist',
  'application',
  'Factorisation workflow',
  $stat102_m04_l20_s17$
To use the factorisation theorem:

1. write the complete joint density or mass;
2. preserve support indicators;
3. collect all terms involving $\theta$;
4. identify how the data enter those terms;
5. define that data function as $T(x)$;
6. verify the remaining factor is parameter-free.

Do not discard parameter-dependent support before factorising.
$stat102_m04_l20_s17$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s18-stat-estimator',
  'theory',
  'A sufficient statistic need not be an estimator',
  $stat102_m04_l20_s18$
Sufficiency is a property of a statistic relative to a model and parameter.

The statistic need not directly estimate the parameter.

For example,

$$
\sum X_i
$$

may be sufficient even though the desired estimator is a nonlinear function of that sum.

Inference can then be based on functions of the sufficient statistic.
$stat102_m04_l20_s18$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s19-misconception',
  'misconception',
  'Sufficiency misconceptions',
  $stat102_m04_l20_s19$
Common errors include:

- interpreting sufficient as merely “useful”;
- checking only whether the statistic is correlated with the parameter;
- discarding support indicators;
- assuming sufficient statistics are unique;
- assuming sufficient automatically means minimal;
- confusing sufficiency with unbiasedness or efficiency.
$stat102_m04_l20_s19$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'stat-ug-102-l20-s20-mastery',
  'mastery_check',
  'Lesson 20 mastery synthesis',
  $stat102_m04_l20_s20$
A learner has mastered this lesson when they can state the conditional definition of sufficiency, apply and explain the factorisation theorem, derive sufficient statistics for common parametric models and interpret sufficiency as exact likelihood-preserving data reduction.
$stat102_m04_l20_s20$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s01-orientation',
  'orientation',
  'From sufficient to minimally sufficient',
  $stat102_m04_l21_s1$
A sufficient statistic may retain more information than necessary.

A statistic $T$ is minimal sufficient if it is sufficient and is a function of every other sufficient statistic, up to the usual almost-sure qualifications.

Minimal sufficiency identifies the coarsest data reduction that still preserves all information about the parameter.
$stat102_m04_l21_s1$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s02-definition',
  'theory',
  'Formal minimal-sufficiency idea',
  $stat102_m04_l21_s2$
Let $T$ be sufficient.

It is minimal sufficient if, whenever $S$ is another sufficient statistic, there exists a measurable function $g$ such that

$$
T=g(S)
$$

almost surely.

Thus every sufficient statistic must contain enough information to recover $T$.
$stat102_m04_l21_s2$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s03-ratio-criterion',
  'theory',
  'Likelihood-ratio criterion for minimal sufficiency',
  $stat102_m04_l21_s3$
In many dominated families, a statistic $T$ is minimal sufficient if

$$
T(x)=T(y)
$$

if and only if

$$
\frac{f_\theta(x)}
{f_\theta(y)}
$$

is independent of $\theta$.

The criterion groups sample points according to whether they generate proportional likelihood functions.
$stat102_m04_l21_s3$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s04-criterion-meaning',
  'theory',
  'Likelihood-equivalence classes',
  $stat102_m04_l21_s4$
Define

$$
x\sim y
$$

when

$$
\frac{L(\theta;x)}
{L(\theta;y)}
$$

does not depend on $\theta$.

Then $x$ and $y$ carry the same relative likelihood information about $\theta$.

A minimal sufficient statistic labels exactly these likelihood-equivalence classes.
$stat102_m04_l21_s4$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s05-criterion-proof',
  'proof',
  'Why proportional likelihoods define the minimal partition',
  $stat102_m04_l21_s5$
If two observations satisfy

$$
f_\theta(x)
=
c(x,y)f_\theta(y)
$$

for all $\theta$, with $c$ parameter-free, their likelihood functions have identical shape.

No sufficient statistic needs to distinguish them.

Conversely, if the ratio depends on $\theta$, merging them would destroy parameter-relevant likelihood information.

Therefore the coarsest sufficient partition groups precisely those observations having parameter-free likelihood ratios.
$stat102_m04_l21_s5$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s06-bernoulli',
  'worked_example',
  'Minimal sufficiency for Bernoulli data',
  $stat102_m04_l21_s6$
For two Bernoulli samples $x$ and $y$,

$$
\frac{
L(p;x)
}{
L(p;y)
}
=
p^{S_x-S_y}
(1-p)^{-(S_x-S_y)},
$$

where

$$
S_x=\sum x_i,
\qquad
S_y=\sum y_i.
$$

This ratio is independent of $p$ if and only if

$$
S_x=S_y.
$$

Hence

$$
\sum X_i
$$

is minimal sufficient for $p$.
$stat102_m04_l21_s6$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s07-poisson',
  'worked_example',
  'Minimal sufficiency for Poisson data',
  $stat102_m04_l21_s7$
For iid Poisson samples,

$$
L(\lambda;x)
\propto
e^{-n\lambda}
\lambda^{\sum x_i}
\prod_i\frac1{x_i!}.
$$

Thus

$$
\frac{L(\lambda;x)}
{L(\lambda;y)}
\propto
\lambda^{
\sum x_i-\sum y_i
}.
$$

The ratio is parameter-free exactly when

$$
\sum x_i=\sum y_i.
$$

Therefore the sample sum is minimal sufficient.
$stat102_m04_l21_s7$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s08-normal-mean',
  'worked_example',
  'Normal mean with known variance',
  $stat102_m04_l21_s8$
For known $\sigma^2$,

$$
L(\mu;x)
\propto
\exp\left[
\frac{\mu}{\sigma^2}\sum x_i
-
\frac{n\mu^2}{2\sigma^2}
\right]
\times h(x).
$$

The likelihood ratio for samples $x$ and $y$ is independent of $\mu$ exactly when

$$
\sum x_i
=
\sum y_i.
$$

Hence $\bar X$ is minimal sufficient for $\mu$.
$stat102_m04_l21_s8$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s09-normal-both',
  'worked_example',
  'Normal mean and variance both unknown',
  $stat102_m04_l21_s9$
For parameters $(\mu,\sigma^2)$, the likelihood contains the data through

$$
\sum x_i
$$

and

$$
\sum x_i^2.
$$

The likelihood ratio between two datasets is independent of both parameters precisely when both corresponding summaries agree.

Thus

$$
\left(
\sum X_i,
\sum X_i^2
\right)
$$

is minimal sufficient under the usual full normal model.
$stat102_m04_l21_s9$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s10-uniform',
  'worked_example',
  'Uniform upper endpoint',
  $stat102_m04_l21_s10$
For iid $U(0,\theta)$ data,

$$
L(\theta;x)
=
\theta^{-n}
\mathbf 1(
\theta\ge x_{(n)}
)
\times h(x).
$$

Two datasets produce proportional likelihoods across $\theta$ only when their maxima agree.

Hence

$$
X_{(n)}
$$

is minimal sufficient for $\theta$.
$stat102_m04_l21_s10$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s11-nonminimal',
  'worked_example',
  'A sufficient statistic that is not minimal',
  $stat102_m04_l21_s11$
Suppose Bernoulli data have sufficient statistic

$$
T_1=\sum X_i.
$$

Then

$$
T_2=
\left(
\sum X_i,
X_1
\right)
$$

is also sufficient because it contains $T_1$.

But $T_2$ distinguishes samples that have identical likelihood functions whenever their totals agree.

Therefore $T_2$ is not minimal.
$stat102_m04_l21_s11$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s12-transform',
  'theory',
  'One-to-one transforms of a minimal sufficient statistic',
  $stat102_m04_l21_s12$
If $T$ is minimal sufficient and

$$
S=g(T)
$$

is one-to-one, then $S$ is also minimal sufficient.

Thus minimal sufficient statistics are unique only up to one-to-one transformation.

For fixed $n$,

$$
\sum X_i
$$

and

$$
\bar X
$$

are equivalent representations.
$stat102_m04_l21_s12$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s13-partition',
  'theory',
  'Minimal sufficiency as a partition of sample space',
  $stat102_m04_l21_s13$
Every statistic partitions the sample space into sets

$$
\{x:T(x)=t\}.
$$

Sufficiency requires that the partition retain all parameter information.

Minimal sufficiency asks for the coarsest such partition.

The likelihood-ratio criterion identifies this partition directly.
$stat102_m04_l21_s13$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s14-minimal-v-complete',
  'theory',
  'Minimal sufficiency and completeness are different',
  $stat102_m04_l21_s14$
Minimal sufficiency concerns data reduction.

Completeness concerns uniqueness of unbiased functions of a statistic.

A statistic may be:

- sufficient but not minimal;
- minimal sufficient but not complete;
- complete sufficient;
- neither.

These properties solve different inferential problems.
$stat102_m04_l21_s14$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s15-dominated',
  'theory',
  'Dominated-family setting',
  $stat102_m04_l21_s15$
The standard likelihood-ratio criterion is most straightforward when all distributions in the model are dominated by a common measure.

Then densities

$$
f_\theta(x)
$$

can be compared through likelihood ratios.

More general statistical experiments require more measure-theoretic formulations.
$stat102_m04_l21_s15$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s16-support',
  'theory',
  'Support restrictions remain part of the criterion',
  $stat102_m04_l21_s16$
In models such as

$$
U(0,\theta),
$$

the indicator

$$
\mathbf 1(
x_{(n)}\le\theta
)
$$

is essential.

Dropping it before comparing likelihood ratios would destroy the very feature that identifies the sample maximum as minimal sufficient.
$stat102_m04_l21_s16$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s17-workflow',
  'application',
  'Minimal-sufficiency workflow',
  $stat102_m04_l21_s17$
A practical workflow is:

1. write $L(\theta;x)$ and $L(\theta;y)$;
2. form their ratio;
3. simplify without discarding parameter-dependent terms;
4. determine exactly when the ratio becomes parameter-free;
5. express that condition as equality of a statistic.

That statistic is the candidate minimal sufficient statistic.
$stat102_m04_l21_s17$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s18-why-important',
  'theory',
  'Why minimal sufficiency matters',
  $stat102_m04_l21_s18$
Minimal sufficient statistics provide a canonical reduced representation of the sample for likelihood-based inference.

They simplify:

- unbiased estimation;
- conditional arguments;
- exact distribution theory;
- exponential-family structure;
- computation.

They also clarify which aspects of the raw data are irrelevant to the parameter.
$stat102_m04_l21_s18$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s19-misconception',
  'misconception',
  'Minimal-sufficiency misconceptions',
  $stat102_m04_l21_s19$
Common errors include:

- assuming every sufficient statistic is minimal;
- requiring a minimal statistic to be one-dimensional;
- dropping support terms;
- confusing minimal sufficiency with completeness;
- checking only one direction of the likelihood-ratio criterion;
- treating two non-one-to-one statistics as equivalent without proof.
$stat102_m04_l21_s19$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'stat-ug-102-l21-s20-mastery',
  'mastery_check',
  'Lesson 21 mastery synthesis',
  $stat102_m04_l21_s20$
A learner has mastered this lesson when they can interpret minimal sufficiency as the coarsest likelihood-preserving reduction, apply the likelihood-ratio criterion rigorously and derive minimal sufficient statistics for Bernoulli, Poisson, Normal and Uniform models.
$stat102_m04_l21_s20$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s01-orientation',
  'orientation',
  'From data reduction to optimal unbiased estimation',
  $stat102_m04_l22_s1$
Sufficiency does more than compress data.

It can improve estimators.

Given an unbiased estimator $U$, conditioning it on a sufficient statistic $T$ produces

$$
U^*
=
E[U\mid T].
$$

The Rao–Blackwell theorem shows that this operation cannot increase variance.

Completeness can then guarantee uniqueness, leading to the Lehmann–Scheffé theorem.
$stat102_m04_l22_s1$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s02-rb-theorem',
  'theory',
  'Rao–Blackwell theorem',
  $stat102_m04_l22_s2$
Let $U$ be an estimator of $\tau(\theta)$ with finite second moment, and let $T$ be sufficient for $\theta$.

Define

$$
U^*
=
E_\theta[U\mid T].
$$

Because $T$ is sufficient, the conditional expectation can be represented as a statistic independent of the unknown parameter in its functional form.

Then

$$
E_\theta[U^*]
=
E_\theta[U],
$$

and

$$
\operatorname{Var}_\theta(U^*)
\le
\operatorname{Var}_\theta(U).
$$
$stat102_m04_l22_s2$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s03-rb-unbiased',
  'proof',
  'Rao–Blackwellisation preserves unbiasedness',
  $stat102_m04_l22_s3$
Suppose

$$
E_\theta[U]
=
\tau(\theta).
$$

Then by iterated expectation,

$$
E_\theta[U^*]
=
E_\theta[
E_\theta(U\mid T)
].
$$

Therefore

$$
E_\theta[U^*]
=
E_\theta[U]
=
\tau(\theta).
$$

Thus conditioning on a sufficient statistic preserves unbiasedness.
$stat102_m04_l22_s3$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s04-rb-variance',
  'proof',
  'Rao–Blackwellisation cannot increase variance',
  $stat102_m04_l22_s4$
The law of total variance gives

$$
\operatorname{Var}(U)
=
E[
\operatorname{Var}(U\mid T)
]
+
\operatorname{Var}(
E[U\mid T]
).
$$

Since

$$
U^*=E[U\mid T],
$$

we have

$$
\operatorname{Var}(U)
=
E[
\operatorname{Var}(U\mid T)
]
+
\operatorname{Var}(U^*).
$$

The first term is nonnegative, hence

$$
\operatorname{Var}(U^*)
\le
\operatorname{Var}(U).
$$
$stat102_m04_l22_s4$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s05-strict',
  'theory',
  'When is the improvement strict?',
  $stat102_m04_l22_s5$
Equality occurs when

$$
\operatorname{Var}(U\mid T)=0
$$

almost surely.

That means $U$ was already a function of $T$.

If $U$ contains extra random variation beyond the sufficient statistic, Rao–Blackwellisation removes some of that variation and strictly reduces variance.
$stat102_m04_l22_s5$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s06-bernoulli-rb',
  'worked_example',
  'Rao–Blackwellising X₁ in a Bernoulli sample',
  $stat102_m04_l22_s6$
Let

$$
X_1,\ldots,X_n
\overset{iid}{\sim}
\operatorname{Bernoulli}(p).
$$

The estimator

$$
U=X_1
$$

is unbiased for $p$.

Let

$$
T=\sum_{i=1}^nX_i.
$$

Conditional on $T=t$, exchangeability gives

$$
E[X_1\mid T=t]
=
\frac tn.
$$

Therefore

$$
U^*
=
\frac Tn
=
\bar X.
$$

Rao–Blackwellisation converts the crude estimator $X_1$ into the sample proportion.
$stat102_m04_l22_s6$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s07-poisson-rb',
  'worked_example',
  'Rao–Blackwellisation in a Poisson sample',
  $stat102_m04_l22_s7$
Suppose

$$
X_i\overset{iid}{\sim}\operatorname{Poisson}(\lambda).
$$

The estimator

$$
U=X_1
$$

is unbiased for $\lambda$.

The sufficient statistic is

$$
T=\sum X_i.
$$

Conditional on $T=t$,

$$
X_1\mid T=t
\sim
\operatorname{Binomial}
\left(
t,\frac1n
\right).
$$

Hence

$$
E[X_1\mid T]
=
\frac Tn
=
\bar X.
$$
$stat102_m04_l22_s7$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s08-complete-def',
  'theory',
  'Completeness',
  $stat102_m04_l22_s8$
A statistic $T$ is complete for a family if

$$
E_\theta[g(T)]=0
$$

for every $\theta\in\Theta$

implies

$$
P_\theta(
g(T)=0
)=1
$$

for every $\theta$.

Completeness says that there are no nontrivial unbiased estimators of zero based on $T$.
$stat102_m04_l22_s8$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s09-why-complete',
  'theory',
  'Why completeness creates uniqueness',
  $stat102_m04_l22_s9$
Suppose $g_1(T)$ and $g_2(T)$ are both unbiased for the same target:

$$
E_\theta[g_1(T)]
=
E_\theta[g_2(T)].
$$

Then

$$
E_\theta[
g_1(T)-g_2(T)
]
=
0.
$$

If $T$ is complete,

$$
g_1(T)-g_2(T)=0
$$

almost surely.

Thus unbiased functions of a complete statistic are unique.
$stat102_m04_l22_s9$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s10-binomial-complete',
  'proof',
  'Completeness of the Binomial family',
  $stat102_m04_l22_s10$
Let

$$
T\sim\operatorname{Binomial}(n,p).
$$

Suppose

$$
E_p[g(T)]=0
$$

for every $0<p<1$.

Then

$$
\sum_{t=0}^n
g(t)
\binom nt
p^t(1-p)^{n-t}
=
0
$$

for every $p$.

After dividing by $(1-p)^n$ and setting

$$
z=\frac p{1-p},
$$

we obtain a polynomial in $z$ that vanishes for every positive $z$.

All coefficients must therefore be zero, implying

$$
g(t)=0
$$

for each $t$.
$stat102_m04_l22_s10$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s11-poisson-complete',
  'proof',
  'Completeness of the Poisson family',
  $stat102_m04_l22_s11$
Suppose

$$
T\sim\operatorname{Poisson}(\lambda)
$$

and

$$
E_\lambda[g(T)]=0
$$

for every $\lambda>0$.

Then

$$
\sum_{t=0}^{\infty}
g(t)
e^{-\lambda}
\frac{\lambda^t}{t!}
=
0.
$$

Multiplying by $e^\lambda$,

$$
\sum_{t=0}^{\infty}
\frac{g(t)}{t!}\lambda^t
=
0
$$

for all $\lambda>0$.

Uniqueness of the power-series representation forces

$$
g(t)=0
$$

for every $t$.
$stat102_m04_l22_s11$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s12-ls-theorem',
  'theory',
  'Lehmann–Scheffé theorem',
  $stat102_m04_l22_s12$
If $T$ is complete and sufficient for $\theta$, and if

$$
\delta(T)
$$

is unbiased for $\tau(\theta)$, then $\delta(T)$ is the unique uniformly minimum-variance unbiased estimator of $\tau(\theta)$.

Thus complete sufficiency transforms an unbiased estimator into a definitive optimality statement.
$stat102_m04_l22_s12$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s13-ls-proof',
  'proof',
  'Proof idea of Lehmann–Scheffé',
  $stat102_m04_l22_s13$
Start with any unbiased estimator $U$ of $\tau(\theta)$.

Rao–Blackwellise it:

$$
U^*
=
E[U\mid T].
$$

Then $U^*$ is unbiased and has no greater variance.

If $\delta(T)$ is another unbiased function of the complete statistic $T$, then completeness implies

$$
U^*=\delta(T)
$$

almost surely.

Hence every unbiased estimator is improved to the same unique function of $T$.

Therefore $\delta(T)$ is UMVU.
$stat102_m04_l22_s13$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s14-umvu',
  'theory',
  'Uniformly minimum-variance unbiased estimation',
  $stat102_m04_l22_s14$
An estimator $\delta$ is UMVU for $\tau(\theta)$ if:

1. it is unbiased for every $\theta$;
2. for every other unbiased estimator $U$,

$$
\operatorname{Var}_\theta(\delta)
\le
\operatorname{Var}_\theta(U)
$$

for every $\theta$.

The comparison is uniform over the parameter space.
$stat102_m04_l22_s14$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s15-bernoulli-umvu',
  'worked_example',
  'UMVU estimator of a Bernoulli probability',
  $stat102_m04_l22_s15$
For iid Bernoulli data,

$$
T=\sum X_i
\sim
\operatorname{Binomial}(n,p).
$$

The statistic $T$ is complete and sufficient for $p$.

Since

$$
E\left[
\frac Tn
\right]
=
p,
$$

the estimator

$$
\widehat p=\frac Tn
$$

is the unique UMVU estimator of $p$.
$stat102_m04_l22_s15$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s16-poisson-umvu',
  'worked_example',
  'UMVU estimator of a Poisson mean',
  $stat102_m04_l22_s16$
For iid Poisson data,

$$
T=\sum X_i
\sim
\operatorname{Poisson}(n\lambda).
$$

The statistic is complete and sufficient.

Since

$$
E\left[
\frac Tn
\right]
=
\lambda,
$$

the sample mean

$$
\bar X
=
\frac Tn
$$

is UMVU for $\lambda$.
$stat102_m04_l22_s16$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s17-construct',
  'application',
  'Constructing UMVU estimators',
  $stat102_m04_l22_s17$
A practical strategy is:

1. identify a complete sufficient statistic $T$;
2. find any unbiased estimator $U$ of the target;
3. compute

$$
E[U\mid T];
$$

4. simplify the result as a function of $T$;
5. invoke Lehmann–Scheffé.

This often avoids direct variance minimisation.
$stat102_m04_l22_s17$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s18-not-always',
  'theory',
  'Sufficient does not imply complete',
  $stat102_m04_l22_s18$
Completeness is a stronger property than sufficiency.

A statistic can preserve all information about $\theta$ yet still admit nonzero functions having expectation zero for every $\theta$.

Therefore Rao–Blackwellisation may improve estimators even when Lehmann–Scheffé uniqueness is unavailable.
$stat102_m04_l22_s18$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s19-misconception',
  'misconception',
  'Rao–Blackwell and completeness misconceptions',
  $stat102_m04_l22_s19$
Common errors include:

- conditioning on a statistic that is not sufficient and claiming Rao–Blackwell optimality;
- assuming sufficiency implies completeness;
- interpreting completeness as containing all data information;
- forgetting that Lehmann–Scheffé requires unbiasedness;
- confusing UMVU with minimum MSE among all biased and unbiased estimators;
- claiming Rao–Blackwellisation always gives a strict improvement.
$stat102_m04_l22_s19$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'stat-ug-102-l22-s20-mastery',
  'mastery_check',
  'Lesson 22 mastery synthesis',
  $stat102_m04_l22_s20$
A learner has mastered this lesson when they can prove the Rao–Blackwell theorem using iterated expectation and total variance, establish completeness in common families, prove the Lehmann–Scheffé theorem and construct UMVU estimators from complete sufficient statistics.
$stat102_m04_l22_s20$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s01-orientation',
  'orientation',
  'Exponential families unify likelihood, sufficiency and information',
  $stat102_m04_l23_s1$
Many major statistical models can be written in exponential-family form.

A canonical $k$-parameter form is

$$
f(x;\eta)
=
h(x)
\exp\left\{
\eta^TT(x)-A(\eta)
\right\}.
$$

This structure reveals sufficient statistics, likelihood geometry, moments, information and often completeness in a unified way.
$stat102_m04_l23_s1$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s02-canonical',
  'theory',
  'Canonical exponential-family representation',
  $stat102_m04_l23_s2$
The main components are:

$$
\eta
$$

— natural parameter;

$$
T(x)
$$

— natural statistic;

$$
A(\eta)
$$

— log-partition function;

$$
h(x)
$$

— base measure or carrier.

For iid observations,

$$
f(x_1,\ldots,x_n;\eta)
=
\left[
\prod h(x_i)
\right]
\exp\left\{
\eta^T\sum T(x_i)-nA(\eta)
\right\}.
$$
$stat102_m04_l23_s2$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s03-natural-space',
  'theory',
  'Natural parameter space',
  $stat102_m04_l23_s3$
The natural parameter space is the set

$$
\mathcal N
=
\left\{
\eta:
A(\eta)<\infty
\right\}.
$$

Its geometry matters.

When the natural parameter space contains an open set of full dimension, strong completeness results are often available for full regular exponential families.
$stat102_m04_l23_s3$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s04-partition',
  'theory',
  'The log-partition function normalises the model',
  $stat102_m04_l23_s4$
The density must integrate to one:

$$
\int
h(x)
\exp\{
\eta^TT(x)-A(\eta)
\}
dx
=
1.
$$

Therefore

$$
e^{A(\eta)}
=
\int
h(x)e^{\eta^TT(x)}dx.
$$

Hence

$$
A(\eta)
=
\log
\int
h(x)e^{\eta^TT(x)}dx.
$$

This function determines much of the family's geometry.
$stat102_m04_l23_s4$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s05-score',
  'derivation',
  'Score in a canonical exponential family',
  $stat102_m04_l23_s5$
For one observation,

$$
\ell(\eta)
=
\eta^TT(x)-A(\eta)+\log h(x).
$$

Differentiate:

$$
U(\eta)
=
T(x)-\nabla A(\eta).
$$

Thus the score compares the observed natural statistic with its model-implied mean.
$stat102_m04_l23_s5$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s06-mean',
  'proof',
  'Gradient of A gives the mean statistic',
  $stat102_m04_l23_s6$
Under regularity,

$$
E_\eta[U(\eta)]=0.
$$

Since

$$
U(\eta)
=
T(X)-\nabla A(\eta),
$$

we obtain

$$
E_\eta[T(X)]
=
\nabla A(\eta).
$$

Thus derivatives of the log-partition function generate moments.
$stat102_m04_l23_s6$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s07-variance',
  'proof',
  'Hessian of A gives covariance',
  $stat102_m04_l23_s7$
Differentiate again.

The Fisher information in canonical coordinates is

$$
I(\eta)
=
\nabla^2A(\eta).
$$

Also,

$$
\nabla^2A(\eta)
=
\operatorname{Cov}_\eta(T(X)).
$$

Hence the Hessian of the log-partition function is positive semidefinite.

This establishes convexity of $A$.
$stat102_m04_l23_s7$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s08-convex',
  'theory',
  'Convexity and likelihood geometry',
  $stat102_m04_l23_s8$
Because

$$
\nabla^2A(\eta)
\succeq0,
$$

the log-partition function is convex.

The log-likelihood for iid data is

$$
\ell(\eta)
=
\eta^T\sum T_i
-
nA(\eta)
+
C.
$$

Therefore it is concave in the natural parameter whenever $A$ is convex.

Strict convexity of $A$ produces strict concavity and helps establish uniqueness of the MLE.
$stat102_m04_l23_s8$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s09-bernoulli',
  'worked_example',
  'Bernoulli as an exponential family',
  $stat102_m04_l23_s9$
For

$$
X\sim\operatorname{Bernoulli}(p),
$$

write

$$
p^x(1-p)^{1-x}
=
\exp\left\{
x\log\frac p{1-p}
+
\log(1-p)
\right\}.
$$

Define

$$
\eta
=
\log\frac p{1-p}.
$$

Then

$$
p=\frac{e^\eta}{1+e^\eta},
$$

and

$$
A(\eta)
=
\log(1+e^\eta).
$$

The natural statistic is $T(X)=X$.
$stat102_m04_l23_s9$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s10-poisson',
  'worked_example',
  'Poisson as an exponential family',
  $stat102_m04_l23_s10$
For

$$
X\sim\operatorname{Poisson}(\lambda),
$$

$$
f(x;\lambda)
=
\frac1{x!}
\exp\{
x\log\lambda-\lambda
\}.
$$

Set

$$
\eta=\log\lambda.
$$

Then

$$
A(\eta)=e^\eta,
$$

and

$$
T(X)=X.
$$

Therefore

$$
E[X]
=
A'(\eta)
=
e^\eta
=
\lambda.
$$
$stat102_m04_l23_s10$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s11-exponential',
  'worked_example',
  'Exponential distribution as an exponential family',
  $stat102_m04_l23_s11$
For rate $\lambda$,

$$
f(x;\lambda)
=
\lambda e^{-\lambda x}
\mathbf 1(x\ge0).
$$

Using natural parameter

$$
\eta=-\lambda<0,
$$

write

$$
f(x;\eta)
=
\mathbf 1(x\ge0)
\exp\{
\eta x+\log(-\eta)
\}.
$$

Equivalently,

$$
A(\eta)
=
-\log(-\eta).
$$

The natural statistic is $X$.
$stat102_m04_l23_s11$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s12-normal-known',
  'worked_example',
  'Normal mean with known variance',
  $stat102_m04_l23_s12$
For

$$
X\sim N(\mu,\sigma^2)
$$

with known $\sigma^2$,

$$
f(x;\mu)
\propto
\exp\left\{
\frac{\mu}{\sigma^2}x
-
\frac{\mu^2}{2\sigma^2}
\right\}
\exp\left\{
-\frac{x^2}{2\sigma^2}
\right\}.
$$

Thus

$$
\eta=\frac{\mu}{\sigma^2},
$$

and the natural statistic is

$$
T(X)=X.
$$
$stat102_m04_l23_s12$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s13-normal-full',
  'worked_example',
  'Full normal family is a two-parameter exponential family',
  $stat102_m04_l23_s13$
For unknown $\mu$ and $\sigma^2$,

$$
f(x)
=
\frac1{\sqrt{2\pi\sigma^2}}
\exp\left[
-\frac{x^2}{2\sigma^2}
+
\frac{\mu x}{\sigma^2}
-
\frac{\mu^2}{2\sigma^2}
\right].
$$

Natural statistics are

$$
T_1(X)=X,
\qquad
T_2(X)=X^2.
$$

A natural parameterisation is

$$
\eta_1=\frac{\mu}{\sigma^2},
\qquad
\eta_2=-\frac1{2\sigma^2}.
$$
$stat102_m04_l23_s13$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s14-sufficiency',
  'proof',
  'Exponential-family form gives sufficiency immediately',
  $stat102_m04_l23_s14$
For iid observations,

$$
L(\eta;x)
=
\left[
\prod_i h(x_i)
\right]
\exp\left\{
\eta^T
\sum_iT(x_i)
-
nA(\eta)
\right\}.
$$

By the factorisation theorem,

$$
\sum_{i=1}^nT(X_i)
$$

is sufficient for $\eta$.

Thus exponential-family structure automatically reveals a natural sufficient statistic.
$stat102_m04_l23_s14$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s15-complete',
  'theory',
  'Completeness in full exponential families',
  $stat102_m04_l23_s15$
A central theorem states, roughly, that for a full regular exponential family whose natural parameter space contains an open set, the natural sufficient statistic is often complete.

This theorem explains why completeness appears naturally in Binomial, Poisson and related families.

The exact conditions matter: curved or restricted exponential families need not inherit completeness automatically.
$stat102_m04_l23_s15$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s16-moment-match',
  'derivation',
  'MLE equations become moment matching',
  $stat102_m04_l23_s16$
For iid data,

$$
\ell(\eta)
=
\eta^T\sum_iT_i
-
nA(\eta)
+
C.
$$

The score is

$$
U(\eta)
=
\sum_iT_i
-
n\nabla A(\eta).
$$

Setting

$$
U(\widehat\eta)=0
$$

gives

$$
\frac1n\sum_iT_i
=
\nabla A(\widehat\eta).
$$

But

$$
\nabla A(\eta)
=
E_\eta[T(X)].
$$

Hence canonical MLEs equate observed sufficient-statistic averages with their model expectations.
$stat102_m04_l23_s16$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s17-mean-param',
  'theory',
  'Natural and mean parameterisations',
  $stat102_m04_l23_s17$
Define the mean parameter

$$
\mu_T
=
E_\eta[T(X)]
=
\nabla A(\eta).
$$

When $A$ is strictly convex, the mapping

$$
\eta\mapsto\mu_T
$$

is one-to-one.

This creates a duality between natural parameters and expected sufficient statistics.
$stat102_m04_l23_s17$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s18-curved',
  'theory',
  'Curved exponential families',
  $stat102_m04_l23_s18$
A model may lie inside a higher-dimensional exponential family while restricting the natural parameter to a lower-dimensional nonlinear surface.

Such a model is called a curved exponential family.

It retains some exponential-family structure but may lose convenient properties such as full completeness or globally simple likelihood geometry.
$stat102_m04_l23_s18$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s19-misconception',
  'misconception',
  'Exponential-family misconceptions',
  $stat102_m04_l23_s19$
Common errors include:

- assuming “exponential family” means only the Exponential distribution;
- confusing natural parameters with original scientific parameters;
- forgetting the base measure $h(x)$;
- assuming every exponential family is full and regular;
- claiming completeness without checking the natural parameter space;
- overlooking vector-valued natural statistics.
$stat102_m04_l23_s19$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'stat-ug-102-l23-s20-mastery',
  'mastery_check',
  'M04 mastery synthesis',
  $stat102_m04_l23_s20$
A learner has mastered M04 when they can derive Cramér–Rao bounds and equality conditions, identify sufficient and minimal sufficient statistics, use Rao–Blackwellisation and completeness to obtain UMVU estimators, prove Lehmann–Scheffé optimality and recognise the unifying structure of regular exponential families.
$stat102_m04_l23_s20$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'teaching_strategy',
  'M04 · L18 · Teaching progression',
  $stat102_m04_l18_ti1$
Build the Cramér–Rao proof from score mean zero to the covariance identity and then Cauchy–Schwarz.
$stat102_m04_l18_ti1$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'explanation_variant',
  'M04 · L18 · Alternative explanation',
  $stat102_m04_l18_ti2$
Interpret inverse information as a precision floor rather than just an algebraic formula.
$stat102_m04_l18_ti2$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'misconception',
  'M04 · L18 · Misconception diagnostic',
  $stat102_m04_l18_ti3$
Ask whether every estimator must satisfy Var(T) >= 1/I(theta).
$stat102_m04_l18_ti3$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'diagnostic_question',
  'M04 · L18 · Mathematical diagnostic',
  $stat102_m04_l18_ti4$
Derive the Bernoulli, Poisson and Normal information bounds from first principles.
$stat102_m04_l18_ti4$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'intervention_strategy',
  'M04 · L18 · Intervention strategy',
  $stat102_m04_l18_ti5$
Require regularity assumptions and the estimand derivative before any CRLB calculation.
$stat102_m04_l18_ti5$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'socratic_sequence',
  'M04 · L18 · Socratic sequence',
  $stat102_m04_l18_ti6$
What is the score? Why is its mean zero? What covariance links the estimator to the score?
$stat102_m04_l18_ti6$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'diagnostic_question',
  'M04 · L18 · Irregular-model diagnostic',
  $stat102_m04_l18_ti7$
Explain exactly why Uniform(0,theta) breaks the standard proof.
$stat102_m04_l18_ti7$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'explanation_variant',
  'M04 · L18 · Transformation explanation',
  $stat102_m04_l18_ti8$
Use a nonlinear target tau(theta) to show why tau-prime squared appears.
$stat102_m04_l18_ti8$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'teaching_strategy',
  'M04 · L18 · Proof discipline',
  $stat102_m04_l18_ti9$
Make learners identify the exact Cauchy–Schwarz step where the bound enters.
$stat102_m04_l18_ti9$,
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
  and m.module_key='M04'
  and l.lesson_number=18
limit 1
),
  'mastery_criterion',
  'M04 · L18 · Mastery criterion',
  $stat102_m04_l18_ti10$
Learner derives and applies the bound rather than memorising it.
$stat102_m04_l18_ti10$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'teaching_strategy',
  'M04 · L19 · Teaching progression',
  $stat102_m04_l19_ti1$
Begin with equality in Cauchy–Schwarz, derive the structural equality condition, then apply it to standard models.
$stat102_m04_l19_ti1$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'explanation_variant',
  'M04 · L19 · Alternative explanation',
  $stat102_m04_l19_ti2$
Treat efficiency as successful matching between estimator error and score direction.
$stat102_m04_l19_ti2$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'misconception',
  'M04 · L19 · Misconception diagnostic',
  $stat102_m04_l19_ti3$
Ask whether an MLE is necessarily exactly efficient at finite n.
$stat102_m04_l19_ti3$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'diagnostic_question',
  'M04 · L19 · Mathematical diagnostic',
  $stat102_m04_l19_ti4$
Verify efficiency of Bernoulli, Poisson and Normal sample means using the score.
$stat102_m04_l19_ti4$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'intervention_strategy',
  'M04 · L19 · Intervention strategy',
  $stat102_m04_l19_ti5$
Distinguish finite-sample equality from asymptotic inverse-information variance.
$stat102_m04_l19_ti5$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'socratic_sequence',
  'M04 · L19 · Socratic sequence',
  $stat102_m04_l19_ti6$
Where did inequality enter the CR proof, and what is required for equality there?
$stat102_m04_l19_ti6$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'diagnostic_question',
  'M04 · L19 · Nuisance diagnostic',
  $stat102_m04_l19_ti7$
Use a 2x2 information matrix to show why a nuisance parameter can inflate variance.
$stat102_m04_l19_ti7$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'explanation_variant',
  'M04 · L19 · Asymptotic explanation',
  $stat102_m04_l19_ti8$
Compare exact CR efficiency with asymptotic MLE efficiency.
$stat102_m04_l19_ti8$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'teaching_strategy',
  'M04 · L19 · Model-awareness',
  $stat102_m04_l19_ti9$
Require every efficiency claim to name its model, target and parameter range.
$stat102_m04_l19_ti9$,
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
  and m.module_key='M04'
  and l.lesson_number=19
limit 1
),
  'mastery_criterion',
  'M04 · L19 · Mastery criterion',
  $stat102_m04_l19_ti10$
Learner proves or rejects CR efficiency using equality conditions.
$stat102_m04_l19_ti10$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'teaching_strategy',
  'M04 · L20 · Teaching progression',
  $stat102_m04_l20_ti1$
Start from conditional sufficiency, then move to factorisation and model-by-model derivations.
$stat102_m04_l20_ti1$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'explanation_variant',
  'M04 · L20 · Alternative explanation',
  $stat102_m04_l20_ti2$
Describe a sufficient statistic as a lossless compression of likelihood information.
$stat102_m04_l20_ti2$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'misconception',
  'M04 · L20 · Misconception diagnostic',
  $stat102_m04_l20_ti3$
Ask whether any highly predictive summary is automatically sufficient.
$stat102_m04_l20_ti3$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'diagnostic_question',
  'M04 · L20 · Mathematical diagnostic',
  $stat102_m04_l20_ti4$
Use factorisation for Bernoulli, Poisson, Exponential, Normal and Uniform models.
$stat102_m04_l20_ti4$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'intervention_strategy',
  'M04 · L20 · Intervention strategy',
  $stat102_m04_l20_ti5$
Do not permit support indicators to be discarded before factorisation.
$stat102_m04_l20_ti5$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'socratic_sequence',
  'M04 · L20 · Socratic sequence',
  $stat102_m04_l20_ti6$
Which data features remain inside the theta-dependent part of the joint model?
$stat102_m04_l20_ti6$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'diagnostic_question',
  'M04 · L20 · Normal-family diagnostic',
  $stat102_m04_l20_ti7$
Identify the sufficient statistic when both mu and sigma squared are unknown.
$stat102_m04_l20_ti7$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'explanation_variant',
  'M04 · L20 · Likelihood explanation',
  $stat102_m04_l20_ti8$
Show that equal sufficient statistics imply proportional likelihoods.
$stat102_m04_l20_ti8$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'teaching_strategy',
  'M04 · L20 · Reduction emphasis',
  $stat102_m04_l20_ti9$
Compare raw sample dimension with sufficient-statistic dimension.
$stat102_m04_l20_ti9$,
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
  and m.module_key='M04'
  and l.lesson_number=20
limit 1
),
  'mastery_criterion',
  'M04 · L20 · Mastery criterion',
  $stat102_m04_l20_ti10$
Learner proves sufficiency using both factorisation and conditional reasoning.
$stat102_m04_l20_ti10$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'teaching_strategy',
  'M04 · L21 · Teaching progression',
  $stat102_m04_l21_ti1$
Move from sufficiency to likelihood-equivalence classes and then the minimal-sufficiency ratio criterion.
$stat102_m04_l21_ti1$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'explanation_variant',
  'M04 · L21 · Alternative explanation',
  $stat102_m04_l21_ti2$
Describe minimal sufficiency as the coarsest partition preserving likelihood shape.
$stat102_m04_l21_ti2$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'misconception',
  'M04 · L21 · Misconception diagnostic',
  $stat102_m04_l21_ti3$
Give a sufficient statistic augmented with X1 and ask whether it is minimal.
$stat102_m04_l21_ti3$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'diagnostic_question',
  'M04 · L21 · Mathematical diagnostic',
  $stat102_m04_l21_ti4$
Derive minimal sufficient statistics for Bernoulli, Poisson, Normal and Uniform samples.
$stat102_m04_l21_ti4$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'intervention_strategy',
  'M04 · L21 · Intervention strategy',
  $stat102_m04_l21_ti5$
Require both directions of the likelihood-ratio criterion.
$stat102_m04_l21_ti5$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'socratic_sequence',
  'M04 · L21 · Socratic sequence',
  $stat102_m04_l21_ti6$
When do two datasets generate the same likelihood shape up to scale?
$stat102_m04_l21_ti6$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'diagnostic_question',
  'M04 · L21 · Support diagnostic',
  $stat102_m04_l21_ti7$
Show why the Uniform sample maximum emerges only when the indicator is retained.
$stat102_m04_l21_ti7$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'explanation_variant',
  'M04 · L21 · Partition explanation',
  $stat102_m04_l21_ti8$
Use sample-space equivalence classes to visualise minimality.
$stat102_m04_l21_ti8$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'teaching_strategy',
  'M04 · L21 · Property separation',
  $stat102_m04_l21_ti9$
Keep minimal sufficiency, completeness and ancillarity conceptually distinct.
$stat102_m04_l21_ti9$,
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
  and m.module_key='M04'
  and l.lesson_number=21
limit 1
),
  'mastery_criterion',
  'M04 · L21 · Mastery criterion',
  $stat102_m04_l21_ti10$
Learner identifies the exact likelihood equivalence relation behind minimal sufficiency.
$stat102_m04_l21_ti10$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'teaching_strategy',
  'M04 · L22 · Teaching progression',
  $stat102_m04_l22_ti1$
Rao–Blackwell first, then completeness, then Lehmann–Scheffé as the synthesis.
$stat102_m04_l22_ti1$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'explanation_variant',
  'M04 · L22 · Alternative explanation',
  $stat102_m04_l22_ti2$
Treat conditioning as removing noise irrelevant once the sufficient statistic is known.
$stat102_m04_l22_ti2$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'misconception',
  'M04 · L22 · Misconception diagnostic',
  $stat102_m04_l22_ti3$
Ask whether Rao–Blackwellisation always strictly reduces variance.
$stat102_m04_l22_ti3$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'diagnostic_question',
  'M04 · L22 · Mathematical diagnostic',
  $stat102_m04_l22_ti4$
Rao–Blackwellise X1 in Bernoulli and Poisson samples.
$stat102_m04_l22_ti4$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'intervention_strategy',
  'M04 · L22 · Intervention strategy',
  $stat102_m04_l22_ti5$
Use total variance explicitly instead of appealing vaguely to conditioning.
$stat102_m04_l22_ti5$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'socratic_sequence',
  'M04 · L22 · Socratic sequence',
  $stat102_m04_l22_ti6$
What random variation remains after conditioning on the sufficient statistic?
$stat102_m04_l22_ti6$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'diagnostic_question',
  'M04 · L22 · Completeness diagnostic',
  $stat102_m04_l22_ti7$
Prove Binomial or Poisson completeness using polynomial or power-series uniqueness.
$stat102_m04_l22_ti7$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'explanation_variant',
  'M04 · L22 · Uniqueness explanation',
  $stat102_m04_l22_ti8$
Show how completeness makes two unbiased functions of T coincide.
$stat102_m04_l22_ti8$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'teaching_strategy',
  'M04 · L22 · Theorem synthesis',
  $stat102_m04_l22_ti9$
Require learners to state exactly where sufficiency, completeness and unbiasedness enter Lehmann–Scheffé.
$stat102_m04_l22_ti9$,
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
  and m.module_key='M04'
  and l.lesson_number=22
limit 1
),
  'mastery_criterion',
  'M04 · L22 · Mastery criterion',
  $stat102_m04_l22_ti10$
Learner constructs and proves UMVU estimators using Rao–Blackwell plus completeness.
$stat102_m04_l22_ti10$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'teaching_strategy',
  'M04 · L23 · Teaching progression',
  $stat102_m04_l23_ti1$
Introduce canonical form, then derive sufficiency, moments, information, convexity and completeness consequences.
$stat102_m04_l23_ti1$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'explanation_variant',
  'M04 · L23 · Alternative explanation',
  $stat102_m04_l23_ti2$
Present A(eta) as a generating object whose derivatives control moments and curvature.
$stat102_m04_l23_ti2$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'misconception',
  'M04 · L23 · Misconception diagnostic',
  $stat102_m04_l23_ti3$
Ask whether exponential family means the same thing as the Exponential distribution.
$stat102_m04_l23_ti3$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'diagnostic_question',
  'M04 · L23 · Mathematical diagnostic',
  $stat102_m04_l23_ti4$
Put Bernoulli, Poisson, Exponential and Normal models into canonical exponential-family form.
$stat102_m04_l23_ti4$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'intervention_strategy',
  'M04 · L23 · Intervention strategy',
  $stat102_m04_l23_ti5$
Force explicit identification of h(x), T(x), eta and A(eta).
$stat102_m04_l23_ti5$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'socratic_sequence',
  'M04 · L23 · Socratic sequence',
  $stat102_m04_l23_ti6$
Which term multiplies the data statistic, and which term normalises the family?
$stat102_m04_l23_ti6$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'diagnostic_question',
  'M04 · L23 · Moment diagnostic',
  $stat102_m04_l23_ti7$
Derive E[T] and Var(T) from derivatives of A.
$stat102_m04_l23_ti7$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'explanation_variant',
  'M04 · L23 · MLE explanation',
  $stat102_m04_l23_ti8$
Interpret the score equation as matching observed and expected sufficient statistics.
$stat102_m04_l23_ti8$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'teaching_strategy',
  'M04 · L23 · Regularity discipline',
  $stat102_m04_l23_ti9$
Distinguish full regular families from curved or restricted exponential families.
$stat102_m04_l23_ti9$,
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
  and m.module_key='M04'
  and l.lesson_number=23
limit 1
),
  'mastery_criterion',
  'M04 · L23 · Mastery criterion',
  $stat102_m04_l23_ti10$
Learner uses exponential-family structure to connect likelihood, sufficiency, information and optimal estimation.
$stat102_m04_l23_ti10$,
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
    and m.module_key='M04';

  select count(*)
  into v_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id=ti.lesson_id
  join public.academic_course_modules m
    on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04';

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
      and m.module_key='M04'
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
      and m.module_key='M04'
    group by l.id
  ) q;

  select count(*)
  into v_bad_sections
  from public.academic_lesson_sections s
  join public.academic_lessons l on l.id=s.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04'
    and s.lifecycle_status <> 'draft';

  select count(*)
  into v_bad_ti
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l on l.id=ti.lesson_id
  join public.academic_course_modules m on m.id=l.module_id
  where m.course_id='9496da24-3085-4e21-81d1-a56cf8b13116'::uuid
    and m.module_key='M04'
    and ti.lifecycle_status <> 'draft';

  if v_sections <> 120 then
    raise exception
      'M04 expected 120 sections, found %',
      v_sections;
  end if;

  if v_ti <> 60 then
    raise exception
      'M04 expected 60 TI, found %',
      v_ti;
  end if;

  if v_min_sections <> 20
     or v_max_sections <> 20
  then
    raise exception
      'M04 expected 20 sections per lesson. min=%, max=%',
      v_min_sections,
      v_max_sections;
  end if;

  if v_min_ti <> 10
     or v_max_ti <> 10
  then
    raise exception
      'M04 expected 10 TI per lesson. min=%, max=%',
      v_min_ti,
      v_max_ti;
  end if;

  if v_bad_sections <> 0
     or v_bad_ti <> 0
  then
    raise exception
      'M04 expected all content draft. bad sections=%, bad TI=%',
      v_bad_sections,
      v_bad_ti;
  end if;

end;
$verify$;

commit;
